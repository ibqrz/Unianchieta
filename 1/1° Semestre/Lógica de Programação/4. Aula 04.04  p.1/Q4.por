programa {
  inclua biblioteca Matematica --> math
  funcao inicio() {
    inteiro valor
    escreva("Insira um valor inteiro: ")
    leia(valor)
    se(math.valor_absoluto(valor) == 2 ou math.valor_absoluto(valor) == 1 ou math.valor_absoluto(valor) == 0 ou nao((valor >> 31) == 0)){
      escreva("\nO valor informado foi: "+valor+"\n")
    }
  }
}
