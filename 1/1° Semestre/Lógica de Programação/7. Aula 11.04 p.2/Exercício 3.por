/*Crie um programa que deverá solicitar RA, NOTA1, NOTA2 e
NOTAPLURI para 3 alunos diferentes. Em posse das informações, o sistema deverá realizar as seguintes
ações:
a) Calcular a média para cada um dos alunos, aplicando os seguintes pesos 30% para nota1, 40%
para nota2 e 30% para notapluri.
b) Deverá apresentar o RA e MÉDIA de cada um dos alunos.
c) Deverá apresentar a média geral das notas dos alunos (some as médias calculas e divida por
três).
d) Deverá apresentar o RA e a mensagem APROVADO (media >= 7.0) ou REPROVADO (media < 7).
e) Deverá exibir uma mensagem informando quantos alunos foram aprovados e quantos foram
reprovados.
f) Deverá exibir o RA e MEDIA ordenados do menor para o maior, para realizar a ordenação
considere as médias calculadas. */

programa {
  funcao inicio() {
    real N1_A, N2_A, NP_A, Media_A, RA_A, N1_B, N2_B, NP_B, Media_B, RA_B, N1_C, N2_C, NP_C, Media_C, RA_C, MediaGeral
    
    escreva("Insira os valores da nota da primeira avaliação de cada aluno: \n")
    leia(N1_A, N1_B, N1_C)
    
    escreva("\nInsira os valores da nota da segunda avaliação de cada aluno: \n")
    leia(N2_A, N2_B, N2_C)

    escreva("Insira os valores da nota pluri de cada aluno: \n")
    leia(NP_A, NP_B, NP_C)

    escreva("\nInsira o RA de cada aluno: \n")
    leia(RA_A, RA_B, RA_C)

    Media_A = N1_A * 0.3 + N2_A * 0.4 + NP_A * 0.3
    Media_B = N1_B * 0.3 + N2_B * 0.4 + NP_B * 0.3
    Media_C = N1_C * 0.3 + N2_C * 0.4 + NP_C * 0.3

    escreva("\n", RA_A, ": ", Media_A, ".\n")
    escreva("\n", RA_B, ": ", Media_B, ".\n")
    escreva("\n", RA_C, ": ", Media_C, ".\n")

    MediaGeral =(Media_A + Media_B + Media_C) / 3
    escreva("\nA média geral dos 3 alunos é: \n", MediaGeral)

    se(Media_A >=7 ){
      escreva("\n", RA_A, ": Aprovado(a!)\n")
    }
    senao {
      escreva("\n", RA_A, ": Reprovado(a)!\n")
    }
    se(Media_B >=7 ){
      escreva("\n", RA_B, ": Aprovado(a!)\n")
    }
    senao {
      escreva("\n", RA_B, ": Reprovado(a)!\n")
    }
    se(Media_C >=7 ){
      escreva("\n", RA_C, ": Aprovado(a!)\n")
    }
    senao {
      escreva("\n", RA_C, ": Reprovado(a)!\n")
    }

    se(Media_A < 7 e Media_B < 7){
      escreva("\nA maioria dos alunos foram reprovados.\n")
    }
    senao se(Media_A < 7 e Media_C < 7){
      escreva("\nA maioria dos alunos foram reprovados.\n")
    }
    senao se(Media_B < 7 e Media_C < 7){
      escreva("\nA maioria dos alunos foram reprovados.\n")
    }
    senao se(Media_A > 7 e Media_B > 7){
      escreva("\nA maioria dos alunos foram aprovados.\n")
    }
    senao se(Media_A > 7 e Media_C > 7){
      escreva("\nA maioria dos alunos foram aprovados.\n")
    }
    senao se(Media_C > 7 e Media_B > 7){
      escreva("\nA maioria dos alunos foram aprovados.\n")
    }
    
    se(Media_A > Media_B e Media_B > Media_C){
      escreva("\n", RA_C, ": ", Media_C, "\n", RA_B, ": ", Media_B, "\n", RA_A, ": ", Media_A, "\n")
    }
    senao se(Media_A > Media_C e Media_C > Media_B){
      escreva("\n", RA_B, ": ", Media_B, "\n", RA_C, ": ", Media_C, "\n", RA_A, ": ", Media_A, "\n")
    }
    senao se(Media_B > Media_A e Media_A > Media_C){
      escreva("\n", RA_C, ": ", Media_C, "\n", RA_A, ": ", Media_A, "\n", RA_B, ": ", Media_B, "\n")
    }
    senao se(Media_B > Media_C e Media_C > Media_A){
      escreva("\n", RA_A, ": ", Media_A, "\n", RA_C, ": ", Media_C, "\n", RA_B, ": ", Media_B, "\n")
    }
    senao se(Media_C > Media_A e Media_A > Media_B){
      escreva("\n", RA_B, ": ", Media_B, "\n", RA_A, ": ", Media_A, "\n", RA_C, ": ", Media_C, "\n")
    }
    senao se(Media_C > Media_B e Media_B > Media_A){
      escreva("\n", RA_A, ": ", Media_A, "\n", RA_B, ": ", Media_B, "\n", RA_C, ": ", Media_C, "\n")
    }
  }
}
