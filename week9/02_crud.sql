USE wst_lib;

INSERT INTO members (name) VALUES
  ('Mariah Deborah'),
  ('Ian Quiruz');

INSERT INTO loans (member_id, book_title, due_date) VALUES
  (1, 'Clean Code',                 '2026-12-10'),
  (1, 'The Pragmatic Programmer',   '2026-12-15'),
  (2, 'Database System Concepts',   '2026-12-12');

SELECT id, book_title, due_date
FROM loans
WHERE member_id = 1;

UPDATE loans
SET due_date = '2026-12-20'
WHERE id = 1;

DELETE FROM loans
WHERE id = 2;

SELECT m.name, l.book_title, l.due_date
FROM members AS m
JOIN loans   AS l ON l.member_id = m.id
ORDER BY m.name, l.due_date;
