/*ACRESCENTAR SERVIÇO GARÇOM: Crie um programa que solicite o valor individual gasto por três
amigos em um restaurante, o programa também deverá solicitar se poderá ser acrescido os
serviços de atendimento (10%) ao valor total da conta, no final o programa deverá exibir três
informações, o valor total dos gastos, o valor do acréscimo dos serviços (este valor deverá ser 0.00
ou 10% do valor total dos gastos) e o valor total da compra (valor total acrescido dos serviços).*/

programa {
  funcao inicio() {
    real Conta1, Conta2, Conta3, TotalConta, Acrescimo, TotalFinal

    escreva ("Digite os valores gastos pelos os três amigos: \n")
    leia (Conta1, Conta2, Conta3)

    TotalConta = Conta1 + Conta2 + Conta3
    Acrescimo = TotalConta * 0.1
    TotalFinal = TotalConta + Acrescimo

    escreva ("\nO valor total da conta é de: ", TotalConta, " reais\n")
    escreva ("\nO valor do acréscimo é de: ", Acrescimo, " reais\n")
    escreva ("\nO valor total da compra é de: ", TotalFinal, " reais\n")

  }
}
