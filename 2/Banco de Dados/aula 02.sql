CREATE TABLE TipoEnd
(
  Cod_TipoEnd   int identity not null,
  Nome_TipoEnd  varchar(30)     not null,
  Constraint PK_TipoEnd Primary Key(Cod_TipoEnd),
  Constraint UQ_TipoEnd Unique(Nome_TipoEnd)
)
GO
CREATE TABLE Estado
(
  Sigla_Est  char(02)     not null,
  Nome_Est   varchar(100) not null,
  
  Constraint PK_Est Primary Key(Sigla_Est),
  Constraint UQ_Est Unique(Nome_Est)
)
GO
CREATE TABLE Cidade
(
  Cod_Cid    int Identity Not Null,
  Sigla_Est  char(02)     Not Null,
  Nome_Cid   varchar(100) Not Null,
 
  Constraint PK_Cid Primary Key(Cod_Cid),
  Constraint FK_Cid Foreign Key(Sigla_Est) References Estado(Sigla_Est),
  Constraint UQ_Cid Unique(Sigla_Est,Nome_Cid)
)
GO
CREATE TABLE TipoCli
(
  Cod_TipoCli  int identity not null,
  Nome_TipoCli varchar(100) not null,
 
  Constraint PK_TipoCli Primary key(Cod_TipoCli),
  Constraint UQ_TipoCli Unique(Nome_TipoCli)
)
GO
CREATE TABLE Cliente
(
  Cod_Cli         int Identity       not null,
  Cod_TipoCli int                     not null,
  Nome_Cli      varchar(100)   not null,
  Data_CadCli smalldatetime not null Default Getdate(),
  Renda_Cli     decimal(10,2) not null Default 0,
  Sexo_Cli       char(01)           not null Default 'F',

  Constraint PK_Cli  Primary Key(Cod_Cli),
  Constraint FK_Cli  Foreign Key(Cod_TipoCli)References TipoCli(Cod_TipoCli),
  Constraint CH_Cli1  Check(Renda_Cli >=0),
  Constraint CH_Cli2  Check(Sexo_Cli IN('F','M'))
)
GO
CREATE TABLE Conjuge
(
  Cod_Cli          int                      not null,
  Nome_Conj   char(30)            not null,
  Renda_Conj  decimal(10,2)   not null Default 0,
  Sexo_Conj    char(01)             not null Default 'M',
  Constraint PK_Conj  Primary Key(Cod_Cli),
  Constraint FK_Conj  Foreign Key(Cod_Cli) References Cliente(Cod_Cli),
  Constraint CH_Conj1 Check(Renda_Conj >=0),
  Constraint CH_Conj2 Check(Sexo_Conj IN ('F','M'))
)
GO
CREATE TABLE Endereco
(
  Cod_End          int identity    not null,
  Cod_TipoEnd  int                 not null,
  Cod_Cid          int                  not null,
  Cod_Cli           int                   not null,
  Nome_Rua     varchar(100)  not null,
  Nome_Bairro  varchar(100)  not null,
  Compl_End    varchar(100)        null,

  Constraint PK_End Primary Key(Cod_End),
  Constraint FK_End1 Foreign Key(Cod_TipoEnd) References TipoEnd(Cod_TipoEnd),
  Constraint FK_End2 Foreign Key(Cod_Cid) References Cidade(Cod_Cid),
  Constraint FK_End3 Foreign Key(Cod_Cli) References Cliente(Cod_Cli)
)
GO
CREATE TABLE Credito
(
  Num_Lanc     int identity        not null,
  Cod_Cli         int                     not null,
  Cred_Cli        decimal(10,2) not null,
  Data_CredCli smalldatetime not null,
  Constraint PK_Cred Primary Key(Num_Lanc),
  Constraint FK_Cred Foreign Key(Cod_Cli) References Cliente(Cod_Cli),
  Constraint CH_Cred Check(Cred_Cli > 0)
)
GO
CREATE TABLE Fone
(
  Num_Lanc int identity   not null, 
  Cod_Cli  int                    not null,
  Num_Fone char(10)      not null,
  Num_DDD  char(05)     not null Default '011',
  Constraint PK_Fone Primary Key(Num_Lanc),
  Constraint FK_Fone Foreign Key(Cod_Cli) References Cliente(Cod_Cli)
)
GO
CREATE TABLE EMail
(
  Num_Lanc  int identity    not null, 
  Cod_Cli      int                  not null,
  EMail_Cli    varchar(255) not null,
  Constraint PK_Email Primary Key(Num_Lanc),
  Constraint FK_Emails Foreign Key(Cod_Cli) References Cliente(Cod_Cli)
)
GO
CREATE TABLE StatusPedido
(
  Cod_Sta    smallint identity  not null,
  Sta_Ped    varchar(100)       not null,
  Constraint PK_StatusPed Primary Key(Cod_Sta),
  Constraint UQ_StatusPed Unique(Sta_Ped)
)
GO
CREATE TABLE Funcionario
(
  Cod_Func        int Identity  not null,
  Nome_Func     varchar(100)  not null,
  Data_CadFunc smalldatetime not null Default Getdate(),
  Sexo_Func       char(01)      not null Default 'F',
  Sal_Func     decimal(10,2) not null Default 200,
  End_Func     varchar(100)  not null,

  Constraint PK_Func  Primary Key(Cod_Func),
  Constraint CH_Func1  Check(Data_CadFunc >=Getdate()),
  Constraint CH_Func2  Check(Sexo_Func IN ('F','M')),
  Constraint CH_Func3  Check(Sal_Func >=0)
)
GO
CREATE TABLE Bonus
(
  Num_Lanc   int identity  not null,
  Cod_Func   int           not null,
  Data_Bonus smalldatetime not null default Getdate(),
  Val_Bonus  decimal(10,2) not null, 

  Constraint PK_Bonus Primary Key(Num_Lanc),
  Constraint FK_Bonus Foreign Key(Cod_Func) References Funcionario(Cod_Func),
  Constraint CH_Bonus1 Check(Data_Bonus >= Getdate()),
  Constraint CH_Bonus2 Check(Val_Bonus > 0)
)
GO
CREATE TABLE Pontuacao
(
  Num_Lanc   int identity  not null,
  Cod_Func   int           not null,
  Data_Pto   smalldatetime not null default Getdate(),
  Pto_Func   decimal(4,2)  not null, 

  Constraint PK_Pto Primary Key(Num_Lanc),
  Constraint FK_Pto Foreign Key(Cod_Func) References Funcionario(Cod_Func),
  Constraint CH_Pto1 Check(Data_Pto >= Getdate()),
  Constraint CH_Pto2 Check(Pto_Func > 0)
)
GO 
CREATE TABLE Historico
(
  Num_Lanc  int identity  not null,
  Cod_Func  int           not null, 
  Data_Hist smalldatetime not null Default Getdate(),
  Sal_Ant   decimal(10,2) not null, 
  Sal_Atual decimal(10,2) not null, 

  Constraint PK_Hist  Primary Key(Num_Lanc),
  Constraint FK_Hist  Foreign Key(Cod_Func) References Funcionario(Cod_Func),
  Constraint CH_Hist1 Check(Data_Hist >= Getdate()),
  Constraint CH_Hist2 Check(Sal_Ant >= 0),
  Constraint CH_Hist3 Check(Sal_Ant > 0)
)
GO
CREATE TABLE Dependente
(
  Cod_Dep         int  identity not null,
  Cod_Func        int           not null,
  Nome_Dep       varchar(100)  not null,
  Data_NascDep smalldatetime not null,
  Sexo_Dep        char(01)      not null Default 'F',
 
  Constraint PK_Dep Primary Key(Cod_Dep),
  Constraint FK_Dep Foreign Key(Cod_Func)References Funcionario(Cod_Func),
  Constraint CH_Dep Check(Sexo_Dep IN ('F','M'))
)
GO
CREATE TABLE Pedido
(
  Num_Ped  int identity  not null,
  Cod_Cli  int           not null,
  Cod_Func int           not null,
  Cod_Sta  smallint      not null,
  Data_Ped smalldatetime not null Default Getdate(),
  Val_Ped  decimal(10,2) not null Default 0,

  Constraint PK_Pedido  Primary Key(Num_Ped),
  Constraint FK_Pedido1 Foreign Key(Cod_Cli) References Cliente(Cod_Cli),
  Constraint FK_Pedido2 Foreign Key(Cod_Cli) References Funcionario(Cod_Func),
  Constraint CH_Pedido1  Check(Data_Ped >=getdate()),
  Constraint CH_Pedido2  Check(Val_Ped >=0)
)
GO
CREATE TABLE Parcela
(
  Num_Par   smallint             not null,
  Num_Ped   int                     not null,
  Data_Venc smalldatetime not null Default getdate(),
  Val_Venc  decimal(10,2)   not null,
  Data_Pgto smalldatetime        null,
  Val_Pgto   as
       CASE
            WHEN Data_Pgto < Data_Venc THEN Val_Venc * 0.9
            WHEN Data_Pgto = Data_Venc THEN Val_Venc 
            WHEN Data_Pgto > Data_Venc THEN Val_Venc * 1.1
      END,

  Constraint PK_Parcela    Primary key(Num_Par,Num_Ped),
  Constraint FK_Parcela    Foreign Key(Num_Ped)References Pedido(Num_Ped),
  Constraint CH_Parcela1 Check(Data_Venc >= getdate()),
  Constraint CH_Parcela2 Check(Val_Venc >= 0),
)  
GO
CREATE TABLE TipoProd
(
  Cod_TipoProd  int identity not null,
  Nome_TipoProd varchar(100) not null,
  
  Constraint PK_TipoProd Primary Key(Cod_TipoProd),
  Constraint UQ_TipoProd Unique(Nome_TipoProd)
)
GO  
CREATE TABLE Produto
(
  Cod_Prod          int identity        not null,
  Cod_TipoProd  int                     not null,
  Nome_Prod       varchar(100)   not null,
  Qtd_EstqProd   int                     not null Default 0,
  Val_UnitProd     decimal(10,2)  not null,
  Val_Total           AS Qtd_EstqProd * Val_UnitProd,
  Constraint PK_Prod  Primary Key(Cod_Prod),
  Constraint FK_Prod  Foreign Key(Cod_TipoProd) References TipoProd(Cod_TipoProd),
  Constraint UQ_Prod  Unique(Nome_Prod),
  Constraint CH_Prod1 Check(Qtd_EstqProd >= 0),
  Constraint CH_Prod2 Check(Val_UnitProd >  0)
)
GO  
CREATE TABLE Itens
(
  Num_Ped    int           not null,
  Cod_Prod   int           not null,
  Qtd_Vend   int           not null,
  Val_Vend   decimal(10,2) not null,

  Constraint PK_Itens   Primary Key(Num_Ped,Cod_Prod),
  Constraint FK_Itens1  Foreign Key(Num_Ped)  References Pedido(Num_Ped),
  Constraint FK_Itens2  Foreign Key(Cod_Prod) References Produto(Cod_Prod),
  Constraint CH_Itens1  Check(Qtd_Vend > 0),
  Constraint CH_Itens2  Check(Val_Vend > 0)
)
GO

