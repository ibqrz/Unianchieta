//Escrever um programa que leia dois vetores de 5 posições e faça a multiplicação dos elementos de mesmo índice, 
//colocando o resultado em um terceiro vetor. Mostrar o vetor resultante. 

#include <stdio.h>

int main () {

    double vetUm[5];
    double vetDois[5];
    int i;
    double vetTres[5];

    printf("\n");
    for (i = 0; i < 5; i++) {
        printf("Digite um valor %i: ", i+1);
        scanf("%lf", &vetUm[i]);
    }

    printf("\n");
    for (i = 0; i < 5; i++) {
        printf("Digite um valor %i: ", i+1);
        scanf("%lf", &vetDois[i]);
    }

    for (i = 0; i < 5; i++) {
         vetTres[i] = vetUm[i] * vetDois[i];
    }
    
    printf("\n||| Elementos do vetor: |||\n");
    for (i = 0; i < 5; i++) {
        printf("\n%2.lf x %2.lf = %2.lf", vetUm[i], vetDois[i], vetTres[i]);
    }

    return 0;
}