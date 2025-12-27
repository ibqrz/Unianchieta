/*Crie uma aplicação que deverá solicitar do usuário (aluno) três notas, sendo
que a primeira corresponderá a nota da avaliação 01, a segunda da avaliação 02 e a terceira referente
a entrega de um trabalho, com base nestas três notas, aplique os seguintes pesos para calcular a média:
30%, 40% e 30%. Com a média calculada verifique se o aluno foi aprovado ou reprovado conforme
orientações que seguem: a) Se a média estiver entre 0 e 4.99 - "Reprovado"; b) Se a média estiver entre
5.00 e 7.49 - "Aprovado"; c) Se a média estiver acima de 7.50 - "Parabéns, você foi aprovado com
excelência".*/

programa {
  funcao inicio() {
    real Nota1, Nota2, Trabalho, Media  

    escreva("Informe, respectivamente, as notas da primeira avaliação, da segunda avaliação e do trabalho: \n")
    leia(Nota1, Nota2, Trabalho)

    Media = (Nota1 * 30 + Nota2 * 40 + Trabalho * 30) / 100

      se(Media <= 4.99){
        escreva("\nReprovado(a)!\n")
      }
      senao se(Media >= 5.0 e Media <= 7.49){
        escreva("\nAprovado(a)!\n")
      }
      senao se(Media > 7.50){
        escreva("\nParabéns, você foi aprovado(a) com excelência!\n")
      }

  }
}
