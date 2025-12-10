create database aula0912;
use aula0912; 
 
 /*Tabela funcionario */
 
 create table funcionario(
 codfuncionario int not null auto_increment,
 nomefuncionario varchar(45),
 cargo varchar(45),
 salariohora decimal,
 
 constraint pkcodfuncionario primary key (codfuncionario));
 
/* Tabela projeto */

 create table projeto(
 codprojeto int not null auto_increment,
 nomeprojeto varchar(45),
 datainicio date,
 Statusprojeto varchar (45),
 
 constraint pkcodprojeto primary key (codprojeto));
 
 /* Tabela tecnologia */
 
 create table tecnologia(
 nometecnologia varchar(45),
 descricao varchar(45),
 
 constraint pknometecnologia primary key (nometecnologia));
 
 /* Tabela projetotecnologia */
 
 create table projetotecnologia(
 codprojeto int not null auto_increment,
 nometecnologia varchar(45),
 nivelnecessario varchar (45),
 
 constraint pkprojetotecnologia primary key (codprojeto, nometecnologia),
 constraint fkcodprojeto foreign key (codprojeto) references projeto(codprojeto),
 constraint fknometecnologia foreign key (nometecnologia) references tecnologia (nometecnologia));
 
 show tables;
 
 describe funcionario;
 select*from funcionario;
 insert into funcionario (codfuncionario,nomefuncionario,cargo,salariohora) values (1,'fernando gomes', 'Desenvolvedor de Software', 12000);
 insert into funcionario (codfuncionario,nomefuncionario,cargo,salariohora) values (2,'camila silva', 'Cientista de Dados', 15000);
 insert into funcionario (codfuncionario,nomefuncionario,cargo,salariohora) values (3,'lucas borges', 'Especialista em UX/UI', 7000);
 insert into funcionario (codfuncionario,nomefuncionario,cargo,salariohora) values (4,'alessandra medeiros', 'Engenheiro de Inteligência Artificial', 8000);
 insert into funcionario (codfuncionario,nomefuncionario,cargo,salariohora) values (5,'rafaela almeida', 'Analista de Sistemas/Desenvolvimento', 5000);
 select * from funcionario;
 
 describe projeto;
 insert into projeto (codprojeto, nomeprojeto, datainicio, statusprojeto) values (1,'projeto nemesis', 2000-06-03, 'em andamento');
 insert into projeto (codprojeto, nomeprojeto, datainicio, statusprojeto) values (2,'projeto genesis', 1999-11-21, 'desativado');
 insert into projeto (codprojeto, nomeprojeto, datainicio, statusprojeto) values (3,'projeto apocalipse', 2026-09-14, 'eminente aproximação');
 select * from projeto;
 
 describe tecnologia;
 insert into tecnologia (nometecnologia,descricao) values ('sentinela nemesis','tecnologia ativa de monitoramento');
 insert into tecnologia (nometecnologia,descricao) values ('Oráculo do Fim','tecnologia preditiva');
 insert into tecnologia (nometecnologia,descricao) values ('Arca de Gênesis','sistema de armazenamento de dados');
insert into tecnologia (nometecnologia,descricao) values ('Protocolo Revelação','aciona a etapa final quando o sistema atinge condições críticas.');
insert into tecnologia (nometecnologia,descricao) values ('Trium Nexus','Integra e coordena os três projetos em um único sistema central.');
select * from tecnologia;

describe projetotecnologia;
/* Projeto 1 (nemesis)*/

insert into projetotecnologia (codprojeto,nometecnologia,nivelnecessario) values (1, 'sentinela nemesis',avançado);
insert into projetotecnologia (codprojeto,nometecnologia,nivelnecessario) values (1, 'Trium Nexus',intermediario);
insert into projetotecnologia (codprojeto,nometecnologia,nivelnecessario) values (1, 'Oráculo do fim',intermediario);

/*Projeto 2 (Gênesis)*/

insert into projetotecnologia (codprojeto,nometecnologia,nivelnecessario) values (2, 'Arca de Gênesis',avançado);
insert into projetotecnologia (codprojeto,nometecnologia,nivelnecessario) values (2, 'Trium Nexus',intermediario);
insert into projetotecnologia (codprojeto,nometecnologia,nivelnecessario) values (2, 'Protocolo Revelação',basico);

/*Projeto 3 (apocalipse)*/

insert into projetotecnologia (codprojeto,nometecnologia,nivelnecessario) values (3, 'oráculo do fim',avançado);
insert into projetotecnologia (codprojeto,nometecnologia,nivelnecessario) values (3, 'Protocolo Revelação',intermediario);

alter table funcionario
alter column cargo type varchar (50)

