/*Crie uma aplicação que deverá solicitar do usuário um valor inteiro qualquer, com base no
valor fornecido calcule o fatorial e apresente o resultado do fatorial do valor fornecido.*/

programa {
  funcao inicio() {
    inteiro ValorInteiro, fat = 1 

    escreva("Informe um valor inteiro \n")
    leia (ValorInteiro)
    
      enquanto(ValorInteiro > 0){
      fat = ValorInteiro * fat
      ValorInteiro--
      }
    
    escreva("\nResultado do fatorial: \n", fat,"\n")

  }
}