/* **************************************************************************/
/*   Criando as Procedures que geram dados para as Tabelas      */
/* **************************************************************************/
CREATE PROCEDURE P_GeraDadosFuncionario
AS
ALTER TABLE Funcionario
NOCHECK CONSTRAINT CH_Func1

INSERT Funcionario VALUES('Antonio Antonino Antones','01/02/00','M',1500.00,'Rua A	')
INSERT Funcionario VALUES('Amaro Merico Vespucio','02/02/00','M',2500.00,'Rua B')
INSERT Funcionario VALUES('Abílio Abel Garcia','03/02/01','M',1000.00,'Rua C')
INSERT Funcionario VALUES('Bia Bianca Bones','04/03/01','F',5000.25,'Rua D')
INSERT Funcionario VALUES('Beatriz Bertioga','05/05/01','F',300.00,'Rua E')
INSERT Funcionario VALUES('Caio Cesar Cearez','06/05/01','M',250.00,',Rua F')
INSERT Funcionario VALUES('Celso Cesare','07/06/01','M',1542.36,'Rua J')
INSERT Funcionario VALUES('Danilo Douglas','08/06/01','M',1524.56,'Rua K')
INSERT Funcionario VALUES('Denis Denilo','09/07/01','M',5235.56,'Rua L')
INSERT Funcionario VALUES('Everton Evaristo','10/07/01','M',2542.25,'Rua M')
INSERT Funcionario VALUES('Evanir Eva','11/08/01','M',4523.54,'Rua N')
INSERT Funcionario VALUES('Fabio Fabricio','12/08/01','M',1524.25,'Rua O')
INSERT Funcionario VALUES('Fabiola Fabiolo','02/01/02','F',2554.25,'Rua P')
INSERT Funcionario VALUES('Geraldo Gomes','03/010/02','M',1542.25,'Rua Q')
INSERT Funcionario VALUES('Helio Heliópolis','04/01/02','M',1542.23,'Rua R')
INSERT Funcionario VALUES('Irineu Irene','05/02/02','M',2523.00,'Rua S')
INSERT Funcionario VALUES('Jonas jackes','05/02/02','M',2500.00,'Rua T')
INSERT Funcionario VALUES('Leandro Lago','06/02/02','M',1500.00,'Rua U')
INSERT Funcionario VALUES('Lucio Lacio','07/03/02','M',2500.00,'Rua V')
INSERT Funcionario VALUES('Lecio Licio','08/04/02','M',1420.00,'Rua X')
INSERT Funcionario VALUES('Mario Mendes','06/02/02','M',1262.00,'Rua W')
INSERT Funcionario VALUES('Olavo Odavlas','07/07/02','M',1540.00,'Rua Y')
ALTER TABLE Funcionario
CHECK CONSTRAINT CH_Func1
GO
/* ***************************************************************************************************** */
/* ***************************************************************************************************** */
CREATE PROCEDURE P_GeraDadosBonus  
@Val_Bonus decimal(10,2)
AS
ALTER TABLE Bonus
NOCHECK CONSTRAINT CH_Bonus1

