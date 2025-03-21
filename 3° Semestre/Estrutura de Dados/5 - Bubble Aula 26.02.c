#include <stdio.h>
#include <stdlib.h>

int main () {
	int vet[10];
	int y;
	
	for (y = 0; y < 10; y++) {
		printf("\nDigite o elemento %i do vetor: ", y+1);
		scanf("%i", &vet[y]); 
	}
	
	printf("\n\n *** Vetor Original ***");
	for (y = 0; y < 10; y++) {
		printf("\n %i - ", vet[y]);
	}
	
	int aux;
	int i;
	int j;
	
	for(i = 0; i < 10 - 1; i++) {
		for(j = i + 1 ; j < 10; j++) {	
			if(vet[j] < vet[i]) {
				aux = vet[i];
				vet[i] = vet[j];
				vet[j] = aux;
			}
		}			
	}
	
	printf("\n\n *** Vetor Ordenado ***");
	for (y = 0; y < 10; y++) {
		printf("\n %i - ", vet[y]);
	}
	
	return 0;
}
