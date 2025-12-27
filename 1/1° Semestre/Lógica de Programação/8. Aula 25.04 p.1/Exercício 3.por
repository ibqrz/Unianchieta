/*Elabore um programa que efetue o cálculo e no final apresente o
somatório do número de grãos de tricô que se pode obter num tabuleiro de xadrez (8x8), o programa
deverá obedecer a seguinte regra: colocar um grão de trigo no primeiro quadrado e nos quadrados
seguintes o dobro do quadrado anterior. Ou seja, no primeiro quadro coloca-se 1 grão, no segundo
quadro colocam-se 2 grãos (neste momento têm-se 3 grãos), no terceiro quadro colocam-se 4 grãos
(agora tem-se 7), no quarto quadro colocam-se 8 grãos (agora tem-se 15) até atingir o sexagésimo
quarto quadro (exercício baseado no capítulo 16 do livro “O homem que calculava” de Malba Tahan). */

programa {
  funcao inicio() {
    real i = 1, grao, quant = 0

    escreva("Informe a quantidade de grãos de tricô colocado no primeiro quadrado do tabuleiro: \n")
    leia(grao)
    
    enquanto(i <= 64){
      quant = grao * i
      escreva("A quantidade de grãos no ", i, "° quadrado do tabuleiro é: ", quant, "\n")
      i++
    } 
  }
}
