create database Bd0212;
use Bd0212;

create table Funcionario (
codFuncionario int not null auto_increment,
cargoFuncionario varchar(45),
salarioFuncionario int,
dataAdmissao date,
cpfFuncionario int(11),
constraint pkFuncionario primary key (codFuncionario));


show tables;
describe Funcionario;
select * from Funcionario;

alter table Funcionario 
rename column salarioFuncionario to salario;
alter table Funcionario add column Telefone int(11);
alter table Funcionario drop column cpfFuncionario;

