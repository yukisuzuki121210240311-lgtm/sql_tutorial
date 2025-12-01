-- 2.8 更新

-- Hayward の気温データを少し補正する例
UPDATE weather
SET
    temp_lo = temp_lo - 2,
    temp_hi = temp_hi - 2
WHERE city = 'Hayward';

-- 更新結果を確認
SELECT *
FROM weather
WHERE city = 'Hayward';
