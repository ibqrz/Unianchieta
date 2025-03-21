1.	Escreva um comando que apresente quantos clientes você tem de cada estado civil, apresentando o nome completo de cada estado civil.
select * from cliente
select * from Conjuge
select count(Conjuge.Cod_Cli) as Casado, count(Cliente.Cod_Cli) - count(Conjuge.Cod_Cli) as Solteiro from Cliente
left join Conjuge on Conjuge.Cod_Cli = Cliente.Cod_Cli

2.	Escreve um comando que exiba quantos e-mails cada cliente tem, apresentando o nome de cada cliente.
select * from email
select cliente.nome_cli, count(email.EMail_Cli) as Qnt_Email from cliente
inner join email on email.cod_cli = cliente.cod_cli 
group by cliente.nome_cli

3.	Escreva um comando que exiba quantos clientes você tem de cada tipo, apresentando o nome de cada tipo.
select * from cliente
select * from Tipocli
select tipocli.nome_tipocli as Tipo, count(cliente.cod_tipocli) as Qnt_Tipo from tipocli
inner join cliente on cliente.cod_tipocli = tipocli.cod_tipocli
group by tipocli.nome_tipocli

4.	Escreva um comando que exiba a quantidade de parcelas que compõem cada pedido, exibindo todos os dados dos pedidos.
select * from pedido
select * from parcela
select distinct pedido.num_ped, pedido.cod_cli, pedido.Cod_Func, pedido.Cod_Sta, pedido.Data_Ped, pedido.Val_Ped, parcela.num_par as Qnt_Parcela from pedido
inner join parcela on parcela.num_ped = pedido.num_ped
group by pedido.num_ped, pedido.cod_cli, pedido.Cod_Func, pedido.Cod_Sta, pedido.Data_Ped, pedido.Val_Ped, parcela.num_par

5.	Escreva um comando que exiba a quantidade de dependentes que cada funcionário tem, mostrando o nome de cada funcionário.
select * from dependente
select * from funcionario
select funcionario.nome_func as Nome_Func, count(dependente.cod_func) as Qnt_Despendente from funcionario
inner join dependente on dependente.cod_func = funcionario.cod_func
group by funcionario.nome_func

6.	Escreva um comando que mostre quantos produtos você tem de cada tipo, mostrando o nome do tipo.
select * from produto
select * from tipoprod
select tipoprod.nome_tipoprod as Tipo, count(produto.cod_tipoprod) as Qnt_TipoProd from produto
inner join tipoprod on tipoprod.cod_tipoprod = produto.cod_tipoprod
group by tipoprod.nome_tipoprod

7.	Escreva um comando que mostre o quanto cada cliente gastou em pedidos, mostrando o nome do cliente.
select * from cliente
select * from pedido
select cliente.nome_cli as Nome, sum(pedido.val_ped) as Qnt_Gasta from cliente
inner join pedido on pedido.cod_cli = cliente.cod_cli
where pedido.cod_cli = cliente.cod_cli
group by cliente.nome_cli

8.	Escreva um comando que mostre quantos clientes você tem em cada cidade, mostrando o nome de cada cidade.
select * from cliente
select * from endereco
select * from cidade
select cidade.nome_cid as Cidade, count(cliente.cod_cli) as Qnt_Cliente from cliente
inner join endereco on endereco.cod_cli = cliente.cod_cli
inner join cidade on cidade.cod_cid = endereco.cod_cid
group by cidade.nome_cid

9.	Escreva um comando que mostre quantas cidades você tem em cada estado, mostrando o nome do estado.
select * from estado
select * from cidade
select estado.Nome_est as Estado, count(cidade.sigla_est) as Qnt_Cidade from cidade
inner join estado on estado.sigla_est = cidade.sigla_est
group by estado.nome_est

