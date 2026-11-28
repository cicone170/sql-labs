-- Lab: users and privileges (MySQL 8).
-- Run cinema.sql first: these users get rights on its tables.
-- All passwords in this repo are placeholders for a local test server.

use cinema_db;

/*task 1: a user with all privileges*/
drop user if exists 'TP4user1'@'localhost';
CREATE USER 'TP4user1'@'localhost' identified BY 'change_me';
select user,host from mysql.user;
GRANT ALL privileges ON *.* TO 'TP4user1'@'localhost';
select * from film;
revoke all on *.* from 'TP4user1'@'localhost';
drop user 'TP4user1'@'localhost';

/*task 2: rights on single tables*/
drop user if exists 'TP4user2'@'localhost';
CREATE USER 'TP4user2'@'localhost' identified BY 'change_me';
-- the syntax is database.table. The first version used "projection.*", which means
-- a database called projection, so the right went to a database that does not exist.
grant select on cinema_db.projection to 'TP4user2'@'localhost';
grant insert on cinema_db.salle to 'TP4user2'@'localhost';
show grants for 'TP4user2'@'localhost';
-- "revoke all on *.*" only removes global rights, so the table rights are revoked one by one
revoke select on cinema_db.projection from 'TP4user2'@'localhost';
revoke insert on cinema_db.salle from 'TP4user2'@'localhost';
drop user 'TP4user2'@'localhost';

-- Give "select on film" to everybody.
-- MySQL has no PUBLIC account and does not allow ''@'' in a grant,
-- so a role is used instead (MySQL 8 and later).
create role 'film_reader';
grant select on cinema_db.film to 'film_reader';
revoke select on cinema_db.film from 'film_reader';
drop role 'film_reader';

/*task 3: all rights on a database, minus some of them*/
drop user if exists 'TP4user3'@'localhost';
CREATE USER 'TP4user3'@'localhost' identified BY 'change_me';
grant all on cinema_db.* to 'TP4user3'@'localhost';
revoke drop,create on cinema_db.* from 'TP4user3'@'localhost';
show grants for 'TP4user3'@'localhost';
revoke all on cinema_db.* from 'TP4user3'@'localhost';
drop user 'TP4user3'@'localhost';
