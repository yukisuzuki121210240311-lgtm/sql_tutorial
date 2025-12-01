-- 3.2 ビュー

-- 寒い日だけを集めたビュー
CREATE VIEW cold_days AS
    SELECT
        city,
        temp_lo,
        temp_hi,
        prcp,
        date
    FROM weather
    WHERE temp_lo < 40;

-- ビューを使った問い合わせ
SELECT *
FROM cold_days
ORDER BY date, city;

-- ビューと他テーブルの結合
SELECT
    c.city,
    c.temp_lo,
    c.temp_hi,
    c.prcp,
    c.date,
    s.location
FROM cold_days c
JOIN cities s
    ON c.city = s.name;
