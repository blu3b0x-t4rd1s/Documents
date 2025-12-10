create database avaliacao1012;
use avaliacao1012;

create table Paciente (
codPaciente int not null auto_increment,
nomePaciente varchar(45),
dataNascimento date,
convenio varchar(45),
constraint pkcodPaciente primary key (codPaciente));

show tables;
describe Paciente;


create table Medico (
crm int not null auto_increment,
nomeMedico varchar(45),
especialidade varchar(45),
constraint pkcrm primary key (crm));

show tables;
describe Medico;


create table TipoExame (
codExame int not null auto_increment,
nomeExame varchar(45),
valorBase float,
setor varchar(45),
constraint pkcodExame primary key (codExame));

show tables;
describe TipoExame;
select * from TipoExame;

create table Consulta (
codConsulta int not null auto_increment,
codPaciente int not null,
crm int not null,
dataConsulta date,
constraint pkcodConsulta primary key (codConsulta),
constraint fkcodPaciente foreign key (codPaciente) references Paciente(codPaciente),
constraint fkcrm foreign key (crm) references Medico (crm));

show tables;
describe Consulta;
select * from Consulta;
 
 create table SolicitacaoExame(
 codSolicitacao int not null auto_increment,
 codConsulta int not null,
 codExame int not null,
dataColeta date,
 statusExame varchar(45),
 constraint pkcodSolicitacao primary key (codSolicitacao),
 constraint fkcodConsulta foreign key (codConsulta) references Consulta (codConsulta),
constraint fkcodExame foreign key (codExame) references TipoExame (codExame));

show tables;
describe SolicitacaoExame;
select * from SolicitacaoExame;

create table Unidade (
codUnidade int not null auto_increment,
nomeUnidade varchar(45),
endereco varchar(45),
constraint pkcodUnidade primary key (codUnidade));

show tables;
describe Unidade;
select * from Unidade;

create table Convenio (
nomeConvenio varchar(45),
cnpj varchar(45),
descontoPadrao float,
constraint pknomeConvenio primary key (nomeConvenio));

show tables;
describe Convenio;
select * from Convenio;

/*tabela Paciente*/
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (1, 'Jose','2002-02-05','Amil');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (2, 'Mia','1985-03-15','Unimed');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (3, 'Maria','1992-07-22','SulAmérica');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (4, 'Ana','1978-11-08','Bradesco Saúde');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (5, 'João','2001-05-30','Hapvida');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (6, 'Antônio','1965-09-12','NotreDame');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (7, 'Maria Alice','1989-01-04','Golden Cross');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (8, 'Francisca','2005-12-18','Porto Seguro Saúde');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (9, 'Pedro','1974-04-27','Assim Saúde');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (10, 'Helena','1997-06-14','Cassi');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (11, 'Thais','1982-10-09','Omint');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (12, 'Laura','2008-02-25','Intermédica ');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (13, 'Valentina','1969-08-03','SAMI');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (14, 'Júlia','1994-11-19','Care Plus');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (15, 'Fernanda','1980-07-11','Medial Saúde');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (16, 'Patrícia','2003-03-07','Qualicorp');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (17, 'Miguel','1976-12-01','Dix Amico');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (18, 'Lucas','1990-05-16','São Lucas Copa');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (19, 'Gabriel','2000-09-28','Prece');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (20, 'Sofia','1987-01-21','Blue');
select * from Paciente;

