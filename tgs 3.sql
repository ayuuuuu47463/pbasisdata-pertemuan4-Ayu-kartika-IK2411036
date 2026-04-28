
DELIMITER //

-- ===============================
-- 1. PROCEDURE: tampilkan_produk
-- ===============================
CREATE PROCEDURE tampilkan_produk()
BEGIN
    SELECT 
        id_produk,
        nama_produk,
        stok,
        CASE 
            WHEN stok > 10 THEN 'Stok Banyak'
            WHEN stok > 0 THEN 'Stok Sedikit'
            ELSE 'Stok Habis'
        END AS status_stok
    FROM produk;
END //

-- ===============================
-- 2. PROCEDURE: hitung_diskon
-- ===============================
CREATE PROCEDURE hitung_diskon(IN p_total_belanja DECIMAL(10,2))
BEGIN
    DECLARE v_persen VARCHAR(10);
    DECLARE v_diskon DECIMAL(10,2);
    DECLARE v_total_bayar DECIMAL(10,2);

    IF p_total_belanja >= 500000 THEN
        SET v_persen = '10%';
        SET v_diskon = p_total_belanja * 0.10;
    ELSE
        SET v_persen = '5%';
        SET v_diskon = p_total_belanja * 0.05;
    END IF;

    SET v_total_bayar = p_total_belanja - v_diskon;

    SELECT 
        p_total_belanja AS total_belanja,
        v_persen AS persentase_diskon,
        v_diskon AS jumlah_diskon,
        v_total_bayar AS total_bayar;
END //

-- ===============================
-- 3. PROCEDURE: cek_predikat_mahasiswa
-- ===============================
CREATE PROCEDURE cek_predikat_mahasiswa(IN p_nilai INT)
BEGIN
    DECLARE v_predikat VARCHAR(50);
    DECLARE v_status VARCHAR(20);

    IF p_nilai >= 85 THEN
        SET v_predikat = 'Memuaskan';
    ELSEIF p_nilai >= 75 THEN
        SET v_predikat = 'Baik';
    ELSEIF p_nilai >= 60 THEN
        SET v_predikat = 'Cukup';
    ELSE
        SET v_predikat = 'Kurang';
    END IF;

    IF p_nilai >= 75 THEN
        SET v_status = 'Lulus';
    ELSE
        SET v_status = 'Tidak Lulus';
    END IF;

    SELECT 
        p_nilai AS nilai,
        v_predikat AS predikat,
        v_status AS status;
END //

DELIMITER ;