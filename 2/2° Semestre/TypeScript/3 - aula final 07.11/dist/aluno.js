"use strict";
class Aluno {
    constructor(_nome, _idade) {
        this.nome = _nome;
        this.idade = _idade;
    }
    andar(direcao) {
        console.log("O aluno está andando na direço:", direcao);
    }
    chorar(qtdLitros) {
        console.log(`O ${this.nome} chorou ${qtdLitros} litros`);
    }
    detalhar() {
        console.log(`O aluno ${this.nome} tem a idade ${this.idade}`);
    }
}
var pedrinho = new Aluno("Pedrinho", 18);
var mariazinha = new Aluno("Mariazinha", 18);
console.log("\n");
pedrinho.detalhar();
pedrinho.andar("cima");
pedrinho.chorar(8);
console.log("\n");
mariazinha.detalhar();
mariazinha.andar("baixo");
mariazinha.chorar(6);
console.log("\n");
