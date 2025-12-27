/*Escreva uma aplicação de console que receba um número inteiro n e um outro
valor numérico p que representa o passo da contagem (valor do incremento) imprimindo uma
contagem de 0 até n (se possível) de p em p. Por exemplo, se fornecido 10 e 3, deverão ser exibidos:
0, 3, 6 e 9. Caso o segundo argumento não seja fornecido, assume-se que p = 1 (contagem simples).
Dica: Utilize o comando PARA (for). */

programa {
  funcao inicio() {
    inteiro n_inteiro, p, i = 0

    escreva("..::IMPRIMIR MULTIPLOS::..\n")
    escreva("\nInforme um número inteiro: \n")
    leia(n_inteiro)
    escreva("Informe um valor que determine o passo da contagem: \n")
    leia(p)

    escreva("\n")
    para(i = 0; i <= n_inteiro; i++){
      se((i % p) == 0){
        escreva(i, "\t")
      }
    }
    escreva("\n")
  }
}
