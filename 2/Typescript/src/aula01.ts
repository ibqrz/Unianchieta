var primeiraVariavel = "Sou uma variavel123$$";

console.log("o valor da variavel é ", primeiraVariavel);

var variavelPorAnotacao: string;

variavelPorAnotacao = "algum texto";

//--------------------------------------------------

console.log("o valor da segunda variavel é ", variavelPorAnotacao);

var tipoNumerico = 1;

console.log("o valor de tipoNumerico ", tipoNumerico);

var tipoNumericoAnotacao: number;

tipoNumericoAnotacao = 2;

console.log("o valor de tipoNumericoAnotacao ", tipoNumericoAnotacao);

//--------------------------------------------------

var tipoBoolean = true;

console.log("O valor de tipoBoolean é: ", tipoBoolean);

var tipoBooleanAnotacao: boolean;

tipoBooleanAnotacao = true;

console.log("O valor de tipoBooleanAnotacao é: ", tipoBooleanAnotacao);


//--------------------------------------------------

var isValid: boolean = false
var studentName: string = "sem nome";
var amount: number = 0;

if (isValid) {
    studentName = "seu nome!!!";
    amount = 100;
}

console.log(`O aluno ${studentName}, 
    vai pagar um lanche ao 
    professor no valor de ${amount}`);


//--------------------------------------------------


var selecao = ['corinthians', 'corinthians', 'corinthians'];

console.log("O numero de seleções é: ", selecao.length)

selecao.push('corinthians');

console.log("O numero de seleções é: ", selecao.length)


for (let index = 0; index < selecao.length; index++) {
    console.log(`a seleção da 
        posição ${index} é: ${selecao[index]}`)
    
}

selecao.pop();

console.log("O numero de seleções é: ", selecao.length)

//--------------------------------------------------


var meuObjeto = {
    codigo: 1,
    nome: "Teclado",
    preco: 10.3,
    ativo: true,
    estoque: {
        armazem: "AB-1",
        quantidade: 10
    }
}

console.log(`O meu produto
        código ${meuObjeto.codigo}
        nome ${meuObjeto.nome}
        tem o valor ${meuObjeto.preco}
        tem no estoque ${meuObjeto.estoque.quantidade} peças`);

// -------------------------------------

var suspeito;

suspeito = "eu sou uma variavel string";
console.log(typeof suspeito);
console.log("O valo de suspeito é: ", suspeito);

suspeito = 1
console.log(typeof suspeito);
console.log("O valo de suspeito é: ", suspeito);

suspeito = false;
console.log(typeof suspeito);
console.log("O valo de suspeito é: ", suspeito);

suspeito = {
    estado: "SP"
}
console.log("O valo de suspeito é: ", suspeito);

suspeito = () => {
    console.log("agora é uma função")
}

suspeito();

var primeiraVariavel = "Sou uma variavel123$$";

console.log("o valor da variavel é ", primeiraVariavel);

var variavelPorAnotacao: string;

variavelPorAnotacao = "algum texto";

//--------------------------------------------------

console.log("o valor da segunda variavel é ", variavelPorAnotacao);

var tipoNumerico = 1;

console.log("o valor de tipoNumerico ", tipoNumerico);

var tipoNumericoAnotacao: number;

tipoNumericoAnotacao = 2;

console.log("o valor de tipoNumericoAnotacao ", tipoNumericoAnotacao);

//--------------------------------------------------

var tipoBoolean = true;

console.log("O valor de tipoBoolean é: ", tipoBoolean);

var tipoBooleanAnotacao: boolean;

tipoBooleanAnotacao = true;

console.log("O valor de tipoBooleanAnotacao é: ", tipoBooleanAnotacao);


//--------------------------------------------------

var isValid: boolean = false
var studentName: string = "sem nome";
var amount: number = 0;

if (isValid) {
    studentName = "seu nome!!!";
    amount = 100;
}

console.log(`O aluno ${studentName}, 
    vai pagar um lanche ao 
    professor no valor de ${amount}`);


//--------------------------------------------------


var selecao = ['corinthians', 'corinthians', 'corinthians'];

console.log("O numero de seleções é: ", selecao.length)

selecao.push('corinthians');

console.log("O numero de seleções é: ", selecao.length)


for (let index = 0; index < selecao.length; index++) {
    console.log(`a seleção da 
        posição ${index} é: ${selecao[index]}`)
    
}

selecao.pop();

console.log("O numero de seleções é: ", selecao.length)

//--------------------------------------------------


var meuObjeto = {
    codigo: 1,
    nome: "Teclado",
    preco: 10.3,
    ativo: true,
    estoque: {
        armazem: "AB-1",
        quantidade: 10
    }
}

console.log(`O meu produto
        código ${meuObjeto.codigo}
        nome ${meuObjeto.nome}
        tem o valor ${meuObjeto.preco}
        tem no estoque ${meuObjeto.estoque.quantidade} peças`);

// -------------------------------------

var suspeito;

suspeito = "eu sou uma variavel string";
console.log(typeof suspeito);
console.log("O valo de suspeito é: ", suspeito);

suspeito = 1
console.log(typeof suspeito);
console.log("O valo de suspeito é: ", suspeito);

suspeito = false;
console.log(typeof suspeito);
console.log("O valo de suspeito é: ", suspeito);

suspeito = {
    estado: "SP"
}
console.log("O valo de suspeito é: ", suspeito);

suspeito = () => {
    console.log("agora é uma função")
}

suspeito();

// ---------------------------------------

var nome;
console.log("O valor de nome é", nome);

if (nome == null) {
    console.log("eh null")
}

if (nome == undefined) {
    console.log("eh undefined")
}