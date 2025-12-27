/*Crie uma aplicação que deverá solicitar 4 valores inteiros em qualquer ordem do usuário, identifique qual é o
menor e maior valor e então percorras todos os valores deste intervalo, durante o processamento,
verifique quantos valores dentro deste intervalo são divisíveis pelos outros dois valores que foram
informados, o programa deverá então contar e somar todos os valores que são divisíveis.  */

programa {
  funcao inicio() {
    inteiro A, B, C, D, Maior = 0, Menor = 0, i = 0, Soma = 0, cont = 0

    escreva("Informe quatro números inteiros: \n")
    leia(A, B, C, D)

    se(A > B){
      Maior = A
      Menor = B
    }
    senao{
      Maior = B
      Menor = A
    }
    
    se(Maior < C){
      Maior = C
    }
    senao se(Menor > C){
      Menor = C
    }
    se(Maior < D){
      Maior = D
    }
    senao se(Menor > D){
      Menor = D
    }

    i = Menor
    enquanto(i <= Maior){

    se((A != Maior) e (A != Menor)){
      se((i % A) == 0){
          Soma = Soma + i
       cont += 1
      } 
    }

    se((B != Maior) e (B != Menor)){
      se((i % B) == 0){
          Soma = Soma + i
      cont += 1
      }
    }
    se((C != Maior) e (C != Menor)){
      se((i % C) == 0){
          Soma = Soma + i
      cont += 1
      }
    }
    se((D != Maior) e (D != Menor)){
      se((i % D) == 0){
          Soma = Soma + i
          cont += 1
        }
      }
      
      escreva("\nA soma dos valores divididos pelo quarto valor informado é: \n", Soma, "\n")
      i = i + 1 
      escreva("Total de números divisíveis: \n", cont, "\n")
    }
    }
  }