10.	Escreva um comando que exiba o total de bônus que cada funcionário recebeu, mostrando o nome de cada funcionário.
select * from funcionario
select * from bonus
select funcionario.nome_func as Nome, sum(bonus.val_bonus) as Bonus from funcionario
inner join bonus on bonus.cod_func = funcionario.cod_func
group by funcionario.nome_func

11.	Escreva um comando que exiba a quantidade de endereços que cada cliente tem, mostrando o nome de cada cliente.
select * from endereco 
select * from cliente
select cliente.nome_cli as Nome, count(endereco.cod_cli) as Qnt_Enderecos from cliente
inner join endereco on endereco.cod_cli = cliente.cod_cli
group by cliente.nome_cli 

12.	Escreva um comando que exiba o total de pontos que cada funcionário fez por mês, mostrando o nome do funcionário.
select * from funcionario 
select * from pontuacao
select funcionario.nome_func as Nome, pontuacao.data_pto as Mes, pontuacao.Pto_Func as Pontos from funcionario
inner join pontuacao on pontuacao.cod_func = funcionario.cod_func
group by funcionario.nome_func, pontuacao.data_pto, pontuacao.pto_func

13.	Escreva um comando que mostre o número, a data e o valor total de cada pedido, 
mostrando também o nome de cada cliente que fez o pedido e o nome de cada funcionário que atendeu cada pedido.
select * from pedido
select * from cliente
select * from funcionario
select cliente.nome_cli as Cliente, funcionario.nome_func as Funcionario, pedido.num_ped as Pedido, pedido.data_ped as Data, pedido.val_ped as Valor from cliente
inner join pedido on pedido.cod_cli = cliente.cod_cli
inner join funcionario on funcionario.cod_func = pedido.cod_func

14.	Escreva um comando que apresente o nome de cada cliente e o nome do cônjuge daqueles que forem casados.
select * from cliente
select * from conjuge
select cliente.nome_cli as Cliente, conjuge.nome_conj as Conjuge from cliente
inner join conjuge on conjuge.cod_cli  = cliente.cod_cli

15.	Escreva um comando que apresente a renda de cada cliente, juntando a renda do cliente e do cônjuge para os clientes casados.
select * from cliente 
select * from conjuge
select cliente.nome_cli as Cliente, (cliente.renda_cli + isnull(conjuge.renda_conj, 0)) as Renda from cliente
left join conjuge on conjuge.cod_cli = cliente.cod_cli

16.	Escreva um comando que apresente os dados dos cliente, os e-mails de cada um e os telefones de cada um.
select * from fone
select * from cliente
select * from email
select cliente.cod_cli as ID_Cli, cliente.cod_tipocli as Tipo_Cli, cliente.nome_cli as Nome, cliente.data_cadcli as Data_Cadastro, 
cliente.renda_cli as Renda, cliente.sexo_cli as Genero, fone.num_fone as Telefone, email.email_cli as Email from cliente
left join fone on fone.cod_cli = cliente.cod_cli
left join email on email.cod_cli = cliente.cod_cli

17.	Escreva um comando que mostre os nomes dos clientes, os endereços com o nome de cada cidade e o nome de cada estado de cada endereço que cada cliente tem.
select * from cliente
select * from endereco
select * from cidade
select * from estado
select distinct cliente.nome_cli as Cliente, cidade.nome_cid as Cidade, estado.nome_est as Estado from cliente
inner join endereco on endereco.cod_cli = cliente.cod_cli
inner join cidade on cidade.cod_cid = endereco.cod_cid
inner join estado on estado.sigla_est = cidade.sigla_est

18.	Escreva um comando que mostre o nome de cada funcionário e o nome de cada dependente de que cada funcionário que tem dependentes.
select * from funcionario
select * from dependente
select funcionario.nome_func as Funcionario, dependente.nome_dep as Dependente from funcionario
inner join dependente on dependente.cod_func = funcionario.cod_func

19.	Escreva um comando que apresente o nome dos funcionários e o histórico de cada um.
select * from funcionario
select * from historico 
select funcionario.nome_func as Funcionario, historico.num_lanc, historico.cod_func, historico.data_hist, historico.sal_ant, historico.sal_atual from funcionario
inner join historico on historico.cod_func = funcionario.cod_func

