create database BD1512;
use BD1512;

/*criacao das tabelas*/

    CREATE TABLE Campus (
    codCampus INT PRIMARY KEY AUTO_INCREMENT,
    nomeCampus VARCHAR(45) NOT NULL,
    endereco VARCHAR(45),
    telefone VARCHAR(45));
    
CREATE TABLE Departamento (
    codDepartamento INT PRIMARY KEY AUTO_INCREMENT,
    nomeDepartamento VARCHAR(45) NOT NULL,
    codCampus INT,
    FOREIGN KEY (codCampus) REFERENCES Campus(codCampus));

CREATE TABLE Sala (
    codSala INT PRIMARY KEY AUTO_INCREMENT,
    nomeSala VARCHAR(45),
    tipo VARCHAR(45),
    codCampus INT,
    FOREIGN KEY (codCampus) REFERENCES Campus(codCampus));

CREATE TABLE Professor (
    codProfessor INT PRIMARY KEY AUTO_INCREMENT,
    nomeProfessor VARCHAR(45),
    email VARCHAR(45),
    dataContratacao DATE,
    codDepartamento INT,
    FOREIGN KEY (codDepartamento) REFERENCES Departamento(codDepartamento));

CREATE TABLE Aluno (
    codAluno INT PRIMARY KEY AUTO_INCREMENT,
    matricula VARCHAR(45),
    nomeAluno VARCHAR(45),
    dataNascimento DATE,
    email VARCHAR(45),
    codCampus INT,
    FOREIGN KEY (codCampus) REFERENCES Campus(codCampus));
    
CREATE TABLE Cargo (
    codCargo INT PRIMARY KEY AUTO_INCREMENT,
    descricaoCargo VARCHAR(45));

CREATE TABLE Funcionario (
    codFuncionario INT PRIMARY KEY AUTO_INCREMENT,
    nomeFuncionario VARCHAR(45),
    salario DECIMAL(10,2),
    codCampus INT,
    codCargo INT,
    FOREIGN KEY (codCampus) REFERENCES Campus(codCampus),
    FOREIGN KEY (codCargo) REFERENCES Cargo(codCargo));
    
CREATE TABLE Curso (
    codCurso INT PRIMARY KEY AUTO_INCREMENT,
    nomeCurso VARCHAR(45),
    cargaHoraria INT,
    codDepartamento INT,
    FOREIGN KEY (codDepartamento) REFERENCES Departamento(codDepartamento));
    
CREATE TABLE Disciplina (
    codDisciplina INT PRIMARY KEY AUTO_INCREMENT,
    nomeDisciplina VARCHAR(45),
    codCurso INT,
    FOREIGN KEY (codCurso) REFERENCES Curso(codCurso));
    
CREATE TABLE Turma (
    codTurma INT PRIMARY KEY AUTO_INCREMENT,
    semestre VARCHAR(45),
    dataInicio DATE,
    dataFim DATE,
    codProfessor INT,
    codDisciplina INT,
    codSala INT,
    FOREIGN KEY (codProfessor) REFERENCES Professor(codProfessor),
    FOREIGN KEY (codDisciplina) REFERENCES Disciplina(codDisciplina),
    FOREIGN KEY (codSala) REFERENCES Sala(codSala));
    
CREATE TABLE Matricula (
    codMatricula INT PRIMARY KEY AUTO_INCREMENT,
    codAluno INT,
    codTurma INT,
    FOREIGN KEY (codAluno) REFERENCES Aluno(codAluno),
    FOREIGN KEY (codTurma) REFERENCES Turma(codTurma));

CREATE TABLE HistoricoNota (
    codHistorico INT PRIMARY KEY AUTO_INCREMENT,
    codMatricula INT,
    notaFinal DECIMAL(10,2),
    frequencia INT,
    FOREIGN KEY (codMatricula) REFERENCES Matricula(codMatricula));
    
    /*visualizacao de tabelas*/
    show tables;
     describe Campus;
     describe Departamento;
     describe Sala;
     describe Professor;
     describe Aluno;
     describe Cargo;
     describe Funcionario;
     describe Curso;
     describe Disciplina;
     describe Turma;
     describe Matricula ;
     describe HistoricoNota;
     
     /*povoamento de tabelas*/
     
    INSERT INTO Campus ( codCampus,nomeCampus, endereco, telefone) VALUES
