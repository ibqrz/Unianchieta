"use strict";
function SayHelloWord() {
    console.log("\nHello Word!");
}
SayHelloWord();
///////////////////////////////////////////////////////////////////
function CriarMensagem(msg) {
    console.log(msg);
}
CriarMensagem("\nmensagem criada.....");
///////////////////////////////////////////////////////////////////
function CriarMensagem2(msg) {
    console.log(msg);
}
CriarMensagem2("\nmensagem criada.....");
CriarMensagem2("mensagem criada.....");
CriarMensagem2("mensagem criada.....");
CriarMensagem2("mensagem criada.....");
CriarMensagem2("mensagem criada.....");
///////////////////////////////////////////////////////////////////
function LogMensagem(logar, msg, autor) {
    if (logar === true) {
        console.log(`\na msg ${msg} foi enviada por ${autor}`);
    }
}
LogMensagem(true, "Log realizado!", "Fernando");
LogMensagem(false, "Log realizado 2!", "Fernado");
///////////////////////////////////////////////////////////////////
function somar(numUm, numDois) {
    return numUm + numDois;
}
const resultado = somar(1, 1);
console.log("\nO resultado é:", resultado);
///////////////////////////////////////////////////////////////////
function subtrair(numUm, numDois) {
    return numUm - numDois;
}
const subtracao = subtrair(8, 4);
console.log("\nO resultado é:", subtracao);
///////////////////////////////////////////////////////////////////
function dividir(numUm, numDois) {
    return numUm / numDois;
}
const divisao = dividir(6, 3);
console.log("\nO resultado é:", divisao);
///////////////////////////////////////////////////////////////////
function Calculadora(operacao, numUm, numDois) {
    if (operacao === "somar") {
        return somar(numUm, numDois);
    }
    else if (operacao === "subtrair") {
        return subtrair(numUm, numDois);
    }
    else {
        return dividir(numUm, numDois);
    }
}
console.log("\nO resultado é:", Calculadora("somar", 10, 30));
console.log("O resultado é:", Calculadora("subtrair", 100, 40));
console.log("O resultado é:", Calculadora("dividir", 40, 2));
///////////////////////////////////////////////////////////////////
