"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.Aluno = void 0;
class Aluno {
    constructor(_nome, _ra) {
        this.nome = _nome;
        this.ra = _ra;
    }
    mover(direcao) {
        console.log(direcao);
    }
}
exports.Aluno = Aluno;