/*tabela Medico*/
insert into Medico (crm,nomeMedico,especialidade) values ('123456','Dr. Carlos Silva','Cardiologia');
insert into Medico (crm,nomeMedico,especialidade) values ('987654','Dra. Laura Santos','Clínica Médica');
insert into Medico (crm,nomeMedico,especialidade) values ('345670','Dr. Carlos Almeida','Cardiologista');
insert into Medico (crm,nomeMedico,especialidade) values ('098765','Dra. Mariana Silva','Dermatologia');
insert into Medico (crm,nomeMedico,especialidade) values ('543226','Dr. Felipe Costa','Endocrinologia');
insert into Medico (crm,nomeMedico,especialidade) values ('098765','Dra. Camila Pereira','Ginecologia e Obstetrícia');
insert into Medico (crm,nomeMedico,especialidade) values ('876543','Dr. Bruno Rocha','Ortopedia');
insert into Medico (crm,nomeMedico,especialidade) values ('098765','Dra. Juliana Santos','Pediatria');
insert into Medico (crm,nomeMedico,especialidade) values ('123456','Dr. Thiago Oliveira','Neurologia');
insert into Medico (crm,nomeMedico,especialidade) values ('654321','Dra. Larissa Fernandes','Oftalmologia');
insert into Medico (crm,nomeMedico,especialidade) values ('765432','Dr. Gabriel Martins','Psiquiatria');
insert into Medico (crm,nomeMedico,especialidade) values ('098765','Dra. Aline Ribeiro','Nefrologia');
insert into Medico (crm,nomeMedico,especialidade) values ('987654','Dr. Marcelo Gonçalves','Gastroenterologia');
insert into Medico (crm,nomeMedico,especialidade) values ('700098','Dra. Patrícia Lima','Oncologia');
insert into Medico (crm,nomeMedico,especialidade) values ('543267','Dra. Vanessa Carvalho','Otorrinolaringologia');
insert into Medico (crm,nomeMedico,especialidade) values ('756438','Dra. Renata Barros','Reumatologia');
insert into Medico (crm,nomeMedico,especialidade) values ('098243','Dr. André Nascimento','Urologia');
insert into Medico (crm,nomeMedico,especialidade) values ('765298','Dr. Rafael Moreira','Hematologia');
insert into Medico (crm,nomeMedico,especialidade) values ('654328','Dra. Beatriz Torres','Infectologia');
insert into Medico (crm,nomeMedico,especialidade) values ('987657','Dra. Sofia Almeida','Endoscopia');
select * from Medico;

/*tabela TipoExame*/
insert into TipoExame (codExame,nomeExame,valorBase,setor) values ('1','Hemograma Completo','400','Laboratório Clínico');
insert into TipoExame (codExame,nomeExame,valorBase,setor) values ('2','Glicemia (Jejum)','250','Laboratório Clínico');
insert into TipoExame (codExame,nomeExame,valorBase,setor) values ('3','Colesterol Total','400','Laboratório Clínico');
insert into TipoExame (codExame,nomeExame,valorBase,setor) values ('4','TSH (Hormônio Tireoidiano)','600','Endocrinologia/Laboratório Clínico');
insert into TipoExame (codExame,nomeExame,valorBase,setor) values ('5','Creatinina','350','Nefrologia/Laboratório Clínico');
insert into TipoExame (codExame,nomeExame,valorBase,setor) values ('6','Urina Tipo I','300','Laboratório Clínico');
insert into TipoExame (codExame,nomeExame,valorBase,setor) values ('7','Eletrocardiograma (ECG)','800','Cardiologia');
insert into TipoExame (codExame,nomeExame,valorBase,setor) values ('8','Ecocardiograma','350','Cardiologia');
insert into TipoExame (codExame,nomeExame,valorBase,setor) values ('9','Raio-X de Tórax','100','Radiologia');
insert into TipoExame (codExame,nomeExame,valorBase,setor) values ('10','Ultrassonografia Abdominal','250','Radiologia');
insert into TipoExame (codExame,nomeExame,valorBase,setor) values ('11','Tomografia Computadorizada (Tórax)','600','Radiologia');
insert into TipoExame (codExame,nomeExame,valorBase,setor) values ('12','Ressonância Magnética (Cérebro)','1200','Radiologia');
insert into TipoExame (codExame,nomeExame,valorBase,setor) values ('13','Endoscopia Digestiva Alta','4500','Gastroenterologia');
insert into TipoExame (codExame,nomeExame,valorBase,setor) values ('14','Colonoscopia','700','Gastroenterologia');
insert into TipoExame (codExame,nomeExame,valorBase,setor) values ('15','Teste de Esforço','300','Cardiologia');
insert into TipoExame (codExame,nomeExame,valorBase,setor) values ('16','Holter 24h','350','Cardiologia');
insert into TipoExame (codExame,nomeExame,valorBase,setor) values ('17','Mamografia','70','Ginecologia');
insert into TipoExame (codExame,nomeExame,valorBase,setor) values ('18','Densitometria Óssea','180','Radiologia/Ginecologia');
insert into TipoExame (codExame,nomeExame,valorBase,setor) values ('19','Sorologia para HIV','250','Reumatologia/Osteologia');
insert into TipoExame (codExame,nomeExame,valorBase,setor) values ('20','Papanicolau','500','Infectologia/Laboratório Clínico');
select * from TipoExame;








