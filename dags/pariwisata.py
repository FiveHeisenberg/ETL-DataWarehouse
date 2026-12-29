from __future__ import annotations

import logging
import json
import re
import requests
import pendulum

from airflow.sdk import task


# ============================================================
# KONFIGURASI DOMAIN DINAS KEBUDAYAAN DAN PARIWISATA ACEH (DISBUDPAR)
# Versi lengkap: 15 tabel sumber, sesuai bidang Disbudpar di LKj 2023.
# Pola sama dengan dinsos.py dan fiskal.py:
#   db_pariwisata --(REST API)--> raw_data.raw_pariwisata_*
#                 --> staging_area.stg_pariwisata_*
#                 --> dwh.dim_pariwisata_* / fact_pariwisata_* + view dwh.v_pariwisata_*
# ============================================================

SOURCE_DATABASE = "db_pariwisata"

# Urutan kolom = urutan di db_pariwisata (01_db_pariwisata.sql).
# Kolom pertama tiap tabel adalah primary key.
# PENTING: kelima belas tabel ini harus ada di daftar allowed_tables REST API.
SOURCE_SCHEMA = {
    'ref_wilayah': {'kode_wilayah': 'varchar(13)', 'nama_wilayah': 'varchar(100)',
                    'jenis_wilayah': "enum('Provinsi','Kabupaten','Kota')"},
    'ref_subsektor_ekraf': {'kode_subsektor': 'varchar(10)', 'nama_subsektor': 'varchar(100)'},
    'kunjungan_wisatawan': {'id_kunjungan': 'int(11)', 'tahun': 'year(4)', 'bulan': 'tinyint(4)', 'bulan_akhir': 'tinyint(4)',
                            'kode_wilayah': 'varchar(13)', 'jenis_wisatawan': "enum('Nusantara','Mancanegara')", 'jumlah': 'int(11)'},
    'cagar_budaya': {'id_cagar_budaya': 'int(11)', 'nama': 'varchar(200)',
                     'kategori': "enum('Benda','Bangunan','Struktur','Situs','Kawasan')",
                     'peringkat': "enum('Nasional','Provinsi','Kabupaten/Kota','Belum Diketahui')",
                     'status_penetapan': "enum('ODCB','Ditetapkan','Belum Diketahui')",
                     'kode_wilayah': 'varchar(13)', 'tahun_penetapan': 'year(4)', 'nomor_sk': 'varchar(100)'},
    'usaha_ekraf': {'id_usaha_ekraf': 'int(11)', 'tahun': 'year(4)', 'kode_wilayah': 'varchar(13)', 'kode_subsektor': 'varchar(10)',
                    'jumlah_usaha': 'int(11)', 'jumlah_tenaga_kerja': 'int(11)'},
    # ---- tabel tambahan versi lengkap ----
    'ref_indikator': {'kode_indikator': 'varchar(10)', 'nama_indikator': 'varchar(200)', 'satuan': 'varchar(20)',
                      'bidang': 'varchar(100)', 'arah': "enum('Naik','Turun')"},
    'indikator_kinerja': {'id_indikator_kinerja': 'int(11)', 'tahun': 'year(4)', 'kode_indikator': 'varchar(10)',
                          'target': 'decimal(18,2)', 'realisasi': 'decimal(18,2)'},
    'akomodasi': {'id_akomodasi': 'int(11)', 'tahun': 'year(4)', 'bulan': 'tinyint(4)', 'kode_wilayah': 'varchar(13)',
                  'kelas_hotel': "enum('Bintang','Non Bintang')", 'jumlah_usaha': 'int(11)', 'jumlah_kamar': 'int(11)',
                  'jumlah_tempat_tidur': 'int(11)', 'tpk_persen': 'decimal(5,2)', 'lama_menginap_asing': 'decimal(5,2)',
                  'lama_menginap_domestik': 'decimal(5,2)'},
    'wisman_negara_asal': {'id_wisman_negara': 'int(11)', 'tahun': 'year(4)', 'bulan': 'tinyint(4)', 'negara': 'varchar(100)',
                           'jumlah': 'int(11)'},
    'warisan_budaya_takbenda': {'id_wbtb': 'int(11)', 'nama_karya': 'varchar(200)',
                                'domain': "enum('Tradisi dan Ekspresi Lisan','Seni Pertunjukan','Adat Istiadat, Ritus, dan Perayaan','Pengetahuan dan Kebiasaan mengenai Alam Semesta','Keterampilan dan Kemahiran Kerajinan Tradisional','Belum Diketahui')",
                                'kode_wilayah': 'varchar(13)', 'tahun_penetapan': 'year(4)'},
    'event_budaya_wisata': {'id_event': 'int(11)', 'nama_event': 'varchar(200)', 'tahun': 'year(4)', 'kode_wilayah': 'varchar(13)',
                            'jenis_event': "enum('Budaya','Seni','Religi','Kuliner','Olahraga','Wisata')", 'tanggal_mulai': 'date',
                            'lama_hari': 'smallint(6)', 'jumlah_pengunjung': 'int(11)'},
    'kunjungan_museum': {'id_kunjungan_museum': 'int(11)', 'tahun': 'year(4)', 'bulan': 'tinyint(4)',
                         'nama_museum': "enum('Museum Tsunami Aceh','Museum Aceh')", 'jumlah_pengunjung': 'int(11)'},
    'destinasi_wisata': {'id_destinasi': 'int(11)', 'nama_destinasi': 'varchar(200)',
                         'jenis': "enum('Alam','Budaya','Religi','Buatan','Bahari')", 'kode_wilayah': 'varchar(13)'},
    'desa_wisata': {'id_desa_wisata': 'int(11)', 'nama_desa': 'varchar(200)', 'kode_wilayah': 'varchar(13)',
                    'klasifikasi': "enum('Rintisan','Berkembang','Maju','Mandiri')", 'tahun': 'year(4)'},
    'sanggar_seni': {'id_sanggar': 'int(11)', 'nama_sanggar': 'varchar(200)', 'kode_wilayah': 'varchar(13)',
                     'bidang_seni': "enum('Tari','Musik','Teater','Seni Rupa','Sastra','Campuran')", 'tahun_terdaftar': 'year(4)'},
}
SOURCE_ENDPOINTS = {
    table: f"/api/v1/extract/{SOURCE_DATABASE}/{table}"
    for table in SOURCE_SCHEMA
}

