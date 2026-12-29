from __future__ import annotations

import logging
import json
import re
import requests
import pendulum

from airflow.sdk import task


# ============================================================
# KONFIGURASI DOMAIN FISKAL (APBA ACEH)
# Pola sama dengan dinsos.py:
#   db_fiskal --(REST API)--> raw_data.raw_fiskal_*
#             --> staging_area.stg_fiskal_*
#             --> dwh.dim_fiskal_* / fact_fiskal_* + view dwh.v_fiskal_*
# ============================================================

SOURCE_DATABASE = "db_fiskal"

# Urutan kolom = urutan di db_fiskal setelah 01_revisi_db_fiskal.sql.
# Kolom pertama tiap tabel adalah primary key.
SOURCE_SCHEMA = {
    'ref_akun': {'kode_akun': 'varchar(20)', 'nama_akun': 'varchar(200)', 'level_akun': 'tinyint(4)', 'kode_induk': 'varchar(20)',
                 'kelompok_apba': "enum('Pendapatan','Belanja','Pembiayaan')"},
    'instansi': {'id_instansi': 'int(11)', 'kode_instansi': 'varchar(20)', 'nama_instansi': 'varchar(150)', 'jenis_instansi': 'varchar(50)',
                 'kabupaten_kota': 'varchar(100)', 'kode_wilayah': 'varchar(13)'},
    'program': {'id_program': 'int(11)', 'kode_program': 'varchar(30)', 'nama_program': 'varchar(200)', 'bidang': 'varchar(100)', 'deskripsi': 'text'},
    'sumber_pendapatan': {'id_sumber': 'int(11)', 'nama_sumber': 'varchar(150)', 'kategori': 'varchar(100)', 'kode_akun': 'varchar(20)', 'deskripsi': 'text'},
    'jenis_pajak': {'id_jenis_pajak': 'int(11)', 'kode_pajak': 'varchar(30)', 'nama_pajak': 'varchar(150)', 'kategori': 'varchar(100)', 'deskripsi': 'text'},
    'jenis_aset': {'id_jenis_aset': 'int(11)', 'nama_jenis': 'varchar(100)', 'kategori': 'varchar(100)', 'deskripsi': 'text'},
    'apba_struktur': {'id_struktur': 'int(11)', 'tahun_anggaran': 'year(4)', 'tahap': "enum('Murni','Perubahan')", 'kode_akun': 'varchar(20)',
                      'uraian': 'varchar(200)', 'nilai': 'decimal(20,2)', 'jenis_data': "enum('Resmi','Simulasi')"},
    'dana_transfer': {'id_transfer': 'int(11)', 'tahun_anggaran': 'year(4)', 'jenis_transfer': 'varchar(100)', 'kode_akun': 'varchar(20)',
                      'alokasi': 'decimal(20,2)', 'realisasi': 'decimal(20,2)', 'keterangan': 'varchar(255)', 'jenis_data': "enum('Resmi','Simulasi')"},
    'apba': {'id_apba': 'bigint(20)', 'id_instansi': 'int(11)', 'tahun_anggaran': 'year(4)', 'nama_anggaran': 'varchar(200)',
             'pagu_anggaran': 'decimal(20,2)', 'tanggal_penetapan': 'date', 'status': "enum('Rancangan','Disahkan','Perubahan')",
             'jenis_data': "enum('Resmi','Simulasi')"},
    'pendapatan': {'id_pendapatan': 'bigint(20)', 'id_instansi': 'int(11)', 'id_sumber': 'int(11)', 'kode_akun': 'varchar(20)', 'tanggal': 'date',
                   'tahun_anggaran': 'year(4)', 'target': 'decimal(20,2)', 'realisasi': 'decimal(20,2)', 'jenis_data': "enum('Resmi','Simulasi')"},
    'belanja': {'id_belanja': 'bigint(20)', 'id_instansi': 'int(11)', 'id_program': 'int(11)', 'tahun_anggaran': 'year(4)', 'tanggal': 'date',
                'jenis_belanja': 'varchar(100)', 'kode_akun': 'varchar(20)', 'anggaran': 'decimal(20,2)', 'realisasi': 'decimal(20,2)',
                'jenis_data': "enum('Resmi','Simulasi')"},
    'pajak': {'id_pajak': 'bigint(20)', 'id_instansi': 'int(11)', 'id_jenis_pajak': 'int(11)', 'tanggal': 'date', 'tahun_anggaran': 'year(4)',
              'jumlah_wajib_pajak': 'int(11)', 'target': 'decimal(20,2)', 'realisasi': 'decimal(20,2)', 'jenis_data': "enum('Resmi','Simulasi')"},
    'paket_pengadaan': {'id_paket': 'bigint(20)', 'kode_paket': 'varchar(50)', 'id_instansi': 'int(11)', 'nama_paket': 'varchar(250)',
                        'tahun_anggaran': 'year(4)', 'metode_pengadaan': 'varchar(100)', 'nilai_pagu': 'decimal(20,2)', 'sumber_dana': 'varchar(100)',
                        'jenis_data': "enum('Resmi','Simulasi')"},
    'pengadaan': {'id_pengadaan': 'bigint(20)', 'id_paket': 'bigint(20)', 'nama_penyedia': 'varchar(200)', 'tanggal_kontrak': 'date',
                  'nilai_kontrak': 'decimal(20,2)', 'tanggal_selesai': 'date',
                  'status': "enum('Persiapan','Proses Pemilihan','Kontrak','Berjalan','Selesai','Dibatalkan')", 'jenis_data': "enum('Resmi','Simulasi')"},
    'aset': {'id_aset': 'bigint(20)', 'kode_aset': 'varchar(50)', 'id_instansi': 'int(11)', 'id_jenis_aset': 'int(11)', 'nama_aset': 'varchar(200)',
             'tanggal_perolehan': 'date', 'tahun_perolehan': 'year(4)', 'nilai_perolehan': 'decimal(20,2)',
             'kondisi': "enum('Baik','Rusak Ringan','Rusak Berat')", 'lokasi': 'varchar(200)', 'kode_wilayah': 'varchar(13)',
             'status_aset': "enum('Aktif','Tidak Aktif','Dihapus')", 'jenis_data': "enum('Resmi','Simulasi')"},
}
SOURCE_ENDPOINTS = {
    table: f"/api/v1/extract/{SOURCE_DATABASE}/{table}"
    for table in SOURCE_SCHEMA
}

