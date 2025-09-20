INSERT INTO professor (name) VALUES ('Prof. A'), ('Prof. B');
INSERT INTO subject (name, taught_by) VALUES ('Cálculo I', 1), ('Álgebra', 2);
INSERT INTO class (subject_id, year, semester, code) VALUES (1, 2025, 1, 'T1'), (2, 2025, 1, 'T1');
INSERT INTO building (name) VALUES ('Prédio A');
INSERT INTO room (name, building_id) VALUES ('Sala 101', 1), ('Sala 102', 1);
INSERT INTO class_schedule (class_id, room_id, day_of_week, start_time, end_time) VALUES
  (1, 1, 1, '08:00', '10:00'),
  (2, 1, 1, '11:00', '12:30'),
  (2, 2, 1, '09:00', '10:00');
