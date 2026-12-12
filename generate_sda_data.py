#!/usr/bin/env python3
"""
Generate comprehensive SDA & Lingkungan raw data for 36 months (Jan 2024 - Dec 2026).
Ensures each station has 1-2 samples per month with realistic seasonal variations.
"""

import pymysql
import random
from datetime import datetime, timedelta
from dateutil.relativedelta import relativedelta

# ================== CONFIG ==================
MYSQL_CONN = {"host": "127.0.0.1", "port": 3306, "user": "root", "password": "", "charset": "utf8mb4", "database": "db_sda_lingkungan"}

# ================== STATIONS ==================
AIR_STATIONS = [
    ("ST-001", "09041", "Sungai Tamiang"),
    ("ST-006", "05012", "Sungai Jambo Aye"),
    ("ST-010", "07062", "Sungai Peusangan"),
    ("ST-019", "07014", "Sungai Woyla"),
    ("ST-023", "05011", "Sungai Krueng Aceh"),
    ("ST-029", "07052", "Sungai Peusangan"),
    ("ST-030", "01012", "Sungai Krueng Aceh"),
    ("ST-036", "05031", "Sungai Tamiang"),
    ("ST-044", "07013", "Sungai Woyla"),
    ("ST-045", "08021", "Sungai Tripa"),
    ("ST-050", "05011", "Sungai Krueng Aceh"),
    ("ST-051", "11011", "Sungai Alas"),
    ("ST-053", "11021", "Sungai Alas"),
    ("ST-055", "12021", "Sungai Singkil"),
    ("ST-057", "13011", "Sungai Bah Bak"),
    ("ST-059", "14011", "Sungai Peusangan"),
    ("ST-062", "15011", "Sungai Alas"),
    ("ST-064", "16011", "Sungai Peusangan"),
    ("ST-066", "16021", "Sungai Peusangan"),
    ("ST-068", "17012", "Sungai Alas"),
    ("ST-069", "18011", "Sungai Simeulue"),
    ("ST-072", "19012", "Sungai Peusangan"),
    ("ST-073", "19021", "Sungai Peusangan"),
    ("ST-074", "20011", "Sungai Jambo Aye"),
    ("ST-078", "21021", "Sungai Singkil"),
    ("ST-080", "22021", "Sungai Tamiang"),
    ("ST-081", "22013", "Sungai Tamiang"),
    ("ST-082", "23011", "Sungai Peureulak"),
]

