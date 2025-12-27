/*Crie um programa que deverá realizar a
leitura sucessiva de valores numéricos, no final o programa deverá apresentar a soma dos valores, o
número de valores somados e a média. O programa deverá realizar leituras sucessivas de valores
enquanto o usuário estiver fornecendo valores positivos, ou seja, o programa deve parar quando o
usuário fornecer um valor negativo (menor que zero). */

programa {
  funcao inicio() {
    real valor, soma = 0, i = 0, media

    escreva("Informe um valor numérico\n")
    leia(valor)

    enquanto(valor > 0){
      soma = valor + soma
      valor--
      i++
    }

    media = soma / i

    escreva("\nA soma dos ", i, " valores informados é: ", soma, "\n")
    escreva("A média entre os ", i, " valores informados é: ", media, "\n")
  }
}
