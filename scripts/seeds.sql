-- INSERT INTO world_cups (id, name, year, host_country)
-- VALUES ('wc_2022', 'World Cup Qatar', 2022, 'Qatar');
-- INSERT INTO matches (id, world_cup_id, date_time, home_team, away_team, home_score, away_score)
-- VALUES
-- ('1', 'wc_2022', '2022-11-20T15:00:00Z', 'Qatar', 'Ecuador', 0, 2),
-- ('2', 'wc_2022', '2022-11-21T13:00:00Z', 'England', 'Iran', 6, 2),
-- ('3', 'wc_2022', '2022-11-21T16:00:00Z', 'Senegal', 'Netherlands', 0, 2),
-- ('4', 'wc_2022', '2022-11-21T19:00:00Z', 'USA', 'Wales', 1, 1),
-- ('5', 'wc_2022', '2022-11-22T10:00:00Z', 'Argentina', 'Saudi Arabia', 1, 2),
-- ('6', 'wc_2022', '2022-11-22T13:00:00Z', 'Denmark', 'Tunisia', 0, 0),
-- ('7', 'wc_2022', '2022-11-22T16:00:00Z', 'Mexico', 'Poland', 0, 0),
-- ('8', 'wc_2022', '2022-11-22T19:00:00Z', 'France', 'Australia', 4, 1),
-- ('9', 'wc_2022', '2022-11-23T10:00:00Z', 'Morocco', 'Croatia', 0, 0),
-- ('10', 'wc_2022', '2022-11-23T13:00:00Z', 'Germany', 'Japan', 1, 2),
-- ('11', 'wc_2022', '2022-11-23T16:00:00Z', 'Spain', 'Costa Rica', 7, 0),
-- ('12', 'wc_2022', '2022-11-23T19:00:00Z', 'Belgium', 'Canada', 1, 0),
-- ('13', 'wc_2022', '2022-11-24T10:00:00Z', 'Switzerland', 'Cameroon', 1, 0),
-- ('14', 'wc_2022', '2022-11-24T13:00:00Z', 'Uruguay', 'South Korea', 0, 0),
-- ('15', 'wc_2022', '2022-11-24T16:00:00Z', 'Portugal', 'Ghana', 3, 2),
-- ('16', 'wc_2022', '2022-11-24T19:00:00Z', 'Brazil', 'Serbia', 2, 0);

INSERT INTO predictions (match_id, user_name, home_score, away_score)
VALUES
('1', 'Diego', 0, 2),
('1', 'Laura', 1, 2),
('2', 'Diego', 3, 1),
('2', 'Laura', 2, 0),
('3', 'Diego', 0, 1),
('3', 'Laura', 1, 1),
('4', 'Diego', 2, 1),
('4', 'Laura', 1, 1),
('5', 'Diego', 2, 0),
('5', 'Laura', 1, 1),
('6', 'Diego', 1, 0),
('6', 'Laura', 0, 0),
('8', 'Diego', 3, 1),
('8', 'Laura', 2, 1),
('9', 'Diego', 0, 0),
('9', 'Laura', 1, 0),
('10', 'Diego', 2, 1),
('10', 'Laura', 1, 2);

-- INSERT INTO world_cups (id, name, year, host_country)
-- VALUES ('wc_2026', 'FIFA World Cup 2026', 2026, 'USA, Mexico, Canada');

-- INSERT INTO matches (id, world_cup_id, date_time, home_team, away_team, home_score, away_score) VALUES
-- ('m2026_001','wc_2026','2026-06-11T20:00:00','México','Canadá',NULL,NULL),
-- ('m2026_002','wc_2026','2026-06-12T18:00:00','Estados Unidos','Japón',NULL,NULL),
-- ('m2026_003','wc_2026','2026-06-12T21:00:00','Brasil','Suiza',NULL,NULL),
-- ('m2026_004','wc_2026','2026-06-13T18:00:00','Argentina','Marruecos',NULL,NULL),
-- ('m2026_005','wc_2026','2026-06-13T21:00:00','Francia','Senegal',NULL,NULL),
-- ('m2026_006','wc_2026','2026-06-14T18:00:00','Alemania','Dinamarca',NULL,NULL),
-- ('m2026_007','wc_2026','2026-06-14T21:00:00','España','Uruguay',NULL,NULL),
-- ('m2026_008','wc_2026','2026-06-15T18:00:00','Inglaterra','Serbia',NULL,NULL),
-- ('m2026_009','wc_2026','2026-06-15T21:00:00','Portugal','Ghana',NULL,NULL),
-- ('m2026_010','wc_2026','2026-06-16T18:00:00','Italia','Corea del Sur',NULL,NULL),
-- ('m2026_011','wc_2026','2026-06-16T21:00:00','Países Bajos','Ecuador',NULL,NULL),
-- ('m2026_012','wc_2026','2026-06-17T18:00:00','Bélgica','Croacia',NULL,NULL),
-- ('m2026_013','wc_2026','2026-06-17T21:00:00','Colombia','Nigeria',NULL,NULL),
-- ('m2026_014','wc_2026','2026-06-18T18:00:00','Chile','Australia',NULL,NULL),
-- ('m2026_015','wc_2026','2026-06-18T21:00:00','Polonia','Irán',NULL,NULL),
-- ('m2026_016','wc_2026','2026-06-19T18:00:00','Suecia','Costa Rica',NULL,NULL),
-- ('m2026_017','wc_2026','2026-06-19T21:00:00','Perú','Camerún',NULL,NULL),
-- ('m2026_018','wc_2026','2026-06-20T18:00:00','Turquía','Arabia Saudita',NULL,NULL),
-- ('m2026_019','wc_2026','2026-06-20T21:00:00','Noruega','Ucrania',NULL,NULL),
-- ('m2026_020','wc_2026','2026-06-21T18:00:00','Argentina','Dinamarca',NULL,NULL),
-- ('m2026_021','wc_2026','2026-06-21T21:00:00','Francia','Uruguay',NULL,NULL),
-- ('m2026_022','wc_2026','2026-06-22T18:00:00','Brasil','Serbia',NULL,NULL),
-- ('m2026_023','wc_2026','2026-06-22T21:00:00','Inglaterra','Suiza',NULL,NULL),
-- ('m2026_024','wc_2026','2026-06-23T18:00:00','Alemania','Japón',NULL,NULL),
-- ('m2026_025','wc_2026','2026-06-23T21:00:00','España','Marruecos',NULL,NULL);