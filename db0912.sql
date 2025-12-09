create database DB0912;
use DB0912;

create table funcionario(
codFuncionario int not null auto_increment,
nomeFuncionario varchar(45),
cargo varchar(45),
salarioHora decimal(18),

constraint pkcodFuncionario primary key (codFuncionario));


alter table funcionario
change salarioHora salarioHora DECIMAL(10,2);

describe tecnologia;


create table projeto(
codProjeto int not null auto_increment,
nomeProjeto varchar(45),
dataInicio date,
statusProjeto varchar(45),

constraint pkcodProjeto primary key (codProjeto));

create table tecnologia(
nomeTecnologia varchar(45),
descricao varchar(45),

constraint pknomeTecnologia primary key (nomeTecnologia));

create table projeto_tecnologia(
codProjeto int not null auto_increment,
nomeTecnologia varchar(45),
nivelNecessario varchar(45),

constraint pk_projeto_tecnologia  primary key (codProjeto, nomeTecnologia),
constraint fkcodProjeto foreign key(codProjeto) references projeto(codProjeto),
constraint fknomeTecnologia foreign key (nomeTecnologia) references tecnologia(nomeTecnologia));
select*from projeto;

insert into funcionario(codFuncionario, nomeFuncionario, cargo, salarioHora) values (1,"Alisson","Desenvolvedor de Software",21.28); 
insert into funcionario(codFuncionario, nomeFuncionario, cargo, salarioHora) values (2,"Pedro Henrique","Desenvolvedor de Software",130.50);
insert into funcionario(codFuncionario, nomeFuncionario, cargo, salarioHora) values (3,"Fernando","Desenvolvedor de Software",300.20);
insert into funcionario(codFuncionario, nomeFuncionario, cargo, salarioHora) values (4,"Guilherme","Desenvolvedor de Software",130.50);
insert into funcionario(codFuncionario, nomeFuncionario, cargo, salarioHora) values (5,"Yago","Desenvolvedor de Software",21.28);


insert into projeto(codProjeto, nomeProjeto, dataInicio, statusProjeto) values (1, "Blog Simples", "2025-07-25", "Em Andamento");
insert into projeto(codProjeto, nomeProjeto, dataInicio, statusProjeto) values (2, "E-commerce Básico", "2025-10-12", "Em Andamento");
insert into projeto(codProjeto, nomeProjeto, dataInicio, statusProjeto) values (3, "API REST completa", "2025-04-21", "concluído");
insert into projeto(codProjeto, nomeProjeto, dataInicio, statusProjeto) values (4, "Controle Financeiro Pessoal", "2024-10-21", "Pendente");

insert into tecnologia(nomeTecnologia, descricao) values ("JavaScript","Linguagem para web.");
insert into tecnologia(nomeTecnologia, descricao) values ("Node.js","JavaScript no servidor.");
insert into tecnologia(nomeTecnologia, descricao) values ("MySQL","Banco de dados em tabelas.");
insert into tecnologia(nomeTecnologia, descricao) values ("React.js","Interface de sites.");
insert into tecnologia(nomeTecnologia, descricao) values ("Express.js","API no back-end.");

insert into  projeto_tecnologia(codProjeto, nomeTecnologia, nivelNecessario) values (1,"JavaScript","Júnior");
insert into  projeto_tecnologia(codProjeto, nomeTecnologia, nivelNecessario) values (2,"React.js","Pleno");
insert into  projeto_tecnologia(codProjeto, nomeTecnologia, nivelNecessario) values (1,"MySQL","Júnior");
insert into  projeto_tecnologia(codProjeto, nomeTecnologia, nivelNecessario) values (1,"Express.js","Júnior");
insert into  projeto_tecnologia(codProjeto, nomeTecnologia, nivelNecessario) values (3,"MySQL","Pleno");
insert into  projeto_tecnologia(codProjeto, nomeTecnologia, nivelNecessario) values (1,"Node.js","Júnior");
insert into  projeto_tecnologia(codProjeto, nomeTecnologia, nivelNecessario) values (2,"JavaScript","Pleno");
insert into  projeto_tecnologia(codProjeto, nomeTecnologia, nivelNecessario) values (3,"Node.js","Pleno");


alter table funcionario
change nomeFuncionario nomeFuncionario varchar(50);


describe projeto_tecnologia;

update funcionario
set salarioHora =65.00
where codFuncionario between 1 and 5;

set sql_safe_updates = 0;

delete from projeto where statusProjeto = 'Pendente';


select*from projeto;
describe funcionario;



