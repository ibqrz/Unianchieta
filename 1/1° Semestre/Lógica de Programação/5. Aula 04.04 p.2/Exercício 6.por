/*Crie uma aplicação que deverá solicitar do usuário 03 valores, assim que a aplicação contiver os três valores, ela deverá exibi-los em ordem crescente. A
aplicação não deverá permitir que sejam fornecidos valores repetidos.*/

programa {
  funcao inicio() {
    inteiro A, B, C, Maior, Menor, Medio

    escreva("Informe três valores inteiros: \n")
    leia(A, B, C)

    se(A == B ou A == C ou B == C){
      escreva("\nÉ necessário que os valores sejam diferentes!\n")
    }

    senao se(A > B e B > C){
      Maior = A
      Medio = B
      Medio = C
    }


    senao se(A > C e C > B){
      Maior = A
      Medio = C
      Menor = B
    }


    senao se(B > A e A > C){
      Maior = B
      Medio = A
      Menor = C
    }


    senao se(B > C e C > A){
      Maior = B
      Medio = C 
      Menor = A
    }


    senao se(C > A e A > B){
    Maior = C
    Medio = A
    Menor = B
    }

    senao se(C > B e B > A){
    Maior = C
    Medio = B
    Menor = A
    }

    escreva("\nOs valores informados ordenados são: \n", Menor, "\n", Medio, "\n", Maior, "\n")
  }
}