# Waste facilities (from master_fasilitas_sampah)
SAMPAH_FACILITIES = [
    ("FAS-002", "07014", "bank sampah", 1417.58),
    ("FAS-005", "07111", "TPA", 1298.22),
    ("FAS-008", "07011", "TPS 3R", 100.00),
    ("FAS-009", "08022", "Bank Sampah", 1304.23),
    ("FAS-012", "07082", "TPS 3R", 219.99),
    ("FAS-014", "07091", "TPA", 1351.41),
    ("FAS-015", "01052", "TPS 3R", 1007.41),
    ("FAS-016", "07071", "TPA", 116.86),
    ("FAS-018", "07032", "TPS 3R", 1256.38),
    ("FAS-019", "07022", "Bank Sampah", 254.97),
    ("FAS-020", "09071", "TPS 3R", 133.21),
    ("FAS-021", "08012", "TPS 3R", 1172.18),
    ("FAS-022", "08031", "Bank Sampah", 545.25),
    ("FAS-023", "07061", "TPS 3R", 824.68),
    ("FAS-026", "07052", "TPS 3R", 100.00),
    ("FAS-028", "01041", "TPA", 565.14),
    ("FAS-029", "09051", "Bank Sampah", 920.59),
    ("FAS-032", "07041", "bank sampah", 636.32),
    ("FAS-034", "01011", "TPA", 1168.09),
    ("FAS-037", "07081", "TPA", 341.68),
    ("FAS-039", "01031", "TPA", 434.68),
    ("FAS-040", "04011", "TPS 3R", 918.41),
    ("FAS-041", "11011", "TPA", 1250.00),
    ("FAS-042", "11012", "TPS 3R", 850.50),
    ("FAS-043", "11021", "bank sampah", 320.75),
    ("FAS-044", "12011", "TPA", 100.00),
    ("FAS-045", "12012", "TPS 3R", 920.30),
    ("FAS-046", "12021", "TPS 3R", 180.00),
    ("FAS-047", "13011", "TPA", 1500.00),
    ("FAS-048", "13012", "TPS 3R", 760.00),
    ("FAS-049", "13022", "Bank Sampah", 210.50),
    ("FAS-050", "14011", "TPA", 2000.00),
    ("FAS-051", "14012", "TPS 3R", 650.00),
    ("FAS-052", "14021", "Bank Sampah", 100.00),
    ("FAS-053", "15011", "TPA", 800.00),
    ("FAS-054", "15012", "TPS 3R", 420.00),
    ("FAS-055", "16011", "TPA", 1800.00),
    ("FAS-056", "16012", "TPS 3R", 540.00),
    ("FAS-057", "16021", "Bank Sampah", 290.80),
    ("FAS-058", "17011", "TPA", 950.00),
    ("FAS-059", "17012", "TPS 3R", 380.00),
    ("FAS-060", "18011", "TPA", 600.00),
    ("FAS-061", "18012", "bank sampah", 150.00),
    ("FAS-062", "19011", "TPA", 1700.00),
    ("FAS-063", "19012", "TPS 3R", 490.00),
    ("FAS-064", "19021", "Bank Sampah", 220.00),
    ("FAS-065", "20011", "TPA", 2200.00),
    ("FAS-066", "20012", "TPS 3R", 100.00),
    ("FAS-067", "20021", "Bank Sampah", 180.75),
    ("FAS-068", "21011", "TPA", 750.00),
    ("FAS-069", "21012", "TPS 3R", 310.00),
    ("FAS-070", "22011", "TPA", 1100.00),
    ("FAS-071", "22012", "TPS 3R", 480.00),
    ("FAS-072", "22021", "Bank Sampah", 195.00),
    ("FAS-073", "23011", "TPA", 1600.00),
    ("FAS-074", "23012", "TPS 3R", 720.00),
    ("FAS-075", "23021", "TPS 3R", 260.00),
]

UDARA_STATIONS = [
    ("ST-003", "02012"),
    ("ST-004", "04032"),
    ("ST-005", "01041"),
    ("ST-011", "01014"),
    ("ST-013", "09031"),
    ("ST-014", "09022"),
    ("ST-016", "07052"),
    ("ST-017", "04011"),
    ("ST-018", "09041"),
    ("ST-020", "04021"),
    ("ST-022", "09042"),
    ("ST-024", "05012"),
    ("ST-025", "07013"),
    ("ST-026", "01011"),
    ("ST-027", "05052"),
    ("ST-042", "09032"),
    ("ST-052", "11012"),
    ("ST-054", "12011"),
    ("ST-056", "12013"),
    ("ST-058", "13012"),
    ("ST-060", "14021"),
    ("ST-061", "14022"),
    ("ST-063", "15012"),
    ("ST-065", "16012"),
    ("ST-067", "17011"),
    ("ST-070", "18021"),
    ("ST-071", "19011"),
    ("ST-075", "20012"),
    ("ST-076", "20022"),
    ("ST-077", "21011"),
    ("ST-079", "22011"),
    ("ST-083", "23012"),
    ("ST-084", "23021"),
]