DECLARE @Cod_Func int
DECLARE Cursor_Funcionario CURSOR
FOR SELECT Cod_Func FROM Funcionario

OPEN Cursor_Funcionario

FETCH NEXT FROM Cursor_Funcionario INTO @Cod_Func

WHILE @@Fetch_Status = 0
BEGIN
   INSERT Bonus(Cod_Func,Data_Bonus,Val_Bonus)
    VALUES(@Cod_Func,getdate()-30,@Val_Bonus)

    FETCH NEXT FROM Cursor_Funcionario INTO @Cod_Func
END
DEALLOCATE Cursor_Funcionario
ALTER TABLE Bonus
NOCHECK CONSTRAINT CH_Bonus1
GO
/* ***************************************************************************************************** */
/* ***************************************************************************************************** */
CREATE PROCEDURE P_GeraDadosPontuacao 
@Val_Pontos decimal(10,2),
@Cod_Func1 int,
@Cod_Func2 int
AS

ALTER TABLE Pontuacao
NOCHECK CONSTRAINT CH_Pto1

DECLARE @Cod_Func int
DECLARE Cursor_Funcionario CURSOR
FOR SELECT Cod_Func FROM Funcionario
        WHERE Cod_Func BETWEEN @Cod_Func1 AND @Cod_Func2	

OPEN Cursor_Funcionario

FETCH NEXT FROM Cursor_Funcionario INTO @Cod_Func

WHILE (@@Fetch_Status = 0)
BEGIN
    INSERT Pontuacao(Cod_Func,Data_Pto,Pto_Func)
    VALUES(@Cod_Func,getdate()-30,@Val_Pontos)
    FETCH NEXT FROM Cursor_Funcionario INTO @Cod_Func
END
DEALLOCATE Cursor_Funcionario
ALTER TABLE Pontuacao
NOCHECK CONSTRAINT CH_Pto1
GO
/* ***************************************************************************************************** */
/* ***************************************************************************************************** */
CREATE PROCEDURE P_GeraDadosHistorico
AS
ALTER TABLE Historico
NOCHECK CONSTRAINT CH_Hist1
INSERT Historico
SELECT Cod_Func,Getdate() - 30,
              Convert(Decimal(10,2),Sal_Func/2),
              Sal_Func
FROM Funcionario
ALTER TABLE Historico
CHECK CONSTRAINT CH_Hist1
GO
/* ***************************************************************************************************** */
/* ***************************************************************************************************** */
GO
CREATE PROCEDURE P_GeraDadosPedido
AS
ALTER TABLE Pedido
NOCHECK CONSTRAINT CH_Pedido1,FK_Pedido1,FK_Pedido2

DECLARE @Cod_Func int,
                    @Cod_Cli    int,
                    @Cod_Sta   int,
                    @Data Varchar(255),
                    @DataPed smalldatetime,
                    @Cod_CliLim    int,
                    @Cod_StaLim   int,
                    @Cod_FuncLim int

SELECT @Cod_FuncLim = Max(Cod_Func) FROM Funcionario
SELECT @Cod_CliLim = Max(Cod_Cli) FROM Cliente
SELECT @Cod_StaLim = Max(Cod_Sta) FROM StatusPedido

SET @Cod_Func = 1
SET @Cod_Cli = 1
SET @Cod_Sta = 1

WHILE @Cod_Func < @Cod_FuncLim
BEGIN
   WHILE @Cod_Cli < @Cod_CliLim
   BEGIN   
          WHILE @Cod_Sta <= @Cod_StaLim
          BEGIN
                  SET @Data = CONVERT(Char(02),MONTH(DATEADD(mm,@Cod_Sta*2,Getdate())))
                  SET @Data = @Data + '/' + CONVERT(Char(02),DAY(GETDATE() -@Cod_Sta*3))
                  SET @Data = @Data + '/' + CONVERT(Char(04),YEAR(DATEADD(YY,-1*@Cod_Sta,GETDATE())))
                  SET @DataPed = Convert(smalldatetime,@Data)              
                  INSERT Pedido VALUES(@Cod_Cli,@Cod_Func,@Cod_Sta,@Data,100*@Cod_Cli)
                  SET @Cod_Sta = @Cod_Sta + 1
          END 
          SET @Cod_Cli = @Cod_Cli + 1
          SET @Cod_Sta = 1
    END
   SET @Cod_Func = @Cod_Func + 1
   SET @Cod_Cli = 1
END
ALTER TABLE Pedido
NOCHECK CONSTRAINT CH_Pedido1,FK_Pedido1,FK_Pedido2
GO
/* ***************************************************************************************************** */
/* ***************************************************************************************************** */
CREATE PROCEDURE P_Parcelas
@Val_Lim1 decimal(10,2),
@Val_Lim2 decimal(10,2),
@NumPar int
AS
ALTER TABLE PARCELA
NOCHECK CONSTRAINT CH_Parcela1

DECLARE @Tabela TABLE
                   ( Linha  int identity,
                     Num_Par smallint,
                     Num_Ped int,
                     Data_Venc smalldatetime,
                     Val_Ped decimal(10,2),
                     Val_Par decimal(10,2),
                     Data_Pgto smalldatetime,
                     Val_Pgto decimal(10,2))
DECLARE @Cont int,
                    @TotLim int,
                    @Cont2 int
SET @Cont = 1
SET @Cont2 = 1

INSERT @Tabela
SELECT null,Num_Ped,Data_Ped,Val_Ped,Convert(Decimal(10,2),Val_Ped/3),null,null FROM PEDIDO
WHERE Val_Ped between @Val_Lim1 AND @Val_Lim2

SELECT @TotLim = Count(*) from @Tabela

