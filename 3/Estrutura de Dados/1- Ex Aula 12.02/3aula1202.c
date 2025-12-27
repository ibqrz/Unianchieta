//Escrever um programa que leia um vetor de N elementos inteiros e encontre 
// e mostre o menor e o maior elemento e suas posições no vetor.


#include <stdio.h>

int main() {
    int n;
    int i;
    int maior = 0;
    int menor = 0;
        
    printf("\nDigite um indice para o vetor: ");
    scanf("%i", &n);
    
    printf("\n");
    
    int vet[n];
    for (i = 0; i <= n; i++) {
        printf("Digite um valor: ");
        scanf("%i", &vet[i]);
    }
    
    maior = vet[0];
    menor = maior;
    int posMaior = 0;
    int posMenor = 0;

    for (i = 0; i <= n; i++) {
        if(vet[i] > maior) {
            maior = vet[i];
            posMaior = i;
        }
        else if (vet[i] < menor) {
            menor = vet[i];
            posMenor = i;
        }
    }
    
    printf("\n||| Elementos do Vetor: |||");
    printf("\nMaior vetor: %i, na posicao: %i", maior, posMaior);
    printf("\nMenor vetor: %i, na posicao: %i ", menor, posMenor);
    printf("\n");

    return 0;
}