# ================== SEASONAL PATTERNS ==================
# Monthly seasonal factors for Aceh (equatorial, but has wet/dry seasons)
# Wet season: Oct-Apr, Dry season: May-Sep
SEASONAL = {
    1:  {"rain": 1.3, "temp": 0.95},  # Wet
    2:  {"rain": 1.2, "temp": 0.95},
    3:  {"rain": 1.2, "temp": 0.97},
    4:  {"rain": 1.1, "temp": 1.0},
    5:  {"rain": 0.8, "temp": 1.02},  # Transition
    6:  {"rain": 0.6, "temp": 1.03},  # Dry
    7:  {"rain": 0.5, "temp": 1.03},
    8:  {"rain": 0.5, "temp": 1.02},
    9:  {"rain": 0.7, "temp": 1.01},  # Transition
    10: {"rain": 1.1, "temp": 1.0},   # Wet starts
    11: {"rain": 1.2, "temp": 0.98},
    12: {"rain": 1.3, "temp": 0.96},
}

def seasonal_factor(month, param_type):
    """Get seasonal multiplier for a parameter type."""
    s = SEASONAL[month]
    if param_type == "ph":
        # pH slightly lower in wet season (more acidic rain)
        return 1.0 - (s["rain"] - 1.0) * 0.05
    elif param_type in ("bod", "cod"):
        # BOD/COD higher in dry season (less dilution, more concentration)
        return 1.0 + (1.0 - s["rain"]) * 0.4
    elif param_type == "tss":
        # TSS higher in wet season (erosion, runoff)
        return s["rain"]
    elif param_type == "pm10":
        # PM10 higher in dry season (dust, less rain washout)
        return 1.0 + (1.0 - s["rain"]) * 0.5
    elif param_type in ("so2", "no2", "co"):
        # Gases slightly higher in dry season
        return 1.0 + (1.0 - s["rain"]) * 0.3
    elif param_type == "o3":
        # O3 higher in dry season (more sunlight)
        return 1.0 + (1.0 - s["rain"]) * 0.4
    return 1.0

def random_date_in_month(year, month):
    """Generate random datetime within a month."""
    start = datetime(year, month, 1)
    if month == 12:
        end = datetime(year + 1, 1, 1) - timedelta(seconds=1)
    else:
        end = datetime(year, month + 1, 1) - timedelta(seconds=1)
    # Random day and time (business hours 8-16)
    random_days = random.randint(0, (end - start).days)
    random_hour = random.randint(8, 16)
    random_minute = random.randint(0, 59)
    return start + timedelta(days=random_days, hours=random_hour, minutes=random_minute)

def format_date(dt):
    """Format as DD-MM-YYYY HH:MM (matching existing data format)."""
    return dt.strftime("%d-%m-%Y %H:%M")

def determine_status_mutu(ph, bod, cod, tss):
    """Determine water quality status based on PP 22/2021 Class II standards.
    Returns 4 standard categories:
    - Memenuhi Baku Mutu: 0 parameter melanggar
    - Cemar Ringan: 1 parameter melanggar
    - Cemar Sedang: 2 parameter melanggar
    - Cemar Berat: 3-4 parameter melanggar
    """
    # Class II: pH 6-9, BOD <= 3, COD <= 25, TSS <= 50
    violations = 0
    if ph < 6 or ph > 9: violations += 1
    if bod > 3: violations += 1
    if cod > 25: violations += 1
    if tss > 50: violations += 1
    
    if violations == 0: return "Memenuhi Baku Mutu"
    elif violations == 1: return "Cemar Ringan"
    elif violations == 2: return "Cemar Sedang"
    else: return "Cemar Berat"

def determine_kategori_ispu(pm10, so2, co, o3, no2):
    """Simplified ISPU calculation - return category based on worst parameter."""
    # Simplified: use PM10 as primary indicator
    if pm10 <= 50: return "Baik"
    elif pm10 <= 150: return "Sedang"
    elif pm10 <= 350: return "Tidak Sehat"
    elif pm10 <= 420: return "Sangat Tidak Sehat"
    else: return "Berbahaya"

