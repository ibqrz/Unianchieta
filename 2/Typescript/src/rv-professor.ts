import { direcao } from '../src/tipos/direcao';

var numerica: number = 10;
var texto: string = 'texto';
var booleana: boolean = true; 

var nome = 'fulano'; //atribuicao atraves de inferencia  

//lista
var objeto = {
    nome: 'A',
    idade: 1,
    endereco: {
        rua: 'rua a',
        numero: '10-a'
    }
}

var calcanharAchiles: any;

calcanharAchiles = 10;
calcanharAchiles = 'texto';
calcanharAchiles = true;

calcanharAchiles = () => {
    console.log('Funcao');
}

var tipoNull: any | null = null;

if (tipoNull === null) {
    console.log('nulo');
}

if (tipoNull === undefined) {
    console.log('undefined');
}

function somar(numUm: number, numDois: number): number {
    return numUm + numDois;
} 

var resultado1 = somar(1, 1);
console.log(resultado1);

var resultado2 = somar(10, 10);
console.log(somar(10, 10));

var resultado3 = somar(100, 100);

function movimento(direcao: direcao) {
    console.log(direcao);
}

movimento('cima');
movimento('baixo');
movimento('direita');
movimento('esquerda');