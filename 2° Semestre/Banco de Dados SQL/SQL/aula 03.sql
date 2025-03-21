create database aula0511

use aula0511

set dateformat mdy

CREATE TABLE CURSO (
NUMCURSO INT NOT NULL,
NOME VARCHAR(25),
TOTALCREDITOS INT,
PRIMARY KEY (NUMCURSO) );

CREATE TABLE PROFESSOR (
NUMFUNC INT NOT NULL,
NOME VARCHAR(30),
ADMISSAO DATETIME,
AREAPESQUISA CHAR(30),
PRIMARY KEY (NUMFUNC));

CREATE TABLE ALUNO (
NUMALUNO INT NOT NULL,
NOME VARCHAR(30),
ENDERECO CHAR(30),
CIDADE CHAR(30),
TELEFONE VARCHAR(15),
NUMCURSO INT,
PRIMARY KEY (NUMALUNO),
FOREIGN KEY (NUMCURSO) REFERENCES CURSO(NUMCURSO) );

CREATE TABLE DISCIPLINA (
NUMDISP INT NOT NULL,
NOME VARCHAR(25),
QUANTCREDITOS INT,
PRIMARY KEY (NUMDISP) );

CREATE TABLE DISCIPLINACURSO (
NUMDISP INT NOT NULL,
NUMCURSO INT NOT NULL,
PRIMARY KEY (NUMDISP, NUMCURSO),
FOREIGN KEY (NUMDISP) REFERENCES DISCIPLINA(NUMDISP),
FOREIGN KEY (NUMCURSO) REFERENCES CURSO(NUMCURSO) );

CREATE TABLE AULA (
NUMALUNO INT NOT NULL,
NUMDISP INT NOT NULL,
NUMFUNC INT NOT NULL,
SEMESTRE CHAR(7) NOT NULL,
NOTA DECIMAL(4,2),
PRIMARY KEY (NUMALUNO, NUMDISP, NUMFUNC, SEMESTRE),
FOREIGN KEY (NUMALUNO) REFERENCES ALUNO(NUMALUNO),
FOREIGN KEY (NUMDISP) REFERENCES DISCIPLINA(NUMDISP),
FOREIGN KEY (NUMFUNC) REFERENCES PROFESSOR(NUMFUNC) );


INSERT INTO CURSO(NumCurso, Nome, TotalCreditos)
VALUES ( 2142, 'Engenharia Civil', 1500);

INSERT INTO CURSO(NumCurso, Nome, TotalCreditos)
VALUES (2143, 'Ciencia da Computacao', 2000);

INSERT INTO CURSO(NumCurso, Nome, TotalCreditos)
VALUES (2144, 'Direito', 1750);

INSERT INTO CURSO(NumCurso, Nome, TotalCreditos)
VALUES (2145, 'Pedagogia', 1500);

INSERT INTO CURSO(NumCurso, Nome, TotalCreditos)
VALUES (2146, 'Odontologia', 1600);

INSERT INTO PROFESSOR (NumFunc, Nome, Admissao, AreaPesquisa)
VALUES ( 45675, 'Abgair Simon Ferreira', '04-10-1992', 'Banco de Dados');

INSERT INTO PROFESSOR (NumFunc, Nome, Admissao, AreaPesquisa)
VALUES (45690, 'Ramon Travanti', '05-20-1993', 'Direito Romano');

INSERT INTO PROFESSOR (NumFunc, Nome, Admissao, AreaPesquisa)
VALUES (45691, 'Gustavo Golveia Netto', '04-05-1993', 'Sociologia');

INSERT INTO PROFESSOR (NumFunc, Nome, Admissao, AreaPesquisa)
VALUES (45692, 'Marcos Salvador', '03-31-1993', 'Matematica Financeira');

INSERT INTO PROFESSOR (NumFunc, Nome, Admissao, AreaPesquisa)
VALUES (45693, 'Cintia Falcao', '02-15-1993', 'Engenharia Software');

