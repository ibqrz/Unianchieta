type direcao = "cima" | "baixo" | "esquerda" | "direita"

type movimento = {
    direcao: direcao;
    qtdPassos: number;
}

function movimentar(move: movimento) {
    console.log(`O personagem andou ${move.qtdPassos} passos para ${move.direcao}`);
}

console.log("\n");

movimentar({direcao: "cima", qtdPassos: 2});
movimentar({direcao: "direita", qtdPassos: 4});
movimentar({direcao: "esquerda", qtdPassos: 6});
movimentar({direcao: "baixo", qtdPassos: 8});

console.log("\n");