( 1,'Campus Centro','Rua A, 100','1131-1311'),
(2,'Campus Norte','Rua B, 200','3222-2322'),
(3,'Campus Sul','Rua C, 300','3323-3233'),
(4,'Campus Leste','Rua D, 400','4434-4244'),
(5 ,'Campus Oeste','Rua E, 500','5525-5355'),
(6, 'Campus Alpha','Rua F, 600','6226-6266'),
(7,'Campus Beta','Rua G, 700','7727-3777'),
( 8,'Campus Gama','Rua H, 800','1288-8828'),
( 9, 'Campus Delta','Rua I, 900','3299-9699'),
(10, 'Campus Omega','Rua J, 1000','1110-1010'),
(11, 'Campus off','Rua K, 1100','1111-10101'),
(12, 'Campus white','Rua L, 1200','1222-2112'),
(13,'Campus black','Rua M, 1300','1113-3113'),
(14, 'Campus red','Rua N, 1400','1414-1414'),
(15,'Campus blue','Rua O, 1500','1515-1515');

INSERT INTO Departamento ( codDepartamento,nomeDepartamento, codCampus ) VALUES
( 1,'Engenharia de Software',1),
(2, 'Engenharia Civil',2),
(3, 'Administração',3),
( 4,'Ciência da Computação',4),
(5,'Engenharia Elétrica',5),
(6,'Marketing',6),
(7,'Direito',7),
(8, 'Arquitetura',8),
(9, 'Economia',9),
(10,'Engenharia Mecânica',10),
(11,'Psicologia',11),
( 12,'Engenharia de Produção',12),
(13,'Matemática',13),
(14,'Física',14),
(15,'Química',15);

INSERT INTO Sala ( codSala, nomeSala, tipo, codCampus) VALUES
(1, 'Sala 101','Aula',1),
(2,'Sala 102','Aula',2),
(3,'Lab 201','Laboratório',3),
(4,'Lab 202','Laboratório',4),
(5,'Sala 301','Aula',5),
(6,'Sala 302','Aula',6),
(7,'Lab 401','Laboratório',7),
(8,'Sala 402','Aula',8),
(9,'Sala 501','Aula',9),
(10,'Lab 502','Laboratório',10),
(11, 'Sala 601','Aula',11),
(12,'Sala 602','multimidia',12),
(13,'Sala 603','Aula',13),
(14,'Sala 604','biblioteca',14),
(15,'Sala 605','Aula',15);

INSERT INTO Professor ( codProfessor, nomeProfessor, email, dataContratacao, codDepartamento) VALUES
(1,'Ana Lima','ana@gt.edu','2015-02-10',1),
(2,'Bruno Costa','bruno@gt.edu','2016-03-15',2),
(3,'Carlos Silva',NULL,'2014-01-20',3),
(4,'Daniela Rocha','daniela@gt.edu','2018-06-01',4),
(5,'Eduardo Nunes','eduardo@gt.edu','2017-04-18',5),
(6,'Fernanda Alves','fernanda@gt.edu','2019-08-30',6),
(7,'Gabriel Souza','gabriel@gt.edu','2013-09-12',7),
(8,'Helena Martins','helena@gt.edu','2020-11-05',8),
(9,'Igor Teixeira','igor@gt.edu','2012-12-01',9),
(10,'Juliana Freitas','juliana@gt.edu','2016-07-21',10),
(11,'Alexandre Pires','alex@gt.edu','2011-05-14',11),
(12,'Amanda Ribeiro','amanda@gt.edu','2021-03-10',12),
(13,'Paulo Araujo','paulo@gt.edu','2010-10-20',13),
(14,'Renata Faria','renata@gt.edu','2018-02-02',14),
(15,'Aline Gomes',NULL,'2019-01-01',15);

INSERT INTO Aluno ( codAluno,matricula, nomeAluno, dataNascimento, email, codCampus) VALUES
(1,'2020001','Lucas','2003-05-15','lucas@gt.edu',1),
(2,'2020002','Maria','2004-06-20','maria@gt.edu',2),
(3,'2020003','Pedro','2006-01-10','pedro@gt.edu',3),
(4,'2020004','Ana','2002-09-09','ana@gt.edu',4),
(5,'2020005','Rafael','2001-12-12','rafa@gt.edu',5),
(6,'2020006','Julia','2005-03-25','julia@gt.edu',6),
(7,'2020007','Caio','2007-07-07','caio@gt.edu',7),
(8,'2020008','Bruna','2003-08-18','bruna@gt.edu',8),
(9,'2020009','Tiago','2000-04-30','tiago@gt.edu',9),
(10,'2020010','Laura','2006-11-11','laura@gt.edu',10),
(11,'2020011','Diego','2002-02-02','diego@gt.edu',11),
(12,'2020012','Paula','2004-04-04','paula@gt.edu',12),
(13,'2020013','Renan','2001-01-01','renan@gt.edu',13),
(14,'2020014','Sofia','2005-05-05','sofia@gt.edu',14),
(15,'2020015','Natan','2006-06-06','natan@gt.edu',15);

