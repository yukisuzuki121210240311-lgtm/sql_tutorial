-- 2.4 テーブルに行を挿入

-- 列を省略せず、すべての列に値を与える例
INSERT INTO weather
VALUES ('San Francisco', 46, 50, 0.25, '1994-11-27');

-- 列名を明示する例
INSERT INTO weather (city, temp_lo, temp_hi, prcp, date)
VALUES ('San Francisco', 43, 57, 0.0, '1994-11-29');

-- 列の順番を入れ替えたり、一部の列（prcp）を省略する例
INSERT INTO weather (date, city, temp_hi, temp_lo)
VALUES ('1994-11-29', 'Hayward', 54, 37);

-- point 型の例：都市の位置情報
INSERT INTO cities
VALUES ('San Francisco', '(-194.0, 53.0)');

INSERT INTO cities
VALUES ('Hayward', '(-122.0, 37.0)');