def generate_waste_data():
    """Generate waste generation data for all 36 months."""
    conn = pymysql.connect(**MYSQL_CONN)
    try:
        with conn.cursor() as cursor:
            # Clear existing data
            cursor.execute("TRUNCATE TABLE timbulan_sampah")
            
            record_num = 1
            for year in range(2024, 2027):
                for month in range(1, 13):
                    for facility_id, desa_id, facility_type, base_capacity in SAMPAH_FACILITIES:
                        # 1-2 reports per month per facility
                        num_reports = random.choices([1, 2], weights=[0.7, 0.3])[0]
                        for i in range(num_reports):
                            dt = random_date_in_month(year, month)
                            
                            # Seasonal waste variation: more in wet season (flooding brings waste), holidays
                            seasonal_mult = seasonal_factor(month, "tss")  # reuse rain factor
                            # Holiday spikes: Dec (Christmas), Jan (New Year), Apr (Eid approx), Jun (school break)
                            holiday_mult = 1.0
                            if month in [12, 1, 4, 6]:
                                holiday_mult = 1.15 + random.uniform(0, 0.1)
                            
                            # Base volume varies by facility type and capacity
                            if facility_type in ("TPA", "tpa"):
                                base_volume = base_capacity * 0.3  # TPA handles more
                            elif facility_type.lower() in ("bank sampah", "bank sampah"):
                                base_volume = base_capacity * 0.15  # Bank sampah handles less
                            else:  # TPS 3R
                                base_volume = base_capacity * 0.25
                            
                            volume = round(base_volume * seasonal_mult * holiday_mult * random.uniform(0.7, 1.3), 2)
                            volume = max(0.1, volume)
                            
                            # Dominant waste type
                            waste_types = ["Organik", "Anorganik", "B3", "Campuran"]
                            waste_weights = [0.45, 0.35, 0.05, 0.15]
                            jenis_sampah_dominan = random.choices(waste_types, weights=waste_weights)[0]
                            
                            # Source system
                            source_systems = ["SIPERTA", "Manual", "Aplikasi Desa", "Laporan Warga"]
                            source_weights = [0.5, 0.2, 0.2, 0.1]
                            sumber_sistem = random.choices(source_systems, weights=source_weights)[0]
                            
                            id_laporan = f"TS-{record_num:06d}"
                            record_num += 1
                            
                            # Format date as YYYY-MM-DD for timbulan_sampah (matching existing)
                            date_str = dt.strftime("%Y-%m-%d")
                            
                            cursor.execute("""
                                INSERT INTO timbulan_sampah 
                                (id_laporan, id_fasilitas, tanggal_lapor, volume_masuk_ton, 
                                 jenis_sampah_dominan, sumber_sistem)
                                VALUES (%s, %s, %s, %s, %s, %s)
                            """, (id_laporan, facility_id, date_str, volume,
                                  jenis_sampah_dominan, sumber_sistem))
            
            conn.commit()
            print(f"Generated {record_num - 1} waste generation records")
    finally:
        conn.close()

