-- Lab: cinema database (cities, cinemas, rooms, films, projections) (MySQL 8).
-- Topics: foreign keys, joins, group by, subqueries, update, delete.
-- The numbers in the comments are the numbers of the lab questions.

drop database if exists cinema_db;
create database cinema_db;
use cinema_db;

create table ville(code_postal int,nom_ville varchar(20),primary key(code_postal));
create table cinema(num_cinema int,nomcinema varchar(20),ruecinema varchar(20),code_postal int,primary key(num_cinema),foreign key(code_postal) references ville(code_postal));
create table salle(num_salle int,capacite int,num_cinema int,primary key(num_salle),foreign key(num_cinema) references cinema(num_cinema));
create table film(num_filme int,titre varchar(20),duree int,producteur varchar(20),primary key(num_filme));
create table projection(num_projection int,num_filme int,num_salle int,date_pro date,nbreentrees int,primary key(num_projection),foreign key(num_filme) references film(num_filme),foreign key(num_salle) references salle(num_salle)); 


insert into ville values(20,"douera");
insert into ville values(30,"draria");

insert into cinema values(1,"atlas","rue1",20);
insert into cinema values(2,"cosmos","rue2",20);
insert into cinema values(3,"bosmos","rue3",30);




insert into salle values(1,50,1);
insert into salle values(2,50,1);
insert into salle values(3,30,2);
insert into salle values(4,30,2);
insert into salle values(5,60,3);
insert into salle values(6,60,3);

insert into film values(1,"simba",120,"disney");
insert into film values(2,"iron man",180,"marvel");

insert into projection values(1,1,1,'2011/10/21',20);
insert into projection values(2,1,2,'2011/10/21',30);
insert into projection values(3,2,1,'2011/10/22',20);
insert into projection values(4,2,2,'2011/10/21',50);
insert into projection values(5,2,2,'2011/10/21',50);

/*02*/
select nom_ville,count(cinema.code_postal) from ville ,cinema where ville.code_postal=cinema.code_postal  group by(nom_ville);
/*03*/
select cinema.nomcinema,sum(salle.capacite) from cinema,salle where salle.num_cinema=cinema.num_cinema group by(nomcinema);
/*04*/
select producteur,count(num_projection) from film,projection where projection.date_pro='2011-10-22' and film.num_filme=projection.num_filme group by(producteur);
/*05*/
select film.titre,count(num_projection) from film,projection where projection.num_filme=film.num_filme and date_pro>'2011-10-20' and date_pro<'2011-10-25' group by(titre);
/*06*/
select nomcinema,count(num_projection),sum(nbreentrees) from cinema,projection,salle where cinema.num_cinema=salle.num_cinema and salle.num_salle=projection.num_salle and nbreentrees>150 group by nomcinema;
/*07*/
select num_projection from projection where nbreentrees>(select capacite from salle where projection.num_salle=salle.num_salle)*0.8;
/*08*/
update projection, salle set date_pro=date_add(date_pro, interval 3 day)
where nbreentrees<salle.capacite*.3 and projection.num_salle=salle.num_salle;
/*09*/
update salle set capacite=capacite*1.1 ;
/*11*/
update film set duree=duree+60 where titre like 'B%';
/*12*/
delete from projection where date_pro=current_date();
/*13*/
update projection set date_pro='2030-12-15' where date_pro='2020-12-15';
/*14*/
-- Films that have a projection before 2020-03-26.
-- A film that still has projections can't be deleted (foreign key), so the
-- projections of these films are deleted first.
create temporary table old_films as select distinct num_filme from projection where date_pro<'2020-03-26';
delete from projection where num_filme in (select num_filme from old_films);
delete from film where num_filme in (select num_filme from old_films);
drop temporary table old_films;
/*15*/
-- Room 01 is used by other tables (projection), so its projections are deleted first.
delete from projection where num_salle=1;
delete from salle where num_salle=1;
