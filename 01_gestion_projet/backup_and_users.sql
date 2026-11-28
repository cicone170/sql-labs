-- Lab: backup of the GestionProjet database, then users and privileges (MySQL 8).
-- Run gestion_projet.sql first.

drop database if exists GestionProjetBackup;
create database GestionProjetBackup;
use GestionProjetBackup;

create table Developpeur(NumDev int,NomDev varchar(20),AdrDev varchar(20),EmailDev varchar(20),TelDev varchar(20),SpecialiteDev varchar(20),primary key(NumDev));
create table Projet(NumProj int,TitreProj varchar(20),DateDeb date,DateFin date,primary key(NumProj));
create table Logiciel(CodLog varchar(4),NomLog varchar(20),PrixLog int,NumProj int,primary key(CodLog),foreign key(NumProj) references Projet(NumProj));
create table Realisation(NumProj int,NumDev int,primary key(NumProj,NumDev),foreign key(NumProj) references Projet(NumProj),foreign key(NumDev) references Developpeur(NumDev));

-- Copy the data (parents first, because of the foreign keys)
insert into GestionProjetBackup.Developpeur (select * from GestionProjet.Developpeur);
insert into GestionProjetBackup.Projet (select * from GestionProjet.Projet);
insert into GestionProjetBackup.Logiciel (select * from GestionProjet.Logiciel);
insert into GestionProjetBackup.Realisation (select * from GestionProjet.Realisation);

-- Check that the copy worked
select (select count(*) from GestionProjetBackup.Developpeur) as developpeurs,
       (select count(*) from GestionProjetBackup.Projet) as projets,
       (select count(*) from GestionProjetBackup.Logiciel) as logiciels,
       (select count(*) from GestionProjetBackup.Realisation) as realisations;

drop database GestionProjetBackup;

-- Users on other machines of the network
drop user if exists 'student1'@'192.168.0.2';
drop user if exists 'student2'@'192.168.0.3';
drop user if exists 'student3'@'192.168.0.4';
CREATE USER 'student1'@'192.168.0.2' identified BY 'change_me';
CREATE USER 'student2'@'192.168.0.3' identified BY 'change_me';
CREATE USER 'student3'@'192.168.0.4' identified BY 'change_me';

-- In my first version this was "ON *.*" (all privileges on all databases).
-- It is limited to one database here, which is safer.
GRANT ALL privileges ON GestionProjet.* TO 'student1'@'192.168.0.2';