INSERT INTO Cargo ( codCargo,descricaoCargo) VALUES
(1,'Coordenador'),
(2,'Analista Administrativo'),
(3,'Secretário'),
(4,'Bibliotecário'),
(5,'Assistente Financeiro'),
(6,'Técnico de TI'),
(7,'Analista de RH'),
(8,'Supervisor'),
(9,'Gerente'),
(10,'Auxiliar'),
(11,'Contador'),
(12,'Diretor'),
(13,'Assessor'),
(14,'Recepcionista'),
(15,'Estagiário');

INSERT INTO Funcionario (codFuncionario,nomeFuncionario, salario, codCampus, codCargo) VALUES
(1,'Marcos Lima',5000,1,1),
(2,'Claudia Reis',4200,2,2),
(3,'Ricardo Melo',5000,3,3),
(4,'Patricia Souza',3800,4,4),
(5,'João Pedro',6000,5,5),
(6,'Luciana Ramos',4500,6,6),
(7,'Fernando Castro',5200,7,7),
(8,'Camila Rocha',4800,8,8),
(9,'Andre Luiz',5000,9,9),
(10,'Tatiana Pires',4100,10,10),
(11,'Bruno Farias',5500,11,11),
(12,'Daniel Lopes',6200,12,12),
(13,'Rita Nogueira',4700,13,13),
(14,'Sergio Martins',3900,14,14),
(15,'Paula Mendes',2000,15,15);

INSERT INTO Curso (codCurso, nomeCurso, cargaHoraria, codDepartamento) VALUES
(1,'Engenharia de Software',120,1),
(2,'Engenharia Civil',100,2),
(3,'Administração',80,3),
(4,'Ciência da Computação',120,4),
(5,'Engenharia Elétrica',110,5),
(6,'Marketing',90,6),
(7,'Direito',100,7),
(8,'Arquitetura',110,8),
(9,'Economia',90,9),
(10,'Engenharia Mecânica',120,10),
(11,'Psicologia',100,11),
(12,'Engenharia de Produção',110,12),
(13,'Matemática',80,13),
(14,'Física',90,14),
(15,'Química',80,15);

INSERT INTO Disciplina ( codDisciplina, nomeDisciplina, codCurso) VALUES
(1,'Introdução ao SQL',1),
(2,'Programação Básica',2),
(3,'Cálculo I',3),
(4,'Gestão Básica',4),
(5,'Algoritmos',5),
(6,'Circuitos Elétricos',6),
(7,'Marketing Digital',7),
(8,'Direito Civil',8),
(9,'Projeto Arquitetônico',9),
(10,'Microeconomia',10),
(11,'Termodinâmica',11),
(12,'Psicologia Social',12),
(13,'Pesquisa Operacional',13),
(14,'Álgebra Linear',14),
(15,'Química Básica',15);

  INSERT INTO Turma (codTurma,semestre, dataInicio, dataFim, codProfessor, codDisciplina, codSala) VALUES
( 1,'2023.1','2023-02-01','2023-06-30',1,1,1),
(2,'2023.1','2023-02-01','2023-06-30',2,2,2),
(3,'2023.2','2023-08-01','2023-12-10',3,3,3),
(4,'2022.2','2022-08-01','2022-12-10',4,4,4),
(5,'2023.1','2023-02-01','2023-06-30',5,5,5),
(6,'2023.2','2023-08-01','2023-12-10',6,6,6),
(7,'2023.1','2023-02-01','2023-06-30',7,7,7),
(8,'2023.1','2023-02-01','2023-06-30',8,8,8),
(9,'2022.1','2022-02-01','2022-06-30',9,9,9),
(10,'2023.2','2023-08-01','2023-12-10',10,10,10),
(11,'2023.1','2023-02-01','2023-06-30',11,11,11),
(12,'2023.1','2023-02-01','2023-06-30',12,12,12),
(13,'2023.2','2023-08-01','2023-12-10',13,13,13),
(14,'2023.1','2023-02-01','2023-06-30',14,14,14),
(15,'2023.2','2023-08-01','2023-12-10',15,15,15);

