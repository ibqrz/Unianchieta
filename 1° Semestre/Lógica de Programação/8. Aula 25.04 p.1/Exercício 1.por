/*Crie uma que apresente a série Fibonacci até o décimo quinto termo. A série Fibonacci é
formada pela sequência: 1, 1, 2, 3, 5, 8, 13, 21, 34, ... etc. Esta série se caracteriza pela soma de um
termo posterior com o seu anterior subsequente. */

programa {
  funcao inicio() {
    inteiro i = 0, resultado, v1 = 1, v2 = 1

    escreva("1, 1")
    enquanto(i <= 15 - 2){
      resultado = v1 + v2
      escreva(", ", resultado)
      v1 = v2 
      v2 = resultado 
      i ++
    }

    
  }
}
