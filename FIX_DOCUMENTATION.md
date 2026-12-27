# Dokumentasi Perbaikan waktu_bayar_key di fact_dispenda_pembayaran

## Masalah
- waktu_bayar_key di fact_dispenda_pembayaran = 19700101 (semua 831 records)
- waktu_key di dim_dispenda_waktu = 20261226
- Join gagal karena key tidak match
- Dashboard pendapatan daerah kosong

## Root Cause
Pada staging transform (dispenda.py), tanggal_bayar di-set NULL ketika NULL/invalid:
```
ELSE NULL
```
Lalu WHERE clause filter `tanggal_bayar IS NOT NULL` membuat seluruh records pembayaran yang tanggal_bayar NULL di-skip.
Pada fact load, `DATE_FORMAT(NULL, ...)` menghasilkan 1970-01-01 (Unix epoch = 19700101).

## Perbaikan yang Diterapkan

### 1. Staging Transform (line 668-669)
Sebelum:
```sql
ELSE NULL
```
Sesudah:
```sql
-- Fallback: gunakan waktu_ekstraksi (tanggal ETL run) jika tanggal_bayar NULL/invalid
ELSE DATE(COALESCE(waktu_ekstraksi, NOW()))
```

### 2. WHERE Clause (line 697)
Hapus filter:
```sql
AND tanggal_bayar IS NOT NULL
AND tanggal_bayar <> '0000-00-00'
```
Ganti dengan komentar karena tanggal_bayar sekarang handled via fallback.

### 3. Log Message
Tambah log setelah commit pembayaran:
```
Transform: stg_dispenda_pembayaran selesai (dengan fallback tanggal_bayar).
```

## Asumsi Fallback Tanggal
1. **Pertama prioritas**: tanggal_bayar dari data source (jika valid dan <= tanggal hari ini)
2. **Kedua prioritas**: waktu_ekstraksi (kapan data diekstrak dari API)
3. **Ketiga prioritas**: NOW() (tanggal saat ETL dijalankan, Asia/Jakarta timezone)

Semua fallback menghasilkan tanggal valid (2026xxxx) sehingga waktu_bayar_key akan match dengan dim_dispenda_waktu (yang sudah di-populate 2024-01-01 sampai 2026-12-31).

## Re-run ETL
1. Push perubahan ke branch:
   ```bash
   git add dags/dispenda.py
   git commit -m "fix: fallback waktu_bayar_key ketika tanggal_bayar NULL"
   git push origin etl/dispenda
   ```
2. Trigger DAG `dispenda` di Airflow UI (http://localhost:8080)
3. Atau jalankan secara manual:
   ```bash
   astro dev restart
   ```

## Verifikasi SQL
```sql
-- Cek waktu_bayar_key di fact
SELECT waktu_bayar_key, COUNT(*) 
FROM dwh.fact_dispenda_pembayaran 
GROUP BY waktu_bayar_key;

-- Cek join berhasil
SELECT COUNT(*) 
FROM dwh.fact_dispenda_pembayaran f
JOIN dwh.dim_dispenda_waktu w ON f.waktu_bayar_key = w.waktu_key;
```

## Backup
File asli disimpan di: dags/dispenda.py.backup
