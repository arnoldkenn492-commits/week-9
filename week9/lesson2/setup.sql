DROP DATABASE IF EXISTS wst_school;

CREATE DATABASE wst_school
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE wst_school;

CREATE TABLE students (
  id         INT UNSIGNED     NOT NULL AUTO_INCREMENT,
  name       VARCHAR(100)     NOT NULL,
  email      VARCHAR(120)     NOT NULL,   
  year_level TINYINT UNSIGNED NOT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB;

CREATE TABLE subjects (
  id    INT UNSIGNED     NOT NULL AUTO_INCREMENT,
  code  VARCHAR(10)      NOT NULL,
  title VARCHAR(100)     NOT NULL,
  units TINYINT UNSIGNED NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_subjects_code (code)
) ENGINE=InnoDB;

CREATE TABLE enrolments (
  id         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  student_id INT UNSIGNED NOT NULL,
  subject_id INT UNSIGNED NOT NULL,
  grade      DECIMAL(3,2) NULL,           
  PRIMARY KEY (id),
  UNIQUE KEY uq_enrolment (student_id, subject_id),   
  INDEX idx_enrolments_subject (subject_id),
  CONSTRAINT fk_enrol_student
    FOREIGN KEY (student_id) REFERENCES students (id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_enrol_subject
    FOREIGN KEY (subject_id) REFERENCES subjects (id)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

INSERT INTO students (name, email, year_level) VALUES
  ('Miguel Navarro',   'miguel.navarro.demo@gmail.com',   3),
  ('Sofia Aquino',     'sofia.aquino.demo@gmail.com',     2),
  ('Rafael Domingo',   'rafael.domingo.demo@gmail.com',   4),
  ('Camille Bautista', 'camille.bautista.demo@gmail.com', 3),
  ('Lorenzo Pascual',  'lorenzo.pascual.demo@gmail.com',  1),
  ('Patricia Soriano', 'patricia.soriano.demo@gmail.com', 3),
  ('Gabriel Castillo', 'gabriel.castillo.demo@gmail.com', 2),
  ('Angela Manalo',    'angela.manalo.demo@gmail.com',    4),
  ('Nathan Ocampo',    'nathan.ocampo.demo@gmail.com',    1),
  ('Bianca Flores',    'bianca.flores.demo@gmail.com',    2);

INSERT INTO subjects (id, code, title, units) VALUES
  (1, 'IT301', 'Web Systems and Technologies', 3),
  (2, 'IT302', 'Database Management Systems',  3),
  (3, 'IT305', 'Networking',                   4),
  (4, 'GE101', 'Ethics',                       2);

INSERT INTO enrolments (student_id, subject_id, grade) VALUES
  -- IT301: 6 enrolled, 4 graded
  (1, 1, 1.50), (2, 1, 2.00), (3, 1, 1.25), (4, 1, NULL), (6, 1, 2.50), (8, 1, NULL),
  -- IT302: 5 enrolled, 4 graded
  (1, 2, 1.75), (3, 2, NULL), (4, 2, 2.25), (7, 2, 3.00), (8, 2, 1.50),
  -- IT305: 3 enrolled, 2 graded
  (1, 3, 1.25), (6, 3, NULL), (7, 3, 2.00),
  -- GE101: 2 enrolled, 1 graded
  (2, 4, 1.75), (5, 4, NULL);
