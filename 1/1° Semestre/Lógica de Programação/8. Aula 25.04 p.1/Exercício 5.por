/*Crie uma aplicação que deverá ler 6 valores, esta aplicação ao final
deverá apresentar a soma dos valores lidos e a média */

programa {
  funcao inicio() {
    real A, B, C, D, E, Soma, Media

    escreva("Informe seis valores: \n")
    leia(A, B, C, D, E)

    Soma = A + B + C + D + E

    Media = Soma / 5

    escreva("\nA soma dos valores é: \n", Soma, "\n", "\nA média dos valores é: \n", Media, "\n")
  }
}
