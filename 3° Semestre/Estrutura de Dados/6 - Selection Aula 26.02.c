#include <stdio.h>
#include <stdlib.h>

int main() {
	int vet[10];
	int y;
	int i, j, posmenor, aux;
	
	for (y = 0; y < 10; y++) {
		printf("\nDigite o elemento %i do vetor: ", y+1);
		scanf("%i", &vet[y]); 
	}
	
	printf("\n\n *** Vetor Original ***");
	for (y = 0; y < 10; y++) {
		printf("\n %i - ", vet[y]);
	}
	
	for (i = 0; i < 8; ++i) {
		posmenor = i;
		for (j = i+1; j < 9; ++j) {
			if (vet[j] < vet[posmenor]) {
				{posmenor = j;}
			}
		//troca
		aux = vet[i];
		vet[i] = vet[posmenor];
		vet[posmenor] = aux;
		}
	}

	printf("\n\n *** Vetor Ordenado ***");
	for (y = 0; y < 10; y++) {
		printf("\n %i - ", vet[y]);
	}

	return 0;	
}
