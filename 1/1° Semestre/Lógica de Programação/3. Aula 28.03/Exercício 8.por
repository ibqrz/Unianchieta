/*FÓRMULA BASKARA: Ler três valores numérico (representados por a, b, c) e efetuar o cálculo da
equação completa de segundo grau utilizando a formula de baskara (considere todas as possíveis
condições para delta: delta < 0, delta > 0 e delta = 0). Lembre-se de que é completa a equação de
segundo grau que possui simultaneamente as variáveis A, B e C diferentes de zero.*/

programa {
  inclua biblioteca Matematica--> mat
  
  funcao inicio() {
    real ValorA, ValorB, ValorC, Delta, X1, X2

    escreva ("Digite, respectivamente, os valores de A, B e C: \n")
    leia (ValorA, ValorB, ValorC)

    Delta = (mat.potencia(ValorB, 2)) -4 * ValorA * ValorC
    
    se (Delta > 0) { 
     
      X1 = mat.arredondar((-1 * ValorB) + (mat.raiz(Delta, 2)) / (2 * ValorA), 2)
      X2 = mat.arredondar((-1 * ValorB) - (mat.raiz(Delta, 2)) / (2 * ValorA), 2)
      
      escreva ("\nDelta é maior que 0, onde X1 é igual a ", X1, " e X2 é igual a ", X2, "\n")
    }
    
    senao se (Delta < 0) { 
      escreva ("\nDelta é menor que 0, onde X1 e X2 são inexistentes.\n")
    }
   
    senao {
      X1 = mat.arredondar((-1 * ValorB) / (2 * ValorA), 2)
      
      escreva ("\nDelta é igual a 0, onde X1 é igual a ", X1, " e X2 é igual a ", X2, "\n")
    }
  }
}
