-- Lab: project management database (MySQL 8).
-- Topics: create a database and tables, insert, select, update, alter table,
--         users and privileges, views.
-- Run this file first. backup_and_users.sql needs the database created here.
-- All passwords in this repo are placeholders for a local test server.

/*1*/
drop database if exists GestionProjet;
create database GestionProjet;
use GestionProjet;

/*2*/
create table Developpeur(NumDev int,NomDev varchar(20),AdrDev varchar(20),EmailDev varchar(20),TelDev varchar(20),primary key(NumDev));
-- DateFin is a real date now (it was varchar(20) in my first version)
create table Projet(NumProj int,TitreProj varchar(20),DateDeb date,DateFin date,primary key(NumProj));
create table Logiciel(CodLog varchar(4),NomLog varchar(20),PrixLog int,NumProj int,primary key(CodLog),foreign key(NumProj) references Projet(NumProj));
-- primary key added: the same developer can't be linked twice to the same project
create table Realisation(NumProj int,NumDev int,primary key(NumProj,NumDev),foreign key(NumProj) references Projet(NumProj),foreign key(NumDev) references Developpeur(NumDev));

/*3*/
insert into Developpeur values(1,"Ahmed","Alger","ahmed@gmail.com","0550123456");
insert into Developpeur values(2,"Sihem","Oran","sihem@gmail.com","0660123456");
insert into Developpeur values(3,"Omar","Constantine","omar@gmail.com","0770123456");

insert into Projet values(1,"Gestion de stock","2000-05-12","2022-04-15");
insert into Projet values(2,"Gestion ecole","2001-04-02","2022-08-06");
insert into Projet values(3,"Gestion pharmacie","2000-02-01","2022-02-01");

insert into Logiciel values("L1","iStockV1.0",40000,1);
insert into Logiciel values("L2","Ecole2.0",90000,2);
insert into Logiciel values("L3","Ecole3.0",800000,2);
insert into Logiciel values("L4","Pharm",100000,3);
insert into Logiciel values("L5","iStockV2.0",50000,1);

insert into Realisation values(1,1);
insert into Realisation values(1,2);
insert into Realisation values(1,3);
insert into Realisation values(2,3);
insert into Realisation values(3,1);
insert into Realisation values(3,2);
insert into Realisation values(3,3);

/*4*/
select * from Developpeur;
select * from Projet;
select * from Logiciel;
select * from Realisation;
/*5*/
select NomLog,PrixLog from Logiciel,Projet where Logiciel.NumProj=Projet.NumProj and TitreProj="Gestion de stock" order by(PrixLog) desc;
/*6*/
select sum(PrixLog)from Logiciel where  NumProj=1;
/*7*/
select count(NumProj) from Realisation where NumProj=1;

/*11*/
update Logiciel set PrixLog=50000 where PrixLog<50000;
/*12*/
update Logiciel set PrixLog=PrixLog+10000;
/*13*/
alter table Developpeur add column SpecialiteDev varchar(20);
/*14*/
drop user if exists 'UserTest'@'localhost';
CREATE USER 'UserTest'@'localhost' identified BY 'change_me';
/*15*/
GRANT select ON GestionProjet.* TO 'UserTest'@'localhost';
/*16*/
create or replace view VUE_DEVELOPPEUR as select NomDev,TelDev from Developpeur;
/*17*/
select * from VUE_DEVELOPPEUR;
/*18*/
-- This insert fails: the view does not contain NumDev, the primary key of
-- Developpeur, and the table has no default value for it.
-- insert into VUE_DEVELOPPEUR values("hamid","0557812964");
-- It works if the view includes the primary key:
create or replace view VUE_DEVELOPPEUR as select NumDev,NomDev,TelDev from Developpeur;
insert into VUE_DEVELOPPEUR values(4,"hamid","0557812964");
select * from VUE_DEVELOPPEUR;
/*19*/
drop view VUE_DEVELOPPEUR;
/*20*/
-- The database is kept, because backup_and_users.sql needs it.
-- Delete it yourself when you are done:
-- drop database GestionProjet;
