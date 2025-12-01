-- 2.5 テーブルへの問い合わせ

-- weather テーブルの全行・全列
SELECT * FROM weather;

-- 特定の列だけ取り出す例
SELECT city, temp_lo, temp_hi, date
FROM weather;

-- 計算列（平均気温）を追加して表示する例
SELECT
    city,
    (temp_lo + temp_hi) / 2.0 AS temp_avg,
    date
FROM weather;

-- 条件付きの問い合わせ（WHERE）
SELECT *
FROM weather
WHERE city = 'San Francisco';

-- 複数条件（AND）
SELECT *
FROM weather
WHERE city = 'San Francisco'
  AND prcp > 0.0;

-- ORDER BY の例（都市名でソート）
SELECT *
FROM weather
ORDER BY city, date;

-- DISTINCT の例（重複しない都市名の一覧）
SELECT DISTINCT city
FROM weather
ORDER BY city;
