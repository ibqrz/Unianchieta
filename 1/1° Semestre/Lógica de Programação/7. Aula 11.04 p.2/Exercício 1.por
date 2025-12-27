/*Crie um programa que seja capaz de calcular a ·rea de 4 figuras geomÈtricas,
s„o elas, ret‚ngulo, tri‚ngulo, quadrado e cÌrculo, todas as informaÁıes de dimensıes das figuras
devem ser fornecidas pelo usu·rio do sistema. ApÛs o fornecimento dos dados, o sistema dever·
realizar o c·lculo das ·reas de cada figura e exibir os seguintes resultados:
a) A ·rea calculada para cada figura geomÈtrica.
b) A figura geomÈtrica com menor ·rea.
c) A figura geomÈtrica com maior ·rea.
d) Exibir as ·reas das figuras geomÈtricas de forma crescente (da menor para a maior).*/

programa {
  inclua biblioteca Matematica --> mat

  funcao inicio() {
    real BaseTriangulo, AlturaTriangulo, Raio, BaseRetangulo, AlturaRetangulo, BaseQuadrado, AlturaQuadrado, AreaT, AreaC, AreaR, AreaQ, Maior = 0, Menor = 0, Medio1 = 0, Medio2 = 0

    escreva("Informe, respectivamente, a base e altura do tri‚ngulo: \n")
    leia(BaseTriangulo, AlturaTriangulo)

    escreva("Informe o raio do cÌrculo: \n")
    leia(Raio)

    escreva("Informe, respectivamente, a base e altura do ret‚ngulo: \n")
    leia(BaseRetangulo, AlturaRetangulo)

    escreva("Informe, respectivamente, a base e altura do tri‚ngulo: \n")
    leia(BaseQuadrado, AlturaQuadrado)

    AreaT = (BaseTriangulo * AlturaTriangulo) / 2
    AreaC = 3.14 * mat.potencia(Raio, 2)
    AreaR = BaseRetangulo * AlturaRetangulo
    AreaQ = BaseQuadrado * AlturaQuadrado

    escreva("\n¡rea do tri‚ngulo: \n", AreaT, "\n¡rea do cÌrculo: \n", AreaC, "\n¡rea do ret‚ngulo: \n", AreaR, "\n¡rea do quadrado: \n", AreaQ, "\n")

    se (AreaT > AreaC) {
      Maior = AreaT 
      Menor = AreaC
    }
    senao { 
      Menor = AreaT
      Maior = AreaC
    }

    se(Maior < AreaR){
      Maior = AreaR 
    }
    senao se(Menor > AreaR){
      Menor = AreaR 
    }

    se(Maior <  AreaQ){
      Maior = AreaQ 
    }
    senao se(Menor > AreaQ){
      Menor = AreaQ
    }
    
      escreva("\nA maior ·rea È: \n", Maior, "\nA menor ·rea È: \n", Menor, "\n")

    se(AreaT > AreaC e AreaC > AreaR e AreaR > AreaQ){
       escreva("\n¡reas em ordem crescente: ", "\n", AreaQ, "\n", AreaR, "\n", AreaC, "\n", AreaT)
    }
    senao se(AreaT > AreaR e AreaR > AreaC e AreaC > AreaQ){
       escreva("\n¡reas em ordem crescente: ", "\n", AreaQ, "\n", AreaC, "\n", AreaC, "\n", AreaT)
    }
    senao se(AreaT > AreaC e AreaC > AreaQ e AreaQ > AreaR){
       escreva("\n¡reas em ordem crescente: ", "\n", AreaR, "\n", AreaQ, "\n", AreaC, "\n", AreaT)
    }
    senao se(AreaT > AreaQ e AreaQ > AreaC e AreaC > AreaR){
       escreva("\n¡reas em ordem crescente: ", "\n", AreaR, "\n", AreaC, "\n", AreaQ, "\n", AreaT)
    }
    senao se(AreaT > AreaQ e AreaQ > AreaR e AreaR > AreaC){
       escreva("\n¡reas em ordem crescente: ", "\n", AreaC, "\n", AreaR, "\n", AreaQ, "\n", AreaT)
    }
    senao se(AreaT > AreaR e AreaR > AreaQ e AreaQ > AreaC){
       escreva("\n¡reas em ordem crescente: ", "\n", AreaC, "\n", AreaQ, "\n", AreaR, "\n", AreaT)
    }

    se(AreaC > AreaR e AreaR > AreaQ e AreaQ > AreaT){
       escreva("\n¡reas em ordem crescente: ", "\n", AreaT, "\n", AreaQ, "\n", AreaR, "\n", AreaC)
    }
    senao se(AreaC > AreaQ e AreaQ > AreaR e AreaR > AreaT){
       escreva("\n¡reas em ordem crescente: ", "\n", AreaT, "\n", AreaR, "\n", AreaQ, "\n", AreaC)
    }
    senao se(AreaC > AreaQ e AreaQ > AreaT e AreaT > AreaR){
       escreva("\n¡reas em ordem crescente: ", "\n", AreaR, "\n", AreaT, "\n", AreaQ, "\n", AreaC)
    }
    senao se(AreaC > AreaT e AreaT > AreaQ e AreaQ > AreaR){
       escreva("\n¡reas em ordem crescente: ", "\n", AreaR, "\n", AreaQ, "\n", AreaT, "\n", AreaC)
    }
    senao se(AreaC > AreaT e AreaT > AreaR e AreaR > AreaQ){
       escreva("\n¡reas em ordem crescente: ", "\n", AreaQ, "\n", AreaR, "\n", AreaT, "\n", AreaC)
    }
    senao se(AreaC > AreaR e AreaR > AreaT e AreaT > AreaQ){
       escreva("\n¡reas em ordem crescente: ", "\n", AreaQ, "\n", AreaT, "\n", AreaR, "\n", AreaC)
    }

    se(AreaR > AreaQ e AreaQ > AreaT e AreaT > AreaC){
       escreva("\n¡reas em ordem crescente: ", "\n", AreaC, "\n", AreaT, "\n", AreaQ, "\n", AreaR)
    }
    senao se(AreaR > AreaT e AreaT > AreaQ e AreaQ > AreaC){
       escreva("\n¡reas em ordem crescente: ", "\n", AreaC, "\n", AreaQ, "\n", AreaT, "\n", AreaR)
    }
    senao se(AreaR > AreaQ e AreaQ > AreaC e AreaC > AreaT){
       escreva("\n¡reas em ordem crescente: ", "\n", AreaT, "\n", AreaC, "\n", AreaQ, "\n", AreaR)
    }
    senao se(AreaR > AreaC e AreaC > AreaQ e AreaQ > AreaT){
       escreva("\n¡reas em ordem crescente: ", "\n", AreaT, "\n", AreaQ, "\n", AreaC, "\n", AreaR)
    }
    senao se(AreaR > AreaT e AreaT > AreaC e AreaC > AreaQ){
       escreva("\n¡reas em ordem crescente:", "\n", AreaQ, "\n", AreaC, "\n", AreaT, "\n", AreaR)
    }
    senao se(AreaR > AreaC e AreaC > AreaT e AreaT > AreaQ){
       escreva("\n¡reas em ordem crescente: ", "\n", AreaQ, "\n", AreaT, "\n", AreaC, "\n", AreaR)
    }

    se(AreaQ > AreaT e AreaT > AreaC e AreaC > AreaR){
       escreva("\n¡reas em ordem crescente: \n", AreaR, "\n", AreaC, "\n", AreaT, "\n", AreaQ)
    }
    senao se(AreaQ > AreaC e AreaC > AreaT e AreaT > AreaR){
       escreva("\n¡reas em ordem crescente: \n", AreaR, "\n", AreaT, "\n", AreaC, "\n", AreaQ)
    }
    senao se(AreaQ > AreaR e AreaR > AreaC e AreaC > AreaT){
       escreva("\n¡reas em ordem crescente: \n", AreaT, "\n", AreaC, "\n", AreaR, "\n", AreaQ)
    }
    senao se(AreaQ > AreaC e AreaC > AreaR e AreaR > AreaT){
       escreva("\n¡reas em ordem crescente: \n", AreaT, "\n", AreaR, "\n", AreaC, "\n", AreaQ)
    }
    senao se(AreaQ > AreaT e AreaT > AreaR e AreaR > AreaC){
       escreva("\n¡reas em ordem crescente: \n", AreaC,"\n", AreaR,"\n", AreaT,"\n", AreaQ)
    }
    senao se(AreaQ > AreaR e AreaR > AreaT e AreaT > AreaC){
       escreva("\n¡reas em ordem crescente: \n", AreaC, "\n", AreaT, "\n", AreaR, "\n", AreaQ)
    }

  }
}