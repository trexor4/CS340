-- Reset tables if they already exist
DROP TABLE IF EXISTS works_on;
DROP TABLE IF EXISTS project;
DROP TABLE IF EXISTS employee;
DROP TABLE IF EXISTS client;

-- Create tables
CREATE TABLE client (
    id INT(11) AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    CONSTRAINT full_name UNIQUE (first_name, last_name)
);

CREATE TABLE employee (
    id INT(11) AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    email VARCHAR(255) NOT NULL,
    CONSTRAINT full_name UNIQUE (first_name, last_name)
);

CREATE TABLE project (
    id INT(11) AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    comments TEXT,
    cid INT(11),
    CONSTRAINT unique_title UNIQUE (title),
    FOREIGN KEY (cid) REFERENCES client(id)
);

CREATE TABLE works_on (
    pid INT,
    eid INT,
    due_date DATE NOT NULL,
    PRIMARY KEY (pid, eid),
    FOREIGN KEY (pid) REFERENCES project(id),
    FOREIGN KEY (eid) REFERENCES employee(id)
);

-- Insert data
INSERT INTO client (first_name, last_name, email) VALUES
('Sara', 'Smith', 'smiths@hello.com'),
('Miguel', 'Cabrera', 'mc@hello.com'),
('Bo', "Chan'g", 'bochang@hello.com');

INSERT INTO employee (first_name, last_name, start_date, email) VALUES
('Ananya', 'Jaiswal', '2008-04-10', 'ajaiswal@hello.com'),
('Michael', 'Fern', '2015-07-19', 'michaelf@hello.com'),
('Abdul', 'Rehman', '2018-02-27', 'rehman@hello.com');

INSERT INTO project (title, comments, cid) VALUES
('Diamond', 'Should be done by Jan 2019',
 (SELECT id FROM client WHERE first_name = 'Sara' AND last_name = 'Smith')),
("Chan'g", 'Ongoing maintenance',
 (SELECT id FROM client WHERE first_name = 'Bo' AND last_name = "Chan'g")),
('The Robinson Project', NULL,
 (SELECT id FROM client WHERE first_name = 'Miguel' AND last_name = 'Cabrera'));




INSERT INTO works_on (pid, eid, due_date) VALUES
((SELECT id FROM project WHERE title = 'Diamond'),
 (SELECT id FROM employee WHERE first_name = 'Abdul' AND last_name = 'Rehman'),
 '2021-01-01'),
((SELECT id FROM project WHERE title = "Chan'g"),
 (SELECT id FROM employee WHERE first_name = 'Ananya' AND last_name = 'Jaiswal'),
 '2020-11-19'),
((SELECT id FROM project WHERE title = 'The Robinson Project'),
  (SELECT id FROM employee WHERE first_name = 'Michael' AND last_name = 'Fern'),
 '2020-12-05');
