create database segundoBanco

use segundoBanco

create table Pacientes(
codigo integer not null,
nome varchar(50) not null,
endereco varchar(50),
cidade varchar(50) not null,
estado varchar(50),
cep varchar(20),
fone varchar(10),

primary key(codigo)
)

select * from Pacientes

insert into Pacientes (codigo, nome, endereco, cidade, estado, cep, fone)
values (1, 'Sharon Stone', 'Rua 10', 'Jales', 'SP', '15750-000', '36323535')

insert into Pacientes (codigo, nome, endereco, cidade, estado, cep, fone)
values (2, 'Julia Roberts', 'Rua 22', 'Urania', 'SP', '15650-000', '36324678')

insert into Pacientes (codigo, nome, endereco, cidade, estado, cep, fone)
values (3, 'Jose da Silva', 'Rua 29', 'Jales', 'SP', '15750-000', '36789000')

insert into Pacientes (codigo, nome, endereco, cidade, estado, cep, fone)
values (4, 'Cleo Pires', 'Rua 15', 'Jales', 'SP', '15750-000', '36321213')

insert into Pacientes (codigo, nome, endereco, cidade, estado, cep, fone)
values (5, 'Mel Lisboa', 'Rua 18', 'Fernandopolis', 'SP', '15650-000', '36321567')

insert into Pacientes (codigo, nome, cidade)
values (6, 'Vera Fischer', 'Jundiaí')

insert into Pacientes (codigo, nome, endereco, cidade, estado)
values (7, 'Rita Cadilac', 'Rua 20', 'Valinhos', 'SP')

insert into Pacientes (codigo, nome, endereco, cidade, estado)
values (8, 'Joana Prado', 'Rua 18', 'Louveira', 'SP')

insert into Pacientes (codigo, nome, endereco, cidade, estado)
values (9, 'Daniela Motoserra', 'Rua 30', 'Jundiaí', 'SP')

insert into Pacientes (codigo, nome, endereco, cidade, estado)
values (10, 'João Luís', 'Rua 10', 'Pocos de Caldas', 'MG')

select * from Pacientes

create table Consultas(
idconsulta integer not null,
codigopaciente integer not null,
dataconsulta date not null,
hora time not null,
valor decimal(5,2) not null,

primary key(idconsulta),
foreign key(codigopaciente) references Pacientes(codigo)
)

select * from Consultas

insert into Consultas(idconsulta, codigopaciente, dataconsulta, hora, valor)
values(1, 1, '01/03/2013', '10:00', 100)

insert into Consultas(idconsulta, codigopaciente, dataconsulta, hora, valor)
values(2, 2, '01/03/2013', '11:00', 150)

insert into Consultas(idconsulta, codigopaciente, dataconsulta, hora, valor)
values(3, 3, '10/04/2013', '10:00', 100)

insert into Consultas(idconsulta, codigopaciente, dataconsulta, hora, valor)
values(4, 4, '20/02/2013', '08:00', 150)

insert into Consultas(idconsulta, codigopaciente, dataconsulta, hora, valor)
values(5, 5, '12/02/2013', '15:00', 200)

insert into Consultas(idconsulta, codigopaciente, dataconsulta, hora, valor)
values(6, 6, '15/04/2013', '16:00', 100)

insert into Consultas(idconsulta, codigopaciente, dataconsulta, hora, valor)
values(7, 1, '10/01/2013', '12:00', 140)

insert into Consultas(idconsulta, codigopaciente, dataconsulta, hora, valor)
values(8, 1, '15/01/2013', '13:00', 150)

select * from Consultas

!-- < Modificações >

select * from Pacientes

alter table Pacientes add email varchar(50)

update Pacientes set email='mellisboa@gmail.com' where codigo=5

alter table Pacientes drop column fone

update Pacientes set nome='Joaquim José' where codigo=3

update Pacientes set estado='UF' where codigo=6

update Pacientes set endereco='Rua 24' where codigo=6

update Pacientes set cep='15700000' where cidade='Jales'

select * from Consultas

update Consultas set valor=valor*1.1 where dataconsulta>='01/04/2013' and dataconsulta='30/04/2013'

update Consultas set valor=200 where codigopaciente=1 
update Consultas set valor=200 where codigopaciente=3 
update Consultas set valor=200 where codigopaciente=6

update Consultas set valor=valor*0.8 where hora='10:00'

select * from Pacientes

delete from Pacientes where cidade='Valinhos'

delete from Pacientes where cidade='Louveira'

delete from Pacientes where endereco='Rua 30'

delete from Consultas where dataconsulta between '10/01/2003' and '15/01/2003' 

delete from Pacientes where estado='MG'

