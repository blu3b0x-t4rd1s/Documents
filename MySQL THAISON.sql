create database Bd2711;
use Bd2711;


create table Cliente (
codigoCliente int not null auto_increment,
nomeCliente varchar(45),
bairroCliente varchar(45),
constraint pkCliente primary key (codigoCliente));

insert into  Cliente (codigoCliente,nomeCliente,bairroCliente) values (1,'Camila','Santana');
insert into  Cliente (codigoCliente,nomeCliente,bairroCliente) values (2,'Beatriz','Recanto verde');
insert into  Cliente (codigoCliente,nomeCliente,bairroCliente) values (3,'Lucas','Centro');
insert into  Cliente (codigoCliente,nomeCliente,bairroCliente) values (4,'Ricardo','Santa terezinha');
insert into  Cliente (codigoCliente,nomeCliente,bairroCliente) values (5,'Chelsea','Dornelas');
insert into  Cliente (codigoCliente,nomeCliente,bairroCliente) values (6,'Elena','Inconfidencia');
insert into  Cliente (codigoCliente,nomeCliente,bairroCliente) values (7,'Vitor','Vermelho');
insert into  Cliente (codigoCliente,nomeCliente,bairroCliente) values (8,'Henrique','marambaia');
insert into  Cliente (codigoCliente,nomeCliente,bairroCliente) values (9,'Keyla','Inconfidencia');
insert into  Cliente (codigoCliente,nomeCliente,bairroCliente) values (10,'Matteo','Dornelas');


show tables;
describe Cliente;
select * from Cliente;

select * from Cliente where bairroCliente='Incofidencia';
select  codigoCliente,nomeCliente from cliente where bairroCliente='Incofidencia';
select  codigoCliente,nomeCliente from cliente where codigoCliente>3;




alter table cliente add column profCliente varchar(45);
alter table cliente add emailCliente varchar(45);


update cliente set emailCliente='Camila@gmail.com' where codigocliente=1;
update cliente set emailCliente='Beatriz@gmail.com' where codigocliente=2;
update cliente set emailCliente='Lucas@gmail.com' where codigocliente=3;
update cliente set emailCliente='Ricardo@gmail.com' where codigocliente=4;
update cliente set emailCliente='Chelsea@gmail.com' where codigocliente=5;
update cliente set emailCliente='Elena@gmail.com' where codigocliente=6;
update cliente set emailCliente='Vitor@gmail.com' where codigocliente=7;
update cliente set emailCliente='Henrique@gmail.com' where codigocliente=8;
update cliente set emailCliente='Keyla@gmail.com' where codigocliente=9;
update cliente set emailCliente='Matteo@gmail.com' where codigocliente=10;




update cliente set profCliente='Dentista' where codigocliente=1;
update cliente set profCliente='Secretaria' where codigocliente=2;
update cliente set profCliente='Engenheiro' where codigocliente=3;
update cliente set profCliente='Arqueologo' where codigocliente=4;
update cliente set profCliente='Advogada' where codigocliente=5;
update cliente set profCliente='Empresaria' where codigocliente=6;
update cliente set profCliente='Cirurgiao' where codigocliente=7;
update cliente set profCliente='Biologo' where codigocliente=8;
update cliente set profCliente='Medica' where codigocliente=9;
update cliente set profCliente='Policial' where codigocliente=10;


DELETE FROM Cliente WHERE nomeCliente = 'Ellen' AND codigoCliente = 4;
DELETE FROM Cliente WHERE nomeCliente = 'Ellen' AND codigoCliente = 5;
update cliente set nomeCliente = 'Eloiso' where codigoCliente=2;
delete from cliente where codigoCliente=4;

alter table cliente add column cpfCliente int;
alter table cliente add column datanascCliente date;
alter table cliente drop datanascCliente;

select * from Cliente;

update cliente set cpfCliente=583027184 where codigocliente=1;
update cliente set cpfCliente=920374184 where codigocliente=2;
update cliente set cpfCliente= 729251848 where codigocliente=3;
update cliente set cpfCliente=1730527484 where codigocliente=4;
update cliente set cpfCliente=379263902 where codigocliente=5;
update cliente set cpfCliente= 862053874 where codigocliente=6;
update cliente set cpfCliente=275940318 where codigocliente=7;
update cliente set cpfCliente=682958593 where codigocliente=8;
update cliente set cpfCliente= 475817052 where codigocliente=9;
update cliente set cpfCliente=0482692740  where codigocliente=10;


update cliente set datanascCliente='2009-08-22' where codigocliente=1;
update cliente set datanascCliente='2005-10-12' where codigocliente=2;
update cliente set datanascCliente='2007-09-17' where codigocliente=3;
update cliente set datanascCliente='2006-07-18' where codigocliente=4;
update cliente set datanascCliente='2004-05-11' where codigocliente=5;
update cliente set datanascCliente='2001-06-21' where codigocliente=6;
update cliente set datanascCliente='2000-01-29' where codigocliente=7;
update cliente set datanascCliente='2010-03-25' where codigocliente=8;
update cliente set datanascCliente='2002-10-14' where codigocliente=9;
update cliente set datanascCliente='2003-12-28' where codigocliente=10;

select * from cliente where codigoCliente between 2 and 5;
select * from cliente where nomecliente like '%a';
select * from cliente where bairroCliente in ('Santana', 'Dornelas');