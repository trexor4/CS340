-- Write the query to create the 4 tables below.
create table client (
    id int(11) AUTO_INCREMENT PRIMARY KEY,
    first_name varchar(255) not null,
    last_name varchar(255) not null,
    email varchar(255) not null,
    CONSTRAINT full_name UNIQUE (first_name, last_name)
);

create table employee (
    id int(11) AUTO_INCREMENT PRIMARY KEY,
    first_name varchar(255) not null,
    last_name varchar(255) not null,
    start_date date not null,
    email varchar(255) not null,
    constraint full_name unique (first_name, last_name)
);

create table project (
    id int(11) AUTO_INCREMENT PRIMARY KEY,
    title varchar(255) not null,
    comments text,
    cid int(11),
    constraint unique_title unique (title),
    foreign key (cid) references client(id)
);

create table works_on (
    pid int,
    eid int,
    due_date date not null,
    primary key (pid, eid),
    foreign key (pid) references project(id),
    foreign key (eid) references employee(id)
);