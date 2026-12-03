-- Quy tắc chất lượng CaseCo · vox
-- Chạy trước các bước 01–04 với python -m labkit --chay-luat.
-- Mỗi truy vấn trả số bản ghi vi phạm. Khóa trùng đếm số bản ghi thừa.

-- DQ-R01 | Hợp lệ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*)
FROM chuyen_di
WHERE typeof(gia_cuoc_vnd) = 'integer' AND gia_cuoc_vnd < 0;

-- DQ-R02 | Đầy đủ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh' AND gia_cuoc_vnd IS NULL;

-- DQ-R03 | Hợp lệ | chuyen_di.trang_thai
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai IS NULL OR trang_thai NOT IN ('hoan_thanh', 'huy');

-- DQ-R04 | Nhất quán | chuyen_di.trang_thai
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND (
    strftime('%Y-%m-%d %H:%M', ket_thuc_luc, '+0 minutes') IS NULL
    OR strftime('%Y-%m-%d %H:%M', ket_thuc_luc, '+0 minutes') <> ket_thuc_luc
  );

-- DQ-R05 | Đầy đủ | chuyen_di.tai_xe_id
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND (tai_xe_id IS NULL OR TRIM(tai_xe_id) = '');

-- DQ-R06 | Hợp lệ | chuyen_di.tai_xe_id
SELECT COUNT(*)
FROM chuyen_di
WHERE tai_xe_id IS NOT NULL
  AND tai_xe_id NOT GLOB 'TX[0-9][0-9][0-9][0-9]';

-- DQ-R07 | Hợp lệ | chuyen_di.kenh
SELECT COUNT(*)
FROM chuyen_di
WHERE kenh IS NULL OR kenh NOT IN ('ung_dung', 'doi_tac', 'doanh_nghiep');

-- DQ-R08 | Hợp lệ | thanh_toan.don_vi
SELECT COUNT(*)
FROM thanh_toan
WHERE don_vi IS NULL OR don_vi <> 'VND';

-- DQ-R09 | Nhất quán | thanh_toan.so_tien
WITH thanh_toan_vnd AS (
    SELECT chuyen_id, SUM(so_tien) AS tong_vnd
    FROM thanh_toan
    WHERE trang_thai = 'thanh_cong'
    GROUP BY chuyen_id
    HAVING COUNT(*) = SUM(CASE
        WHEN don_vi = 'VND' AND typeof(so_tien) = 'integer' AND so_tien >= 0
        THEN 1 ELSE 0 END)
),
chuyen_khong_trung AS (
    SELECT chuyen_id
    FROM chuyen_di
    GROUP BY chuyen_id
    HAVING COUNT(*) = 1
)
SELECT COUNT(*)
FROM thanh_toan_vnd AS t
JOIN chuyen_khong_trung AS k ON k.chuyen_id = t.chuyen_id
JOIN chuyen_di AS c ON c.chuyen_id = k.chuyen_id
WHERE c.trang_thai = 'hoan_thanh'
  AND typeof(c.gia_cuoc_vnd) = 'integer'
  AND c.gia_cuoc_vnd >= 5000
  AND COALESCE(TRIM(c.ma_khuyen_mai), '') = ''
  AND ABS(t.tong_vnd - c.gia_cuoc_vnd) > 1000;

-- DQ-R10 | Duy nhất | chuyen_di.chuyen_id
SELECT COALESCE(SUM(so_ban_ghi - 1), 0)
FROM (
    SELECT COUNT(*) AS so_ban_ghi
    FROM chuyen_di
    WHERE chuyen_id IS NOT NULL
    GROUP BY chuyen_id
    HAVING COUNT(*) > 1
);

-- DQ-R11 | Nhất quán | chuyen_di.ket_thuc_luc
SELECT COUNT(*)
FROM chuyen_di
WHERE julianday(ket_thuc_luc) < julianday(dat_luc);

-- DQ-R12 | Kịp thời | chuyen_di.ghi_nhan_luc
SELECT COUNT(*)
FROM chuyen_di
WHERE CAST(strftime('%s', ghi_nhan_luc) AS INTEGER)
      - CAST(strftime('%s', CASE
          WHEN trang_thai = 'huy' THEN COALESCE(ket_thuc_luc, dat_luc)
          ELSE ket_thuc_luc
        END) AS INTEGER) > 2 * 3600;

-- DQ-R13 | Kịp thời | chuyen_di.ket_thuc_luc
SELECT COUNT(*)
FROM chuyen_di
WHERE julianday(ket_thuc_luc) > julianday(:ngay_trich);

-- DQ-R14 | Chính xác | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND typeof(gia_cuoc_vnd) = 'integer'
  AND gia_cuoc_vnd > 0 AND gia_cuoc_vnd < 5000
  AND COALESCE(TRIM(ma_khuyen_mai), '') = '';

-- DQ-R15 | Hợp lệ | thanh_toan.so_tien
SELECT COUNT(*)
FROM thanh_toan
WHERE trang_thai = 'thanh_cong'
  AND (typeof(so_tien) <> 'integer' OR so_tien < 0);

-- DQ-R16 | Nhất quán | thanh_toan.chuyen_id
SELECT COUNT(*)
FROM thanh_toan AS t
WHERE t.trang_thai = 'thanh_cong'
  AND NOT EXISTS (SELECT 1 FROM chuyen_di AS c WHERE c.chuyen_id = t.chuyen_id);

-- DQ-R17 | Hợp lệ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*)
FROM chuyen_di
WHERE gia_cuoc_vnd IS NOT NULL AND typeof(gia_cuoc_vnd) <> 'integer';