INSERT INTO Matricula ( codMatricula,codAluno, codTurma) VALUES
(1,1,1),
(2,2,2),
(3,3,3),
(4,4,4),
(5,5,5),
(6,6,6),
(7,7,7),
(8,8,8),
(9,9,9),
(10,10,10),
(11,11,11),
(12,12,12),
(13,13,13),
(14,14,14),
(15,15,15);

INSERT INTO HistoricoNota ( codHistorico, codMatricula, notaFinal, frequencia) VALUES
(1,1,9.0,90),
(2,2,8.5,85),
(3,3,7.0,80),
(4,4,6.0,75),
(5,5,5.5,70),
(6,6,8.0,88),
(7,7,9.5,95),
(8,8,6.5,78),
(9,9,5.0,60),
(10,10,7.5,82),
(11,11,8.8,90),
(12,12,6.2,76),
(13,13,7.8,84),
(14,14,5.8,68),
(15,15,9.2,92);
 
 /*visualizacao das tabelas povoadas*/
 
select *from Campus;
select* from Departamento;
select* from Sala;
select * from Professor;
select * from Aluno;
select * from Cargo;
select * from Funcionario;
select * from Curso;
select * from Disciplina;
select * from  Turma;
select * from Matricula ;
select * from HistoricoNota;

  /* exercicios */
  
  select  nomeProfessor, email, dataContratacao from  Professor order by dataContratacao asc;

  
  
  select nomeAluno from Aluno where dataNascimento > '2005-01-01';

  
  select  nomeCurso, cargaHoraria from Curso order by cargaHoraria desc;


select * from Sala where not codCampus <> 4;


select nomeProfessor from Professor where   email  IS NULL;


select codMatricula from HistoricoNota where notaFinal > 8.50;


select*  from  Curso where cargaHoraria between 90 and 110;


select nomeFuncionario, salario from Funcionario where codCargo in (1, 3, 5);


select nomeProfessor from  Professor where nomeProfessor like 'A%';


select nomeAluno from Aluno where dataNascimento not between '2000-01-01' and '2004-12-31';


select nomeDisciplina from Disciplina where nomeDisciplina like '%Básica%';


select * from Funcionario where  salario = 5000.00;


select nomeProfessor from Professor where  nomeProfessor LIKE '%a';


select nomeAluno, email, dataNascimento from  Aluno where dataNascimento = '2003-05-15';


select  * from Departamento where nomeDepartamento like 'Engenharia%' and codCampus = 1;


select *
from Cargo
order by descricaoCargo desc;


select *from Turma where codSala in (10, 20);


select * from  Campus where codCampus in (2, 5);


select nomeAluno
from Aluno
where nomeAluno like 'natan';


select notaFinal from  HistoricoNota where notaFinal between 5.0 and 7.0 order by notaFinal asc;


select Aluno.nomeAluno, Campus.nomeCampus
from Aluno 
inner join Campus 
 on  Aluno.codCampus = Campus.codCampus;


select P.nomeProfessor, D.nomeDepartamento from Professor P
inner join Departamento D 
on  P.codDepartamento = D.codDepartamento;


select Curso.nomeCurso, Disciplina.nomeDisciplina
from Curso 
inner join Disciplina 
on Curso.codCurso = Disciplina.codCurso;


select Disciplina.nomeDisciplina, Professor.nomeProfessor, Sala.nomeSala from Turma 
inner join  Disciplina 
on Turma.codDisciplina = Disciplina.codDisciplina
inner join Professor 
on Turma.codProfessor = Professor.codProfessor
inner join Sala  
on Turma.codSala = Sala.codSala;


select Aluno.nomeAluno, Disciplina.nomeDisciplina, HistoricoNota.notaFinal
from  HistoricoNota 
inner join Matricula 
on HistoricoNota.codMatricula = Matricula.codMatricula
inner join Aluno 
on  Matricula.codAluno = Aluno.codAluno
inner join Turma 
on Matricula.codTurma = Turma.codTurma
inner join Disciplina 
on Turma.codDisciplina = Disciplina.codDisciplina;


select Funcionario.nomeFuncionario, Funcionario.codCargo, Campus.endereco from Funcionario 
inner join Campus 
on Funcionario.codCampus = Campus.codCampus;


select Curso.nomeCurso, Disciplina.nomeDisciplina
from Curso 
left join Disciplina  
on Curso.codCurso = Disciplina.codCurso;


select Professor.nomeProfessor, Turma.codTurma
from Professor 
LEFT JOIN Turma  
on Professor.codProfessor = Turma.codProfessor;


select  Departamento.nomeDepartamento, Professor.nomeProfessor from Professor 
RIGHT JOIN Departamento 
on Professor.codDepartamento = Departamento.codDepartamento;