def generate_water_data():
    """Generate water quality data for all 36 months."""
    conn = pymysql.connect(**MYSQL_CONN)
    try:
        with conn.cursor() as cursor:
            # Clear existing data
            cursor.execute("TRUNCATE TABLE kualitas_air_sungai")
            
            sample_num = 1
            for year in range(2024, 2027):
                for month in range(1, 13):
                    for station_id, desa_id, river_name in AIR_STATIONS:
                        # 1-2 samples per month per station
                        num_samples = random.choices([1, 2], weights=[0.6, 0.4])[0]
                        for i in range(num_samples):
                            dt = random_date_in_month(year, month)
                            
                            # Base values with station-specific variation
                            base_ph = 7.2 + random.uniform(-0.3, 0.3)
                            base_bod = 2.5 + random.uniform(-0.5, 1.0)
                            base_cod = 15 + random.uniform(-3, 8)
                            base_tss = 25 + random.uniform(-8, 15)
                            
                            # Apply seasonal factors
                            ph = round(base_ph * seasonal_factor(month, "ph") + random.uniform(-0.15, 0.15), 2)
                            ph = max(5.5, min(9.5, ph))  # Clamp
                            
                            bod = round(base_bod * seasonal_factor(month, "bod") + random.uniform(-0.3, 0.3), 2)
                            bod = max(0.5, bod)
                            
                            cod = round(base_cod * seasonal_factor(month, "cod") + random.uniform(-2, 2), 2)
                            cod = max(5, cod)
                            
                            tss = round(base_tss * seasonal_factor(month, "tss") + random.uniform(-3, 3), 2)
                            tss = max(5, tss)
                            
                            status = determine_status_mutu(ph, bod, cod, tss)
                            
                            id_sampel = f"AS-{sample_num:06d}"
                            sample_num += 1
                            
                            cursor.execute("""
                                INSERT INTO kualitas_air_sungai 
                                (id_sampel, id_stasiun, nama_sungai, waktu_pengambilan, ph_air, bod_mg_l, cod_mg_l, tss_mg_l, status_mutu)
                                VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)
                            """, (id_sampel, station_id, river_name, format_date(dt), ph, bod, cod, tss, status))
            
            conn.commit()
            print(f"Generated {sample_num - 1} water quality records")
    finally:
        conn.close()

def generate_air_data():
    """Generate air quality data for all 36 months."""
    conn = pymysql.connect(**MYSQL_CONN)
    try:
        with conn.cursor() as cursor:
            # Clear existing data
            cursor.execute("TRUNCATE TABLE kualitas_udara")
            
            record_num = 1
            for year in range(2024, 2027):
                for month in range(1, 13):
                    for station_id, desa_id in UDARA_STATIONS:
                        # 1-2 samples per month per station
                        num_samples = random.choices([1, 2], weights=[0.6, 0.4])[0]
                        for i in range(num_samples):
                            dt = random_date_in_month(year, month)
                            
                            # Base values
                            base_pm10 = 45 + random.uniform(-10, 15)
                            base_so2 = 12 + random.uniform(-3, 5)
                            base_co = 1.5 + random.uniform(-0.5, 1.0)
                            base_o3 = 25 + random.uniform(-5, 10)
                            base_no2 = 18 + random.uniform(-4, 6)
                            
                            # Apply seasonal factors
                            pm10 = round(base_pm10 * seasonal_factor(month, "pm10") + random.uniform(-3, 3), 2)
                            pm10 = max(10, pm10)
                            
                            so2 = round(base_so2 * seasonal_factor(month, "so2") + random.uniform(-1, 1), 2)
                            so2 = max(2, so2)
                            
                            co = round(base_co * seasonal_factor(month, "co") + random.uniform(-0.2, 0.2), 2)
                            co = max(0.3, co)
                            
                            o3 = round(base_o3 * seasonal_factor(month, "o3") + random.uniform(-2, 2), 2)
                            o3 = max(5, o3)
                            
                            no2 = round(base_no2 * seasonal_factor(month, "no2") + random.uniform(-1.5, 1.5), 2)
                            no2 = max(5, no2)
                            
                            kategori = determine_kategori_ispu(pm10, so2, co, o3, no2)
                            
                            id_record = f"AU-{record_num:06d}"
                            record_num += 1
                            
                            cursor.execute("""
                                INSERT INTO kualitas_udara 
                                (id_record, id_stasiun, waktu_pengukuran, pm10, so2, co, o3, no2, kategori_ispu)
                                VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)
                            """, (id_record, station_id, format_date(dt), pm10, so2, co, o3, no2, kategori))
            
            conn.commit()
            print(f"Generated {record_num - 1} air quality records")
    finally:
        conn.close()

