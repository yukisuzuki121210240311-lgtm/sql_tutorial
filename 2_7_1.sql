-- 2.7 集約関数

-- 最低気温の最大値
SELECT max(temp_lo) AS max_low_temp
FROM weather;

-- city ごとの最低気温の最大値
SELECT
    city,
    max(temp_lo) AS max_low_temp
FROM weather
GROUP BY city;

-- city ごとの平均気温（(lo+hi)/2）の平均
SELECT
    city,
    avg((temp_lo + temp_hi) / 2.0) AS avg_temp
FROM weather
GROUP BY city;

-- 行数を数える（全体）
SELECT count(*) AS total_rows
FROM weather;

-- 雨が降った日の件数
SELECT count(*) AS rainy_days
FROM weather
WHERE prcp > 0.0;

-- HAVING 句の例：max(temp_lo) が 40 未満の都市
SELECT
    city,
    max(temp_lo) AS max_low_temp
FROM weather
GROUP BY city
HAVING max(temp_lo) < 40;
