create database primeirobanco

use primeirobanco

create table tipos(
codigo integer not null,
tipo varchar(20) not null, 
unidade varchar(2) not null,
primary key(codigo)
)

select * from tipos

insert into tipos (codigo, tipo, unidade)
values(1, 'Bebidas', 'LT')

insert into tipos (codigo, tipo, unidade)
values(2, 'Enlatados', 'LT')

insert into tipos (codigo, tipo, unidade)
values(3, 'Não Perecífeis', 'SC')

select * from tipos

create table produtos(
codproduto integer not null,
datacadastro date,
descricao varchar(20) not null,
codtipo integer not null,
quantidade integer not null,
precocusto decimal(5,2) not null,
precovenda decimal(5,2) not null,
vencimento date,

primary key(codproduto),
foreign key(codtipo) references tipos(codigo)
)

select * from produtos

insert into produtos (codproduto, datacadastro, descricao, codtipo, quantidade, precocusto, precovenda)
values(1, '26/05/2003','Coca-Cola', 1, 50, 2, 3)

insert into produtos (codproduto, datacadastro, descricao, codtipo, quantidade, precocusto, precovenda)
values(2, '26/05/2003','Milho', 2, 15, 1.5, 4)

insert into produtos (codproduto, datacadastro, descricao, codtipo, quantidade, precocusto, precovenda)
values(3, '27/05/2003','Açúcar', 3, 20, 4, 7.5)

insert into produtos (codproduto, datacadastro, descricao, codtipo, quantidade, precocusto, precovenda)
values(4, '28/05/2003','Sal', 3, 25, 3, 6)

insert into produtos (codproduto, datacadastro, descricao, codtipo, quantidade, precocusto, precovenda)
values(5, '28/05/2003','Farinha', 3, 23, 2.5, 3.5)

select * from produtos


!-- < .. Modificações .. >

alter table produtos drop column vencimento 

alter table produtos add qtdminimo integer 

update produtos set qtdminimo=10

update produtos set precovenda=precovenda*1.1

update produtos set precocusto=precocusto*0.8 where codtipo=3

update produtos set descricao='Pepsi' where descricao='Coca-Cola'

select * from tipos

alter table tipos drop column unidade

alter table tipos add sigla varchar(2)

update tipos set sigla='LT' where codigo=1

update tipos set sigla='LA' where codigo=2

update tipos set sigla='NP' where codigo=3

delete from produtos where descricao='sal'

delete from produtos where codtipo=2