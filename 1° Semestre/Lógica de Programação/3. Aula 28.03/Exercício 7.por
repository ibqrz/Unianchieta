/*MÉDIA 4 NOTAS, APROVADO/REPROVADO 7.00, SOLICITAR NOTA EXAME: Ler os valores de quatro
notas escolares de um aluno. Calcular a média aritmética e apresentar a mensagem “aprovado” se
a média obtida for maior ou igual a 7, caso contrário, deve solicitar a nota de exame do aluno e
calcular a nova média aritmética entre a nota de exame e a primeira média aritmética. Se o valor
da nova média for maior ou igual a 5, apresentar a mensagem “aprovado em exame”, caso
contrário, apresentar a mensagem “reprovado”. Informar junto de cada mensagem o valor da
média obtida.*/

programa {
  funcao inicio() {
    real Primeira_Nota, Segunda_Nota, Terceira_Nota, Quarta_Nota, Nota_Exame, Media_Aritmetica

    escreva ("Informe as quatro notas, respectivamente: \n")
    leia (Primeira_Nota, Segunda_Nota, Terceira_Nota, Quarta_Nota)

    Media_Aritmetica = (Primeira_Nota + Segunda_Nota + Terceira_Nota + Quarta_Nota)/4

    se (Media_Aritmetica >= 7){
      escreva ("Aprovado(a)!")
    }
    senao {
      escreva ("Informe a nota de exame: \n")
      leia (Nota_Exame)

      Media_Aritmetica = (Nota_Exame + Media_Aritmetica)/2
        
        se (Media_Aritmetica >=5){
          escreva ("Aprovado(a)!")
        }
        senao {
          escreva ("Reprovado (a)!", )
        }
    }
  }
}

