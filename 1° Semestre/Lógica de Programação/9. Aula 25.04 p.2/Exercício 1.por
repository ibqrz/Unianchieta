/*Crie uma aplicação que deverá solicitar três valores inteiros A, B e C do
usuário, o programa deve percorrer todos os números de A até B e então deverá ‘somar’ e ‘contar’
todos os valores deste intervalo que são divisíveis por C. Por exemplo, para os valores: 2 (a), 13 (b) e 3
(c), neste caso, o programa deverá iniciar no valor 2 e ir até 13 (2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13),
durante o processamento, deverá verificar quais desses valores é divisível por 3, que no caso são, 3, 6,
9, 12, e realizar a soma destes valores. Baseado nesse cenário, a resposta deverá apresentar o número
de valores divisíveis (no caso 4) e a soma destes valores divisíveis (no caso 30). */

programa {
	funcao inicio(){
		inteiro i, va, vb, vc, soma = 0, conta = 0

		escreva("Informe três valores inteiros\n")
    leia(va, vb, vc)
		
    para(i = va; i <= vb; i++){
			se ((i % vc) == 0){
				soma = soma + i
				conta++
      }
		}
		escreva("\nNúmeros contados: ", conta, "\n")
		escreva("Soma dos numeros contados: ", soma, "\n")
	}
}