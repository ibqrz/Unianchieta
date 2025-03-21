/*Crie uma aplicação que solicite do usuário 3 valores (a, b, c) inteiros
diferentes, a aplicação deverá realizar a soma de todos os valores de 1 até o valor informado pelo
usuário individualmente, exemplo: a = 3 (1+2+3 = 6), b = 2 (1+2=3), c = 4 (1+2+3+4=10), no final deverá
apresentar:
a) Resultado da soma de cada intervalo;
b) O menor valor de soma;
c) O maior valor de soma;
d) Os valores ordenados do menor para o maior. */

programa {
  funcao inicio() {
    inteiro valor_A, valor_B, valor_C, i = 1, j = 1, f = 1, soma_A = 0, soma_B = 0, soma_C = 0, menor = 0, maior = 0, medio = 0, maior_valor = 0, menor_valor = 0

    escreva("..::SOMAR INTERVALOS 3 VALORES::..\n") 
    escreva("\nInforme três valores inteiros: \n")
    leia(valor_A, valor_B, valor_C)

    para(i = 1; i <= valor_A; i++){
      soma_A = soma_A + i
    }
    escreva("\nSoma do intervalo do primeiro valor: \n", soma_A, "\n")

    para(j = 1; j <= valor_B; j++){
      soma_B = soma_B + j
    }
    escreva("\nSoma do intervalo de segundo valor: \n", soma_B, "\n")

    para(f = 1; f <= valor_C; f++){
      soma_C = soma_C + f
    }
    escreva("\nSoma do intervalo do terceiro valor: \n", soma_C, "\n")

    maior = soma_A
    menor = soma_A
    se(soma_B >= maior){
      maior = soma_B
    }
    senao{
      menor = soma_B
    }
    se(soma_C >= maior){
      maior = soma_C
    }
    senao{
      menor = soma_C
    }
    escreva("\nA menor soma é: \n", menor)
    escreva("\nA maior soma é: \n", maior, "\n")

    se(valor_A > valor_B){
      maior_valor = valor_A
      menor_valor = valor_B
    }
    senao{
      maior_valor = valor_B
      menor_valor = valor_A
    }
    se(valor_C > maior_valor){
      maior_valor = valor_C
    }
    senao se(valor_C < menor_valor){
      menor_valor = valor_C
    }
    
    se(valor_A != maior_valor e valor_A != menor_valor){
      medio = valor_A
    }
    se(valor_B != maior_valor e valor_B != menor_valor){
      medio = valor_B
    }
    se(valor_C != maior_valor e valor_C != menor_valor){
      medio = valor_C
    }
    escreva("\nOs valores em ordem crescentes: \n", menor_valor, ", ", medio, " e ", maior_valor, "\n")
  }
}