WHILE @Cont <= @TotLim
BEGIN
    
      WHILE @Cont2 <= @NumPar     
      BEGIN
                   UPDATE @Tabela
                   SET Num_Par = @Cont2,
                            Data_Venc = Data_Venc+ @Cont2,
                            Val_Pgto = Val_Par,
                             Data_Pgto = Data_Venc
                   WHERE Linha = @Cont 

                    SET @Cont2 = @Cont2 + 1

                    SET @Cont = @Cont + 1
     END
  
     SET @Cont2 = 1
END
INSERT Parcela
  SELECT   Num_Par, Num_Ped, Data_Venc,Val_Par,Data_Pgto FROM @Tabela
ALTER TABLE PARCELA
CHECK CONSTRAINT CH_Parcela1
GO
/* ***************************************************************************************************** */
/* ***************************************************************************************************** */
CREATE PROCEDURE P_GeraDadosItens
@Cod1 int,
@Cod2 int,
@Qtd   int
AS
INSERT Itens
SELECT Pedido.Num_Ped,
              Produto.Cod_Prod,
              @Qtd,
              Produto.Val_UnitProd
FROM Pedido CROSS JOIN Produto 
WHERE Pedido.Num_Ped BETWEEN @Cod1 AND @Cod2
GO
/* ***************************************************************************************************** */
/* Inserindo dados diretamente nas tabelas e com a execução das procedures criadas       */
/* anteriormente neste script                                                                                                           */
/* ***************************************************************************************************** */

INSERT TipoEnd VALUES('Entrega')
INSERT TipoEnd VALUES('Faturamento')
INSERT TipoEnd VALUES('Correspondência')
INSERT TipoEnd VALUES('Cobrança')
INSERT TipoEnd VALUES('Residential')
INSERT TipoEnd VALUES('Comercial')
GO

INSERT Estado VALUES('AC','Acre')
INSERT Estado VALUES('AL','Alagoas') 
INSERT Estado VALUES('AM','Amazonas')
INSERT Estado VALUES('AP','Amapa')
INSERT Estado VALUES('BA','Bahia') 
INSERT Estado VALUES('CE','Ceará') 
INSERT Estado VALUES('DF','Destrito Federal') 
INSERT Estado VALUES('ES','Espirito Santo')
INSERT Estado VALUES('GO','Goias') 
INSERT Estado VALUES('MA','Maranhão') 
INSERT Estado VALUES('MG','Minas Gerais') 
INSERT Estado VALUES('MS','Mato Grosso do Sul') 
INSERT Estado VALUES('MT','Mato Grosso do Norte')
INSERT Estado VALUES('PB','Paraíba')
INSERT Estado VALUES('PE','Pernambuco') 
INSERT Estado VALUES('PI','Piauí') 
INSERT Estado VALUES('PR','Paraná')
INSERT Estado VALUES('RJ','Rio de Janeiro') 
INSERT Estado VALUES('RN','Rio Grande do Norte') 
INSERT Estado VALUES('RO','Rondônia') 
INSERT Estado VALUES('RR','Roraima') 
INSERT Estado VALUES('RS','Rio Grande do Sul') 
INSERT Estado VALUES('SC','Santa Catarina')
INSERT Estado VALUES('SE','Sergipe') 
INSERT Estado VALUES('SP','São Paulo') 
INSERT Estado VALUES('TO','Tocantins') 

GO
INSERT Cidade VALUES('SP','Araraquara')
INSERT Cidade VALUES('SP','Americana')
INSERT Cidade VALUES('SP','Araçatuba')
INSERT Cidade VALUES('SP','Fernandópolis')
INSERT Cidade VALUES('SP','Jundiaí')
INSERT Cidade VALUES('SP','Sorocaba')
INSERT Cidade VALUES('SP','São José do Rio Preto')
GO

INSERT TipoCli VALUES('Diamante')
INSERT TipoCli VALUES('Ouro')
INSERT TipoCli VALUES('Prata')
INSERT TipoCli VALUES('Bronze')
INSERT TipoCli VALUES('Cobre')
INSERT TipoCli VALUES('Zinco')

