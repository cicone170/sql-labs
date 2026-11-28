-- Lab: company database (employees, departments, projects) (MySQL 8).
-- Topics: select, where, order by, aggregate functions, group by / having, joins.
-- The numbers in the comments are the numbers of the lab questions.

drop database if exists company;
create database company;
use company;

create table departement(num_dep int,nom_dep varchar(20),site_dep varchar(10),primary key(num_dep));
-- salaire_emp is decimal now (money should not be stored as float)
create table employe(num_emp int,nom_emp varchar(10),fonction_emp varchar(10),sup_emp varchar(10),salaire_emp decimal(10,2),num_dep int,primary key(num_emp),foreign key(num_dep) references departement(num_dep));
-- this column was called num_dep in my first version, but it holds employee numbers
create table historique(num_emp int,date_fonction date,fonction_emp varchar(10),foreign key(num_emp) references employe(num_emp));
create table projet(code_projet varchar(10),nom_projet varchar(10),primary key(code_projet));
create table travailler(code_projet varchar(10),num_emp int,primary key(code_projet,num_emp),foreign key(code_projet) references projet(code_projet),foreign key(num_emp) references employe(num_emp));

-- The department numbers now match the num_dep of the employees.
-- Before, no employee matched any department, so every join returned nothing.
insert into departement values (10,'administration','troisieme');
insert into departement values (20,'security','premier');
insert into departement values (30,'security','premier');
insert into departement values (35,'developement','deuxieme');
insert into departement values (45,'administration','troisieme');
insert into departement values (157,'sales','quatrieme');

insert into employe values(1,'bolouza','agent','ahmed',20000,20);
insert into employe values(2,'chelabi','agent','ahmed',20000,20);
insert into employe values(3,'bouhrawa','developer','ismail',60000,35);
insert into employe values(4,'chebli','secret','omar',40000,45);
insert into employe values(5,'douiri','menage','abdelmalek',10000,10);

-- Extra rows, so that more of the questions below return something
insert into employe values(6,'khelifi','ouvrier','ahmed',26000,20);
insert into employe values(7,'meziane','ouvrier','ahmed',22000,30);
insert into employe values(8,'sahraoui','directeurs','omar',90000,10);
insert into employe values(9,'benali','president',NULL,150000,10);
insert into employe values(10,'hadjadj','vendeur','ismail',18000,157);
insert into employe values(11,'zerrouki','secretaire','omar',35000,45);
insert into employe values(12,'amrani','secretaire','omar',36000,45);

insert into projet values('100','Projet 1');
insert into projet values('200','Projet 2');
insert into projet values('300','Projet 3');
insert into projet values('400','Projet 4');
insert into projet values('500','Projet 5');

insert into historique values (1,'2021-09-10','agent');
insert into historique values (2,'2022-08-31','agent');
insert into historique values (3,'2021-07-01','developer');
insert into historique values (4,'2019-10-23','secret');
insert into historique values (5,'2020-11-07','menage');

insert into travailler values ('100',1);
insert into travailler values ('200',2);
insert into travailler values ('300',3);
insert into travailler values ('400',4);
insert into travailler values ('500',5);

/*1*/ select num_emp,nom_emp from employe where num_dep=45;

/*2*/ select num_emp,nom_emp,num_dep from employe where fonction_emp='ouvrier';

/*3*/ select nom_emp from employe where num_dep=157 and salaire_emp>15000 and fonction_emp='vendeur';

/*4*/ select nom_emp,fonction_emp,salaire_emp from employe where fonction_emp='president' or fonction_emp='directeurs';

/*5*/ select nom_emp,fonction_emp,salaire_emp from employe where fonction_emp='directeurs' and salaire_emp>5000;

/*6*/ select nom_emp,fonction_emp from employe where (fonction_emp='directeurs' and num_dep=10) or (fonction_emp='ouvrier' and num_dep=20);

/*7*/ select nom_emp,fonction_emp,num_dep from employe where fonction_emp not in('ouvrier','directeurs');

/*8*/ select nom_emp,fonction_emp,salaire_emp from employe where salaire_emp>24000 and salaire_emp<28000;

/*9*/ select nom_emp,fonction_emp,num_dep from employe where fonction_emp in('ouvrier','secret','vendeur');

/*12*/ select salaire_emp,fonction_emp,nom_emp from employe where num_dep=20 order by salaire_emp;

/*13*/ select salaire_emp,fonction_emp,nom_emp from employe where num_dep=20 order by salaire_emp desc;

/*14*/ select nom_emp from employe order by fonction_emp;
       select nom_emp from employe order by salaire_emp desc;

/*15*/ select avg(salaire_emp) from employe;
/*16*/ select avg(salaire_emp) from employe where fonction_emp='ouvrier';

/*17*/ select max(salaire_emp),min(salaire_emp) from employe;

/*18*/ select count(nom_emp) from employe where num_dep=10;
/*19*/ select count(fonction_emp) from employe where num_dep=10;
/*20*/ select num_dep,avg(salaire_emp) from employe group by num_dep;

/*21*/ -- salaire_emp was also in the select list. It is not in the group by, so MySQL refuses it.
        select num_dep,avg(salaire_emp) from employe where fonction_emp not in ('directeurs','president') group by num_dep;

/*22*/ select fonction_emp,num_dep,count(nom_emp),avg(salaire_emp) from employe group by fonction_emp,num_dep;

/*23*/ -- salaire_emp removed from the select list, for the same reason as question 21.
        select fonction_emp from employe group by fonction_emp having count(fonction_emp)>=2;

/*24*/ select num_dep from employe where fonction_emp='secretaire' group by num_dep having count(fonction_emp)>=2;

/*25*/ -- A join condition was missing, so every employee was paired with every site.
        select nom_emp,site_dep from employe,departement where employe.num_dep=departement.num_dep;

/*27*/ SELECT employe.nom_emp, employe.fonction_emp, departement.nom_dep FROM employe JOIN departement ON employe.num_dep = departement.num_dep WHERE departement.num_dep IN (20, 30);
