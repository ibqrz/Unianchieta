/*Crie uma aplicação que solicite do usuário 3 valores inteiros quaisquer em qualquer ordem,
os valores deverão ser apresentados ordenados.*/

programa {
  funcao inicio() {
    inteiro A, B, C, Maior, Menor, Medio

    escreva("Informe três valores inteiros: \n")
    leia(A, B, C)

    se(A > B e B > C){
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
