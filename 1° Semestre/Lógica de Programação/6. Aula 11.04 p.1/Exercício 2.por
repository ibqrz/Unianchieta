/*Crie uma aplicação que apresente o resultado de uma tabuada de um número qualquer
fornecido pelo usuário, por exemplo, se o usuário fornecer o número 2, deverá ser impresso os valores
da seguinte forma:
2 x 1 = 2
2 x 2 = 4
2 x 3 = 6
(...)
2 x 10 = 20*/


programa {
  funcao inicio() {
    real cont = 1, NumeroFornecido, ResultadoTabuada

    escreva ("Informe um número para obter a tabuada do mesmo: \n")
    leia (NumeroFornecido)
    
    enquanto (cont <= 10){
      ResultadoTabuada = NumeroFornecido * cont

      escreva (NumeroFornecido, " X ", cont, " = ", ResultadoTabuada, "\n")

      cont = cont + 1
    }
  }
}
