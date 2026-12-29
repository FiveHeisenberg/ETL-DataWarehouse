from __future__ import annotations

import logging
import json
import re
import requests
import pendulum

from airflow.sdk import task


# ============================================================
# KONFIGURASI DOMAIN DINAS SOSIAL
# ============================================================

SOURCE_DATABASE = "db_dinsos_v3"


SOURCE_SCHEMA = {'penduduk': {'nik': 'char(16)', 'no_kk': 'char(16)', 'nama_lengkap': 'varchar(150)', 'tempat_lahir': 'varchar(100)', 'tanggal_lahir': 'date', 'jenis_kelamin': "enum('L','P')", 'alamat_ktp': 'text', 'id_wilayah': 'char(10)', 'status_kesejahteraan_desil': 'tinyint(3)', 'created_at': 'timestamp'}, 'penyaluran_bansos': {'id_penyaluran': 'int(11)', 'id_program': 'int(11)', 'nik': 'char(16)', 'periode_tahun': 'year(4)', 'periode_tahap': 'varchar(50)', 'status_penyaluran': "enum('Pending','Disalurkan','Gagal','Valid')", 'nominal_atau_bentuk': 'varchar(100)', 'id_tahap': 'INT', 'id_rt': 'VARCHAR(30)', 'id_wilayah': 'CHAR(10)', 'id_alasan': 'INT', 'nominal_rencana': 'DECIMAL(18,2)', 'nominal_realisasi': 'DECIMAL(18,2)', 'kuantitas': 'DECIMAL(10,2)', 'satuan': 'VARCHAR(30)', 'tanggal_penyaluran': 'DATE', 'jenis_data': "ENUM('Resmi','Simulasi')"}, 'ppks': {'id_ppks': 'int(11)', 'nik': 'char(16)', 'kategori_ppks': "enum('Fakir Miskin','Penyandang Disabilitas','Lanjut Usia Terlantar','Anak Terlantar','Anak Berhadapan Hukum','Korban Kekerasan','Korban Bencana','Lainnya')", 'derajat_keparahan': 'varchar(50)', 'tanggal_terdata': 'date', 'id_kategori': 'INT'}, 'program_bansos': {'id_program': 'int(11)', 'nama_program': 'varchar(100)', 'kriteria_penerima': 'text', 'anggaran_tahun': 'year(4)', 'penyelenggara': 'VARCHAR(100)', 'sumber_dana': 'VARCHAR(30)', 'status_verifikasi': 'VARCHAR(40)'}, 'psks': {'id_psks': 'int(11)', 'nama_sumber': 'varchar(150)', 'jenis_psks': "enum('TKSK','Tagana','Peksos','Karang Taruna','LKS / Panti Sosial')", 'id_wilayah': 'char(10)'}, 'rumah_tangga': {'id_rt': 'varchar(30)', 'no_kk': 'char(16)', 'kepala_keluarga_nik': 'char(16)', 'kondisi_rumah': 'longtext', 'score_kelayakan': 'decimal(5,2)', 'id_wilayah': 'CHAR(10)', 'tingkat_keparahan': 'VARCHAR(30)', 'tanggal_penilaian': 'DATE', 'metode_penilaian': 'VARCHAR(100)'}, 'wilayah': {'id_wilayah': 'char(10)', 'nama_wilayah': 'varchar(100)', 'level_wilayah': "enum('Provinsi','Kabupaten/Kota','Kecamatan','Kelurahan/Desa')", 'parent_id': 'char(10)', 'kode_wilayah_resmi': 'VARCHAR(20)'}, 'kategori_ppks': {'id_kategori': 'INT', 'nama_kategori': 'VARCHAR(100)', 'dasar_klasifikasi': 'TEXT'}, 'dasar_kebijakan': {'id_kebijakan': 'INT', 'judul_dokumen': 'TEXT', 'instansi': 'VARCHAR(150)', 'tahun': 'YEAR', 'url_dokumen': 'TEXT', 'status_verifikasi': 'VARCHAR(50)', 'catatan': 'TEXT'}, 'ketentuan_bansos': {'id_ketentuan': 'INT', 'id_program': 'INT', 'id_kebijakan': 'INT', 'tahun': 'YEAR', 'komponen': 'VARCHAR(150)', 'nominal': 'DECIMAL(18,2)', 'kuantitas': 'DECIMAL(10,2)', 'satuan': 'VARCHAR(30)', 'satuan_penerima': 'VARCHAR(30)', 'periode_bulan': 'INT', 'catatan': 'TEXT'}, 'anggaran_bansos': {'id_anggaran': 'INT', 'id_program': 'INT', 'tahun': 'YEAR', 'sumber_dana': 'VARCHAR(30)', 'pagu_awal': 'DECIMAL(18,2)', 'pagu_akhir': 'DECIMAL(18,2)', 'target_penerima': 'INT', 'satuan_target': 'VARCHAR(30)', 'jenis_data': "ENUM('Resmi','Simulasi')", 'id_kebijakan': 'INT'}, 'tahap_penyaluran': {'id_tahap': 'INT', 'id_program': 'INT', 'id_anggaran': 'INT', 'id_kebijakan': 'INT', 'tahun': 'YEAR', 'nomor_tahap': 'INT', 'nama_tahap': 'VARCHAR(100)', 'periode_mulai': 'DATE', 'periode_akhir': 'DATE', 'tanggal_rencana': 'DATE', 'target_dana': 'DECIMAL(18,2)', 'target_penerima': 'INT', 'jenis_data': "ENUM('Resmi','Simulasi')"}, 'alasan_penyaluran': {'id_alasan': 'INT', 'jenis_alasan': "ENUM('Gagal','Pending')", 'nama_alasan': 'VARCHAR(150)', 'jenis_data': "ENUM('Resmi','Simulasi')", 'id_kebijakan': 'INT'}, 'detail_penerima_bansos': {'id_detail': 'INT', 'id_penyaluran': 'INT', 'id_ketentuan': 'INT', 'nik_anggota': 'CHAR(16)', 'nominal_hak': 'DECIMAL(18,2)', 'nominal_realisasi': 'DECIMAL(18,2)'}, 'riwayat_status_penyaluran': {'id_riwayat': 'INT', 'id_penyaluran': 'INT', 'status_sebelumnya': 'VARCHAR(30)', 'status_baru': 'VARCHAR(30)', 'id_alasan': 'INT', 'tanggal_perubahan': 'DATETIME', 'keterangan': 'TEXT'}}
SOURCE_ENDPOINTS = {
    table: f"/api/v1/extract/{SOURCE_DATABASE}/{table}"
    for table in SOURCE_SCHEMA
}


# ============================================================
# PIPELINE DINAS SOSIAL
# ============================================================