select Aluno.nomeAluno, Matricula.codTurma from Aluno 
LEFT JOIN Matricula 
on Aluno.codAluno = Matricula.codAluno;


select Campus.nomeCampus, Professor.nomeProfessor, Sala.nomeSala from Turma 
inner join Professor  
on Turma.codProfessor = Professor.codProfessor
inner join Sala  
on Turma.codSala = Sala.codSala
inner join Campus 
on Sala.codCampus = Campus.codCampus;


select Funcionario.nomeFuncionario, Campus.nomeCampus from Funcionario 
LEFT JOIN Campus 
on Funcionario.codCampus = Campus.codCampus;


select Disciplina.nomeDisciplina, Departamento.nomeDepartamento from Disciplina
inner join Curso 
on  Disciplina.codCurso = Curso.codCurso
inner join Departamento 
on Curso.codDepartamento = Departamento.codDepartamento;


SELECT DISTINCT Curso.nomeCurso, Professor.nomeProfessor
from Curso 
inner join Disciplina  
on Curso.codCurso = Disciplina.codCurso
inner join Turma  
on Disciplina.codDisciplina = Turma.codDisciplina
inner join Professor  
on Turma.codProfessor = Professor.codProfessor;


select Aluno.nomeAluno, Departamento.nomeDepartamento
from Aluno 
inner join Matricula 
on Aluno.codAluno = Matricula.codAluno
inner join Turma 
on Matricula.codTurma = Turma.codTurma
inner join Disciplina 
on Turma.codDisciplina = Disciplina.codDisciplina
inner join Curso 
on Disciplina.codCurso = Curso.codCurso
inner join Departamento 
on Curso.codDepartamento = Departamento.codDepartamento;


select Aluno.nomeAluno, Departamento.nomeDepartamento from Aluno 
inner join Matricula 
on Aluno.codAluno = Matricula.codAluno
inner join Turma  
on Matricula.codTurma = Turma.codTurma
inner join Disciplina  
on Turma.codDisciplina = Disciplina.codDisciplina
inner join Curso  
on Disciplina.codCurso = Curso.codCurso
inner join Departamento 
on Curso.codDepartamento = Departamento.codDepartamento;


SELECT DISTINCT Sala.nomeSala from Sala 
inner join Campus 
on Sala.codCampus = Campus.codCampus
inner join Departamento 
on Campus.codCampus = Departamento.codCampus
where Departamento.codDepartamento = 5;


select Aluno.nomeAluno, Disciplina.nomeDisciplina, HistoricoNota.notaFinal from HistoricoNota 
inner join  Matricula 
on HistoricoNota.codMatricula = Matricula.codMatricula
inner join Aluno 
 on Matricula.codAluno = Aluno.codAluno
inner join Turma 
on Matricula.codTurma = Turma.codTurma
inner join Disciplina 
on Turma.codDisciplina = Disciplina.codDisciplina
where HistoricoNota.notaFinal < 6.0;


select Professor.nomeProfessor, Campus.nomeCampus from Professor 
inner join Departamento  
on Professor.codDepartamento = Departamento.codDepartamento
inner join Campus 
on Departamento.codCampus = Campus.codCampus;


select Funcionario.nomeFuncionario, Campus.nomeCampus from  Funcionario 
inner join Cargo  
ON Funcionario.codCargo = Cargo.codCargo
JOIN Campus 
ON Funcionario.codCampus = Campus.codCampus
where Cargo.descricaoCargo = 'Coordenador';


INSERT INTO Professor (nomeProfessor, email, dataContratacao, codDepartamento)
VALUES ('Mariana Torres', 'mariana.torres@gt.edu', '2024-03-01', 4);


INSERT INTO Curso (nomeCurso, cargaHoraria, codDepartamento)
VALUES ('Análise de Dados', 120, 3);


UPDATE Aluno
SET email = 'paula.atualizado@gt.edu'
WHERE codAluno = 12;


UPDATE Funcionario
SET salario = salario * 1.15
WHERE codCargo = 1;


DELETE FROM Funcionario
WHERE codFuncionario = 7;


INSERT INTO Campus (nomeCampus)
VALUES ('GlobalTech Virtual');


UPDATE Aluno
SET codCampus = 16
WHERE codAluno = 25;


UPDATE Campus
SET telefone = '0000-0000'
WHERE nomeCampus LIKE '%Norte%';


delete from Turma where dataFim < '2023-01-01';


DELETE FROM Disciplina
WHERE codCurso IS NULL;