GO
INSERT Cliente VALUES(1,'João Carlos','01/01/1999',10000,'M')
INSERT Cliente VALUES(1,'Daniel Souza','02/02/1999',10000,'M')
INSERT Cliente VALUES(1,'Helena Oliveira','03/03/1999',9000,'F')
INSERT Cliente VALUES(1,'Roberta Oliveira','04/04/1999',8000,'F')
INSERT Cliente VALUES(2,'Renata Leão','05/05/1999',5000,'F')
INSERT Cliente VALUES(2,'Jairo Gato','06/06/1999',4000,'M')
INSERT Cliente VALUES(3,'Fernando Gato','07/07/1999',3000,'M')
INSERT Cliente VALUES(3,'Giovanna Silva Leão','08/08/1999',3000,'F')
INSERT Cliente VALUES(4,'Lucas Ribeiro','09/09/1999',2000,'M')
INSERT Cliente VALUES(3,'Helder Leão','10/10/1999',2000,'M')
INSERT Cliente VALUES(2,'Olga Cristina Bonfiglioli','11/11/1999',8000,'F')
INSERT Cliente VALUES(1,'Maria Cristina Bonfiglioli Martins de Souza Santos','12/12/1999',5000,'F')
INSERT Cliente VALUES(1,'Salvador Eneas Feredico','01/13/1999',9000,'M')
INSERT Cliente VALUES(1,'Dolores Gerreiro Martins','02/14/2000',8000,'F')
INSERT Cliente VALUES(1,'Fabiana Bataglin','03/15/2000',5000,'F')
INSERT Cliente VALUES(2,'Aparecida Ribeiro','04/16/2000',3000,'F')
INSERT Cliente VALUES(3,'Reginaldo Ribeiro','05/17/2000',4000,'M')
INSERT Cliente VALUES(4,'Suellen M Nunes','06/18/2000',3000,'F')
INSERT Cliente VALUES(1,'Carlos Alberto','07/19/2000',2000,'M')
INSERT Cliente VALUES(2,'Roberto Arruda','08/20/2000',1000,'M')
INSERT Cliente VALUES(3,'Sandra Medeiros','09/21/2000',1500,'F')
INSERT Cliente VALUES(4,'Alice Santos','10/22/2001',2500,'F')
INSERT Cliente VALUES(5,'Valter Sanches','11/23/2001',3500,'M')
INSERT Cliente VALUES(6,'Pascoal Babiera','12/24/2001',1525,'M')
INSERT Cliente VALUES(1,'Lucia Bacalla','01/25/2001',6321,'F')
INSERT Cliente VALUES(3,'Maria Belido','02/26/2001',5412,'F')
INSERT Cliente VALUES(4,'Hamilton Belico','03/26/2001',2563,'M')
INSERT Cliente VALUES(5,'Alberto Belli','04/27/2001',2412,'M')
INSERT Cliente VALUES(6,'Marcia Bueno','05/28/2001',1235,'F')
INSERT Cliente VALUES(1,'Maria Catta','06/29/2001',1236,'F')
INSERT Cliente VALUES(2,'Carlos Cattaneo','07/30/2001',1253,'M')
INSERT Cliente VALUES(3,'Andre Caula','08/31/2001',1524,'M')
INSERT Cliente VALUES(4,'Fabia Dávello','09/01/2001',1236,'F')
INSERT Cliente VALUES(5,'Afonso Ferraro','10/02/2001',1256,'M')
INSERT Cliente VALUES(6,'Akemi Fukamizu','11/03/2001',1452,'F')
INSERT Cliente VALUES(1,'Bernadino Gomes','12/04/2001',11785,'M')
INSERT Cliente VALUES(2,'Regiani Hoki','01/05/2001',1524,'F')
INSERT Cliente VALUES(3,'Valter Koszura','02/06/2001',1256,'M')
INSERT Cliente VALUES(4,'Alexandre Kozeki','03/07/2001',1225,'M')
INSERT Cliente VALUES(5,'Vittorio Lannocca','04/08/2001',1253,'M')
INSERT Cliente VALUES(6,'Domingos Lanini','05/09/2002',1253,'M')
INSERT Cliente VALUES(1,'Paulo Mello','06/10/2001',10000,'M')
INSERT Cliente VALUES(2,'Zilda Mellone','07/11/2001',8000,'F')
INSERT Cliente VALUES(3,'Marlene Moura','08/12/2001',3000,'F')
INSERT Cliente VALUES(4,'Francisca Oliveira','09/13/2001',2300,'F')
INSERT Cliente VALUES(5,'Marlene Pereira','10/14/2001',2562,'F')
INSERT Cliente VALUES(6,'Milton Pereira','11/15/2001',2563,'M')
INSERT Cliente VALUES(1,'Ligia Ramos','12/16/2001',9200,'F')
INSERT Cliente VALUES(2,'Mariangela Ramos','01/17/2001',7000,'F')
INSERT Cliente VALUES(3,'Dora Romariz','02/18/2001',5263,'F')
INSERT Cliente VALUES(4,'Paulino Romelli','03/19/2001',5428,'M')
INSERT Cliente VALUES(5,'Fernando Sampaio','04/20/2001',2023,'M')
INSERT Cliente VALUES(6,'José Sampaio','05/21/2001',2235,'M')
INSERT Cliente VALUES(1,'Vicenzo Senatori','06/22/2001',7000,'M')
INSERT Cliente VALUES(2,'Geraldo Senedeze','07/23/2001',2531,'M')
INSERT Cliente VALUES(3,'Mauro Soares','08/24/2001',2532,'M')
INSERT Cliente VALUES(4,'Paulo Souza','09/25/2001',2542,'M')
INSERT Cliente VALUES(5,'Emidio Trifoni','10/26/2001',2563,'M')
INSERT Cliente VALUES(6,'Heitor Vernile','11/27/2001',2542,'M')
INSERT Cliente VALUES(1,'Carlos Saura','12/28/2001',6000,'M')
INSERT Cliente VALUES(2,'Angelino Saullo','01/29/2001',5000,'M')
INSERT Cliente VALUES(3,'Aldo Savazzoni','02/28/2001',4000,'M')
GO

INSERT Conjuge VALUES(1,'Renata',3000.00,'F')
INSERT Conjuge VALUES(2,'Helena',5000.00,'F')
INSERT Conjuge VALUES(3,'Daniel',6000.00,'M')
INSERT Conjuge VALUES(4,'Tarcisio',1000.00,'M')
INSERT Conjuge VALUES(5,'João Carlos',7000.00,'M') 
INSERT Conjuge VALUES(6,'Carla',9000.00,'M')
INSERT Conjuge VALUES(7,'Ana Lucia',3000.00,'F')

