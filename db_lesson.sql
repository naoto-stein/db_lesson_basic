CREATE TABLE departments (
    department_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

ALTER TABLE people ADD department_id INT UNSIGNED AFTER email;

INSERT INTO departments (name)
VALUES
('営業'),
('開発'),
('経理'),
('人事'),
('情報システム');

INSERT INTO people (name , department_id)
VALUES
('natsuka', '1'),
('nanaka', '1'),
('nanako', '1'),
('shiori', '2'),
('saya', '2'),
('suzuka', '2'),
('anna', '2'),
('sakina', '3'),
('nagisa', '4'),
('karen', '5');

INSERT INTO reports (person_id, content)
VALUES
(1, '1月の目標を達成しました。'),
(2, '2月の目標を達成しました。'),
(3, '3月の目標を達成しました。'),
(4, '4月の目標を達成しました。'),
(5, '5月の目標を達成しました。'),
(6, '6月の目標を達成しました。'),
(6, '7月の目標を達成しました。'),
(6, '8月の目標を達成しました。'),
(6, '9月の目標を達成しました。'),
(6, '10月の目標を達成しました。');

UPDATE people
SET department_id = 1
WHERE department_id IS NULL;

SELECT
  name,
  age
FROM
  people
WHERE
  gender = 1
ORDER BY
  age DESC;

peopleテーブル内のdepartment_idカラムが1で作成された順番（昇順）で`name`, `email`, `age`のレコードを習得するSQL文

SELECT
  name
FROM
  people
WHERE
  (gender = 2 AND age BETWEEN 20 AND 29)
  OR
  (gender =  AND age BETWEEN 40 AND 49);

  SELECT
  name,
  age
FROM
  people
WHERE
  department_id = 1
ORDER BY
  age ASC;

  SELECT
  AVG(age) AS average_age
FROM
  people
WHERE
  department_id = 2
  AND gender = 2;

SELECT
  p.name,
  d.name AS department_name,
  r.content
FROM
  people AS p
INNER JOIN
  departments AS d
  ON p.department_id = d.department_id
INNER JOIN
  reports AS r
  ON p.person_id = r.person_id;

SELECT
  p.name
FROM
  people AS p
LEFT JOIN
  reports AS r
  ON p.person_id = r.person_id
WHERE
  r.person_id IS NULL;
  