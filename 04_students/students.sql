-- Lab: students, teachers and course units (MySQL 8).
-- Topics: users and privileges, alter table, check constraint, update with join, joins.
-- Needs MySQL 8.0.16 or later for the CHECK constraint.
-- The numbers in the comments are the numbers of the lab questions.

drop database if exists etudiant;
create database etudiant;
use etudiant;

/*task 1*/
/*1*/
drop user if exists 'BDDAdmin'@'localhost';
CREATE USER 'BDDAdmin'@'localhost' identified BY 'change_me';
/*2*/
-- full rights on everything: only for a local lab
GRANT ALL privileges ON *.* TO 'BDDAdmin'@'localhost';
/*4*/
-- The tables are created in this order because of the foreign keys:
-- a table must exist before another one can point to it.
create table etudiants(matricule_etu int,nom_etu varchar(10),prenom_etu varchar(10),date_naissance date,primary key(matricule_etu));
create table enseignant(matricule_ens int,nom_ens varchar(10),prenom_ens varchar(10),date_naissance date,primary key(matricule_ens));
create table unite(code_unite varchar(30),libelle varchar(10),nbr_heures int,matricule_ens int,primary key(code_unite),foreign key(matricule_ens) references enseignant(matricule_ens));
create table etudiantunite(matricule_etu int,code_unite varchar(30),note_CC int,note_TP int,note_examen double,foreign key(matricule_etu) references etudiants(matricule_etu),foreign key(code_unite) references unite(code_unite),primary key(matricule_etu,code_unite));

/*task 2*/
/*5*/
drop user if exists 'USEREtudiant'@'localhost';
create user 'USEREtudiant'@'localhost' identified by 'change_me';
/*6*/
-- the syntax is database.table (the first version used "etudiants.*", a database that does not exist)
grant select on etudiant.etudiants to 'USEREtudiant'@'localhost';
/*7*/
drop user if exists 'USEREnseignant'@'localhost';
create user 'USEREnseignant'@'localhost' identified by 'change_me';
/*8*/
grant select,insert on etudiant.enseignant to 'USEREnseignant'@'localhost';

/*task 3*/
/*9*/
alter table etudiants add column address varchar(100);
/*10*/
alter table enseignant drop date_naissance;
/*11*/
alter table etudiants add constraint chk_matricule_etu check(matricule_etu>=20190000 and matricule_etu<=20199999);
/*12*/
alter table etudiants modify prenom_etu varchar(15);

/*13*/
insert into etudiants values(20190001,"boussai","mohamed","2000-01-12","alger");
insert into etudiants values(20190002,"chaid","lamia","1999-01-10","batna");
insert into etudiants values(20190003,"brahimi","souad","2000-11-18","setif");
insert into etudiants values(20190004,"lama","said","1999-05-23","oran");

insert into enseignant values(20000001,'Harouni','Amine');
insert into enseignant values(19990011,'Fathi','Omar');
insert into enseignant values(19980078,'Bouzidane','Farah');
insert into enseignant values(20170015,'Arabi','Zoubida');

insert into unite values("FEI0001","POO",6,20000001);
insert into unite values("FEI0002","BDD",6,19990011);
insert into unite values("FEI0003","RESEAU",3,20170015);
insert into unite values("FEI0004","SYSTEME",6,19980078);

insert into etudiantunite values(20190001,"FEI0001",10,15,9);
insert into etudiantunite values(20190002,"FEI0001",20,13,10);
insert into etudiantunite values(20190004,"FEI0001",13,17,16);
insert into etudiantunite values(20190002,"FEI0002",10,16,17);
insert into etudiantunite values(20190003,'FEI0002',9,8,15);
insert into etudiantunite values(20190004,'FEI0002',15,9,20);
insert into etudiantunite values(20190002,'FEI0004',12,18,14);
insert into etudiantunite values(20190003,'FEI0004',17,12,15);
insert into etudiantunite values(20190004,'FEI0004',12,13,20);

/*14*/
UPDATE etudiantunite inner join etudiants on etudiants.matricule_etu=etudiantunite.matricule_etu SET note_cc = note_cc + 2 WHERE nom_etu like 'b%';
/*15*/
UPDATE etudiantunite inner join unite on etudiantunite.code_unite=unite.code_unite set note_examen=0 where libelle="SYSTEME";
/*16*/
-- A join condition was missing, so every student was returned.
select distinct nom_etu,prenom_etu from etudiants inner join etudiantunite on etudiants.matricule_etu=etudiantunite.matricule_etu where etudiantunite.note_examen=20;
/*17*/
-- Students enrolled in at least one unit other than POO.
-- (This is not the same as "students who do not take POO": see 17 bis.)
select etudiants.nom_etu, etudiants.prenom_etu from etudiants
    INNER JOIN etudiantunite ON etudiants.matricule_etu = etudiantunite.matricule_etu
    INNER JOIN unite ON etudiantunite.code_unite = unite.code_unite
 where unite.libelle != 'POO'
    group by etudiants.nom_etu, etudiants.prenom_etu;
/*17 bis*/
-- Students who do not take POO at all
select nom_etu,prenom_etu from etudiants
 where matricule_etu not in (
    select matricule_etu from etudiantunite inner join unite on etudiantunite.code_unite=unite.code_unite where unite.libelle='POO');

/*19*/
select etudiants.nom_etu from etudiants
    INNER JOIN etudiantunite ON etudiants.matricule_etu = etudiantunite.matricule_etu
    INNER JOIN unite ON etudiantunite.code_unite = unite.code_unite
 where unite.libelle = 'POO'
    group by etudiants.nom_etu;
