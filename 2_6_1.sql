-- 2.6 テーブル間を結合

-- 内部結合の基本形（JOIN ... ON）
SELECT *
FROM weather
JOIN cities
    ON weather.city = cities.name;

-- 必要な列だけを取り出す結合
SELECT
    weather.city,
    weather.temp_lo,
    weather.temp_hi,
    weather.prcp,
    weather.date,
    cities.location
FROM weather
JOIN cities
    ON weather.city = cities.name;

-- 古い書き方（FROM に複数テーブル、WHERE で結合条件）
SELECT *
FROM weather, cities
WHERE weather.city = cities.name;

-- 左外部結合（LEFT OUTER JOIN）
SELECT *
FROM weather
LEFT OUTER JOIN cities
    ON weather.city = cities.name;

-- 自己結合（天気の範囲を比較する例）
SELECT
    w1.city,
    w1.temp_lo AS low1,
    w1.temp_hi AS high1,
    w2.city,
    w2.temp_lo AS low2,
    w2.temp_hi AS high2
FROM weather w1
JOIN weather w2
    ON w1.temp_lo < w2.temp_lo
   AND w1.temp_hi > w2.temp_hi;
