import { direcao } from '../tipos/direcao';

export class Aluno {
    nome: string;
    ra: number;

    constructor(_nome: string, _ra: number) {
        this.nome = _nome;
        this.ra = _ra;
    }
    mover (direcao: direcao) {
        console.log(direcao)
    }
}