INSERT INTO ALUNO (NumAluno, Nome, Endereco, Cidade, Telefone, NumCurso)
VALUES ( 111, 'Edvaldo Carlos Silva', 'Av.Sao Carlos, 186', 'Sao Carlos - SP','(017) 276-9999', 2143);

INSERT INTO ALUNO (NumAluno, Nome, Endereco, Cidade, Telefone, NumCurso)
VALUES (112, 'Joao Benedito Scapin', 'R.Jose Bonifacio, 70', 'Sao Carlos - SP','(017) 273-8974', 2142);

INSERT INTO ALUNO (NumAluno, Nome, Endereco, Cidade, Telefone, NumCurso)
VALUES (113, 'Carol Antonia Silveira', 'R.Luiz Camoes, 120', 'Ibate - SP', '(017)278-8568', 2145);

INSERT INTO ALUNO (NumAluno, Nome, Endereco, Cidade, Telefone, NumCurso)
VALUES (114, 'Marcos Joao Casanova', 'Av. Sao Carlos, 176', 'Sao Carlos - SP','(017) 274-9874', 2143);

INSERT INTO ALUNO (NumAluno, Nome, Endereco, Cidade, Telefone, NumCurso)
VALUES (115, 'Simone Cristina Lima', 'R.Raul Junior, 180', 'Sao Carlos - SP','(017) 273-9865', 2144);

INSERT INTO ALUNO (NumAluno, Nome, Endereco, Cidade, Telefone, NumCurso)
VALUES (116, 'Ailton Castro', 'R.Antonio Carlos, 120', 'Ibate - SP', '(017) 278-8568', 2142);

INSERT INTO ALUNO (NumAluno, Nome, Endereco, Cidade, Telefone, NumCurso)
VALUES (117, 'Jose Paulo Figueira', 'R. XV Novembro, 871', 'Sao Carlos - SP','(017) 274-9874', 2145);

INSERT INTO DISCIPLINA (NumDisp, Nome, QuantCreditos)
VALUES ( 1, 'Banco de Dados', 30);

INSERT INTO DISCIPLINA (NumDisp, Nome, QuantCreditos)
VALUES (2, 'Estrutura de Dados', 30);

INSERT INTO DISCIPLINA (NumDisp, Nome, QuantCreditos)
VALUES (3, 'Direito Penal', 25);

INSERT INTO DISCIPLINA (NumDisp, Nome, QuantCreditos)
VALUES (4, 'Calculo Numerico', 30);

INSERT INTO DISCIPLINA (NumDisp, Nome, QuantCreditos)
VALUES (5, 'Psicologia Infantil', 25);

INSERT INTO DISCIPLINA (NumDisp, Nome, QuantCreditos)
VALUES (6, 'Direito Tributario', 33);

INSERT INTO DISCIPLINA (NumDisp, Nome, QuantCreditos)
VALUES (7, 'Engenharia Software', 27);

INSERT INTO AULA (NumAluno, NumDisp, NumFunc, Semestre, Nota)
VALUES ( 111, 1, 45675, '01/1998', 8.5);

INSERT INTO AULA (NumAluno, NumDisp, NumFunc, Semestre, Nota)
VALUES (111, 2, 45675, '01/1998', 6.0);

INSERT INTO AULA (NumAluno, NumDisp, NumFunc, Semestre, Nota)
VALUES (111, 2, 45675, '02/1998', 7.0);

INSERT INTO AULA (NumAluno, NumDisp, NumFunc, Semestre, Nota)
VALUES (115, 3, 45690, '01/1998', 4.5);

INSERT INTO AULA (NumAluno, NumDisp, NumFunc, Semestre, Nota)
VALUES (115, 3, 45690, '02/1998', 7.5);

INSERT INTO AULA (NumAluno, NumDisp, NumFunc, Semestre, Nota)
VALUES (111, 4, 45692, '01/1998', 8.0);

INSERT INTO AULA (NumAluno, NumDisp, NumFunc, Semestre, Nota)
VALUES (112, 4, 45692, '01/1998', 7.0);

INSERT INTO AULA (NumAluno, NumDisp, NumFunc, Semestre, Nota)
VALUES (113, 5, 45691, '01/1998', 7.5);