20.	Escreva um comando que mostre o nome de cada cliente, o número, data e valor total de cada pedido que cada cliente fez e o valor de cada parcela de cada pedido.
select * from cliente
select * from pedido
select * from parcela
select cliente.nome_cli as Cliente, pedido.num_ped as Num_Ped, pedido.data_ped as Data_Ped, pedido.val_ped as Val_Ped, parcela.val_pgto as Val_Pgto from cliente
inner join pedido on pedido.cod_cli = cliente.cod_cli
inner join parcela on parcela.num_ped = pedido.num_ped

21.	Escreva um comando que apresente um relatório de todos os funcionário e clientes que você tem no seu sistema sysample.
select * from cliente
select * from funcionario
select 'Funcionario' as Tipo, Cod_Func as ID, Nome_Func as Nome, Sexo_Func as Genero, Data_CadFunc as Data_Cadastro from Funcionario
union all
select 'Cliente' as Tipo, Cod_Cli as ID, Nome_Cli as Nome, Sexo_Cli as Sexo, Data_CadCli as Data_Cadastro from Cliente
order by Tipo

22.	Escreva um comando que apresente todos os dados dos clientes solteiros.
select * from cliente
select * from Conjuge
select * from cliente 
left join Conjuge on Conjuge.Cod_Cli = Cliente.Cod_Cli
where conjuge.cod_cli is null

23.	Escreva um comando que apresente os dados do cliente que tem o salário mais alto.
select * from cliente where renda_cli=(select max(renda_cli) from cliente)

24.	Escreva um comando que apresente os dados dos clientes que não têm telefone.
select * from cliente 
select * from fone
select * from cliente
left join fone on fone.cod_cli = cliente.cod_cli
where fone.cod_cli is null

25.	Escreva um comando que apresente os dados dos clientes que não têm telefone nem e-mails.
select * from cliente 
select * from fone
select * from email
select * from cliente
left join fone on fone.cod_cli = cliente.cod_cli
left join email on email.cod_cli = cliente.cod_cli
where fone.cod_cli is null and email.cod_cli is null

26.	Escreva um comando que apresente os dados de todos os clientes que não fizeram nenhum pedido.
select * from cliente 
select * from pedido
select * from cliente
left join pedido on pedido.cod_cli = cliente.cod_cli
where pedido.cod_cli is null

27.	Escreva um comando que apresente os dados dos clientes que fizeram pelo menos um pedido.
select * from cliente 
select * from pedido
select * from cliente
left join pedido on pedido.cod_cli = cliente.cod_cli
where pedido.cod_cli is not null

28.	Escreva um comando que apresente os dados dos clientes que fizeram pedidos que foram atendidos pelo funcionário de código 1.
select * from cliente 
select * from pedido
select * from cliente
left join pedido on pedido.cod_cli = cliente.cod_cli
where pedido.cod_func='1'

29.	Escreva um comando que apresente todos os pedidos que foram pagos à vista.
select * from parcela
select * from pedido
select * from pedido
left join parcela on pedido.num_ped = parcela.num_ped
where parcela.num_par='1'

30.	Escreva um comando que apresente os dados dos clientes que fizeram pedidos atendidos pelos funcionários que não têm dependentes.
select * from cliente 
select * from pedido
select * from funcionario
select * from dependente
select * from cliente
join pedido on pedido.cod_cli = cliente.cod_cli
join funcionario on funcionario.cod_func = pedido.cod_func
left join dependente on dependente.cod_func = funcionario.cod_func
where dependente.cod_func is null 

31.	Escreva um comando que mostre os dados dos clientes que têm o maior crédito.
select * from cliente
select * from credito
select * from cliente
join credito on credito.cod_cli = cliente.cod_cli
where credito.cred_cli = (select max(cred_cli) from credito)