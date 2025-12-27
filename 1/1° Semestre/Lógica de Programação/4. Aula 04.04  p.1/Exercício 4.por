/*Ler um valor numérico inteiro qualquer e fazer a sua apresentação com a mensagem “O valor
informado foi X.”, caso o valor não seja maior que TRES. Utilize apenas o operador .NÃO. (da tabela de
operadores lógicos) para a solução do problema. Atenção para esse problema não deve ser utilizado
os operadores relacionais. */

programa {
  funcao inicio() {
    inteiro ValorInteiro

    escreva("Informe uma valor inteiro: \n")
    leia(ValorInteiro)

    se(nao(ValorInteiro >= 3)){
      escreva("\nO valor informado foi ", ValorInteiro, ".\n")
    }
    senao {
      escreva("\nO valor informado é maior que 3. \n")
    }
  }
}