INSERT INTO AULA (NumAluno, NumDisp, NumFunc, Semestre, Nota)
VALUES (115, 6, 45690, '01/1998', 9.0);

INSERT INTO AULA (NumAluno, NumDisp, NumFunc, Semestre, Nota)
VALUES (111, 7, 45693, '01/1998', 10.0);

INSERT INTO AULA (NumAluno, NumDisp, NumFunc, Semestre, Nota)
VALUES (112, 7, 45693, '01/1998', 5.5);

INSERT INTO AULA (NumAluno, NumDisp, NumFunc, Semestre, Nota)
VALUES (112, 7, 45693, '02/1998', 10.0);

INSERT INTO AULA (NumAluno, NumDisp, NumFunc, Semestre, Nota)
VALUES (114, 1, 45675, '01/1998', 7.0);

INSERT INTO AULA (NumAluno, NumDisp, NumFunc, Semestre, Nota)
VALUES (114, 2, 45675, '01/1998', 8.0);

INSERT INTO AULA (NumAluno, NumDisp, NumFunc, Semestre, Nota)
VALUES (114, 4, 45692, '01/1998', 6.5);

INSERT INTO AULA (NumAluno, NumDisp, NumFunc, Semestre, Nota)
VALUES (114, 4, 45692, '02/1998', 8.5);

INSERT INTO AULA (NumAluno, NumDisp, NumFunc, Semestre, Nota)
VALUES (116, 4, 45692, '01/1998', 3.5);

INSERT INTO AULA (NumAluno, NumDisp, NumFunc, Semestre, Nota)
VALUES (116, 4, 45692, '02/1998', 9.5);

INSERT INTO AULA (NumAluno, NumDisp, NumFunc, Semestre, Nota)
VALUES (114, 7, 45693, '01/1998', 9.5);

INSERT INTO AULA (NumAluno, NumDisp, NumFunc, Semestre, Nota)
VALUES (116, 7, 45693, '01/1998', 8.5);

INSERT INTO DISCIPLINACURSO(NumDisp, NumCurso)
VALUES (1, 2143);

INSERT INTO DISCIPLINACURSO(NumDisp, NumCurso)
VALUES (2, 2143);

INSERT INTO DISCIPLINACURSO(NumDisp,NumCurso)
VALUES (3, 2144);

INSERT INTO DISCIPLINACURSO(NumDisp, NumCurso)
VALUES (4, 2143);

INSERT INTO DISCIPLINACURSO(NumDisp, NumCurso)
VALUES (4, 2142);

INSERT INTO DISCIPLINACURSO(NumDisp, NumCurso)
VALUES (5, 2145);

INSERT INTO DISCIPLINACURSO(NumDisp, NumCurso)
VALUES (6, 2144);

INSERT INTO DISCIPLINACURSO(NumDisp, NumCurso)
VALUES (7, 2143);

INSERT INTO DISCIPLINACURSO(NumDisp, NumCurso)
VALUES (7, 2142);

select * from aluno
select * from aula

select aluno.nome as Nome_Aula, avg(aula.nota) as Media_nome from aluno 
inner join aula on aluno.numaluno = aula.numaluno 
group by aluno.nome

select disciplina.nome as Disciplina_Nome, avg(aula.nota) as Media_disciplina from disciplina 
inner join aula on disciplina.numdisp = aula.numdisp
group by disciplina.nome order by avg(aula.nota)

select professor.nome as Nome_Professor, avg(aula.nota) as Media from professor
inner join aula on professor.numfunc = aula.numfunc
group by professor.nome order by avg(aula.nota) 

select curso.nome as Nome_Curso, disciplina.nome as Nome_Disciplina from curso 
inner join disciplinacurso on curso.numcurso = disciplinacurso.numcurso
inner join disciplina on disciplinacurso.numdisp = disciplina.numdisp 