def verify_data():
    """Verify generated data covers all 36 months."""
    conn = pymysql.connect(**MYSQL_CONN)
    try:
        with conn.cursor() as cursor:
            # Water
            cursor.execute("""
                SELECT YEAR(STR_TO_DATE(waktu_pengambilan, '%d-%m-%Y %H:%i')) as yr,
                       MONTH(STR_TO_DATE(waktu_pengambilan, '%d-%m-%Y %H:%i')) as mn,
                       COUNT(*) as cnt
                FROM kualitas_air_sungai
                GROUP BY yr, mn ORDER BY yr, mn
            """)
            water_months = cursor.fetchall()
            print("\n=== WATER QUALITY BY MONTH ===")
            for r in water_months:
                print(f"  {r[0]}-{r[1]:02d}: {r[2]} records")
            
            # Air
            cursor.execute("""
                SELECT YEAR(STR_TO_DATE(waktu_pengukuran, '%d-%m-%Y %H:%i')) as yr,
                       MONTH(STR_TO_DATE(waktu_pengukuran, '%d-%m-%Y %H:%i')) as mn,
                       COUNT(*) as cnt
                FROM kualitas_udara
                GROUP BY yr, mn ORDER BY yr, mn
            """)
            air_months = cursor.fetchall()
            print("\n=== AIR QUALITY BY MONTH ===")
            for r in air_months:
                print(f"  {r[0]}-{r[1]:02d}: {r[2]} records")
            
            # Waste
            cursor.execute("""
                SELECT YEAR(STR_TO_DATE(tanggal_lapor, '%Y-%m-%d')) as yr,
                       MONTH(STR_TO_DATE(tanggal_lapor, '%Y-%m-%d')) as mn,
                       COUNT(*) as cnt
                FROM timbulan_sampah
                GROUP BY yr, mn ORDER BY yr, mn
            """)
            waste_months = cursor.fetchall()
            print("\n=== WASTE GENERATION BY MONTH ===")
            for r in waste_months:
                print(f"  {r[0]}-{r[1]:02d}: {r[2]} records")
            
            # Station coverage check
            cursor.execute("""
                SELECT id_stasiun, COUNT(DISTINCT CONCAT(YEAR(STR_TO_DATE(waktu_pengambilan, '%d-%m-%Y %H:%i')), '-', MONTH(STR_TO_DATE(waktu_pengambilan, '%d-%m-%Y %H:%i')))) as months_covered
                FROM kualitas_air_sungai
                GROUP BY id_stasiun
                HAVING months_covered < 36
            """)
            incomplete_water = cursor.fetchall()
            print(f"\nWater stations with <36 months: {len(incomplete_water)}")
            
            cursor.execute("""
                SELECT id_stasiun, COUNT(DISTINCT CONCAT(YEAR(STR_TO_DATE(waktu_pengukuran, '%d-%m-%Y %H:%i')), '-', MONTH(STR_TO_DATE(waktu_pengukuran, '%d-%m-%Y %H:%i')))) as months_covered
                FROM kualitas_udara
                GROUP BY id_stasiun
                HAVING months_covered < 36
            """)
            incomplete_air = cursor.fetchall()
            print(f"Air stations with <36 months: {len(incomplete_air)}")
            
            cursor.execute("""
                SELECT id_fasilitas, COUNT(DISTINCT CONCAT(YEAR(STR_TO_DATE(tanggal_lapor, '%Y-%m-%d')), '-', MONTH(STR_TO_DATE(tanggal_lapor, '%Y-%m-%d')))) as months_covered
                FROM timbulan_sampah
                GROUP BY id_fasilitas
                HAVING months_covered < 36
            """)
            incomplete_waste = cursor.fetchall()
            print(f"Waste facilities with <36 months: {len(incomplete_waste)}")
            
    finally:
        conn.close()

if __name__ == "__main__":
    random.seed(42)  # Reproducible
    print("Generating water quality data...")
    generate_water_data()
    print("Generating air quality data...")
    generate_air_data()
    print("Generating waste generation data...")
    generate_waste_data()
    print("Verifying...")
    verify_data()
    print("\nDone!")