GO
INSERT Endereco VALUES(1,1,1,'Rua Soraia - 29','Vila Santana',null)
INSERT Endereco VALUES(2,1,1,'Rua Macunaima - 192','Jd.Europa',null)
INSERT Endereco VALUES(1,1,2,'Rua Mariá - 342','Jd. Araguaia','Apto. 23')
INSERT Endereco VALUES(2,2,2,'Rua Juca - 542','Vila Catarina ','Apto. 2')
INSERT Endereco VALUES(2,2,3,'Pça Marcondes - 542','Vila Tereza ',null)
INSERT Endereco VALUES(3,1,4,'Rua Santa Catarina - 1342','Vila Osvaldo Cruz',null)
INSERT Endereco VALUES(1,1,1,'Av. Imirim, 325','Vila Vilma',null)
INSERT Endereco VALUES(1,1,2,'Rua Clélia, 456','Vila Zoraide',null)
INSERT Endereco VALUES(1,1,3,'Rua Pio XI, 938','Jd. América',null)
INSERT Endereco VALUES(2,1,4,'Travessa 15, 1200','Vila Sonia',null)
INSERT Endereco VALUES(2,2,5,'Av. Sodré, 392','Jd. Carnaúba',null)
INSERT Endereco VALUES(2,3,6,'Av Mutinga, 200','Parque das Flores',null)
INSERT Endereco VALUES(3,2,7,'Rua Cons. Ribas 594','Parque Municipal',null)
INSERT Endereco VALUES(3,2,8,'Rua Maria Belido', 'Parque Industrial',null)
INSERT Endereco VALUES(3,2,9,'Rua Avai 164','Vila Maria',null)
INSERT Endereco VALUES(4,2,10,'Rua Bororós, 67','Vila Santa Terezinha',null)
INSERT Endereco VALUES(4,2,11,'Rua Jose Pereira, 340','Zona da Mata',null)
INSERT Endereco VALUES(4,3,12,'Av. Casa Verde, 450','Jd. Botucatu',null)
INSERT Endereco VALUES(4,4,13,'Av Dr Gouveia, 392','Jd. Moricatupotá',null)
INSERT Endereco VALUES(5,3,14,'Rua Lucena 184','Jd. Canhem BaBa',null)
INSERT Endereco VALUES(5,3,15,'Av. Indianópolis 593','Vila Angela',null)
INSERT Endereco VALUES(5,3,16,'Rua Alexandre Duma 486','Parque Piributa',null)
INSERT Endereco VALUES(6,3,17,'Rua Maria Júlia 1207','Jd. Americanópolis',null)
INSERT Endereco VALUES(6,3,18,'Rua Afonso Meira, 948','Parque Cruzeiro do Sul',null)
INSERT Endereco VALUES(6,3,19,'Rua Bela Cintra 392','Vila Saturno',null)
INSERT Endereco VALUES(6,4,20,'Rua Basilio 199','Jardim Jupter',null)
INSERT Endereco VALUES(1,4,21,'Rua Doce 32','Praça Marte',null)
INSERT Endereco VALUES(1,4,22,'Rua Grumix 114','Largo de Netuno',null)
INSERT Endereco VALUES(1,4,23,'Rua Emilia 32','Area de Plutão',null)
INSERT Endereco VALUES(1,4,24,'Al Jurupis 900','Vila Lua Branca',null)
INSERT Endereco VALUES(1,4,25,'Av. Guedes 653','Parque Urano',null)
INSERT Endereco VALUES(2,5,26,'Rua Neves 430','Jd. Paraiso',null)
INSERT Endereco VALUES(2,5,27,'Av. Mario Zonta, 180','Terra Prometida',null)
INSERT Endereco VALUES(2,5,28,'Rua Florida, 430','Jd. das Flores',null)
INSERT Endereco VALUES(3,5,29,'Av. Jose Barroso, 305','Praça das Margaridas',null)
INSERT Endereco VALUES(3,5,30,'Rua Mirina, 38','Zona Franca',null)
INSERT Endereco VALUES(4,5,31,'Rua Iagaraí, 46','Jd. Brasileiro',null)
INSERT Endereco VALUES(4,5,32,'Rua Paulista, 251','Jd. MMDC',null)
INSERT Endereco VALUES(4,2,33,'Rua Salete, 320','Jd. Sales Garcia',null)
INSERT Endereco VALUES(5,1,34,'Rua Souza, 115','Vila Sonia',null)
INSERT Endereco VALUES(5,1,35,'Rua Alcion, 604','Parque Piraque',null)
INSERT Endereco VALUES(5,1,36,'Av. Sabará, 987','Parque Piqueri',null)
INSERT Endereco VALUES(6,2,37,'Rua Oscar Freire, 453','Parque Infantil',null)
INSERT Endereco VALUES(6,2,38,'Av. Amaral Gama, 58','Jardim Judas',null)
INSERT Endereco VALUES(6,2,39,'Rua Iru, 23','Jd. São Salvador',null)
INSERT Endereco VALUES(1,2,40,'Rua Silvia, 560','Vila Pau Brasil',null)
INSERT Endereco VALUES(1,2,41,'Rua Moura, 147','Vila Viela',null)
INSERT Endereco VALUES(1,3,42,'Rua Aroeir, 954','Vila Amarela',null)
INSERT Endereco VALUES(1,3,43,'Rua Pereira, 394','Vila Verde',null)
INSERT Endereco VALUES(2,3,44,'Rua Galeão, 54','Vila Branca',null)
GO
INSERT Credito VALUES(1,1000.00,Getdate()-30)
INSERT Credito VALUES(1,2000.00,Getdate()-29)
INSERT Credito VALUES(1,3000.00,Getdate()-28)
INSERT Credito VALUES(2,1000.00,Getdate()-27)
INSERT Credito VALUES(3,1000.00,Getdate()-26)
INSERT Credito VALUES(4,1000.00,Getdate()-25)
INSERT Credito VALUES(5,1000.00,Getdate()-24)
INSERT Credito VALUES(6,1000.00,Getdate()-23)
INSERT Credito VALUES(7,1000.00,Getdate()-22)
INSERT Credito VALUES(8,1000.00,Getdate()-21)
INSERT Credito VALUES(9,1000.00,Getdate()-20)
INSERT Credito VALUES(10,1000.00,Getdate()-19)
INSERT Credito VALUES(11,1000.00,Getdate()-18)
INSERT Credito VALUES(12,1000.00,Getdate()-17)
INSERT Credito VALUES(13,1000.00,Getdate()-16)
INSERT Credito VALUES(14,1000.00,Getdate()-15)
INSERT Credito VALUES(15,1000.00,Getdate()-14)
INSERT Credito VALUES(16,1000.00,Getdate()-13)
INSERT Credito VALUES(17,1000.00,Getdate()-12)
INSERT Credito VALUES(18,1000.00,Getdate()-11)
INSERT Credito VALUES(19,1000.00,Getdate()-10)
INSERT Credito VALUES(20,1000.00,Getdate()-9)
INSERT Credito VALUES(21,1000.00,Getdate()-8)
INSERT Credito VALUES(22,1000.00,Getdate()-7)
INSERT Credito VALUES(23,1000.00,Getdate()-6)
INSERT Credito VALUES(24,1000.00,Getdate()-5)
INSERT Credito VALUES(25,1000.00,Getdate()-4)
INSERT Credito VALUES(26,1000.00,Getdate()-3)
INSERT Credito VALUES(27,1000.00,Getdate()-2)
INSERT Credito VALUES(28,1000.00,Getdate()-1)
INSERT Credito VALUES(29,1000.00,Getdate()-30)
INSERT Credito VALUES(30,1000.00,Getdate()-29)
INSERT Credito VALUES(31,1000.00,Getdate()-28)
INSERT Credito VALUES(32,1000.00,Getdate()-27)
INSERT Credito VALUES(33,1000.00,Getdate()-26)
INSERT Credito VALUES(34,1000.00,Getdate()-25)
INSERT Credito VALUES(35,1000.00,Getdate()-24)
INSERT Credito VALUES(36,1000.00,Getdate()-23)
INSERT Credito VALUES(37,1000.00,Getdate()-22)
INSERT Credito VALUES(38,1000.00,Getdate()-21)
INSERT Credito VALUES(39,1000.00,Getdate()-20)
INSERT Credito VALUES(40,1000.00,Getdate()-19)
INSERT Credito VALUES(41,1000.00,Getdate()-18)
INSERT Credito VALUES(42,1000.00,Getdate()-17)
INSERT Credito VALUES(43,1000.00,Getdate()-16)
INSERT Credito VALUES(44,1000.00,Getdate()-15)
INSERT Credito VALUES(45,1000.00,Getdate()-14)
INSERT Credito VALUES(46,1000.00,Getdate()-13)
INSERT Credito VALUES(47,1000.00,Getdate()-12)
INSERT Credito VALUES(48,1000.00,Getdate()-11)
INSERT Credito VALUES(49,1000.00,Getdate()-10)
INSERT Credito VALUES(50,1000.00,Getdate()-9)
INSERT Credito VALUES(51,1000.00,Getdate()-8)
INSERT Credito VALUES(52,1000.00,Getdate()-7)
INSERT Credito VALUES(53,1000.00,Getdate()-6)
INSERT Credito VALUES(54,1000.00,Getdate()-5)
INSERT Credito VALUES(55,1000.00,Getdate()-4)
INSERT Credito VALUES(56,1000.00,Getdate()-3)
INSERT Credito VALUES(57,1000.00,Getdate()-2)
INSERT Credito VALUES(58,1000.00,Getdate()-1)
INSERT Credito VALUES(59,1000.00,Getdate()-1)
INSERT Credito VALUES(60,1000.00,Getdate()-2)
INSERT Credito VALUES(61,1000.00,Getdate()-3)
GO
INSERT Fone VALUES(1,'434-2356','011')
INSERT Fone VALUES(1,'256-4578','011')
INSERT Fone VALUES(1,'256-5623','011')
INSERT Fone VALUES(2,'242-9865','011')
INSERT Fone VALUES(2,'323-8945','011')
INSERT Fone VALUES(2,'232-7845','011')
INSERT Fone VALUES(3,'565-2365','011')
INSERT Fone VALUES(3,'454-1254','011')
INSERT Fone VALUES(3,'898-2345','011')
INSERT Fone VALUES(4,'454-1223','011')
INSERT Fone VALUES(4,'787-4512','011')
INSERT Fone VALUES(5,'525-4578','011')
INSERT Fone VALUES(5,'252-9887','011')
INSERT Fone VALUES(6,'578-6521','011')
INSERT Fone VALUES(6,'568-5421','011')
INSERT Fone VALUES(7,'536-3254','011')
INSERT Fone VALUES(8,'568-2154','011')
INSERT Fone VALUES(9,'587-3221','011')
INSERT Fone VALUES(10,'863-6598','011')
INSERT Fone VALUES(11,'138-8754','011')
INSERT Fone VALUES(12,'123-6598','011')
INSERT Fone VALUES(13,'321-6357','011')
INSERT Fone VALUES(14,'301-1232','011')
INSERT Fone VALUES(15,'321-4512','011')
INSERT Fone VALUES(16,'333-3221','011')
INSERT Fone VALUES(17,'555-4578','011')
INSERT Fone VALUES(18,'666-1245','011')
INSERT Fone VALUES(19,'777-3265','011')
INSERT Fone VALUES(20,'888-2154','011')
INSERT Fone VALUES(21,'999-1111','015')
INSERT Fone VALUES(21,'202-1222','015')
INSERT Fone VALUES(22,'254-3333','015')
INSERT Fone VALUES(23,'458-4444','015')
INSERT Fone VALUES(23,'874-5555','015')
INSERT Fone VALUES(24,'313-6666','015')
INSERT Fone VALUES(24,'587-7777','015')
INSERT Fone VALUES(25,'589-8888','015')
INSERT Fone VALUES(26,'999-9999','015')
INSERT Fone VALUES(27,'999-1010','015')
INSERT Fone VALUES(27,'111-1111','015')
INSERT Fone VALUES(28,'222-1212','015')
INSERT Fone VALUES(28,'333-1313','015')
INSERT Fone VALUES(28,'444-1414','015')
INSERT Fone VALUES(29,'555-1515','015')
INSERT Fone VALUES(29,'666-1616','015')
INSERT Fone VALUES(30,'777-1717','015')
INSERT Fone VALUES(31,'888-1818','015')
INSERT Fone VALUES(32,'999-1919','015')
INSERT Fone VALUES(33,'101-2020','015')
INSERT Fone VALUES(34,'555-2121','021')
INSERT Fone VALUES(35,'333-2222','021')
INSERT Fone VALUES(36,'717-2323','021')
INSERT Fone VALUES(37,'656-2424','021')
INSERT Fone VALUES(38,'374-2525','021')
INSERT Fone VALUES(39,'859-2626','021')
INSERT Fone VALUES(40,'222-2727','021')
INSERT Fone VALUES(41,'256-2828','021')
INSERT Fone VALUES(42,'542-2929','021')
INSERT Fone VALUES(43,'578-3030','021')
INSERT Fone VALUES(44,'896-4041','021')
INSERT Fone VALUES(45,'369-5050','021')
INSERT Fone VALUES(46,'132-5151','021')
INSERT Fone VALUES(47,'321-6161','021')
INSERT Fone VALUES(48,'542-7171','011')
INSERT Fone VALUES(49,'201-8181','011')
INSERT Fone VALUES(50,'301-9191','011')
INSERT Fone VALUES(50,'401-1919','011')
INSERT Fone VALUES(50,'501-1818','011')
INSERT Fone VALUES(51,'601-1212','011')
INSERT Fone VALUES(52,'701-1313','011')
INSERT Fone VALUES(53,'801-1414','011')
INSERT Fone VALUES(54,'901-1515','011')
INSERT Fone VALUES(56,'222-1616','011')
INSERT Fone VALUES(56,'333-1714','011')
INSERT Fone VALUES(57,'111-1818','011')
INSERT Fone VALUES(58,'444-1919','011')
INSERT Fone VALUES(59,'222-2020','011')
INSERT Fone VALUES(62,'333-2121','011')
GO
INSERT Email VALUES(1,'Joaobrasao@Hotmail.com')
INSERT Email VALUES(1,'Joaobrasao@bbb.com.br')
INSERT Email VALUES(1,'Joaobrasao@xxx.com.br')
INSERT Email VALUES(1,'JoaoCarloss@Globo.com.br')
INSERT Email VALUES(2,'DanielLeao@uol.com.br')
INSERT Email VALUES(3,'HOL@Hotmail.com')
INSERT Email VALUES(4,'ROL@Hotmail.com')
INSERT Email VALUES(5,'RenataLeao01@Hotmail.com')
INSERT Email VALUES(5,'Renata.Leao@Globo.com')
INSERT Email VALUES(6,'JairoGato@Bol.com.br')
INSERT Email VALUES(7,'FernandoLeao@Hotmil.com')
INSERT Email VALUES(8,'GiGi_Leao@Hotmial.com')
INSERT Email VALUES(9,'Lucas_Leao@Hotmail.com')
INSERT Email VALUES(10,'HelderLeão@Hotmail.com')
INSERT Email VALUES(11,'OlgaCBonfiglioli@Hotmail.com')
INSERT Email VALUES(12,'MCBMSS@Hotmail.com')
INSERT Email VALUES(13,'SEFeredico@Hotmail.com')
INSERT Email VALUES(14,'DoloresGMartins@Hotmail.com')
INSERT Email VALUES(15,'Fabiana_Bataglin@Hotmail.com')
INSERT Email VALUES(28,'Alberto_Belli@Hotmail.com')
INSERT Email VALUES(29,'Marcia_Bueno@Hotmail.com')
INSERT Email VALUES(30,'MariaCatta@Hotmail.com')
INSERT Email VALUES(38,'ValterKoszura@Hotmail.com')
INSERT Email VALUES(51,'PaulinoRomelli@Hotmail.com')
INSERT Email VALUES(52,'Fernando Sampaio')
INSERT Email VALUES(53,'JoséSampaio@uol.com.br')
INSERT Email VALUES(54,'VicenzoSenatori@uol.com.br')
INSERT Email VALUES(55,'GeraldoSenedeze@uol.com.br')
INSERT Email VALUES(61,'AngelinoSaullo@uol.com.br')
INSERT Email VALUES(62,'AldoSavazzoni@uol.com.br')
GO
INSERT StatusPedido VALUES('Aberto')
INSERT StatusPedido VALUES('Pendente')
INSERT StatusPedido VALUES('Fechado')
INSERT StatusPedido VALUES('Cancelado')
GO
Exec P_GeraDadosFuncionario
GO
Exec P_GeraDadosBonus 100.00
GO
Exec P_GeraDadosBonus 300.00
GO
Exec P_GeraDadosPontuacao 10,1,10
GO
Exec P_GeraDadosPontuacao 70,11,22
GO 
Exec P_GeraDadosHistorico
GO

