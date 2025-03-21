/*Crie uma aplicação que seja capaz de armazenar 10 idades
fornecidas pelo usuário em uma estrutura de vetor, logo após carregar as idades, as mesmas deverão
ser exibidas na tela indicando a posição em que se encontram no vetor. */

programa {
  funcao inicio() {
    inteiro v[10], i = 0 

    escreva("Informe 10 idades: \n")
    para(i = 0; i < 10; i++){
    leia(v[i])
    }
    escreva("\nIdades: \n")
    para(i = 0; i < 10; i++){
    escreva(v[i], "\n")
    }
  }
}