COLLATE = "utf8mb4_0900_ai_ci"


# ============================================================
# PIPELINE PARIWISATA
# ============================================================

def create_pariwisata_tasks(
    execute_sql,
    get_mysql_hook,
    raw_db,
    staging_db,
    dwh_db,
    api_base_url,
):

    def fetch_all(sql, params=None):
        hook = get_mysql_hook()
        conn = hook.get_conn()
        cursor = conn.cursor()
        try:
            cursor.execute(sql, params)
            return cursor.fetchall()
        finally:
            cursor.close()
            conn.close()

    # ========================================================
    # TASK: EXTRACT API -> RAW_DATA
    # ========================================================

    @task(task_id="extract_to_raw_pariwisata")
    def extract_to_raw():

        hook = get_mysql_hook()
        conn = hook.get_conn()
        cursor = conn.cursor()

        try:
            for table_name, endpoint in SOURCE_ENDPOINTS.items():

                raw_table = f"raw_pariwisata_{table_name}"
                base = api_base_url.rstrip("/")
                if base.endswith("/api/v1"):
                    base = base[:-7]
                url = f"{base}{endpoint}"

                logging.info("Extract API %s -> %s.%s", url, raw_db, raw_table)

                response = requests.get(url, timeout=120)
                if response.status_code == 404:
                    raise RuntimeError(f"Endpoint tidak ditemukan: {url}. Pastikan db_pariwisata sudah terdaftar di REST API (allowed_tables) dan 01_db_pariwisata.sql sudah dijalankan.")
                if response.status_code >= 400:
                    # Tampilkan pesan dari API supaya penyebabnya terlihat di log Airflow
                    raise RuntimeError(f"API menolak {url} (HTTP {response.status_code}). Bila 403/akses ditolak, tambahkan tabel {table_name} ke allowed_tables REST API. Pesan API: {response.text[:800]}")

                payload = response.json()

                if isinstance(payload, list):
                    records = payload
                elif isinstance(payload, dict) and isinstance(payload.get("data"), list):
                    if payload.get("success") is False:
                        raise ValueError(f"API gagal: {table_name}")
                    records = payload["data"]
                else:
                    raise ValueError(f"Format API tidak valid: {table_name}")

                columns = list(SOURCE_SCHEMA[table_name])
                for rec in records:
                    if not isinstance(rec, dict) or not set(columns).issubset(rec):
                        hilang = sorted(set(columns) - set(rec)) if isinstance(rec, dict) else 'record bukan object'
                        raise ValueError(f"Kolom API tidak lengkap: {table_name}; kolom hilang: {hilang}. Jalankan 01_db_pariwisata.sql.")

                cursor.execute(f"DROP TABLE IF EXISTS `{raw_db}`.`{raw_table}`")

                # Semua kolom RAW disimpan LONGTEXT agar data mentah tidak gagal
                # dimuat hanya karena perbedaan tipe data.
                col_defs = ", ".join(f"`{col}` LONGTEXT" for col in columns)
                cursor.execute(
                    f"""
                    CREATE TABLE `{raw_db}`.`{raw_table}`
                    (
                        `raw_id` BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
                        {col_defs},
                        `sumber_database` VARCHAR(255),
                        `waktu_ekstraksi` DATETIME
                    )
                    CHARACTER SET utf8mb4 COLLATE {COLLATE};
                    """
                )

                col_list = ", ".join(f"`{c}`" for c in columns)
                now_str = pendulum.now("Asia/Jakarta").to_datetime_string()
                placeholders = ", ".join(["%s"] * len(columns))
                sql_insert = (
                    f"INSERT INTO `{raw_db}`.`{raw_table}` ({col_list}, `sumber_database`, `waktu_ekstraksi`) "
                    f"VALUES ({placeholders}, %s, %s)"
                )

                total = 0
                for i in range(0, len(records), 1000):
                    rows = []
                    for rec in records[i:i + 1000]:
                        row = [
                            ((json.dumps(rec[c], ensure_ascii=False) if isinstance(rec[c], (dict, list)) else str(rec[c]))
                             if rec.get(c) is not None else None)
                            for c in columns
                        ]
                        row += [SOURCE_DATABASE, now_str]
                        rows.append(row)
                    cursor.executemany(sql_insert, rows)
                    total += len(rows)

                logging.info("Extract %s selesai. %d records.", table_name, total)

            conn.commit()

        except Exception:
            conn.rollback()
            raise

        finally:
            cursor.close()
            conn.close()

    # ========================================================
    # TASK: TRANSFORM RAW_DATA -> STAGING_AREA
    # Validasi tipe: nilai yang tidak valid menjadi NULL, baris tanpa
    # primary key valid tidak dimuat.
    # ========================================================

    @task(task_id="transform_staging_pariwisata")
    def transform_staging():

        logging.info("Memulai transformasi data Pariwisata...")

        for table, fields in SOURCE_SCHEMA.items():
            dest = f"`{staging_db}`.`stg_pariwisata_{table}`"
            raw = f"`{raw_db}`.`raw_pariwisata_{table}`"
            pk = next(iter(fields))
            definitions, expressions = [], []
            for col, source_type in fields.items():
                typ = source_type.lower()
                v = f"NULLIF(TRIM(r.`{col}`), '')"
                if typ.startswith("year"):
                    ddl = "YEAR"
                    expr = f"CASE WHEN {v} REGEXP '^(19[0-9]{{2}}|20[0-9]{{2}}|21[0-5][0-9])$' THEN CAST({v} AS UNSIGNED) END"
                elif typ.startswith("bigint"):
                    ddl = "BIGINT"
                    expr = f"CASE WHEN {v} REGEXP '^[0-9]{{1,18}}$' THEN CAST({v} AS UNSIGNED) END"
                elif typ.startswith(("int", "tinyint", "smallint")):
                    ddl = "INT"
                    expr = f"CASE WHEN {v} REGEXP '^[0-9]{{1,10}}$' THEN CASE WHEN CAST({v} AS UNSIGNED) <= 2147483647 THEN CAST({v} AS UNSIGNED) END END"
                elif typ.startswith("decimal"):
                    ddl = typ
                    precision, scale = map(int, re.findall(r"[0-9]+", typ))
                    # boleh negatif (mis. koreksi), boleh tanpa desimal
                    pattern = f"^-?[0-9]{{1,{precision - scale}}}([.][0-9]{{1,{scale}}})?$"
                    expr = f"CASE WHEN {v} REGEXP '{pattern}' THEN CAST({v} AS {typ}) END"
                elif typ in ("date", "datetime", "timestamp"):
                    ddl = "DATE" if typ == "date" else "DATETIME"
                    d = f"LEFT({v},10)"
                    pattern = "^[1-9][0-9]{3}-(0[1-9]|1[0-2])-(0[1-9]|[12][0-9]|3[01])$"
                    if ddl == "DATETIME":
                        pattern = pattern[:-1] + "[ T]([01][0-9]|2[0-3]):[0-5][0-9]:[0-5][0-9]$"
                    expr = (f"CASE WHEN {v} REGEXP '{pattern}' THEN CASE WHEN "
                            f"CAST(RIGHT({d},2) AS UNSIGNED) <= DAY(LAST_DAY(CONCAT(LEFT({d},7),'-01'))) "
                            f"THEN CAST(REPLACE({v},'T',' ') AS {ddl}) END END")
                elif typ.startswith("enum"):
                    ddl = "VARCHAR(100)"
                    expr = f"CASE WHEN {v} IN {source_type[4:]} THEN {v} END"
                else:
                    ddl = source_type
                    expr = v
                    if typ.startswith(("char(", "varchar(")):
                        length = int(re.search(r"[0-9]+", typ).group())
                        expr = f"CASE WHEN CHAR_LENGTH({v}) <= {length} THEN {v} END"
                definitions.append(f"`{col}` {ddl} {'NOT NULL' if col == pk else 'NULL'}")
                expressions.append(f"{expr} AS `{col}`")

            cols = ", ".join(f"`{c}`" for c in fields)
            conditions = [f"q.`{pk}` IS NOT NULL"]
            if fields[pk].lower().startswith(("int", "bigint")):
                conditions.append(f"q.`{pk}` > 0")
            statements = [
                f"DROP TABLE IF EXISTS {dest}",
                f"CREATE TABLE {dest} ({', '.join(definitions)}, sumber_database VARCHAR(255), waktu_ekstraksi DATETIME, "
                f"PRIMARY KEY (`{pk}`)) ENGINE=InnoDB DEFAULT CHARACTER SET utf8mb4 COLLATE {COLLATE}",
                # INSERT IGNORE: bila API mengirim PK ganda, baris pertama dipakai
                f"INSERT IGNORE INTO {dest} ({cols}, sumber_database, waktu_ekstraksi) SELECT {cols}, sumber_database, waktu_ekstraksi "
                f"FROM (SELECT {', '.join(expressions)}, r.sumber_database, r.waktu_ekstraksi FROM {raw} r ORDER BY r.raw_id) q "
                f"WHERE {' AND '.join(conditions)}",
            ]
            for index, statement in enumerate(statements, 1):
                logging.info("Transform %s [%s]", table, index)
                try:
                    execute_sql([statement])
                except Exception:
                    logging.exception("Transform gagal: %s [%s]", table, index)
                    raise

        logging.info("Transform staging Pariwisata selesai.")

    # ========================================================
    # TASK: LOAD -> DATA WAREHOUSE
    # ========================================================

    @task(task_id="load_to_dwh_pariwisata")
    def load_to_dwh():

        logging.info("Membuat dimension dan fact Pariwisata...")

        def dw(name):
            return f"`{dwh_db}`.`{name}`"

        def st(name):
            return f"`{staging_db}`.`stg_pariwisata_{name}`"

        def text_type(t):
            return t.lower().startswith(('char', 'varchar', 'text', 'enum'))

        def extend(name, fields):
            """Tambah kolom yang belum ada (migrasi aditif, key lama tetap)."""
            existing = {row[0] for row in fetch_all(
                "SELECT COLUMN_NAME FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=%s AND TABLE_NAME=%s", (dwh_db, name))}
            missing = [f"ADD COLUMN `{c}` {t} {'CHARACTER SET utf8mb4 COLLATE ' + COLLATE if text_type(t) else ''} NULL"
                       for c, t in fields.items() if c not in existing]
            if missing:
                execute_sql([f"ALTER TABLE {dw(name)} " + ", ".join(missing)])

        def link(target, target_pk, source_col, target_key):
            return (target, target_pk, source_col, target_key)

        def upsert_source(name, source, key, links):
            """Tabel DWH <name>: surrogate key + semua kolom sumber + key dimensi."""
            fields = SOURCE_SCHEMA[source]
            pk = next(iter(fields))
            defs = [f"`{key}` BIGINT AUTO_INCREMENT PRIMARY KEY"]
            defs += [f"`{c}` {t} {'NOT NULL' if c == pk else 'NULL'}" for c, t in fields.items()]
            defs += [f"`{c}` BIGINT NULL" for c in links]
            defs += ["sumber_database VARCHAR(255)", "waktu_load DATETIME NOT NULL", f"UNIQUE KEY (`{pk}`)"]
            defs += [f"KEY (`{c}`)" for c in links]
            execute_sql([f"CREATE TABLE IF NOT EXISTS {dw(name)} ({', '.join(defs)}) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE={COLLATE}"])
            extend(name, {**fields, **{c: 'BIGINT' for c in links}, 'sumber_database': 'VARCHAR(255)', 'waktu_load': 'DATETIME'})
            cols = list(fields) + list(links) + ["sumber_database", "waktu_load"]
            vals = [f"s.`{c}`" for c in fields]
            joins = []
            for i, (c, (target, target_pk, source_col, target_key)) in enumerate(links.items()):
                alias = f"j{i}"
                joins.append(f"LEFT JOIN {dw(target)} {alias} ON {alias}.`{target_pk}`=s.`{source_col}`")
                vals.append(f"{alias}.`{target_key}`")
            vals += ["s.sumber_database", "NOW()"]
            colsql = ', '.join(f'`{c}`' for c in cols)
            updates = ', '.join(f'`{c}`=VALUES(`{c}`)' for c in cols if c != pk)
            execute_sql([f"INSERT INTO {dw(name)} ({colsql}) SELECT {', '.join(vals)} FROM {st(source)} s {' '.join(joins)} "
                         f"WHERE s.`{pk}` IS NOT NULL ON DUPLICATE KEY UPDATE {updates}"])
            # Baris yang sudah dihapus di sumber ikut dihapus, supaya total tidak dobel.
            execute_sql([f"DELETE FROM {dw(name)} WHERE NOT EXISTS (SELECT 1 FROM {st(source)} s WHERE s.`{pk}`={dw(name)}.`{pk}`)"])

        # ---------------- DIMENSI ----------------
        wilayah = link('dim_pariwisata_wilayah', 'kode_wilayah', 'kode_wilayah', 'wilayah_key')
        subsektor = link('dim_pariwisata_subsektor', 'kode_subsektor', 'kode_subsektor', 'subsektor_key')
        upsert_source('dim_pariwisata_wilayah', 'ref_wilayah', 'wilayah_key', {})
        upsert_source('dim_pariwisata_subsektor', 'ref_subsektor_ekraf', 'subsektor_key', {})
        indikator = link('dim_pariwisata_indikator', 'kode_indikator', 'kode_indikator', 'indikator_key')
        upsert_source('dim_pariwisata_indikator', 'ref_indikator', 'indikator_key', {})

        # Dimensi negara asal wisman (tidak ada tabel referensi di sumber,
        # jadi diambil dari nama negara yang muncul di wisman_negara_asal).
        execute_sql([f"""
            CREATE TABLE IF NOT EXISTS {dw('dim_pariwisata_negara')} (
                negara_key BIGINT AUTO_INCREMENT PRIMARY KEY, nama_negara VARCHAR(100) NOT NULL,
                waktu_load DATETIME NOT NULL, UNIQUE KEY (nama_negara)
            ) DEFAULT CHARACTER SET utf8mb4 COLLATE {COLLATE}""",
            f"""INSERT INTO {dw('dim_pariwisata_negara')} (nama_negara, waktu_load)
                SELECT DISTINCT `negara`, NOW() FROM {st('wisman_negara_asal')} WHERE `negara` IS NOT NULL
                ON DUPLICATE KEY UPDATE waktu_load = VALUES(waktu_load)"""])
        negara = link('dim_pariwisata_negara', 'nama_negara', 'negara', 'negara_key')

        # Dimensi waktu per bulan: waktu_key = tahun*100 + bulan.
        # bulan 0 = angka setahun / rekap (mis. 202500 = rekap 2025).
        execute_sql([f"""
            CREATE TABLE IF NOT EXISTS {dw('dim_pariwisata_waktu')} (
                waktu_key INT PRIMARY KEY, tahun INT NOT NULL, bulan INT NOT NULL, nama_bulan VARCHAR(20),
                kuartal INT, waktu_load DATETIME NOT NULL
            ) DEFAULT CHARACTER SET utf8mb4 COLLATE {COLLATE}"""])
        WAKTU = [('kunjungan_wisatawan', '`bulan`'), ('usaha_ekraf', '0'), ('akomodasi', '`bulan`'),
                 ('wisman_negara_asal', '`bulan`'), ('kunjungan_museum', '`bulan`'), ('indikator_kinerja', '0'),
                 ('event_budaya_wisata', '0'), ('desa_wisata', '0')]
        for source, bulan in WAKTU:
            execute_sql([f"""INSERT INTO {dw('dim_pariwisata_waktu')} (waktu_key,tahun,bulan,nama_bulan,kuartal,waktu_load)
                SELECT DISTINCT `tahun` * 100 + {bulan}, `tahun`, {bulan},
                    COALESCE(ELT({bulan},'Januari','Februari','Maret','April','Mei','Juni','Juli','Agustus','September','Oktober','November','Desember'), 'Setahun'),
                    CASE WHEN {bulan} > 0 THEN CEIL({bulan} / 3) END, NOW()
                FROM {st(source)} WHERE `tahun` IS NOT NULL ON DUPLICATE KEY UPDATE nama_bulan=VALUES(nama_bulan)"""])

        # Kolom lama yang sudah tidak dipakai (jenis_data, keterangan) dihapus
        # dari tabel DWH bila masih ada dari versi sebelumnya.
        for fact in ('fact_pariwisata_kunjungan', 'fact_pariwisata_cagar_budaya', 'fact_pariwisata_ekraf'):
            lama = [row[0] for row in fetch_all(
                "SELECT COLUMN_NAME FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=%s AND TABLE_NAME=%s AND COLUMN_NAME IN ('jenis_data','keterangan')",
                (dwh_db, fact))]
            if lama:
                execute_sql([f"ALTER TABLE {dw(fact)} " + ", ".join(f"DROP COLUMN `{c}`" for c in lama)])

        # ---------------- FAKTA ----------------
        upsert_source('fact_pariwisata_kunjungan', 'kunjungan_wisatawan', 'fact_kunjungan_key', {'wilayah_key': wilayah})
        upsert_source('fact_pariwisata_cagar_budaya', 'cagar_budaya', 'fact_cagar_budaya_key', {'wilayah_key': wilayah})
        upsert_source('fact_pariwisata_ekraf', 'usaha_ekraf', 'fact_ekraf_key', {'wilayah_key': wilayah, 'subsektor_key': subsektor})
        upsert_source('fact_pariwisata_indikator', 'indikator_kinerja', 'fact_indikator_key', {'indikator_key': indikator})
        upsert_source('fact_pariwisata_akomodasi', 'akomodasi', 'fact_akomodasi_key', {'wilayah_key': wilayah})
        upsert_source('fact_pariwisata_wisman_negara', 'wisman_negara_asal', 'fact_wisman_negara_key', {'negara_key': negara})
        upsert_source('fact_pariwisata_wbtb', 'warisan_budaya_takbenda', 'fact_wbtb_key', {'wilayah_key': wilayah})
        upsert_source('fact_pariwisata_event', 'event_budaya_wisata', 'fact_event_key', {'wilayah_key': wilayah})
        upsert_source('fact_pariwisata_museum', 'kunjungan_museum', 'fact_museum_key', {})
        upsert_source('fact_pariwisata_destinasi', 'destinasi_wisata', 'fact_destinasi_key', {'wilayah_key': wilayah})
        upsert_source('fact_pariwisata_desa_wisata', 'desa_wisata', 'fact_desa_wisata_key', {'wilayah_key': wilayah})
        upsert_source('fact_pariwisata_sanggar', 'sanggar_seni', 'fact_sanggar_key', {'wilayah_key': wilayah})
        for fact, bulan in [('fact_pariwisata_kunjungan', '`bulan`'), ('fact_pariwisata_ekraf', '0'),
                            ('fact_pariwisata_akomodasi', '`bulan`'), ('fact_pariwisata_wisman_negara', '`bulan`'),
                            ('fact_pariwisata_museum', '`bulan`'), ('fact_pariwisata_indikator', '0'),
                            ('fact_pariwisata_event', '0'), ('fact_pariwisata_desa_wisata', '0')]:
            extend(fact, {'waktu_key': 'INT'})
            execute_sql([f"UPDATE {dw(fact)} SET waktu_key = `tahun` * 100 + {bulan}"])

        # ====================================================
        # VIEW DASHBOARD (dibaca langsung oleh Laravel)
        # Semua view hanya berisi agregat.
        # Angka se-provinsi = kode_wilayah '11'; per kab/kota = '11.xx'.
        # ====================================================
        views = {
            # 1. Kunjungan per bulan se-Provinsi Aceh (hanya angka bulanan)
            'v_pariwisata_kunjungan_bulanan': f"""
                SELECT k.tahun, k.bulan, t.nama_bulan, k.jenis_wisatawan, SUM(k.jumlah) AS jumlah
                FROM {dw('fact_pariwisata_kunjungan')} k
                LEFT JOIN {dw('dim_pariwisata_waktu')} t ON t.waktu_key = k.waktu_key
                WHERE k.kode_wilayah = '11' AND k.bulan BETWEEN 1 AND 12
                GROUP BY k.tahun, k.bulan, t.nama_bulan, k.jenis_wisatawan""",

            # 2. Kunjungan per tahun se-Provinsi Aceh. Bila ada angka bulanan dipakai
            #    jumlah bulanannya; bila belum ada, dipakai angka rekap (bulan 0).
            #    bulan_akhir = bulan terakhir yang tercakup (12 = setahun penuh).
            'v_pariwisata_kunjungan_tahunan': f"""
                SELECT k.tahun, k.jenis_wisatawan,
                       CASE WHEN SUM(k.bulan > 0) > 0 THEN SUM(CASE WHEN k.bulan > 0 THEN k.jumlah ELSE 0 END)
                            ELSE SUM(CASE WHEN k.bulan = 0 THEN k.jumlah ELSE 0 END) END AS jumlah,
                       CASE WHEN SUM(k.bulan > 0) > 0 THEN MAX(k.bulan) ELSE MAX(k.bulan_akhir) END AS bulan_akhir,
                       CASE WHEN SUM(k.bulan > 0) > 0 THEN 'Bulanan' ELSE 'Rekap' END AS sumber_angka
                FROM {dw('fact_pariwisata_kunjungan')} k
                WHERE k.kode_wilayah = '11'
                GROUP BY k.tahun, k.jenis_wisatawan""",

            # 3. Kunjungan per kabupaten/kota per tahun
            'v_pariwisata_kunjungan_wilayah': f"""
                SELECT k.tahun, k.kode_wilayah, w.nama_wilayah, w.jenis_wilayah,
                       SUM(CASE WHEN k.jenis_wisatawan = 'Nusantara' THEN k.jumlah ELSE 0 END) AS wisnus,
                       SUM(CASE WHEN k.jenis_wisatawan = 'Mancanegara' THEN k.jumlah ELSE 0 END) AS wisman,
                       SUM(k.jumlah) AS total
                FROM {dw('fact_pariwisata_kunjungan')} k
                JOIN {dw('dim_pariwisata_wilayah')} w ON w.wilayah_key = k.wilayah_key
                WHERE k.kode_wilayah LIKE '11.%'
                GROUP BY k.tahun, k.kode_wilayah, w.nama_wilayah, w.jenis_wilayah""",

            # 4. Cagar budaya per kategori, peringkat, dan kab/kota
            'v_pariwisata_cagar_budaya': f"""
                SELECT c.kategori, c.peringkat, c.status_penetapan, c.kode_wilayah, w.nama_wilayah, w.jenis_wilayah,
                       COUNT(*) AS jumlah, MIN(c.tahun_penetapan) AS tahun_penetapan_awal, MAX(c.tahun_penetapan) AS tahun_penetapan_akhir
                FROM {dw('fact_pariwisata_cagar_budaya')} c
                LEFT JOIN {dw('dim_pariwisata_wilayah')} w ON w.wilayah_key = c.wilayah_key
                GROUP BY c.kategori, c.peringkat, c.status_penetapan, c.kode_wilayah, w.nama_wilayah, w.jenis_wilayah""",

            # 5. Usaha dan tenaga kerja ekonomi kreatif per tahun, kab/kota, subsektor
            'v_pariwisata_ekraf': f"""
                SELECT e.tahun, e.kode_wilayah, w.nama_wilayah, w.jenis_wilayah, e.kode_subsektor, s.nama_subsektor,
                       SUM(e.jumlah_usaha) AS jumlah_usaha, SUM(e.jumlah_tenaga_kerja) AS jumlah_tenaga_kerja
                FROM {dw('fact_pariwisata_ekraf')} e
                LEFT JOIN {dw('dim_pariwisata_wilayah')} w ON w.wilayah_key = e.wilayah_key
                LEFT JOIN {dw('dim_pariwisata_subsektor')} s ON s.subsektor_key = e.subsektor_key
                GROUP BY e.tahun, e.kode_wilayah, w.nama_wilayah, w.jenis_wilayah, e.kode_subsektor, s.nama_subsektor""",

            # 6. Capaian indikator kinerja Disbudpar (target vs realisasi).
            #    capaian = realisasi/target x 100 (arah Naik) atau target/realisasi x 100 (arah Turun).
            'v_pariwisata_capaian_kinerja': f"""
                SELECT f.tahun, f.kode_indikator, i.nama_indikator, i.satuan, i.bidang, i.arah, f.target, f.realisasi,
                       CASE WHEN f.target IS NULL OR f.target = 0 OR f.realisasi IS NULL THEN NULL
                            WHEN i.arah = 'Turun' THEN CASE WHEN f.realisasi <> 0 THEN ROUND(f.target / f.realisasi * 100, 2) END
                            ELSE ROUND(f.realisasi / f.target * 100, 2) END AS capaian_persen
                FROM {dw('fact_pariwisata_indikator')} f
                JOIN {dw('dim_pariwisata_indikator')} i ON i.indikator_key = f.indikator_key""",

            # 7. Hotel: bulan 1-12 = TPK & lama menginap se-Aceh; bulan 0 = jumlah hotel/kamar per kab/kota
            'v_pariwisata_akomodasi': f"""
                SELECT a.tahun, a.bulan, t.nama_bulan, a.kode_wilayah, w.nama_wilayah, w.jenis_wilayah, a.kelas_hotel,
                       a.jumlah_usaha, a.jumlah_kamar, a.jumlah_tempat_tidur, a.tpk_persen,
                       a.lama_menginap_asing, a.lama_menginap_domestik
                FROM {dw('fact_pariwisata_akomodasi')} a
                LEFT JOIN {dw('dim_pariwisata_waktu')} t ON t.waktu_key = a.waktu_key
                LEFT JOIN {dw('dim_pariwisata_wilayah')} w ON w.wilayah_key = a.wilayah_key""",

            # 8. Wisman menurut negara asal, dengan porsi terhadap total periode yang sama
            'v_pariwisata_wisman_negara': f"""
                SELECT f.tahun, f.bulan, t.nama_bulan, n.nama_negara AS negara, SUM(f.jumlah) AS jumlah,
                       ROUND(SUM(f.jumlah) / NULLIF(p.total, 0) * 100, 2) AS porsi_persen
                FROM {dw('fact_pariwisata_wisman_negara')} f
                JOIN {dw('dim_pariwisata_negara')} n ON n.negara_key = f.negara_key
                LEFT JOIN {dw('dim_pariwisata_waktu')} t ON t.waktu_key = f.waktu_key
                JOIN (SELECT tahun, bulan, SUM(jumlah) AS total FROM {dw('fact_pariwisata_wisman_negara')} GROUP BY tahun, bulan) p
                  ON p.tahun = f.tahun AND p.bulan = f.bulan
                GROUP BY f.tahun, f.bulan, t.nama_bulan, n.nama_negara, p.total""",

            # 9. Event budaya dan wisata
            'v_pariwisata_event': f"""
                SELECT e.tahun, e.nama_event, e.jenis_event, e.kode_wilayah, w.nama_wilayah, e.tanggal_mulai, e.lama_hari,
                       e.jumlah_pengunjung, ROUND(e.jumlah_pengunjung / NULLIF(e.lama_hari, 0)) AS rata_pengunjung_per_hari
                FROM {dw('fact_pariwisata_event')} e
                LEFT JOIN {dw('dim_pariwisata_wilayah')} w ON w.wilayah_key = e.wilayah_key""",

            # 10. Pengunjung museum UPTD per bulan
            'v_pariwisata_museum': f"""
                SELECT m.tahun, m.bulan, t.nama_bulan, m.nama_museum, SUM(m.jumlah_pengunjung) AS jumlah_pengunjung
                FROM {dw('fact_pariwisata_museum')} m
                LEFT JOIN {dw('dim_pariwisata_waktu')} t ON t.waktu_key = m.waktu_key
                GROUP BY m.tahun, m.bulan, t.nama_bulan, m.nama_museum""",

            # 11. Warisan budaya takbenda per tahun penetapan dan domain
            'v_pariwisata_wbtb': f"""
                SELECT b.tahun_penetapan, b.domain, COUNT(*) AS jumlah
                FROM {dw('fact_pariwisata_wbtb')} b
                GROUP BY b.tahun_penetapan, b.domain""",

            # 12. Destinasi (per jenis) dan desa wisata (per klasifikasi) per kab/kota
            'v_pariwisata_destinasi': f"""
                SELECT 'Destinasi' AS kelompok, d.jenis AS rincian, d.kode_wilayah, w.nama_wilayah, w.jenis_wilayah, NULL AS tahun, COUNT(*) AS jumlah
                FROM {dw('fact_pariwisata_destinasi')} d
                LEFT JOIN {dw('dim_pariwisata_wilayah')} w ON w.wilayah_key = d.wilayah_key
                GROUP BY d.jenis, d.kode_wilayah, w.nama_wilayah, w.jenis_wilayah
                UNION ALL
                SELECT 'Desa Wisata', d.klasifikasi, d.kode_wilayah, w.nama_wilayah, w.jenis_wilayah, d.tahun, COUNT(*)
                FROM {dw('fact_pariwisata_desa_wisata')} d
                LEFT JOIN {dw('dim_pariwisata_wilayah')} w ON w.wilayah_key = d.wilayah_key
                GROUP BY d.klasifikasi, d.kode_wilayah, w.nama_wilayah, w.jenis_wilayah, d.tahun""",

            # 13. Sanggar seni per kab/kota dan bidang seni
            'v_pariwisata_sanggar': f"""
                SELECT s.kode_wilayah, w.nama_wilayah, w.jenis_wilayah, s.bidang_seni, COUNT(*) AS jumlah
                FROM {dw('fact_pariwisata_sanggar')} s
                LEFT JOIN {dw('dim_pariwisata_wilayah')} w ON w.wilayah_key = s.wilayah_key
                GROUP BY s.kode_wilayah, w.nama_wilayah, w.jenis_wilayah, s.bidang_seni""",
        }
        bentrok = [row[0] for row in fetch_all(
            "SELECT TABLE_NAME FROM information_schema.TABLES WHERE TABLE_SCHEMA=%s AND TABLE_TYPE='BASE TABLE'", (dwh_db,))]
        bentrok = [n for n in bentrok if n in views]
        if bentrok:
            raise RuntimeError(f"Sudah ada TABEL (bukan view) bernama {bentrok} di {dwh_db}. Ganti nama tabel itu dulu agar view dashboard bisa dibuat.")
        execute_sql([f"CREATE OR REPLACE VIEW {dw(name)} AS {sql}" for name, sql in views.items()])

        logging.info("Load Pariwisata ke Data Warehouse selesai.")

    # ========================================================
    # WIRING
    # ========================================================

    t1 = extract_to_raw()
    t2 = transform_staging()
    t3 = load_to_dwh()

    t1 >> t2 >> t3

    return t3
