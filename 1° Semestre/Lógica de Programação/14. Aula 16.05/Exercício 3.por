/*Escreva uma aplica็ใo de console que corresponderแ a um sistema responsแvel pelo cแlculo das diferentes m้dias
escolares, a alunos serแ aprovado se sua m้dia final for igual o superior a 5.0.
MษDIAS ESCOLARES
1 – M้dia 1 (Prova A, Prova B)
2 – M้dia 2 (Prova A, Prova B, Prova C)
3 – M้dia 3 (Prova A = 40%, Prova B = 40%, Atividade C = 20%)
4 – M้dia 4 (Prova A = 30%, Prova B = 30%, Atividade C = 20%, Pluridisciplinar = 20%)
5 – M้dia 5 (Prova A = 30%, Prova B = 30%, Atividades C = 20% (3 atividades), Pluridisciplinar = 20%)
6 – M้dia 6 (NP1 + NP2) / 2)
Considere: (NP1 = [Atividade 30% + Prova A 70%], NP2 = [Atividades 20% (2 atividades) + Pluridisciplinar 20% + Prova B 60%])
9 – Sair */

programa {
  
   funcao real media1(real valor1, real valor2){
    retorne ((valor1 + valor2) / 2)
  }

  funcao real media2(real valor1, real valor2, real valor3){
    retorne ((valor1 + valor2 + valor3) / 3)
  }

  funcao real media3(real valor1, real valor2, real valor3){
    retorne (((valor1 * 0.4) + (valor2 * 0.4) + (valor3 * 0.2)) / 3)
  }

  funcao real media4(real valor1, real valor2, real valor3, real plu){
    retorne (((valor1 * 0.3) + (valor2 * 0.3) + (valor3 * 0.2) + (plu * 0.2)) / 4)
  }

  funcao real media5(real valor1, real valor2, real plu, real av1, real av2, real av3){
    real valor3 = (av1 + av2 + av3) / 3
    retorne (((valor1 * 0.3) + (valor2 * 0.3) + (valor3 * 0.2) + (plu * 0.2)) / 4)
  }
  
  funcao real media6(real valor1, real valor2, real plu, real av1, real av2, real av3){
    real npA = ((av1 * 0.3) + (valor1 * 0.7)) / 2
    real npB = ((((av2 + av3) / 2) * 0.2) + (valor2 * 0.6) + (plu * 0.2)) / 3
    retorne ((npA + npB) / 2)
  }

  funcao real verificarAprovacao(real media){
    se(media >= 5){
      escreva("Aprovado(a)\n")
    }
    senao{
     escreva("Reprovado(a)\n")
    }
    retorne media
  }
  
  funcao inicio() {
    real menu, valorTotal, n1, n2, n3, pluri, atv1, atv2, atv3, np1, np2, estatus

    enquanto(menu != 9){
      escreva("   ..::MษDIAS ESCOLARES::..\n")
      escreva("1. M้dia 1 (Prova A, Prova B)\n")
      escreva("2. M้dia 2 (Prova A, Prova B, Prova C)\n")
      escreva("3. M้dia 3 (Prova A = 40%, Prova B = 40%, Atividade C = 20%)\n")
      escreva("4. M้dia 4 (Prova A = 30%, Prova B = 30%, Atividade C = 20%, Pluridisciplinar = 20%)\n")
      escreva("5. M้dia 5 (Prova A = 30%, Prova B = 30%, Atividades C = 20% (3 atividades), Pluridisciplinar = 20%)\n")
      escreva("6. M้dia 6 ((NP1 + NP2) / 2)\n")
      escreva("9. Sair\n")
      leia(menu)

      se(menu == 1){
        limpa()
        escreva("\n   M้dia 1: \n")
        escreva("\nNota prova A: ")
        leia(n1)
        escreva("Nota prova B: ")
        leia(n2)
        escreva("\n")
        verificarAprovacao(media1(n1, n2))
        escreva("\nจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจ\n")
        escreva("\n")       
      }
       se(menu == 2){
        limpa()
        escreva("\n   M้dia 2: \n")
        escreva("\nNota prova A: ")
        leia(n1)
        escreva("Nota prova B: ")
        leia(n2)
        escreva("Nota prova C: ")
        leia(n3)
        escreva("\n")
        verificarAprovacao(media2(n1, n2, n3))
        escreva("\nจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจ\n")
        escreva("\n")       
      }
      se(menu == 3){
        limpa()
        escreva("\n   M้dia 3: \n")
        escreva("\nNota prova A: ")
        leia(n1)
        escreva("Nota prova B: ")
        leia(n2)
        escreva("Nota prova C: ")
        leia(n3)
        escreva("\n")
        verificarAprovacao(media3(n1, n2, n3))
        escreva("\nจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจ\n")
        escreva("\n")       
      }
      se(menu == 4){
        limpa()
        escreva("\n   M้dia 4: \n")
        escreva("\nNota prova A: ")
        leia(n1)
        escreva("Nota prova B: ")
        leia(n2)
        escreva("Nota prova C: ")
        leia(n3)
        escreva("Nota pluridiciplinar: ")
        leia(pluri)
        escreva("\n")
        verificarAprovacao(media4(n1, n2, n3, pluri))
        escreva("\nจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจ\n")
        escreva("\n")       
      }
      se(menu == 5){
        limpa()
        escreva("\n   M้dia 5: \n")
        escreva("\nNota prova A: ")
        leia(n1)
        escreva("Nota prova B: ")
        leia(n2)
        escreva("Notas das tr๊s atividades C: \n")
        leia(atv1, atv2, atv3)
        escreva("Nota pluridiciplinar: ")
        leia(pluri)
        escreva("\n")
        verificarAprovacao(media5(n1, n2, pluri, atv1, atv2, atv3))
        escreva("\nจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจ\n")
        escreva("\n")       
      }
      se(menu == 6){
        limpa()
        escreva("\n   M้dia 6: \n")
        escreva("\nNota prova A: ")
        leia(n1)
        escreva("Nota prova B: ")
        leia(n2)
        escreva("Nota atividade A: ")
        leia(atv1)
        escreva("Notas das duas atividades B:\n")
        leia(atv2, atv3)
        escreva("Nota pluridiciplinar: ")
        leia(pluri)
        escreva("\n")
        verificarAprovacao(media6(n1, n2, pluri, atv1, atv2, atv3))
        escreva("\nจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจจ\n")
        escreva("\n")       
      }
    }
  }
}
