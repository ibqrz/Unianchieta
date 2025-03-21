/*Crie uma aplicação que deverá solicitar do usuário uma idade qualquer
(número inteiro), com base nessa idade, o sistema deverá exibir diferentes mensagens conforme a
tabela a seguir: a) Idade entre 0 e 10 anos - Olá criança, b) Idade entre 11 e 14 anos - Olá, você é um(a)
pré-adolescente; c) Idade entre 15 e 18 anos - Parabéns, você já pode ser um eleitor; d) Idade entre 19
e 21 anos - Hummm, você já é um adulto; e) Acima de 21 anos - Bem, agora já está na hora de sair de
casa e seguir sua vida...*/

programa {
  funcao inicio() {
    inteiro Idade

    escreva("Digite uma idade: \n")
    leia(Idade)

    se (Idade <= 10){
      escreva("\nOlá criança. \n") 
    }

    senao se(11 <= Idade e Idade <= 14){
      escreva("Olá, você é um(a) pré-adolescente. \n")
    }
    
    senao se(15 <= Idade e Idade <= 18){
      escreva("Parabéns, você já pode ser um eleitor. \n")
    }

    senao se(19 <= Idade e Idade <= 21){
      escreva("Hummm, você já é um adulto. \n")
    }

    senao se(Idade > 21){
      escreva("Bem, agora já está na hora de sair de casa e seguir sua vida... \n")
    }
  }
}
