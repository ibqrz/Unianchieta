// 2. Fazer um programa que leia um código numérico inteiro e um vetor de N posições
// com números reais. Se o código for zero, terminar o programa. Se o código for 1,
// mostrar o vetor na ordem direta. Se o código for 2 mostrar o vetor na ordem
// inversa.

#include <stdio.h>

int main() {
    float vet[10];
    int cod;
    int i;
    int n;
    
    printf("Digite um codigo [0][1][2]: ");
    scanf("%i", &cod);
    
    while (cod != 0) {

        printf("Digite um indice: ");
        scanf("%i", &i);
        
        printf("\n");
        for (n = 0; n < i; n++) {
            printf("Digite um valor: ");
            scanf("%f", &vet[n]);
        }
        
        if (cod == 1) {
            printf("\n~~~~ Vetor: ");
            for (n = 0; n < i; n++) {
            printf("%2.f-", vet[n]);
            }
        }
        
        if (cod == 2) {
            printf("\n~~~~ Vetor: ");
            for (n = i-1; n >= 0; n--) {
                printf("%2.f-", vet[n]);
            }
        }    

        printf("\n");
        printf("Digite um codigo [0][1][2]: ");
        scanf("%i", &cod);
    }
    
    return 0;
}