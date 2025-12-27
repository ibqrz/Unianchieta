/*MÉDIA 4 NOTAS, APROVADO/REPROVADO: Ler os valores de quatro notas escolares de um aluno.
Calcular a média aritmética e apresentar a seguinte mensagem “aprovado” se a média obtida for
maior ou igual a 6.0, caso contrário, apresentar a mensagem “reprovado”. Informar junto de cada
mensagem o valor da média obtida.*/


programa {
  funcao inicio() {
    real Media, Nota1, Nota2, Nota3, Nota4

    escreva ("Digite, respectivamente, as notas das provas 1, 2 ,3 e 4: \n")
    leia (Nota1, Nota2, Nota3, Nota4)

    Media = (Nota1 + Nota2 + Nota3 + Nota4) / 4

    escreva ("Média final: \n", Media)
    
    se (Media >= 6.0){
      escreva ("\nAprovado!") 
    }
    senao {
      escreva ("\nReprovado!")
    }
    
  }
}
