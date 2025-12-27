// 1. Escrever um programa que leia um vetor de 5 posições de elementos inteiros e crie
// a partir deste um segundo vetor (cópia do primeiro), substituindo os valores zeros
// do primeiro vetor, sempre que aparecerem, por 1. Mostrar os dois vetores.

#include <stdio.h>

int main() {
    int vet[5];
    int vetD[5];
    int i;
    
    for (i = 0; i < 5; i++) {
        printf("Digite um valor: ");
        scanf("%i", &vet[i]);
    }
    
    for (i = 0; i < 5; i++) {
        vetD[i] = vet[i];
        
        if (vetD[i] == 0) {
            vetD[i] = 1;
        }
    }
    
    printf("\n~~~~ Primeiro vetor: ");
    for (i = 0; i < 5; i++) {
        printf("%i-", vet[i]);
    }
    
    printf("\n~~~~ Segundo vetor: ");
    for (i = 0; i < 5; i++) {
        printf("%i-", vetD[i]);
    }
    
    return 0;
}