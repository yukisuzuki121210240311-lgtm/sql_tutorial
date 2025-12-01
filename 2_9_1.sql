-- 2.9 削除

-- 特定の都市の行を削除する例
DELETE FROM weather
WHERE city = 'Hayward';

-- 削除結果を確認
SELECT *
FROM weather;
