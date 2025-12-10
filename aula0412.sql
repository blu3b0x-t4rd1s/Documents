create database aula0412;
use aula0412;
/*Tabela professor */
create table professor(
codprofessor int not null auto_increment,
nomeprofessor varchar(45),
especialidade varchar(45),

constraint pkcodprofessor primary key (codprofessor));

/*Tabela curso */
create table curso(
codcurso int not null auto_increment,
nomecurso varchar(45),
cargahoraria int,
codprofessor int,

constraint pkcodcurso primary key (codcurso),
constraint fkcodprofessor foreign key (codprofessor) references professor(codprofessor)
);

/* Tabela aluno */
create table aluno(
matricula int not null auto_increment,
nomealuno varchar(45),
datanascimento date,
emailaluno varchar(45),

constraint pkmatricula primary key (matricula));

show tables;

alter table professor add column telefone int;
alter table aluno drop column datanascimento;
describe professor;
describe aluno;

insert into professor (codprofessor,nomeprofessor,especialidade,telefone) values (1,'andré','história', 328502614);
insert into professor (codprofessor,nomeprofessor,especialidade,telefone) values (2,'ricardo','artes', 322640432);
insert into professor (codprofessor,nomeprofessor,especialidade,telefone) values (3,'betania','geografia', 321740334);
select * from professor;

describe curso;
insert into curso (codcurso, nomecurso,cargahoraria,codprofessor) values (1,'jornalismo', 800,1);
insert into curso (codcurso, nomecurso,cargahoraria,codprofessor) values (2,'desenho', 750,2);
insert into curso (codcurso, nomecurso,cargahoraria,codprofessor) values (3,'fotografia', 1000,1);
insert into curso (codcurso, nomecurso,cargahoraria,codprofessor) values (4,'moda', 1200,2);
insert into curso (codcurso, nomecurso,cargahoraria,codprofessor) values (5,'culinaria', 900,3);
select * from curso;

describe aluno;
insert into aluno (matricula, nomealuno, emailaluno) values (1,'isaac','isaac@gmail.com');
insert into aluno (matricula, nomealuno, emailaluno) values (2,'beatriz','beatriz@gmail.com');
insert into aluno (matricula, nomealuno, emailaluno) values (3,'raul','raul@gmail.com');
insert into aluno (matricula, nomealuno, emailaluno) values (4,'camila','camila@gmail.com');
insert into aluno (matricula, nomealuno, emailaluno) values (5,'isadora','isadora@gmail.com');
insert into aluno (matricula, nomealuno, emailaluno) values (6,'uliara','uliara@gmail.com');
select * from aluno;
select * from professor;
update curso set codprofessor=1 where codcurso in (1,4)