SELECT DISTINCT PROFESSOR.NOME AS NOME_PROFESSOR, CURSO.NOME AS NOME_CURSO FROM PROFESSOR
INNER JOIN AULA ON AULA.NUMFUNC = PROFESSOR.NUMFUNC
INNER JOIN DISCIPLINA ON DISCIPLINA.NUMDISP = AULA.NUMDISP
INNER JOIN DISCIPLINACURSO ON DISCIPLINA.NUMDISP = DISCIPLINACURSO.NUMDISP
INNER JOIN CURSO ON CURSO.NUMCURSO = DISCIPLINACURSO.NUMCURSO

!-- <Exercícios>

a)
select * from curso

b) 
select * from aluno
select Nome, Telefone, Cidade from aluno where Cidade='Sao Carlos - SP' order by Nome desc

c)
select * from professor
select nome, admissao from professor where admissao<'01/jan/1993'

d)
select * from aluno
select nome from aluno where nome like 'J%'

e)
select * from disciplina
select * from curso
select * from disciplinacurso
select disciplina.nome, curso.nome from disciplina
inner join disciplinacurso on disciplinacurso.numdisp = disciplina.numdisp
inner join curso on curso.numcurso = disciplinacurso.numcurso
where curso.nome='Ciencia da Computacao'

f)
select curso.nome, disciplina.nome from curso
inner join disciplinacurso on disciplinacurso.numcurso = curso.numcurso
inner join disciplina on disciplina.numdisp = disciplinacurso.numdisp 
where disciplina.nome='Calculo Numerico'

g)
select * from aluno
select * from aula
select * from disciplina
select  aluno.nome, disciplina.nome from aluno
inner join aula on aula.numaluno = aluno.numaluno
inner join disciplina on aula.numdisp = disciplina.numdisp
where aluno.nome='Marcos Joao Casanova' and semestre='01/1998' 

h)

select disciplina.nome, aluno.nome, aula.nota from aluno
inner join aula on aluno.numaluno = aula.numaluno
inner join disciplina on aula.numdisp = disciplina.numdisp
where aluno.nome='Ailton Castro' and aula.nota<6.0

i)
SELECT ALUNO.NOME AS Nome_Aluno, disciplina.nome as Nome_Disciplina, aula.nota as Nota from aluno 
inner join aula on aluno.numaluno=aula.numaluno
inner join disciplina on aula.numdisp=disciplina.numdisp
where disciplina.nome='Calculo Numerico' and aula.semestre = '01/1998' and aula.nota<7

j)
select professor.nome as Nome_Professor, disciplina.nome as Nome_Disciplina from professor
inner join aula on professor.numfunc = aula.numfunc 
inner join disciplina on disciplina.numdisp = aula.numdisp 
where professor.nome='Ramon Travanti'

k)
select * from disciplina
select * from aula 
select * from professor 
select professor.nome, disciplina.nome from professor
inner join aula on aula.numfunc = professor.numfunc
inner join disciplina on disciplina.numdisp = aula.numdisp
where professor.areapesquisa='Banco de Dados'

l)
select * from aula
select * from disciplina
select max(aula.nota) as Maior_Nota, min(aula.nota) as Menor_Nota, disciplina.nome from aula
inner join disciplina on aula.numdisp = disciplina.numdisp
where disciplina.nome='Calculo Numerico' and semestre='01/1998' 
group by disciplina.nome

m)
select * from disciplina
select * from professores
select  professor.nome as Professor, disciplina.nome as Disciplina, aluno.nome as Aluno from professor
inner join aula on aula.numfunc = professor.numfunc 
inner join disciplina on disciplina.numdisp = aula.numdisp
inner join aluno on aluno.numaluno = aula.numaluno
where aula.semestre='01/1998' order by aluno.nome asc 

n)
select aluno.nome as Nome, disciplina.nome as Disciplina, aula.nota as Nota from aluno
inner join aula on aula.numaluno = aluno.numaluno
inner join disciplina on disciplina.numdisp = aula.numdisp
inner join curso on curso.numcurso = aluno.numcurso
where aula.semestre='01/1998' and curso.nome='Ciencia da Computacao'

