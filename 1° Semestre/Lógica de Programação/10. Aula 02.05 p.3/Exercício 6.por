/*Crie uma aplicação baseada no exercício Q5, a diferença consistirá
apenas que ao invés de realizar soma, esta versão irá realizar o produto dos valores, exemplo: a = 3
(1*2*3 = 6), b = 2 (1*2=2), c = 4 (1*2*3*4=24), no final do processamento deverão ser apresentadas
as mesmas informações do exercício Q5 (considerando o produto dos valores). */

programa {
  funcao inicio() {
    inteiro valor_A, valor_B, valor_C, i = 1, j = 1, f = 1, produto_A = 1, produto_B = 1, produto_C = 1, menor = 0, maior = 0, medio = 0, maior_valor = 0, menor_valor = 0

    escreva("..::PRODUTO INTERVALOS 3 VALORES::..\n") 
    escreva("\nInforme três valores inteiros: \n")
    leia(valor_A, valor_B, valor_C)

    para(i = 1; i <= valor_A; i++){
      produto_A = produto_A * i
    }
    escreva("\nProduto do intervalo do primeiro valor: \n", produto_A, "\n")

    para(j = 1; j <= valor_B; j++){
      produto_B = produto_B * j
    }
    escreva("\nProduto do intervalo de segundo valor: \n", produto_B, "\n")

    para(f = 1; f <= valor_C; f++){
      produto_C = produto_C * f
    }
    escreva("\nProduto do intervalo do terceiro valor: \n", produto_C, "\n")

    maior = produto_A
    menor = produto_A
    se(produto_B >= maior){
      maior = produto_B
    }
    senao{
      menor = produto_B
    }
    se(produto_C >= maior){
      maior = produto_C
    }
    senao{
      menor = produto_C
    }
    escreva("\nO menor produto é: \n", menor)
    escreva("\nO maior produto é: \n", maior, "\n")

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