INSERT Dependente VALUES(3,'Sebastiana Maria','01/02/64','F')
INSERT Dependente VALUES(3,'Sebastião Mario','01/02/64','M')
INSERT Dependente VALUES(4,'Aurea Virtude','01/02/64','F')
INSERT Dependente VALUES(4,'Aureo Visture','01/02/64','M')
INSERT Dependente VALUES(7,'Pedro da Silva','01/02/64','F')
INSERT Dependente VALUES(7,'Alvares da Silva','01/02/64','M')
INSERT Dependente VALUES(7,'Cabral da Silva','01/02/64','M')
GO
Exec P_GeraDadosPedido

GO
Exec P_Parcelas  0,300,3
GO
Exec P_Parcelas  301,400,4
GO
Exec P_Parcelas  401,500,5
GO
Exec P_Parcelas  501,600,6
GO
Exec P_Parcelas  601,700,7
GO
Exec P_Parcelas  701,800,8
GO
Exec P_Parcelas  801,900,9
GO
Exec P_Parcelas  901,10000,10
GO
INSERT TipoProd VALUES('Primeira Linha')
INSERT TipoProd VALUES('Segunda Linha')
INSERT TipoProd VALUES('Terceira Linha')
INSERT TipoProd VALUES('Quarta Linha')
INSERT TipoProd VALUES('Quinta Linha')
GO
INSERT Produto VALUES(1,'Armário Inox',1000,1200)
INSERT Produto VALUES(1,'Armário Madeira',1000,2200)
INSERT Produto VALUES(2,'Armário Metal',1000,200)
INSERT Produto VALUES(1,'Mesa Vidro',100,1500)
INSERT Produto VALUES(3,'Mesa Fórmica',1000,200)
INSERT Produto VALUES(2,'Mesa Madeira',1000,800)
INSERT Produto VALUES(1,'Sofa Couro',500,2200)
INSERT Produto VALUES(2,'Sofa Napa',500,200)
INSERT Produto VALUES(1,'Estante Madeira',500,12200)
INSERT Produto VALUES(1,'Cama',500,1200)
INSERT Produto VALUES(1,'Geladeira',500,3200)
INSERT Produto VALUES(1,'Fogão',500,700)
GO  
Exec P_GeraDadosItens 1,100,1
GO  
Exec P_GeraDadosItens 101,200,2
GO  
Exec P_GeraDadosItens 201,300,2
GO  
Exec P_GeraDadosItens 301,400,2
GO  
Exec P_GeraDadosItens 401,10000,3
GO  
Exec P_GeraDadosItens 10001,10000,4
GO  