o) 
select avg(aula.nota) as Media from aula
inner join professor on aula.numfunc = professor.numfunc
where professor.nome='Marcos Salvador' 

p)
select aluno.nome as Nome, disciplina.nome as Disciplina, aula.nota as Nota from aluno
inner join aula on aula.numaluno = aluno.numaluno
inner join disciplina on disciplina.numdisp = aula.numdisp
where aula.nota between 5.0 and 7.0 order by disciplina.nome asc 

q)
select avg(aula.nota) as Media from aula
inner join disciplina on disciplina.numdisp = aula.numdisp
where disciplina.nome='Calculo Numerico' and aula.semestre='01/1998'

r)
select count(aluno.nome) as QntALunos from aluno
inner join aula on aula.numaluno = aluno.numaluno
inner join professor on professor.numfunc = aula.numfunc
where professor.nome='Abgair Simon Ferreira' and aula.semestre='01/1998'

s)
select * from aluno
select * from aula
select aluno.nome as Nome, avg(aula.nota) as Media_Notas, count(aula.numaluno) as QntAulas from aula
inner join aluno on aluno.numaluno = aula.numaluno
where aluno.nome='Edvaldo Carlos Silva' and aula.numaluno=111 
group by aluno.nome

t)
select disciplina.nome as Disciplina, avg(aula.nota) as Media, aula.semestre as Semestre from aula
inner join disciplina on disciplina.numdisp = aula.numdisp
where aula.semestre='01/1998' 
group by disciplina.nome, aula.semestre order by disciplina.nome asc 

u)
select * from aula
select * from professor
select professor.nome, avg(aula.nota) as Media, count(aula.numfunc) as QntNotasProfessor, aula.semestre as Semestre from aula
inner join professor on professor.numfunc = aula.numfunc
where aula.semestre='01/1998' 
group by aula.semestre, professor.nome

v)
select avg(aula.nota) as Media, disciplina.nome as Disciplina, curso.nome as Curso, aula.semestre as Semestre from aula
inner join disciplina on disciplina.numdisp = aula.numdisp
inner join disciplinacurso on disciplinacurso.numdisp = disciplina.numdisp
inner join curso on curso.numcurso = disciplinacurso.numcurso
where curso.nome='Ciencia da Computacao' and aula.semestre='01/1998' 
group by disciplina.nome, curso.nome, aula.semestre

w)
select disciplina.nome as Nome_disciplina, aula.nota, aluno.nome as Nome_Aluno, SUM(curso.TotalCreditos) as soma_creditos from aluno
inner join aula on aula.numaluno = aluno.numaluno
inner join disciplina on aula.numdisp = disciplina.numdisp
inner join disciplinacurso on disciplinacurso.numdisp = disciplina.numdisp
inner join curso on curso.numcurso=disciplinacurso.numcurso
where aula.nota >= 7.0 and aluno.nome = 'Edvaldo Carlos Silva'
group by disciplina.nome, aula.nota, aluno.nome

x)
select distinct aluno.nome as Nome, curso.nome as Curso, sum(curso.totalcreditos) as Somacreditos, aula.nota from aluno 
inner join curso on curso.numcurso = aluno.numcurso
inner join disciplinacurso on disciplinacurso.numcurso = curso.numcurso
inner join aula on aula.numdisp = disciplinacurso.numdisp
where aula.nota>=7.0
group by aluno.nome, aula.nota, curso.nome
having sum(curso.totalcreditos)>=70 

y) 
select aluno.nome as Nome, disciplina.nome as Disciplina, professor.nome as Professor, aula.semestre, aula.nota, curso.nome as Curso from professor 
inner join Aula on Aula.numfunc = professor.numfunc
inner join disciplina on Aula.numdisp = disciplina.numdisp
inner join disciplinacurso on disciplinacurso.numdisp = disciplina.numdisp
inner join curso on curso.numcurso = disciplinacurso.numcurso
inner join aluno on curso.numcurso = aluno.numcurso
where aula.semestre='01/1998' and curso.nome='Ciencia da Computacao' and aula.nota>8.0

