/*Crie um programa para calcular várias informações financeiras
de um grupo de 4 amigos brasileiros que deseja viajar para um intercambio, o programa deverá
solicitar: a) Cotação diária das seguintes moedas, Dólar, Euro e Libra Esterlina;
b) O primeiro Nome (estude como armazenar nomes na linguagem C) e quantidade de Reais que cada
um dos 4 amigos deseja levar.
Após informar todos os dados, o programa deverá exibir os seguintes resultados:
a) Deverá exibir a soma total juntando todos os valores em reais dos amigos.
b) Deverá exibir o nome e valor do amigo que contiver a maior quantidade de reais.
c) Deverá exibir o nome e valor do amigo que contiver a menor quantidade de reais.
d) Deverá exibir o nome de cada um dos amigos e também a quantidade de dinheiro que cada um
terá para gastar na viagem já convertida em cada das moedas (aplique o valor das cotações), a
mensagem deverá ser algo como “Joao tem X reais, convertidos terá Y dólares, Z euros e W
libras.”
e) Deverá exibir também os valores ordenados em reais do menor para o maior.*/

programa {
  funcao inicio() {
    real Dolar1, Euro1, LibraEsterlina1, Dolar2, Euro2, LibraEsterlina2, Dolar3, Euro3, LibraEsterlina3, Dolar4, Euro4, LibraEsterlina4, Reais1, Reais2, Reais3, Reais4, TotalReais, CotacaoDolar, CotacaoEuro, CotacaoLibraEsterlina, Maior, Menor, Medio1, Medio2
    cadeia Nome1, Nome2, Nome3, Nome4

    escreva("Informe, respectivamente, a cotação diária das seguintes moedas, dólar, euro e libra esterlina: \n")
    leia(CotacaoDolar, CotacaoEuro, CotacaoLibraEsterlina)

    escreva("\nInforme o primeiro nome de cada amigo: \n")
    leia(Nome1, Nome2, Nome3, Nome4)

    escreva("\nInforme a quantidade de reais que cada amigo deseja levar: \n")
    leia(Reais1, Reais2, Reais3, Reais4)

    TotalReais = Reais1 + Reais2 + Reais3 + Reais4
    escreva("\nO valor total de reais que os amigos possuem juntos é: \n", TotalReais, " reais.\n")

    se(Reais1 > Reais2){
      Maior = Reais1
      Menor = Reais2
    }
    senao {
      Maior = Reais2
      Menor = Reais1
    }
    se(Maior < Reais3){
      Reais1 = Maior
    }
    senao se(Reais3 < Menor){
      Reais3 = Menor
    }
    se(Reais4 > Maior){
      Reais4 = Maior
    }
    senao se(Reais4 < Menor){
      Reais4 = Menor
    } 

    se(Reais1 == Maior){
      escreva("\nO amigo com maior contia é: \n", Nome1, ", com ", Reais1, "\n")
    }
    senao se(Reais2 == Maior){
      escreva("\nO amigo com maior contia é: \n", Nome2, ", com ", Reais2, "\n")
    }
    senao se(Reais3 == Maior){
      escreva("\nO amigo com maior contia é: \n", Nome3, ", com ", Reais3, "\n")
    }
    senao se(Reais4 == Maior){
      escreva("\nO amigo com maior contia é: \n", Nome4, ", com ", Reais4, "\n")
    }

    se(Reais1 == Menor){
      escreva("\nO amigo com menor contia é: \n", Nome1, ", com ", Reais1, "\n")
    }
    senao se(Reais2 == Menor){
      escreva("\nO amigo com menor contia é: \n", Nome2, ", com ", Reais2, "\n")
    }
    senao se(Reais3 == Menor){
      escreva("\nO amigo com menor contia é: \n", Nome3, ", com ", Reais3, "\n")
    }
    senao se(Reais4 == Menor){
      escreva("\nO amigo com menor contia é: \n", Nome4, ", com ", Reais4, "\n")
    }

    Dolar1 = Reais1 * CotacaoDolar
    Euro1 = Reais1 * CotacaoEuro
    LibraEsterlina1 = Reais1 * CotacaoLibraEsterlina
    escreva("\n", Nome1, " tem, ", Reais1, " reais, convertidos terá ", Dolar1, " dólares, ", Euro1, " euros e ", LibraEsterlina1, " libras estrelinas.")

    Dolar2 = Reais2 * CotacaoDolar
    Euro2 = Reais2 * CotacaoEuro
    LibraEsterlina2 = Reais2 * CotacaoLibraEsterlina
    escreva("\n", Nome2, " tem, ", Reais2, " reais, convertidos terá ", Dolar2, " dólares, ", Euro2, " euros e ", LibraEsterlina2, " libras estrelinas.")

    Dolar3 = Reais3 * CotacaoDolar
    Euro3 = Reais3 * CotacaoEuro
    LibraEsterlina3 = Reais3 * CotacaoLibraEsterlina
    escreva("\n", Nome3, " tem, ", Reais3, " reais, convertidos terá ", Dolar3, " dólares, ", Euro3, " euros e ", LibraEsterlina3, " libras estrelinas.")

    Dolar4 = Reais4 * CotacaoDolar
    Euro4 = Reais4 * CotacaoEuro
    LibraEsterlina4 = Reais4 * CotacaoLibraEsterlina
    escreva("\n", Nome4, " tem, ", Reais4, " reais, convertidos terá ", Dolar4, " dólares, ", Euro4, " euros e ", LibraEsterlina4, " libras estrelinas.", "\n")

    se(Reais1 == Maior e Reais2 == Menor e Reais3 > Reais4){
      Medio1 = Reais3
      Medio2 = Reais4
    }
    senao se(Reais1 == Maior e Reais2 == Menor e Reais3 < Reais4){
      Medio1 = Reais4
      Medio2 = Reais3
    }
    senao se(Reais2 == Maior e Reais1 == Menor e Reais3 > Reais4){
      Medio1 = Reais3
      Medio2 = Reais4
    }
    senao se(Reais2 == Maior e Reais1 == Menor e Reais3 < Reais4){
      Medio1 = Reais4
      Medio2 = Reais3
    }
    senao se(Reais3 == Maior e Reais4 == Menor e Reais1 > Reais2){
      Medio1 = Reais1
      Medio2 = Reais2
    }
    senao se(Reais3 == Maior e Reais4 == Menor e Reais1 < Reais2){
      Medio1 = Reais2
      Medio2 = Reais1
    }
    senao se(Reais4 == Maior e Reais3 == Menor e Reais1 > Reais2){
      Medio1 = Reais1
      Medio2 = Reais2
    }
    senao se(Reais4 == Maior e Reais3 == Menor e Reais1 < Reais2){
      Medio1 = Reais2
      Medio2 = Reais1
    }
    senao se(Reais1 == Maior e Reais3 == Menor e Reais2 > Reais4){
      Medio1 = Reais2
      Medio2 = Reais4
    }
    senao se(Reais1 == Maior e Reais3 == Menor e Reais4 > Reais2){
      Medio1 = Reais4
      Medio2 = Reais2
    }
    senao se(Reais3 == Maior e Reais1 == Menor e Reais2 > Reais4){
      Medio1 = Reais2
      Medio2 = Reais4
    }
    senao se(Reais3 == Maior e Reais1 == Menor e Reais4 > Reais2){
      Medio1 = Reais4
      Medio2 = Reais2
    }
    senao se(Reais1 == Maior e Reais4 == Menor e Reais3 > Reais2){
      Medio1 = Reais3
      Medio2 = Reais2
    }
    senao se(Reais1 == Maior e Reais4 == Menor e Reais2 > Reais3){
      Medio1 = Reais2
      Medio2 = Reais3
    }
    senao se(Reais4 == Maior e Reais1 == Menor e Reais3 > Reais2){
      Medio1 = Reais3
      Medio2 = Reais2
    }
    senao se(Reais4 == Maior e Reais1 == Menor e Reais3 < Reais2){
      Medio1 = Reais2
      Medio2 = Reais3
    }
    senao se(Reais2 == Maior e Reais3 == Menor e Reais1 > Reais4){
      Medio1 = Reais1
      Medio2 = Reais4
    }
    senao se(Reais2 == Maior e Reais3 == Menor e Reais1 < Reais4){
      Medio1 = Reais4
      Medio2 = Reais1
    }
    senao se(Reais3 == Maior e Reais2 == Menor e Reais1 > Reais4){
      Medio1 = Reais1
      Medio2 = Reais4
    }
    senao se(Reais3 == Maior e Reais2 == Menor e Reais1 < Reais4){
      Medio1 = Reais4
      Medio2 = Reais1
    }
    senao se(Reais2 == Maior e Reais4 == Menor e Reais1 > Reais3){
      Medio1 = Reais1
      Medio2 = Reais3
    }
    senao se(Reais2 == Maior e Reais4 == Menor e Reais1 < Reais3){
      Medio1 = Reais3
      Medio2 = Reais1
    }
    senao se(Reais4 == Maior e Reais2 == Menor e Reais1 > Reais3){
      Medio1 = Reais1
      Medio2 = Reais3
    }
    senao se(Reais4 == Maior e Reais2 == Menor e Reais1 < Reais3){
      Medio1 = Reais3
      Medio2 = Reais1
    }

    escreva("\nA ordem crescente dos valores dos amigos em reais é: \n", Menor, "\n", Medio2, "\n", Medio1, "\n", Maior)

  
  }
}