!-- < Exercício - Select >

1.
select * from cliente

2.
select * from pedido

3.
select * from Itens

4.
select * from produto

5.
select cod_cli, nome_cli from cliente 

6.
select nome_prod, val_unitprod from produto

7.
select * from pedido
select * from StatusPedido
select num_ped, cod_sta from pedido

8.
select * from Cliente
select cod_cli, nome_cli from Cliente where cod_cli=5

9.
select cod_cli, nome_cli from cliente where cod_cli>5

10.

11.
select cod_cli, nome_cli from cliente where cod_cli not between 2 and 5 

12.

13.

14.

15.

16.

17.
select * from cliente where cod_cli<>5 

18.
select * from cliente where cod_cli<>5 and cod_cli<>6

19.
select * from Produto order by val_total asc 

20.
select * from produto 
where (Val_UnitProd between 3 and 6) or (Cod_Prod between 4 and 9)

21.
select * from produto 
where (Val_UnitProd between 3 and 6) or (Cod_Prod between 4 and 9) 
order by Val_UnitProd desc

22.
select * from produto 
where (Val_UnitProd between 3 and 6) or (Cod_Prod between 4 and 9)

23.

24.
select * from Cliente where cod_cli=1 

25.
select * from Pedido where Cod_Cli=1

26.
select * from Pedido where cod_cli=1 or Cod_Cli=2

27.

28.

29.

30.

31.
select * from Itens where val_vend>15

32.
select * from Itens where Cod_Prod=1 or Cod_Prod=2

33.
select * from Itens where Cod_Prod=1 and Val_Vend>7 

34.

35.
select * from produto
select Cod_Prod, nome_prod from Produto where Cod_Prod between 1 and 6

36.
select * from Endereco
select cod_cli, nome_rua from Endereco 
where cod_cli between 1 and 6 
order by cod_cli desc

37.
select num_ped, Cod_Prod, Val_Vend from Itens 
where Val_Vend>5 
order by Cod_Prod desc

38.
select Cod_Prod, Nome_Prod, Cod_TipoProd, Val_Total from produto 
where Cod_Prod between 3 and 7

39.
select Cod_Prod, Nome_Prod, Val_Total, Cod_TipoProd from produto 
where (Cod_Prod between 2 and 5) or (Cod_Prod between 7 and 10)
order by Cod_TipoProd desc

40.
select cod_prod, cod_tipoprod, Val_UnitProd from Produto
where Cod_Prod=1 or Cod_Prod=3 or Cod_Prod=5 or Cod_Prod=7 or Cod_Prod=9

41.
select cod_prod, cod_tipoprod, Val_UnitProd from Produto
where Cod_Prod<>1 and Cod_Prod<>3 and Cod_Prod<>5 and Cod_Prod<>7 

42.
select cod_cli, nome_cli from cliente 
where Nome_Cli like 'c%'

43.
select cod_cli, nome_cli from cliente 
where Nome_Cli like '%s'

44.
select cod_cli, nome_cli from cliente 
where Nome_Cli like 'c%' or Nome_Cli like '%s'

45.
select cod_cli, nome_cli from cliente 
where Nome_Cli like 'jo%' or Nome_Cli like '%al'