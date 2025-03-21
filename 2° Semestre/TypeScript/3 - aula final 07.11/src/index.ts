import {Aluno} from './models/aluno'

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