/*Crie um programa que efetue a leitura de 5 valores inteiros quaisquer
fornecidos pelo usuário, no final o programa deverá apresentar o total do somatório da fatorial de cada
valor lido.*/

programa {
  funcao inicio() {
    inteiro PrimeiroValor, SegundoValor, TerceiroValor, QuartoValor, QuintoValor, Soma, fat = 1 

    escreva("Informe cinco valores inteiros \n")
    leia (PrimeiroValor, SegundoValor, TerceiroValor, QuartoValor, QuintoValor)
    
    Soma = PrimeiroValor + SegundoValor + TerceiroValor + QuartoValor +  QuintoValor

      enquanto(Soma > 0){
      fat = Soma * fat
      Soma--
      }
    
    escreva("\nResultado do fatorial: \n", fat,"\n")

  }
}