COLLATE = "utf8mb4_0900_ai_ci"


# ============================================================
# PIPELINE FISKAL
# ============================================================

def create_fiskal_tasks(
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

    @task(task_id="extract_to_raw_fiskal")
    def extract_to_raw():

        hook = get_mysql_hook()
        conn = hook.get_conn()
        cursor = conn.cursor()

        try:
            for table_name, endpoint in SOURCE_ENDPOINTS.items():

                raw_table = f"raw_fiskal_{table_name}"
                base = api_base_url.rstrip("/")
                if base.endswith("/api/v1"):
                    base = base[:-7]
                url = f"{base}{endpoint}"

                logging.info("Extract API %s -> %s.%s", url, raw_db, raw_table)

                response = requests.get(url, timeout=120)
                if response.status_code == 404:
                    raise RuntimeError(f"Endpoint tidak ditemukan: {url}. Pastikan db_fiskal sudah terdaftar di REST API dan 01_revisi_db_fiskal.sql sudah dijalankan.")
                if response.status_code >= 400:
                    # Tampilkan pesan dari API supaya penyebabnya terlihat di log Airflow
                    raise RuntimeError(f"API menolak {url} (HTTP {response.status_code}). Pesan API: {response.text[:800]}")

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
                        raise ValueError(f"Kolom API tidak lengkap: {table_name}; kolom hilang: {hilang}. Jalankan 01_revisi_db_fiskal.sql di db_fiskal.")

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

    @task(task_id="transform_staging_fiskal")
    def transform_staging():

        logging.info("Memulai transformasi data Fiskal...")

        for table, fields in SOURCE_SCHEMA.items():
            dest = f"`{staging_db}`.`stg_fiskal_{table}`"
            raw = f"`{raw_db}`.`raw_fiskal_{table}`"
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
                elif typ.startswith(("int", "tinyint")):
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

        logging.info("Transform staging Fiskal selesai.")

    # ========================================================
    # TASK: LOAD -> DATA WAREHOUSE
    # ========================================================

    @task(task_id="load_to_dwh_fiskal")
    def load_to_dwh():

        logging.info("Membuat dimension dan fact Fiskal...")

        def dw(name):
            return f"`{dwh_db}`.`{name}`"

        def st(name):
            return f"`{staging_db}`.`stg_fiskal_{name}`"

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
        akun = link('dim_fiskal_akun', 'kode_akun', 'kode_akun', 'akun_key')
        instansi = link('dim_fiskal_instansi', 'id_instansi', 'id_instansi', 'instansi_key')
        upsert_source('dim_fiskal_akun', 'ref_akun', 'akun_key', {})
        upsert_source('dim_fiskal_instansi', 'instansi', 'instansi_key', {})
        upsert_source('dim_fiskal_program', 'program', 'program_key', {})
        upsert_source('dim_fiskal_sumber_pendapatan', 'sumber_pendapatan', 'sumber_key', {'akun_key': akun})
        upsert_source('dim_fiskal_jenis_pajak', 'jenis_pajak', 'jenis_pajak_key', {})
        upsert_source('dim_fiskal_jenis_aset', 'jenis_aset', 'jenis_aset_key', {})

        execute_sql([f"""
            CREATE TABLE IF NOT EXISTS {dw('dim_fiskal_waktu')} (
                waktu_key INT PRIMARY KEY, tanggal DATE NOT NULL, hari INT, bulan INT, nama_bulan VARCHAR(20),
                kuartal INT, tahun INT, waktu_load DATETIME NOT NULL
            ) DEFAULT CHARACTER SET utf8mb4 COLLATE {COLLATE}"""])
        for source, col in [('pendapatan', 'tanggal'), ('belanja', 'tanggal'), ('pajak', 'tanggal'),
                            ('pengadaan', 'tanggal_kontrak'), ('aset', 'tanggal_perolehan'), ('apba', 'tanggal_penetapan')]:
            execute_sql([f"""INSERT INTO {dw('dim_fiskal_waktu')} (waktu_key,tanggal,hari,bulan,nama_bulan,kuartal,tahun,waktu_load)
                SELECT DISTINCT CAST(DATE_FORMAT(`{col}`,'%Y%m%d') AS UNSIGNED), `{col}`, DAY(`{col}`), MONTH(`{col}`),
                    ELT(MONTH(`{col}`),'Januari','Februari','Maret','April','Mei','Juni','Juli','Agustus','September','Oktober','November','Desember'),
                    QUARTER(`{col}`), YEAR(`{col}`), NOW()
                FROM {st(source)} WHERE `{col}` IS NOT NULL ON DUPLICATE KEY UPDATE tanggal=VALUES(tanggal)"""])

        # ---------------- FAKTA ----------------
        upsert_source('fact_fiskal_apba_struktur', 'apba_struktur', 'fact_struktur_key', {'akun_key': akun})
        upsert_source('fact_fiskal_dana_transfer', 'dana_transfer', 'fact_transfer_key', {'akun_key': akun})
        upsert_source('fact_fiskal_apba', 'apba', 'fact_pagu_key', {'instansi_key': instansi})
        upsert_source('fact_fiskal_pendapatan', 'pendapatan', 'fact_pendapatan_key', {
            'instansi_key': instansi, 'akun_key': akun,
            'sumber_key': link('dim_fiskal_sumber_pendapatan', 'id_sumber', 'id_sumber', 'sumber_key')})
        upsert_source('fact_fiskal_belanja', 'belanja', 'fact_belanja_key', {
            'instansi_key': instansi, 'akun_key': akun,
            'program_key': link('dim_fiskal_program', 'id_program', 'id_program', 'program_key')})
        upsert_source('fact_fiskal_pajak', 'pajak', 'fact_pajak_key', {
            'instansi_key': instansi,
            'jenis_pajak_key': link('dim_fiskal_jenis_pajak', 'id_jenis_pajak', 'id_jenis_pajak', 'jenis_pajak_key')})
        upsert_source('fact_fiskal_paket_pengadaan', 'paket_pengadaan', 'fact_paket_key', {'instansi_key': instansi})
        upsert_source('fact_fiskal_pengadaan', 'pengadaan', 'fact_pengadaan_key', {
            'paket_key': link('fact_fiskal_paket_pengadaan', 'id_paket', 'id_paket', 'fact_paket_key')})
        upsert_source('fact_fiskal_aset', 'aset', 'fact_aset_key', {
            'instansi_key': instansi,
            'jenis_aset_key': link('dim_fiskal_jenis_aset', 'id_jenis_aset', 'id_jenis_aset', 'jenis_aset_key')})

        # ====================================================
        # VIEW DASHBOARD (dibaca langsung oleh Laravel)
        # Semua view hanya berisi agregat, tanpa data perorangan.
        # ====================================================
        views = {
            # 1. Struktur APBA per kode akun. Bila ada APBA-Perubahan, yang dipakai
            #    angka Perubahan; bila belum, angka Murni.
            'v_fiskal_apba_struktur': f"""
                SELECT s.tahun_anggaran AS tahun, s.tahap, s.kode_akun, COALESCE(s.uraian, a.nama_akun) AS uraian,
                       a.nama_akun, a.kelompok_apba, LEFT(s.kode_akun, 3) AS kode_kelompok, k.nama_akun AS nama_kelompok,
                       s.nilai, s.jenis_data
                FROM {dw('fact_fiskal_apba_struktur')} s
                JOIN {dw('dim_fiskal_akun')} a ON a.akun_key = s.akun_key
                LEFT JOIN {dw('dim_fiskal_akun')} k ON k.kode_akun = LEFT(s.kode_akun, 3)
                WHERE s.tahap = (SELECT CASE WHEN SUM(x.tahap = 'Perubahan') > 0 THEN 'Perubahan' ELSE 'Murni' END
                                 FROM {dw('fact_fiskal_apba_struktur')} x WHERE x.tahun_anggaran = s.tahun_anggaran)""",

            # 2. Ringkasan APBA per tahun + rasio-rasio utama
            'v_fiskal_ringkasan_apba': f"""
                SELECT r.*,
                       r.pendapatan - r.belanja AS surplus_defisit,
                       r.penerimaan_pembiayaan - r.pengeluaran_pembiayaan AS pembiayaan_netto,
                       ROUND(100 * r.pad / NULLIF(r.pendapatan, 0), 2) AS rasio_kemandirian,
                       ROUND(100 * r.transfer / NULLIF(r.pendapatan, 0), 2) AS rasio_ketergantungan,
                       ROUND(100 * r.otsus / NULLIF(r.pendapatan, 0), 2) AS porsi_otsus_pendapatan,
                       ROUND(100 * r.belanja_modal / NULLIF(r.belanja, 0), 2) AS porsi_belanja_modal,
                       ROUND(100 * r.belanja_operasi / NULLIF(r.belanja, 0), 2) AS porsi_belanja_operasi
                FROM (
                    SELECT v.tahun, MAX(v.tahap) AS tahap,
                        SUM(CASE WHEN v.kode_akun LIKE '4%' THEN v.nilai ELSE 0 END) AS pendapatan,
                        SUM(CASE WHEN v.kode_akun LIKE '4.1%' THEN v.nilai ELSE 0 END) AS pad,
                        SUM(CASE WHEN v.kode_akun = '4.1.01' THEN v.nilai ELSE 0 END) AS pajak_daerah,
                        SUM(CASE WHEN v.kode_akun = '4.1.02' THEN v.nilai ELSE 0 END) AS retribusi,
                        SUM(CASE WHEN v.kode_akun = '4.1.03' THEN v.nilai ELSE 0 END) AS kekayaan_dipisahkan,
                        SUM(CASE WHEN v.kode_akun = '4.1.04' THEN v.nilai ELSE 0 END) AS lain_pad,
                        SUM(CASE WHEN v.kode_akun LIKE '4.2%' THEN v.nilai ELSE 0 END) AS transfer,
                        SUM(CASE WHEN v.kode_akun LIKE '4.3%' THEN v.nilai ELSE 0 END) AS lain_pendapatan,
                        SUM(CASE WHEN v.kode_akun LIKE '5%' THEN v.nilai ELSE 0 END) AS belanja,
                        SUM(CASE WHEN v.kode_akun LIKE '5.1%' THEN v.nilai ELSE 0 END) AS belanja_operasi,
                        SUM(CASE WHEN v.kode_akun = '5.1.01' THEN v.nilai END) AS belanja_pegawai,
                        SUM(CASE WHEN v.kode_akun LIKE '5.2%' THEN v.nilai ELSE 0 END) AS belanja_modal,
                        SUM(CASE WHEN v.kode_akun LIKE '5.3%' THEN v.nilai ELSE 0 END) AS belanja_tidak_terduga,
                        SUM(CASE WHEN v.kode_akun LIKE '5.4%' THEN v.nilai ELSE 0 END) AS belanja_transfer,
                        SUM(CASE WHEN v.kode_akun LIKE '6.1%' THEN v.nilai ELSE 0 END) AS penerimaan_pembiayaan,
                        SUM(CASE WHEN v.kode_akun = '6.1.01' THEN v.nilai ELSE 0 END) AS silpa,
                        SUM(CASE WHEN v.kode_akun LIKE '6.2%' THEN v.nilai ELSE 0 END) AS pengeluaran_pembiayaan,
                        COALESCE((SELECT SUM(t.alokasi) FROM {dw('fact_fiskal_dana_transfer')} t
                                  WHERE t.tahun_anggaran = v.tahun AND t.jenis_transfer = 'Dana Otonomi Khusus'), 0) AS otsus
                    FROM {dw('v_fiskal_apba_struktur')} v
                    GROUP BY v.tahun
                ) r""",

            # 3. Rincian dana transfer (DAU/DBH/DAK/Otsus) per tahun
            'v_fiskal_dana_transfer': f"""
                SELECT t.tahun_anggaran AS tahun, t.jenis_transfer, t.alokasi, t.realisasi,
                       ROUND(100 * t.realisasi / NULLIF(t.alokasi, 0), 2) AS persen_realisasi, t.jenis_data
                FROM {dw('fact_fiskal_dana_transfer')} t""",

            # 4. Target & realisasi pendapatan per bulan dan jenis akun
            'v_fiskal_pendapatan': f"""
                SELECT p.tahun_anggaran AS tahun, MONTH(p.tanggal) AS bulan, a.kode_akun, a.nama_akun,
                       k.nama_akun AS nama_kelompok, s.nama_sumber,
                       COUNT(*) AS jumlah_catatan, SUM(p.target) AS target, SUM(p.realisasi) AS realisasi
                FROM {dw('fact_fiskal_pendapatan')} p
                LEFT JOIN {dw('dim_fiskal_akun')} a ON a.akun_key = p.akun_key
                LEFT JOIN {dw('dim_fiskal_akun')} k ON k.kode_akun = LEFT(a.kode_akun, 3)
                LEFT JOIN {dw('dim_fiskal_sumber_pendapatan')} s ON s.sumber_key = p.sumber_key
                GROUP BY p.tahun_anggaran, MONTH(p.tanggal), a.kode_akun, a.nama_akun, k.nama_akun, s.nama_sumber""",

            # 5. Pajak daerah per jenis pajak per bulan
            'v_fiskal_pajak': f"""
                SELECT p.tahun_anggaran AS tahun, MONTH(p.tanggal) AS bulan, j.kode_pajak, j.nama_pajak,
                       SUM(p.jumlah_wajib_pajak) AS jumlah_wajib_pajak, SUM(p.target) AS target, SUM(p.realisasi) AS realisasi
                FROM {dw('fact_fiskal_pajak')} p
                JOIN {dw('dim_fiskal_jenis_pajak')} j ON j.jenis_pajak_key = p.jenis_pajak_key
                GROUP BY p.tahun_anggaran, MONTH(p.tanggal), j.kode_pajak, j.nama_pajak""",

            # 6. Anggaran & realisasi belanja per bulan, SKPA, program, jenis belanja
            'v_fiskal_belanja': f"""
                SELECT b.tahun_anggaran AS tahun, MONTH(b.tanggal) AS bulan, i.nama_instansi, pr.nama_program, pr.bidang,
                       a.kode_akun, COALESCE(a.nama_akun, b.jenis_belanja) AS jenis_belanja,
                       k.nama_akun AS kelompok_belanja,
                       COUNT(*) AS jumlah_catatan, SUM(b.anggaran) AS anggaran, SUM(b.realisasi) AS realisasi
                FROM {dw('fact_fiskal_belanja')} b
                LEFT JOIN {dw('dim_fiskal_instansi')} i ON i.instansi_key = b.instansi_key
                LEFT JOIN {dw('dim_fiskal_program')} pr ON pr.program_key = b.program_key
                LEFT JOIN {dw('dim_fiskal_akun')} a ON a.akun_key = b.akun_key
                LEFT JOIN {dw('dim_fiskal_akun')} k ON k.kode_akun = LEFT(a.kode_akun, 3)
                GROUP BY b.tahun_anggaran, MONTH(b.tanggal), i.nama_instansi, pr.nama_program, pr.bidang,
                         a.kode_akun, COALESCE(a.nama_akun, b.jenis_belanja), k.nama_akun""",

            # 7. Pagu per SKPA: dokumen Perubahan bila ada, selain itu Disahkan. Rancangan tidak dihitung.
            'v_fiskal_pagu_skpa': f"""
                SELECT i.nama_instansi, a.tahun_anggaran AS tahun,
                       CASE WHEN SUM(a.status = 'Perubahan') > 0 THEN 'Perubahan' ELSE 'Disahkan' END AS status_pagu,
                       CASE WHEN SUM(a.status = 'Perubahan') > 0
                            THEN SUM(CASE WHEN a.status = 'Perubahan' THEN a.pagu_anggaran ELSE 0 END)
                            ELSE SUM(CASE WHEN a.status = 'Disahkan' THEN a.pagu_anggaran ELSE 0 END) END AS pagu
                FROM {dw('fact_fiskal_apba')} a
                JOIN {dw('dim_fiskal_instansi')} i ON i.instansi_key = a.instansi_key
                WHERE a.status IN ('Disahkan', 'Perubahan')
                GROUP BY i.nama_instansi, a.tahun_anggaran""",

            # 8. Pengadaan per tahun, metode, status, SKPA (tanpa nama penyedia).
            #    Nilai kontrak hanya dihitung untuk status Kontrak/Berjalan/Selesai.
            'v_fiskal_pengadaan': f"""
                SELECT k.tahun_anggaran AS tahun, k.metode_pengadaan, COALESCE(g.status, 'Belum Ada Kontrak') AS status,
                       i.nama_instansi, k.sumber_dana,
                       COUNT(DISTINCT k.id_paket) AS jumlah_paket, SUM(k.nilai_pagu) AS nilai_pagu,
                       SUM(CASE WHEN g.status IN ('Kontrak', 'Berjalan', 'Selesai') THEN g.nilai_kontrak ELSE 0 END) AS nilai_kontrak,
                       SUM(CASE WHEN g.status IN ('Kontrak', 'Berjalan', 'Selesai') THEN k.nilai_pagu ELSE 0 END) AS pagu_terkontrak
                FROM {dw('fact_fiskal_paket_pengadaan')} k
                LEFT JOIN {dw('fact_fiskal_pengadaan')} g ON g.paket_key = k.fact_paket_key
                LEFT JOIN {dw('dim_fiskal_instansi')} i ON i.instansi_key = k.instansi_key
                GROUP BY k.tahun_anggaran, k.metode_pengadaan, COALESCE(g.status, 'Belum Ada Kontrak'), i.nama_instansi, k.sumber_dana""",

            # 9. Aset per jenis, kondisi, status, wilayah (kode Kemendagri)
            'v_fiskal_aset': f"""
                SELECT j.nama_jenis AS jenis_aset, j.kategori AS kategori_aset, s.kondisi, s.status_aset, s.kode_wilayah,
                       i.nama_instansi, COUNT(*) AS jumlah_aset, SUM(s.nilai_perolehan) AS nilai_perolehan,
                       MIN(s.tahun_perolehan) AS tahun_perolehan_awal, MAX(s.tahun_perolehan) AS tahun_perolehan_akhir
                FROM {dw('fact_fiskal_aset')} s
                LEFT JOIN {dw('dim_fiskal_jenis_aset')} j ON j.jenis_aset_key = s.jenis_aset_key
                LEFT JOIN {dw('dim_fiskal_instansi')} i ON i.instansi_key = s.instansi_key
                GROUP BY j.nama_jenis, j.kategori, s.kondisi, s.status_aset, s.kode_wilayah, i.nama_instansi""",
        }
        bentrok = [row[0] for row in fetch_all(
            "SELECT TABLE_NAME FROM information_schema.TABLES WHERE TABLE_SCHEMA=%s AND TABLE_TYPE='BASE TABLE'", (dwh_db,))]
        bentrok = [n for n in bentrok if n in views]
        if bentrok:
            raise RuntimeError(f"Sudah ada TABEL (bukan view) bernama {bentrok} di {dwh_db}. Ganti nama tabel itu dulu agar view dashboard bisa dibuat.")
        execute_sql([f"CREATE OR REPLACE VIEW {dw(name)} AS {sql}" for name, sql in views.items()])

        logging.info("Load Fiskal ke Data Warehouse selesai.")

    # ========================================================
    # WIRING
    # ========================================================

    t1 = extract_to_raw()
    t2 = transform_staging()
    t3 = load_to_dwh()

    t1 >> t2 >> t3

    return t3
