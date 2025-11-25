-- Create a table with the following columns, named bsg_spaceship
--
--    id - an auto-incrementing integer which is also the primary key
--    name - variable-length string with a max of 255 characters, cannot be null
--    separate_saucer_section - a boolean property which specifies whether or not there is a separate saucer section on the spaceship. This defaults to No. Cannot be null.
--    length - integer, cannot be null
--
-- Once you have created the table, run the query "DESCRIBE bsg_spaceship;"

create table bsg_spaceship (
    id int primary key auto_increment,
    name varchar(255) not null,
    separate_saucer_section boolean default false not null,
    length int not null
);

-- Write your queries BELOW this line

DESCRIBE bsg_spaceship;
