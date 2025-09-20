DROP TABLE IF EXISTS class_schedule;
DROP TABLE IF EXISTS class;
DROP TABLE IF EXISTS subject;
DROP TABLE IF EXISTS professor;
DROP TABLE IF EXISTS room;
DROP TABLE IF EXISTS building;

CREATE TABLE professor (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(120) NOT NULL
);

CREATE TABLE subject (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(120) NOT NULL,
  taught_by INT NOT NULL,
  FOREIGN KEY (taught_by) REFERENCES professor(id)
);

CREATE TABLE class (
  id INT AUTO_INCREMENT PRIMARY KEY,
  subject_id INT NOT NULL,
  year INT NOT NULL,
  semester INT NOT NULL,
  code VARCHAR(20) NOT NULL,
  FOREIGN KEY (subject_id) REFERENCES subject(id)
);

CREATE TABLE building (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL
);

CREATE TABLE room (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50) NOT NULL,
  building_id INT NOT NULL,
  FOREIGN KEY (building_id) REFERENCES building(id)
);

CREATE TABLE class_schedule (
  id INT AUTO_INCREMENT PRIMARY KEY,
  class_id INT NOT NULL,
  room_id INT NOT NULL,
  day_of_week INT NOT NULL,
  start_time TIME NOT NULL,
  end_time   TIME NOT NULL,
  FOREIGN KEY (class_id) REFERENCES class(id),
  FOREIGN KEY (room_id)   REFERENCES room(id),
  CHECK (start_time < end_time)
);

CREATE INDEX idx_cs_room_day_start ON class_schedule(room_id, day_of_week, start_time);
CREATE INDEX idx_class_subject ON class(subject_id);
CREATE INDEX idx_subject_prof ON subject(taught_by);
