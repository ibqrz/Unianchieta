/*Crie uma aplicação que deverá solicitar do usuário dois valores numéricos
inteiros quaisquer, essa deverá exibir na tela o maior valor informado, no entanto antes de verificar
qual o maior valor, a aplicação deverá validar se os valores são iguais, e caso sejam, deverá exibir uma
mensagem ao usuário informando que valores iguais não é permitido.*/

programa {
  funcao inicio() {
    inteiro PrimeiroValor, SegundoValor, Maior, Menor

    escreva("Digite dois valores inteiros: \n")
    leia(PrimeiroValor, SegundoValor)

    se (PrimeiroValor == SegundoValor){
      escreva("\nOs valores são iguais!", "\n")
    }

    senao se(PrimeiroValor > SegundoValor){
      escreva("\nO maior valor é: \n", PrimeiroValor, "\n")
    }
    senao {
      escreva("\nO maior valor é: \n", SegundoValor, "\n")
    }

  }
}
