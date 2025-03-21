/*Crie uma aplicação que deverá solicitar 5 valores inteiros quaisquer, a aplicação deverá bloquear a execução
caso exista algum valor repetido entre os 4 primeiros valores, a aplicação deverá utilizar os 2 primeiros
valores e criar um intervalo de valores entre o menor e maior valor, a aplicação deverá realizar o
mesmo procedimento com o 3o e 4o valor fornecido, neste momento a aplicação deverá conter dois
intervalos de valores, por fim, a aplicação deverá verificar se o 5o está dentro do primeiro intervalo, se
está dentro do segundo intervalo, verificar se está dentro do ambos intervalos ou se não está dentro
de nenhum intervalo.
NOTAS:
N1 - Caso o 1o e 2o valor não estejam devidamente ordenados do menor para o maior, a aplicação
deverá ordená-los criando um intervalo.
N2 - O 5o valor poderá estar em várias situações diferentes, a aplicação deverá exibir mensagens
informando se o mesmo não se encontra dentro de nenhum dos intervalos, se está em ambos os
intervalos, se está somente no primeiro intervalo ou se está dentro apenas do segundo intervalo. */

programa {
  funcao inicio() {
    inteiro A, B, C, D, E, Maior1, Menor1, Maior2, Menor2
    
    escreva("Informe cinco valores inteiros: \n")
    leia(A, B, C, D, E)

    se(A == B ou A == C ou A == D ou B == C ou B == D ou C == D){
      escreva("\nValores repetidos não são permitidos! \n")
    }

    se(A > B){
      Maior1 = A 
      Menor1 = B
    }
    senao{
      Maior1 = B
      Menor1 = A
    }

    se(C > D){
      Maior2 = C
      Menor2 = D
    }
    senao{
      Maior2 = D
      Menor2 = C
    }

    enquanto(Maior1 > Menor1 ou Maior2 > Menor2){
      Menor1++
      Menor2++
  
        se(Menor1 == E){
        escreva("\nO 5° valor está no intervalo entre o 1° e o 2° valor.\n")
      }
      senao se(Menor2 == E){ 
        escreva("\nO 5° valor está no intervalo entre o 3° e o 4° valor.\n") 
      }
      senao{
        escreva("\nO 5° valor não está em nenhum dos intervalos.\n")
      }
    }
  }
}