def create_dinsos_tasks(
    execute_sql,
    get_mysql_hook,
    raw_db,
    staging_db,
    dwh_db,
    api_base_url,
):

    def align_dinsos_tables(schema, prefixes):
        hook = get_mysql_hook()
        conn = hook.get_conn()
        cursor = conn.cursor()
        try:
            cursor.execute("SELECT DISTINCT TABLE_NAME FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=%s AND CHARACTER_SET_NAME IS NOT NULL AND COLLATION_NAME <> 'utf8mb4_0900_ai_ci'", (schema,))
            names = [row[0] for row in cursor.fetchall() if row[0].startswith(prefixes)]
        finally:
            cursor.close()
            conn.close()
        for name in names:
            logging.info("Align collation: %s.%s", schema, name)
            execute_sql([f"ALTER TABLE `{schema}`.`{name}` CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci"])

    # ========================================================
    # TASK: EXTRACT API -> RAW_DATA
    # ========================================================

    @task(task_id="extract_to_raw_dinsos")
    def extract_to_raw():

        hook = get_mysql_hook()
        conn = hook.get_conn()
        cursor = conn.cursor()

        try:
            for table_name, endpoint in SOURCE_ENDPOINTS.items():

                raw_table = f"raw_dinsos_{table_name}"
                base = api_base_url.rstrip("/")
                if base.endswith("/api/v1"):
                    base = base[:-7]
                url = f"{base}{endpoint}"

                logging.info(
                    "Extract API %s -> %s.%s",
                    url,
                    raw_db,
                    raw_table,
                )

                response = requests.get(url, timeout=120)
                if response.status_code == 404:
                    raise RuntimeError(f"Endpoint tidak ditemukan: {url}. Periksa /openapi.json dan nama database yang terdaftar pada REST API.")
                response.raise_for_status()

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
                        raise ValueError(f"Kolom API tidak lengkap: {table_name}; kolom hilang: {sorted(set(columns) - set(rec)) if isinstance(rec, dict) else 'record bukan object'}")

                cursor.execute(
                    f"DROP TABLE IF EXISTS "
                    f"`{raw_db}`.`{raw_table}`"
                )

                # Semua kolom API disimpan sebagai LONGTEXT pada RAW.
                # Tujuannya agar data mentah dari API tidak gagal
                # hanya karena perbedaan tipe data.
                col_defs = ", ".join(
                    f"`{col}` LONGTEXT"
                    for col in columns
                )

                cursor.execute(
                    f"""
                    CREATE TABLE `{raw_db}`.`{raw_table}`
                    (
                        `raw_id` BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
                        {col_defs},
                        `sumber_database` VARCHAR(255),
                        `waktu_ekstraksi` DATETIME
                    )
                    CHARACTER SET utf8mb4
                    COLLATE utf8mb4_0900_ai_ci;
                    """
                )

                col_list = ", ".join(
                    f"`{c}`" for c in columns
                )

                now_str = (
                    pendulum
                    .now("Asia/Jakarta")
                    .to_datetime_string()
                )

                batch_size = 1000
                total = 0

                for i in range(0, len(records), batch_size):

                    batch = records[i:i + batch_size]

                    placeholders = ", ".join(
                        ["%s"] * len(columns)
                    )

                    sql_insert = (
                        f"INSERT INTO "
                        f"`{raw_db}`.`{raw_table}` "
                        f"({col_list}, "
                        f"`sumber_database`, "
                        f"`waktu_ekstraksi`) "
                        f"VALUES "
                        f"({placeholders}, %s, %s)"
                    )

                    rows = []

                    for rec in batch:
                        row = [
                            (
                                (json.dumps(rec[c], ensure_ascii=False) if isinstance(rec[c], (dict, list)) else str(rec[c]))
                                if rec.get(c) is not None
                                else None
                            )
                            for c in columns
                        ]

                        row.append(SOURCE_DATABASE)
                        row.append(now_str)
                        rows.append(row)

                    cursor.executemany(sql_insert, rows)
                    total += len(rows)

                logging.info(
                    "Extract %s selesai. %d records.",
                    table_name,
                    total,
                )

            conn.commit()

        except Exception:
            conn.rollback()
            raise

        finally:
            cursor.close()
            conn.close()

    # ========================================================
    # TASK: TRANSFORM RAW_DATA -> STAGING_AREA
    # ========================================================

    @task(task_id="transform_staging_dinsos")
    def transform_staging():

        logging.info(
            "Memulai transformasi data Dinas Sosial..."
        )


        # Sama seperti Infrastruktur/Ketangguhan Bencana: DROP, CREATE,
        # INSERT SELECT. Semua atribut V3 dimuat sekaligus.
        for table, fields in SOURCE_SCHEMA.items():
            dest = f"`{staging_db}`.`stg_dinsos_{table}`"
            raw = f"`{raw_db}`.`raw_dinsos_{table}`"
            pk = next(iter(fields))
            definitions, expressions = [], []
            for col, source_type in fields.items():
                typ = source_type.lower()
                v = f"NULLIF(TRIM(r.`{col}`), '')"
                if typ.startswith("year"):
                    ddl = "YEAR"
                    expr = f"CASE WHEN {v} REGEXP '^(19[0-9]{{2}}|20[0-9]{{2}}|21[0-5][0-9])$' THEN CAST({v} AS UNSIGNED) END"
                elif typ.startswith(("int", "tinyint")):
                    ddl = "INT"
                    expr = f"CASE WHEN {v} REGEXP '^[0-9]{{1,10}}$' THEN CASE WHEN CAST({v} AS UNSIGNED) <= 2147483647 THEN CAST({v} AS UNSIGNED) END END"
                    if col == "status_kesejahteraan_desil":
                        expr = f"CASE WHEN {v} REGEXP '^([1-9]|10)$' THEN CAST({v} AS UNSIGNED) END"
                elif typ.startswith("decimal"):
                    ddl = typ
                    precision, scale = map(int, re.findall(r"[0-9]+", typ))
                    pattern = f"^[0-9]{{1,{precision-scale}}}([.][0-9]{{1,{scale}}})?$"
                    expr = f"CASE WHEN {v} REGEXP '{pattern}' THEN CAST({v} AS {typ}) END"
                elif typ in ("date", "datetime", "timestamp"):
                    ddl = "DATE" if typ == "date" else "DATETIME"
                    # Validasi kalender sebelum CAST, termasuk akhir bulan.
                    d = f"LEFT({v},10)"
                    pattern = "^[1-9][0-9]{3}-(0[1-9]|1[0-2])-(0[1-9]|[12][0-9]|3[01])$"
                    if ddl == "DATETIME":
                        pattern = pattern[:-1] + "[ T]([01][0-9]|2[0-3]):[0-5][0-9]:[0-5][0-9]$"
                    expr = (f"CASE WHEN {v} REGEXP '{pattern}' THEN CASE WHEN "
                            f"CAST(RIGHT({d},2) AS UNSIGNED) <= DAY(LAST_DAY(CONCAT(LEFT({d},7),'-01'))) "
                            f"THEN CAST(REPLACE({v},'T',' ') AS {ddl}) END END")
                    if col in ("tanggal_lahir", "tanggal_terdata"):
                        expr = f"CASE WHEN ({expr}) BETWEEN '1900-01-01' AND CURDATE() THEN ({expr}) END"
                elif typ.startswith("enum"):
                    ddl = "VARCHAR(100)"
                    expr = f"CASE WHEN {v} IN {source_type[4:]} THEN {v} END"
                elif col == "kondisi_rumah":
                    ddl = "JSON"
                    expr = f"CASE WHEN JSON_VALID({v}) THEN {v} END"
                elif col in ("nik", "no_kk", "kepala_keluarga_nik", "nik_anggota"):
                    ddl = "CHAR(16)"
                    expr = f"CASE WHEN {v} REGEXP '^[0-9]{{16}}$' THEN {v} END"
                else:
                    ddl = source_type
                    expr = v
                    if typ.startswith(("char(", "varchar(")):
                        length = int(re.search(r"[0-9]+", typ).group())
                        expr = f"CASE WHEN CHAR_LENGTH({v}) <= {length} THEN {v} END"
                definitions.append(f"`{col}` {ddl} {'NOT NULL' if col == pk else 'NULL'}")
                expressions.append(f"{expr} AS `{col}`")
            cols = ", ".join(f"`{c}`" for c in fields)
            # PK sumber mencegah duplikasi; data tanpa PK valid tidak dimuat.
            conditions = [f"q.`{pk}` IS NOT NULL"]
            if fields[pk].lower().startswith("int"):
                conditions.append(f"q.`{pk}` > 0")
            if table == "ppks":
                conditions.append("q.nik IS NOT NULL")
            statements = [
                f"DROP TABLE IF EXISTS {dest}",
                f"CREATE TABLE {dest} ({', '.join(definitions)}, sumber_database VARCHAR(255), waktu_ekstraksi DATETIME, PRIMARY KEY (`{pk}`)) ENGINE=InnoDB DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci",
                f"INSERT INTO {dest} ({cols}, sumber_database, waktu_ekstraksi) SELECT {cols}, sumber_database, waktu_ekstraksi FROM (SELECT {', '.join(expressions)}, r.sumber_database, r.waktu_ekstraksi FROM {raw} r) q WHERE {' AND '.join(conditions)}",
            ]
            for index, statement in enumerate(statements, 1):
                logging.info("Transform %s [%s]", table, index)
                try:
                    execute_sql([statement])
                except Exception:
                    logging.exception("Transform gagal: %s [%s]", table, index)
                    raise

        logging.info(
            "Transform staging Dinas Sosial selesai."
        )

    # ========================================================
    # TASK: LOAD -> DATA WAREHOUSE
    # ========================================================

    @task(task_id="load_to_dwh_dinsos")
    def load_to_dwh():

        logging.info(
            "Membuat dimension dan fact Dinas Sosial..."
        )


        create_tables = [

            # =================================================
            # DIM WAKTU
            # =================================================

            f"""
            CREATE TABLE IF NOT EXISTS
            `{dwh_db}`.`dim_dinsos_waktu`
            (
                waktu_key INT PRIMARY KEY,
                tanggal DATE NOT NULL,
                hari INT,
                bulan INT,
                nama_bulan VARCHAR(20),
                kuartal INT,
                tahun INT,
                waktu_load DATETIME NOT NULL
            ) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
            """,

            # =================================================
            # DIM WILAYAH
            # =================================================

            f"""
            CREATE TABLE IF NOT EXISTS
            `{dwh_db}`.`dim_dinsos_wilayah`
            (
                wilayah_key INT AUTO_INCREMENT PRIMARY KEY,
                id_wilayah VARCHAR(10) NOT NULL,
                nama_wilayah VARCHAR(100),
                level_wilayah VARCHAR(30),
                parent_id VARCHAR(10),
                sumber_database VARCHAR(255),
                waktu_load DATETIME NOT NULL,
                UNIQUE KEY uk_dinsos_wilayah (id_wilayah)
            ) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
            """,

            # =================================================
            # DIM PENDUDUK
            # =================================================

            f"""
            CREATE TABLE IF NOT EXISTS
            `{dwh_db}`.`dim_dinsos_penduduk`
            (
                penduduk_key BIGINT AUTO_INCREMENT PRIMARY KEY,
                nik VARCHAR(16) NOT NULL,
                no_kk VARCHAR(16),
                nama_lengkap VARCHAR(150),
                tempat_lahir VARCHAR(100),
                tanggal_lahir DATE,
                jenis_kelamin CHAR(1),
                alamat_ktp TEXT,
                id_wilayah VARCHAR(10),
                status_kesejahteraan_desil TINYINT,
                sumber_database VARCHAR(255),
                waktu_load DATETIME NOT NULL,
                UNIQUE KEY uk_dinsos_penduduk (nik)
            ) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
            """,

            # =================================================
            # DIM PROGRAM BANSOS
            # =================================================

            f"""
            CREATE TABLE IF NOT EXISTS
            `{dwh_db}`.`dim_dinsos_program_bansos`
            (
                program_key INT AUTO_INCREMENT PRIMARY KEY,
                id_program INT NOT NULL,
                nama_program VARCHAR(100),
                kriteria_penerima TEXT,
                anggaran_tahun YEAR,
                sumber_database VARCHAR(255),
                waktu_load DATETIME NOT NULL,
                UNIQUE KEY uk_dinsos_program (id_program)
            ) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
            """,

            # =================================================
            # DIM PPKS
            # =================================================

            f"""
            CREATE TABLE IF NOT EXISTS
            `{dwh_db}`.`dim_dinsos_ppks`
            (
                ppks_key INT AUTO_INCREMENT PRIMARY KEY,
                id_ppks INT NOT NULL,
                nik VARCHAR(16) NOT NULL,
                kategori_ppks VARCHAR(100),
                derajat_keparahan VARCHAR(50),
                tanggal_terdata DATE,
                sumber_database VARCHAR(255),
                waktu_load DATETIME NOT NULL,
                UNIQUE KEY uk_dinsos_ppks (id_ppks)
            ) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
            """,

            # =================================================
            # DIM PSKS
            # =================================================

            f"""
            CREATE TABLE IF NOT EXISTS
            `{dwh_db}`.`dim_dinsos_psks`
            (
                psks_key INT AUTO_INCREMENT PRIMARY KEY,
                id_psks INT NOT NULL,
                nama_sumber VARCHAR(150),
                jenis_psks VARCHAR(50),
                id_wilayah VARCHAR(10),
                sumber_database VARCHAR(255),
                waktu_load DATETIME NOT NULL,
                UNIQUE KEY uk_dinsos_psks (id_psks)
            ) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
            """,

            # =================================================
            # DIM RUMAH TANGGA
            # =================================================

            f"""
            CREATE TABLE IF NOT EXISTS
            `{dwh_db}`.`dim_dinsos_rumah_tangga`
            (
                rumah_tangga_key INT AUTO_INCREMENT PRIMARY KEY,
                id_rt VARCHAR(30) NOT NULL,
                no_kk VARCHAR(16),
                kepala_keluarga_nik VARCHAR(16),
                kondisi_rumah JSON,
                score_kelayakan DECIMAL(5,2),
                sumber_database VARCHAR(255),
                waktu_load DATETIME NOT NULL,
                UNIQUE KEY uk_dinsos_rt (id_rt)
            ) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
            """,

            # =================================================
            # FACT PENDUDUK
            # Grain: 1 penduduk = 1 record per snapshot
            # =================================================

            f"""
            CREATE TABLE IF NOT EXISTS
            `{dwh_db}`.`fact_dinsos_penduduk`
            (
                fact_penduduk_key BIGINT AUTO_INCREMENT PRIMARY KEY,
                penduduk_key BIGINT NOT NULL,
                wilayah_key INT,
                waktu_key INT NOT NULL,
                desil_kesejahteraan TINYINT,
                umur INT,
                jumlah_penduduk INT DEFAULT 1,
                sumber_database VARCHAR(255),
                waktu_load DATETIME NOT NULL,

                UNIQUE KEY uk_fact_dinsos_penduduk
                (
                    penduduk_key,
                    waktu_key
                ),

                KEY idx_fact_dinsos_penduduk_wilayah
                (wilayah_key),

                KEY idx_fact_dinsos_penduduk_waktu
                (waktu_key)
            ) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
            """,

            # =================================================
            # FACT PENYALURAN BANSOS
            # Grain: 1 penyaluran bansos = 1 record
            # =================================================

            f"""
            CREATE TABLE IF NOT EXISTS
            `{dwh_db}`.`fact_dinsos_penyaluran_bansos`
            (
                fact_penyaluran_key BIGINT AUTO_INCREMENT PRIMARY KEY,
                id_penyaluran INT NOT NULL,
                program_key INT,
                penduduk_key BIGINT,
                waktu_key INT NOT NULL,
                periode_tahun YEAR,
                periode_tahap VARCHAR(50),
                status_penyaluran VARCHAR(20),
                nominal_atau_bentuk VARCHAR(100),
                sumber_database VARCHAR(255),
                waktu_load DATETIME NOT NULL,

                UNIQUE KEY uk_fact_dinsos_penyaluran
                (id_penyaluran),

                KEY idx_fact_dinsos_bansos_program
                (program_key),

                KEY idx_fact_dinsos_bansos_penduduk
                (penduduk_key),

                KEY idx_fact_dinsos_bansos_waktu
                (waktu_key)
            ) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
            """,

            # =================================================
            # FACT PPKS
            # Grain: 1 pendataan PPKS = 1 record
            # =================================================

            f"""
            CREATE TABLE IF NOT EXISTS
            `{dwh_db}`.`fact_dinsos_ppks`
            (
                fact_ppks_key BIGINT AUTO_INCREMENT PRIMARY KEY,
                ppks_key INT NOT NULL,
                penduduk_key BIGINT,
                wilayah_key INT,
                waktu_key INT NOT NULL,
                jumlah_ppks INT DEFAULT 1,
                sumber_database VARCHAR(255),
                waktu_load DATETIME NOT NULL,

                UNIQUE KEY uk_fact_dinsos_ppks
                (ppks_key),

                KEY idx_fact_dinsos_ppks_wilayah
                (wilayah_key),

                KEY idx_fact_dinsos_ppks_waktu
                (waktu_key)
            ) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
            """,

            # =================================================
            # FACT RUMAH TANGGA
            # Grain: 1 rumah tangga = 1 record
            # =================================================

            f"""
            CREATE TABLE IF NOT EXISTS
            `{dwh_db}`.`fact_dinsos_rumah_tangga`
            (
                fact_rumah_tangga_key BIGINT AUTO_INCREMENT PRIMARY KEY,
                rumah_tangga_key INT NOT NULL,
                penduduk_key BIGINT,
                waktu_key INT NOT NULL,
                score_kelayakan DECIMAL(5,2),
                jumlah_rumah_tangga INT DEFAULT 1,
                sumber_database VARCHAR(255),
                waktu_load DATETIME NOT NULL,

                UNIQUE KEY uk_fact_dinsos_rt
                (rumah_tangga_key),

                KEY idx_fact_dinsos_rt_waktu
                (waktu_key)
            ) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
            """,

            # =================================================
            # FACT PSKS
            # Grain: 1 PSKS = 1 record
            # =================================================

            f"""
            CREATE TABLE IF NOT EXISTS
            `{dwh_db}`.`fact_dinsos_psks`
            (
                fact_psks_key BIGINT AUTO_INCREMENT PRIMARY KEY,
                psks_key INT NOT NULL,
                wilayah_key INT,
                waktu_key INT NOT NULL,
                jumlah_psks INT DEFAULT 1,
                sumber_database VARCHAR(255),
                waktu_load DATETIME NOT NULL,

                UNIQUE KEY uk_fact_dinsos_psks
                (psks_key),

                KEY idx_fact_dinsos_psks_wilayah
                (wilayah_key),

                KEY idx_fact_dinsos_psks_waktu
                (waktu_key)
            ) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
            """,
        ]

        execute_sql(
            create_tables
        )

        align_dinsos_tables(staging_db, ("stg_dinsos_",))
        align_dinsos_tables(dwh_db, ("dim_dinsos_", "fact_dinsos_"))

        # ====================================================
        # LOAD DIMENSIONS
        # ====================================================

        load_dimensions = [

            # DIM WAKTU
            f"""
            INSERT INTO `{dwh_db}`.`dim_dinsos_waktu`
            (
                waktu_key,
                tanggal,
                hari,
                bulan,
                nama_bulan,
                kuartal,
                tahun,
                waktu_load
            )
            SELECT
                CAST(
                    DATE_FORMAT(CURDATE(), '%Y%m%d')
                    AS UNSIGNED
                ),
                CURDATE(),
                DAY(CURDATE()),
                MONTH(CURDATE()),
                CASE MONTH(CURDATE())
                    WHEN 1 THEN 'Januari'
                    WHEN 2 THEN 'Februari'
                    WHEN 3 THEN 'Maret'
                    WHEN 4 THEN 'April'
                    WHEN 5 THEN 'Mei'
                    WHEN 6 THEN 'Juni'
                    WHEN 7 THEN 'Juli'
                    WHEN 8 THEN 'Agustus'
                    WHEN 9 THEN 'September'
                    WHEN 10 THEN 'Oktober'
                    WHEN 11 THEN 'November'
                    WHEN 12 THEN 'Desember'
                END,
                QUARTER(CURDATE()),
                YEAR(CURDATE()),
                NOW()
            ON DUPLICATE KEY UPDATE
                tanggal = VALUES(tanggal),
                waktu_load = VALUES(waktu_load);
            """,

            # DIM WILAYAH
            f"""
            INSERT INTO `{dwh_db}`.`dim_dinsos_wilayah`
            (
                id_wilayah,
                nama_wilayah,
                level_wilayah,
                parent_id,
                sumber_database,
                waktu_load
            )
            SELECT
                id_wilayah,
                nama_wilayah,
                level_wilayah,
                parent_id,
                sumber_database,
                NOW()
            FROM `{staging_db}`.`stg_dinsos_wilayah`
            ON DUPLICATE KEY UPDATE
                nama_wilayah = VALUES(nama_wilayah),
                level_wilayah = VALUES(level_wilayah),
                parent_id = VALUES(parent_id),
                sumber_database = VALUES(sumber_database),
                waktu_load = VALUES(waktu_load);
            """,

            # DIM PENDUDUK
            f"""
            INSERT INTO `{dwh_db}`.`dim_dinsos_penduduk`
            (
                nik,
                no_kk,
                nama_lengkap,
                tempat_lahir,
                tanggal_lahir,
                jenis_kelamin,
                alamat_ktp,
                id_wilayah,
                status_kesejahteraan_desil,
                sumber_database,
                waktu_load
            )
            SELECT
                nik,
                no_kk,
                nama_lengkap,
                tempat_lahir,
                tanggal_lahir,
                jenis_kelamin,
                alamat_ktp,
                id_wilayah,
                status_kesejahteraan_desil,
                sumber_database,
                NOW()
            FROM `{staging_db}`.`stg_dinsos_penduduk`
            ON DUPLICATE KEY UPDATE
                no_kk = VALUES(no_kk),
                nama_lengkap = VALUES(nama_lengkap),
                tempat_lahir = VALUES(tempat_lahir),
                tanggal_lahir = VALUES(tanggal_lahir),
                jenis_kelamin = VALUES(jenis_kelamin),
                alamat_ktp = VALUES(alamat_ktp),
                id_wilayah = VALUES(id_wilayah),
                status_kesejahteraan_desil =
                    VALUES(status_kesejahteraan_desil),
                sumber_database = VALUES(sumber_database),
                waktu_load = VALUES(waktu_load);
            """,

            # DIM PROGRAM
            f"""
            INSERT INTO `{dwh_db}`.`dim_dinsos_program_bansos`
            (
                id_program,
                nama_program,
                kriteria_penerima,
                anggaran_tahun,
                sumber_database,
                waktu_load
            )
            SELECT
                id_program,
                nama_program,
                kriteria_penerima,
                anggaran_tahun,
                sumber_database,
                NOW()
            FROM `{staging_db}`.`stg_dinsos_program_bansos`
            ON DUPLICATE KEY UPDATE
                nama_program = VALUES(nama_program),
                kriteria_penerima = VALUES(kriteria_penerima),
                anggaran_tahun = VALUES(anggaran_tahun),
                sumber_database = VALUES(sumber_database),
                waktu_load = VALUES(waktu_load);
            """,

            # DIM PPKS
            f"""
            INSERT INTO `{dwh_db}`.`dim_dinsos_ppks`
            (
                id_ppks,
                nik,
                kategori_ppks,
                derajat_keparahan,
                tanggal_terdata,
                sumber_database,
                waktu_load
            )
            SELECT
                id_ppks,
                nik,
                kategori_ppks,
                derajat_keparahan,
                tanggal_terdata,
                sumber_database,
                NOW()
            FROM `{staging_db}`.`stg_dinsos_ppks`
            ON DUPLICATE KEY UPDATE
                nik = VALUES(nik),
                kategori_ppks = VALUES(kategori_ppks),
                derajat_keparahan =
                    VALUES(derajat_keparahan),
                tanggal_terdata =
                    VALUES(tanggal_terdata),
                sumber_database = VALUES(sumber_database),
                waktu_load = VALUES(waktu_load);
            """,

            # DIM PSKS
            f"""
            INSERT INTO `{dwh_db}`.`dim_dinsos_psks`
            (
                id_psks,
                nama_sumber,
                jenis_psks,
                id_wilayah,
                sumber_database,
                waktu_load
            )
            SELECT
                id_psks,
                nama_sumber,
                jenis_psks,
                id_wilayah,
                sumber_database,
                NOW()
            FROM `{staging_db}`.`stg_dinsos_psks`
            ON DUPLICATE KEY UPDATE
                nama_sumber = VALUES(nama_sumber),
                jenis_psks = VALUES(jenis_psks),
                id_wilayah = VALUES(id_wilayah),
                sumber_database = VALUES(sumber_database),
                waktu_load = VALUES(waktu_load);
            """,

            # DIM RUMAH TANGGA
            f"""
            INSERT INTO `{dwh_db}`.`dim_dinsos_rumah_tangga`
            (
                id_rt,
                no_kk,
                kepala_keluarga_nik,
                kondisi_rumah,
                score_kelayakan,
                sumber_database,
                waktu_load
            )
            SELECT
                id_rt,
                no_kk,
                kepala_keluarga_nik,
                kondisi_rumah,
                score_kelayakan,
                sumber_database,
                NOW()
            FROM `{staging_db}`.`stg_dinsos_rumah_tangga`
            ON DUPLICATE KEY UPDATE
                no_kk = VALUES(no_kk),
                kepala_keluarga_nik =
                    VALUES(kepala_keluarga_nik),
                kondisi_rumah =
                    VALUES(kondisi_rumah),
                score_kelayakan =
                    VALUES(score_kelayakan),
                sumber_database = VALUES(sumber_database),
                waktu_load = VALUES(waktu_load);
            """,
        ]

        execute_sql(load_dimensions)

        # ====================================================
        # LOAD FACT PENDUDUK
        # ====================================================

        load_fact_penduduk = f"""
        INSERT INTO `{dwh_db}`.`fact_dinsos_penduduk`
        (
            penduduk_key,
            wilayah_key,
            waktu_key,
            desil_kesejahteraan,
            umur,
            jumlah_penduduk,
            sumber_database,
            waktu_load
        )
        SELECT
            dp.penduduk_key,
            dw.wilayah_key,

            CAST(
                DATE_FORMAT(CURDATE(), '%Y%m%d')
                AS UNSIGNED
            ) AS waktu_key,

            dp.status_kesejahteraan_desil,

            TIMESTAMPDIFF(
                YEAR,
                dp.tanggal_lahir,
                CURDATE()
            ) AS umur,

            1 AS jumlah_penduduk,

            dp.sumber_database,
            NOW()

        FROM `{dwh_db}`.`dim_dinsos_penduduk` dp
        JOIN `{staging_db}`.`stg_dinsos_penduduk` current_src ON current_src.`nik` = dp.`nik`

        LEFT JOIN `{dwh_db}`.`dim_dinsos_wilayah` dw
            ON dp.id_wilayah = dw.id_wilayah

        ON DUPLICATE KEY UPDATE
            wilayah_key = VALUES(wilayah_key),
            desil_kesejahteraan =
                VALUES(desil_kesejahteraan),
            umur = VALUES(umur),
            jumlah_penduduk = VALUES(jumlah_penduduk),
            waktu_load = VALUES(waktu_load);
        """

        # ====================================================
        # LOAD FACT PENYALURAN BANSOS
        # ====================================================

        load_fact_bansos = f"""
        INSERT INTO `{dwh_db}`.`fact_dinsos_penyaluran_bansos`
        (
            id_penyaluran,
            program_key,
            penduduk_key,
            waktu_key,
            periode_tahun,
            periode_tahap,
            status_penyaluran,
            nominal_atau_bentuk,
            sumber_database,
            waktu_load
        )
        SELECT
            sb.id_penyaluran,
            pr.program_key,
            pd.penduduk_key,

            CAST(
                DATE_FORMAT(CURDATE(), '%Y%m%d')
                AS UNSIGNED
            ),

            sb.periode_tahun,
            sb.periode_tahap,
            sb.status_penyaluran,
            sb.nominal_atau_bentuk,
            sb.sumber_database,
            NOW()

        FROM `{staging_db}`.`stg_dinsos_penyaluran_bansos` sb

        LEFT JOIN `{dwh_db}`.`dim_dinsos_program_bansos` pr
            ON sb.id_program = pr.id_program

        LEFT JOIN `{dwh_db}`.`dim_dinsos_penduduk` pd
            ON sb.nik = pd.nik

        ON DUPLICATE KEY UPDATE
            program_key = VALUES(program_key),
            penduduk_key = VALUES(penduduk_key),
            periode_tahun = VALUES(periode_tahun),
            periode_tahap = VALUES(periode_tahap),
            status_penyaluran =
                VALUES(status_penyaluran),
            nominal_atau_bentuk =
                VALUES(nominal_atau_bentuk),
            sumber_database =
                VALUES(sumber_database),
            waktu_load = VALUES(waktu_load);
        """

        # ====================================================
        # LOAD FACT PPKS
        # ====================================================

        load_fact_ppks = f"""
        INSERT INTO `{dwh_db}`.`fact_dinsos_ppks`
        (
            ppks_key,
            penduduk_key,
            wilayah_key,
            waktu_key,
            jumlah_ppks,
            sumber_database,
            waktu_load
        )
        SELECT
            pp.ppks_key,
            pd.penduduk_key,
            dw.wilayah_key,

            CAST(
                DATE_FORMAT(CURDATE(), '%Y%m%d')
                AS UNSIGNED
            ),

            1,
            pp.sumber_database,
            NOW()

        FROM `{dwh_db}`.`dim_dinsos_ppks` pp
        JOIN `{staging_db}`.`stg_dinsos_ppks` current_src ON current_src.`id_ppks` = pp.`id_ppks`

        LEFT JOIN `{dwh_db}`.`dim_dinsos_penduduk` pd
            ON pp.nik = pd.nik

        LEFT JOIN `{dwh_db}`.`dim_dinsos_wilayah` dw
            ON pd.id_wilayah = dw.id_wilayah

        ON DUPLICATE KEY UPDATE
            penduduk_key = VALUES(penduduk_key),
            wilayah_key = VALUES(wilayah_key),
            jumlah_ppks = VALUES(jumlah_ppks),
            waktu_load = VALUES(waktu_load);
        """

        # ====================================================
        # LOAD FACT RUMAH TANGGA
        # ====================================================

        load_fact_rt = f"""
        INSERT INTO `{dwh_db}`.`fact_dinsos_rumah_tangga`
        (
            rumah_tangga_key,
            penduduk_key,
            waktu_key,
            score_kelayakan,
            jumlah_rumah_tangga,
            sumber_database,
            waktu_load
        )
        SELECT
            rt.rumah_tangga_key,
            pd.penduduk_key,

            CAST(
                DATE_FORMAT(CURDATE(), '%Y%m%d')
                AS UNSIGNED
            ),

            rt.score_kelayakan,
            1,
            rt.sumber_database,
            NOW()

        FROM `{dwh_db}`.`dim_dinsos_rumah_tangga` rt
        JOIN `{staging_db}`.`stg_dinsos_rumah_tangga` current_src ON current_src.`id_rt` = rt.`id_rt`

        LEFT JOIN `{dwh_db}`.`dim_dinsos_penduduk` pd
            ON rt.kepala_keluarga_nik = pd.nik

        ON DUPLICATE KEY UPDATE
            penduduk_key = VALUES(penduduk_key),
            score_kelayakan = VALUES(score_kelayakan),
            jumlah_rumah_tangga =
                VALUES(jumlah_rumah_tangga),
            waktu_load = VALUES(waktu_load);
        """

        # ====================================================
        # LOAD FACT PSKS
        # ====================================================

        load_fact_psks = f"""
        INSERT INTO `{dwh_db}`.`fact_dinsos_psks`
        (
            psks_key,
            wilayah_key,
            waktu_key,
            jumlah_psks,
            sumber_database,
            waktu_load
        )
        SELECT
            ps.psks_key,
            dw.wilayah_key,

            CAST(
                DATE_FORMAT(CURDATE(), '%Y%m%d')
                AS UNSIGNED
            ),

            1,
            ps.sumber_database,
            NOW()

        FROM `{dwh_db}`.`dim_dinsos_psks` ps
        JOIN `{staging_db}`.`stg_dinsos_psks` current_src ON current_src.`id_psks` = ps.`id_psks`

        LEFT JOIN `{dwh_db}`.`dim_dinsos_wilayah` dw
            ON ps.id_wilayah = dw.id_wilayah

        ON DUPLICATE KEY UPDATE
            wilayah_key = VALUES(wilayah_key),
            jumlah_psks = VALUES(jumlah_psks),
            waktu_load = VALUES(waktu_load);
        """

        execute_sql(
            [
                load_fact_penduduk,
                load_fact_bansos,
                load_fact_ppks,
                load_fact_rt,
                load_fact_psks,
            ]
        )

        # Migrasi aditif: pertahankan surrogate key dan tabel existing.
        def dw(name):
            return f"`{dwh_db}`.`{name}`"

        def st(name):
            return f"`{staging_db}`.`stg_dinsos_{name}`"

        def extend(name, fields):
            hook = get_mysql_hook()
            conn = hook.get_conn()
            cursor = conn.cursor()
            try:
                cursor.execute("SELECT COLUMN_NAME FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=%s AND TABLE_NAME=%s", (dwh_db, name))
                existing = {row[0] for row in cursor.fetchall()}
            finally:
                cursor.close()
                conn.close()
            missing = [f"ADD COLUMN `{c}` {t} {'CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci' if t.lower().startswith(('char', 'varchar', 'text', 'enum')) else ''} NULL" for c,t in fields.items() if c not in existing]
            if missing:
                execute_sql([f"ALTER TABLE {dw(name)} " + ", ".join(missing)])

        def upsert_source(prefix, source, pk, key, links):
            name = f"{prefix}_dinsos_{source}"
            fields = SOURCE_SCHEMA[source]
            defs = [f"`{key}` BIGINT AUTO_INCREMENT PRIMARY KEY"]
            defs += [f"`{c}` {t} {'NOT NULL' if c == pk else 'NULL'}" for c,t in fields.items()]
            defs += [f"`{c}` BIGINT NULL" for c in links]
            defs += ["sumber_database VARCHAR(255)", "waktu_load DATETIME NOT NULL", f"UNIQUE KEY (`{pk}`)"]
            defs += [f"KEY (`{c}`)" for c in links]
            execute_sql([f"CREATE TABLE IF NOT EXISTS {dw(name)} ({', '.join(defs)}) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci"])
            cols = list(fields) + list(links) + ["sumber_database", "waktu_load"]
            vals = [f"s.`{c}`" for c in fields]
            joins = []
            for i,(c,(target, target_pk, source_col, target_key)) in enumerate(links.items()):
                alias = f"j{i}"
                joins.append(f"LEFT JOIN {dw(target)} {alias} ON {alias}.`{target_pk}`=s.`{source_col}`")
                vals.append(f"{alias}.`{target_key}`")
            vals += ["s.sumber_database", "NOW()"]
            colsql = ', '.join(f'`{c}`' for c in cols)
            updates = ', '.join(f'`{c}`=VALUES(`{c}`)' for c in cols if c != pk)
            execute_sql([f"INSERT INTO {dw(name)} ({colsql}) SELECT {', '.join(vals)} FROM {st(source)} s {' '.join(joins)} WHERE s.`{pk}` IS NOT NULL ON DUPLICATE KEY UPDATE {updates}"])

        def link(target, pk, source_col, key):
            return (target, pk, source_col, key)

        program = link('dim_dinsos_program_bansos','id_program','id_program','program_key')
        policy = link('dim_dinsos_dasar_kebijakan','id_kebijakan','id_kebijakan','kebijakan_key')
        reason = link('dim_dinsos_alasan_penyaluran','id_alasan','id_alasan','alasan_key')
        transaction = link('fact_dinsos_penyaluran_bansos','id_penyaluran','id_penyaluran','fact_penyaluran_key')
        upsert_source('dim','kategori_ppks','id_kategori','kategori_key',{})
        upsert_source('dim','dasar_kebijakan','id_kebijakan','kebijakan_key',{})
        upsert_source('dim','alasan_penyaluran','id_alasan','alasan_key',{'kebijakan_key':policy})
        upsert_source('dim','ketentuan_bansos','id_ketentuan','ketentuan_key',{'program_key':program,'kebijakan_key':policy})
        upsert_source('fact','anggaran_bansos','id_anggaran','fact_anggaran_key',{'program_key':program,'kebijakan_key':policy})
        upsert_source('dim','tahap_penyaluran','id_tahap','tahap_key',{'program_key':program,'kebijakan_key':policy,'anggaran_key':link('fact_dinsos_anggaran_bansos','id_anggaran','id_anggaran','fact_anggaran_key')})

        # Tambah atribut baru pada dimension existing, tanpa mengganti key.
        for source, pk, cols in [
            ('wilayah','id_wilayah',['kode_wilayah_resmi']),
            ('program_bansos','id_program',['penyelenggara','sumber_dana','status_verifikasi']),
            ('ppks','id_ppks',['id_kategori']),
            ('rumah_tangga','id_rt',['id_wilayah','tingkat_keparahan','tanggal_penilaian','metode_penilaian'])]:
            name = 'dim_dinsos_' + source
            extend(name,{c:SOURCE_SCHEMA[source][c] for c in cols})
            execute_sql([f"UPDATE {dw(name)} d JOIN {st(source)} s ON d.`{pk}`=s.`{pk}` SET " + ', '.join(f'd.`{c}`=s.`{c}`' for c in cols)])

        # Lengkapi transaksi existing dengan ukuran dan key analitik.
        cols = ['id_tahap','id_rt','id_wilayah','id_alasan','nominal_rencana','nominal_realisasi','kuantitas','satuan','tanggal_penyaluran','jenis_data']
        name = 'fact_dinsos_penyaluran_bansos'
        extend(name,{**{c:SOURCE_SCHEMA['penyaluran_bansos'][c] for c in cols},'tahap_key':'BIGINT','alasan_key':'BIGINT','wilayah_key':'INT','rumah_tangga_key':'INT','tanggal_penyaluran_key':'INT'})
        execute_sql([f"""UPDATE {dw(name)} f JOIN {st('penyaluran_bansos')} s ON f.id_penyaluran=s.id_penyaluran
            LEFT JOIN {dw('dim_dinsos_tahap_penyaluran')} t ON t.id_tahap=s.id_tahap
            LEFT JOIN {dw('dim_dinsos_alasan_penyaluran')} a ON a.id_alasan=s.id_alasan
            LEFT JOIN {dw('dim_dinsos_wilayah')} w ON w.id_wilayah=s.id_wilayah
            LEFT JOIN {dw('dim_dinsos_rumah_tangga')} r ON r.id_rt=s.id_rt
            SET {', '.join(f'f.`{c}`=s.`{c}`' for c in cols)}, f.tahap_key=t.tahap_key, f.alasan_key=a.alasan_key, f.wilayah_key=w.wilayah_key, f.rumah_tangga_key=r.rumah_tangga_key, f.tanggal_penyaluran_key=CAST(DATE_FORMAT(s.tanggal_penyaluran,'%Y%m%d') AS UNSIGNED)"""])
        extend('fact_dinsos_ppks',{'kategori_key':'BIGINT'})
        execute_sql([f"UPDATE {dw('fact_dinsos_ppks')} f JOIN {dw('dim_dinsos_ppks')} p ON f.ppks_key=p.ppks_key LEFT JOIN {dw('dim_dinsos_kategori_ppks')} k ON p.id_kategori=k.id_kategori SET f.kategori_key=k.kategori_key"])
        extend('fact_dinsos_rumah_tangga',{'wilayah_key':'INT','tingkat_keparahan':'VARCHAR(30)','tanggal_penilaian':'DATE'})
        execute_sql([f"UPDATE {dw('fact_dinsos_rumah_tangga')} f JOIN {dw('dim_dinsos_rumah_tangga')} r ON f.rumah_tangga_key=r.rumah_tangga_key LEFT JOIN {dw('dim_dinsos_wilayah')} w ON r.id_wilayah=w.id_wilayah SET f.wilayah_key=w.wilayah_key,f.tingkat_keparahan=r.tingkat_keparahan,f.tanggal_penilaian=r.tanggal_penilaian"])
        upsert_source('fact','detail_penerima_bansos','id_detail','fact_detail_key',{'penyaluran_key':transaction,'ketentuan_key':link('dim_dinsos_ketentuan_bansos','id_ketentuan','id_ketentuan','ketentuan_key'),'penduduk_key':link('dim_dinsos_penduduk','nik','nik_anggota','penduduk_key')})
        upsert_source('fact','riwayat_status_penyaluran','id_riwayat','fact_riwayat_key',{'penyaluran_key':transaction,'alasan_key':reason})
        # Tanggal kejadian berbeda dari waktu snapshot/load.
        for source,col in [('penyaluran_bansos','tanggal_penyaluran'),('ppks','tanggal_terdata'),('rumah_tangga','tanggal_penilaian'),('riwayat_status_penyaluran','tanggal_perubahan'),('tahap_penyaluran','periode_mulai'),('tahap_penyaluran','periode_akhir'),('tahap_penyaluran','tanggal_rencana')]:
            execute_sql([f"""INSERT INTO {dw('dim_dinsos_waktu')} (waktu_key,tanggal,hari,bulan,nama_bulan,kuartal,tahun,waktu_load)
                SELECT DISTINCT CAST(DATE_FORMAT(`{col}`,'%Y%m%d') AS UNSIGNED),DATE(`{col}`),DAY(`{col}`),MONTH(`{col}`),ELT(MONTH(`{col}`),'Januari','Februari','Maret','April','Mei','Juni','Juli','Agustus','September','Oktober','November','Desember'),QUARTER(`{col}`),YEAR(`{col}`),NOW() FROM {st(source)} WHERE `{col}` IS NOT NULL ON DUPLICATE KEY UPDATE tanggal=VALUES(tanggal)"""])

        # ====================================================
        # HIERARKI WILAYAH -> KABUPATEN/KOTA (untuk peta)
        # Setiap wilayah (desa/kecamatan/kab) dipetakan ke kab/kota induknya.
        # ====================================================
        extend('dim_dinsos_wilayah', {
            'kabkota_id': 'VARCHAR(10)',
            'kabkota_nama': 'VARCHAR(100)',
            'kabkota_kode_resmi': 'VARCHAR(20)',
        })
        execute_sql([f"""
            UPDATE {dw('dim_dinsos_wilayah')} w
            LEFT JOIN {dw('dim_dinsos_wilayah')} p1 ON p1.id_wilayah = w.parent_id
            LEFT JOIN {dw('dim_dinsos_wilayah')} p2 ON p2.id_wilayah = p1.parent_id
            LEFT JOIN {dw('dim_dinsos_wilayah')} p3 ON p3.id_wilayah = p2.parent_id
            SET w.kabkota_id = CASE
                    WHEN w.level_wilayah  = 'Kabupaten/Kota' THEN w.id_wilayah
                    WHEN p1.level_wilayah = 'Kabupaten/Kota' THEN p1.id_wilayah
                    WHEN p2.level_wilayah = 'Kabupaten/Kota' THEN p2.id_wilayah
                    WHEN p3.level_wilayah = 'Kabupaten/Kota' THEN p3.id_wilayah END,
                w.kabkota_nama = CASE
                    WHEN w.level_wilayah  = 'Kabupaten/Kota' THEN w.nama_wilayah
                    WHEN p1.level_wilayah = 'Kabupaten/Kota' THEN p1.nama_wilayah
                    WHEN p2.level_wilayah = 'Kabupaten/Kota' THEN p2.nama_wilayah
                    WHEN p3.level_wilayah = 'Kabupaten/Kota' THEN p3.nama_wilayah END,
                w.kabkota_kode_resmi = CASE
                    WHEN w.level_wilayah  = 'Kabupaten/Kota' THEN w.kode_wilayah_resmi
                    WHEN p1.level_wilayah = 'Kabupaten/Kota' THEN p1.kode_wilayah_resmi
                    WHEN p2.level_wilayah = 'Kabupaten/Kota' THEN p2.kode_wilayah_resmi
                    WHEN p3.level_wilayah = 'Kabupaten/Kota' THEN p3.kode_wilayah_resmi END
        """])

        # ====================================================
        # VIEW DASHBOARD (dibaca langsung oleh Laravel)
        # ====================================================
        kabkota = f"""(SELECT DISTINCT kabkota_id, kabkota_nama, kabkota_kode_resmi
                       FROM {dw('dim_dinsos_wilayah')} WHERE level_wilayah = 'Kabupaten/Kota')"""
        views = {
            # 1. Dana anggaran vs penyaluran per program & tahun
            'v_dinsos_anggaran_realisasi': f"""
                SELECT p.id_program, p.nama_program, p.penyelenggara, a.tahun, a.sumber_dana,
                       a.pagu_awal, a.pagu_akhir, COALESCE(a.pagu_akhir, a.pagu_awal) AS pagu,
                       a.target_penerima, a.jenis_data AS jenis_data_anggaran,
                       k.url_dokumen AS sumber_anggaran,
                       COALESCE(s.jumlah_transaksi, 0) AS jumlah_transaksi,
                       COALESCE(s.nominal_rencana, 0) AS nominal_rencana,
                       COALESCE(s.nominal_tersalur, 0) AS nominal_tersalur,
                       ROUND(100 * COALESCE(s.nominal_tersalur, 0) / NULLIF(COALESCE(a.pagu_akhir, a.pagu_awal), 0), 2) AS persen_serapan
                FROM {dw('fact_dinsos_anggaran_bansos')} a
                JOIN {dw('dim_dinsos_program_bansos')} p ON p.program_key = a.program_key
                LEFT JOIN {dw('dim_dinsos_dasar_kebijakan')} k ON k.kebijakan_key = a.kebijakan_key
                LEFT JOIN (
                    SELECT program_key, periode_tahun, COUNT(*) AS jumlah_transaksi,
                           SUM(nominal_rencana) AS nominal_rencana,
                           SUM(CASE WHEN status_penyaluran = 'Disalurkan' THEN nominal_realisasi ELSE 0 END) AS nominal_tersalur
                    FROM {dw('fact_dinsos_penyaluran_bansos')} GROUP BY program_key, periode_tahun
                ) s ON s.program_key = a.program_key AND s.periode_tahun = a.tahun""",

            # 2. Penyaluran per tahap resmi (jadwal + status)
            'v_dinsos_penyaluran_tahap': f"""
                SELECT p.id_program, p.nama_program, t.tahun, t.nomor_tahap, t.nama_tahap,
                       t.periode_mulai, t.periode_akhir, t.jenis_data AS jenis_data_tahap,
                       k.url_dokumen AS sumber_kebijakan,
                       COUNT(f.id_penyaluran) AS jumlah_transaksi,
                       COALESCE(SUM(f.status_penyaluran = 'Disalurkan'), 0) AS jumlah_disalurkan,
                       COALESCE(SUM(f.status_penyaluran = 'Valid'), 0) AS jumlah_valid,
                       COALESCE(SUM(f.status_penyaluran = 'Pending'), 0) AS jumlah_pending,
                       COALESCE(SUM(f.status_penyaluran = 'Gagal'), 0) AS jumlah_gagal,
                       COALESCE(SUM(f.nominal_rencana), 0) AS nominal_rencana,
                       COALESCE(SUM(CASE WHEN f.status_penyaluran = 'Disalurkan' THEN f.nominal_realisasi END), 0) AS nominal_tersalur
                FROM {dw('dim_dinsos_tahap_penyaluran')} t
                JOIN {dw('dim_dinsos_program_bansos')} p ON p.program_key = t.program_key
                LEFT JOIN {dw('dim_dinsos_dasar_kebijakan')} k ON k.kebijakan_key = t.kebijakan_key
                LEFT JOIN {dw('fact_dinsos_penyaluran_bansos')} f ON f.tahap_key = t.tahap_key
                GROUP BY p.id_program, p.nama_program, t.tahun, t.nomor_tahap, t.nama_tahap,
                         t.periode_mulai, t.periode_akhir, t.jenis_data, k.url_dokumen""",

            # 3. Ketentuan nominal resmi per komponen (tabel kebijakan di dashboard)
            'v_dinsos_ketentuan_bansos': f"""
                SELECT p.nama_program, kt.tahun, kt.komponen, kt.nominal, kt.kuantitas, kt.satuan,
                       kt.satuan_penerima, kt.periode_bulan, kt.catatan,
                       k.judul_dokumen, k.instansi, k.url_dokumen, k.status_verifikasi
                FROM {dw('dim_dinsos_ketentuan_bansos')} kt
                JOIN {dw('dim_dinsos_program_bansos')} p ON p.program_key = kt.program_key
                LEFT JOIN {dw('dim_dinsos_dasar_kebijakan')} k ON k.kebijakan_key = kt.kebijakan_key""",

            # 4. Peta penyaluran per kab/kota
            'v_dinsos_penyaluran_kabkota': f"""
                SELECT kk.kabkota_id, kk.kabkota_nama, kk.kabkota_kode_resmi, f.periode_tahun,
                       COUNT(f.id_penyaluran) AS jumlah_transaksi,
                       COALESCE(SUM(f.status_penyaluran = 'Disalurkan'), 0) AS jumlah_disalurkan,
                       COALESCE(SUM(f.status_penyaluran = 'Pending'), 0) AS jumlah_pending,
                       COALESCE(SUM(f.status_penyaluran = 'Gagal'), 0) AS jumlah_gagal,
                       COALESCE(SUM(CASE WHEN f.status_penyaluran = 'Disalurkan' THEN f.nominal_realisasi END), 0) AS nominal_tersalur
                FROM {kabkota} kk
                LEFT JOIN {dw('dim_dinsos_wilayah')} w ON w.kabkota_id = kk.kabkota_id
                LEFT JOIN {dw('fact_dinsos_penyaluran_bansos')} f ON f.wilayah_key = w.wilayah_key
                GROUP BY kk.kabkota_id, kk.kabkota_nama, kk.kabkota_kode_resmi, f.periode_tahun""",

            # 5. Peta kategori PPKS per kab/kota (orang unik per kategori)
            'v_dinsos_ppks_kabkota': f"""
                SELECT kk.kabkota_id, kk.kabkota_nama, kk.kabkota_kode_resmi,
                       d.kategori_ppks, COUNT(DISTINCT d.nik) AS jumlah_orang
                FROM {kabkota} kk
                JOIN {dw('dim_dinsos_wilayah')} w ON w.kabkota_id = kk.kabkota_id
                JOIN {dw('fact_dinsos_ppks')} f ON f.wilayah_key = w.wilayah_key
                JOIN {dw('dim_dinsos_ppks')} d ON d.ppks_key = f.ppks_key
                GROUP BY kk.kabkota_id, kk.kabkota_nama, kk.kabkota_kode_resmi, d.kategori_ppks""",

            # 6. Jumlah fakir miskin per kab/kota (0 bila belum ada data)
            'v_dinsos_fakir_miskin_kabkota': f"""
                SELECT kk.kabkota_id, kk.kabkota_nama, kk.kabkota_kode_resmi,
                       COUNT(DISTINCT CASE WHEN d.kategori_ppks = 'Fakir Miskin' THEN d.nik END) AS jumlah_fakir_miskin
                FROM {kabkota} kk
                LEFT JOIN {dw('dim_dinsos_wilayah')} w ON w.kabkota_id = kk.kabkota_id
                LEFT JOIN {dw('fact_dinsos_ppks')} f ON f.wilayah_key = w.wilayah_key
                LEFT JOIN {dw('dim_dinsos_ppks')} d ON d.ppks_key = f.ppks_key
                GROUP BY kk.kabkota_id, kk.kabkota_nama, kk.kabkota_kode_resmi""",

            # 7. Tingkat keparahan rumah per kab/kota; urutkan persen_berat DESC
            'v_dinsos_keparahan_rumah_kabkota': f"""
                SELECT kk.kabkota_id, kk.kabkota_nama, kk.kabkota_kode_resmi,
                       COUNT(f.rumah_tangga_key) AS jumlah_rumah_tangga,
                       COALESCE(SUM(f.tingkat_keparahan = 'Layak'), 0) AS jumlah_layak,
                       COALESCE(SUM(f.tingkat_keparahan = 'Ringan'), 0) AS jumlah_ringan,
                       COALESCE(SUM(f.tingkat_keparahan = 'Sedang'), 0) AS jumlah_sedang,
                       COALESCE(SUM(f.tingkat_keparahan = 'Berat'), 0) AS jumlah_berat,
                       COALESCE(SUM(f.tingkat_keparahan = 'Sangat Berat'), 0) AS jumlah_sangat_berat,
                       ROUND(100 * SUM(f.tingkat_keparahan IN ('Berat', 'Sangat Berat')) / NULLIF(COUNT(f.rumah_tangga_key), 0), 2) AS persen_berat,
                       ROUND(AVG(f.score_kelayakan), 2) AS rata_score_kelayakan
                FROM {kabkota} kk
                LEFT JOIN {dw('dim_dinsos_wilayah')} w ON w.kabkota_id = kk.kabkota_id
                LEFT JOIN {dw('fact_dinsos_rumah_tangga')} f ON f.wilayah_key = w.wilayah_key
                GROUP BY kk.kabkota_id, kk.kabkota_nama, kk.kabkota_kode_resmi""",

            # 9. PSKS per kab/kota dan jenis
            'v_dinsos_psks_kabkota': f"""
                SELECT kk.kabkota_id, kk.kabkota_nama, kk.kabkota_kode_resmi,
                       d.jenis_psks, COUNT(f.psks_key) AS jumlah_psks
                FROM {kabkota} kk
                JOIN {dw('dim_dinsos_wilayah')} w ON w.kabkota_id = kk.kabkota_id
                JOIN {dw('fact_dinsos_psks')} f ON f.wilayah_key = w.wilayah_key
                JOIN {dw('dim_dinsos_psks')} d ON d.psks_key = f.psks_key
                GROUP BY kk.kabkota_id, kk.kabkota_nama, kk.kabkota_kode_resmi, d.jenis_psks""",

            # 8. Alasan gagal & pending (filter jenis_alasan di dashboard)
            'v_dinsos_alasan_penyaluran': f"""
                SELECT a.jenis_alasan, a.nama_alasan, a.jenis_data AS jenis_data_alasan,
                       k.url_dokumen AS sumber_alasan, p.nama_program, f.periode_tahun,
                       COUNT(f.id_penyaluran) AS jumlah_transaksi,
                       COALESCE(SUM(f.nominal_rencana), 0) AS nominal_tertahan
                FROM {dw('dim_dinsos_alasan_penyaluran')} a
                LEFT JOIN {dw('dim_dinsos_dasar_kebijakan')} k ON k.kebijakan_key = a.kebijakan_key
                LEFT JOIN {dw('fact_dinsos_penyaluran_bansos')} f
                       ON f.alasan_key = a.alasan_key AND f.status_penyaluran = a.jenis_alasan
                LEFT JOIN {dw('dim_dinsos_program_bansos')} p ON p.program_key = f.program_key
                GROUP BY a.jenis_alasan, a.nama_alasan, a.jenis_data, k.url_dokumen, p.nama_program, f.periode_tahun""",
        }
        execute_sql([f"CREATE OR REPLACE VIEW {dw(name)} AS {sql}" for name, sql in views.items()])

        # Snapshot V3 lama tidak dihapus otomatis; validasi sebelum cleanup.

        logging.info(
            "Load Dinas Sosial ke Data Warehouse selesai."
        )

    # ========================================================
    # WIRING
    # ========================================================

    t1 = extract_to_raw()
    t2 = transform_staging()
    t3 = load_to_dwh()

    t1 >> t2 >> t3

    return t3
