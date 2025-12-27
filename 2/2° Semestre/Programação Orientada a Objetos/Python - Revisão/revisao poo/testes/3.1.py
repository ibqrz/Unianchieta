# Lista:
# Implemente uma funcionalidade para adicionar novos veículos à lista
# mencionada na questão anterior. Crie uma função chamada adicionar_veiculo,
# que recebe a lista e os dados necessários para criar um novo veículo (seja ele
# Carro ou Caminhao).
# Certifique-se de adicionar o veículo correto com base no tipo informado pelo
# usuário.
# Mostre a lista atualizada após a adição de novos veículos.


class Veiculo:
    def __init__(self, marca, ano):
        self.marca = marca
        self.ano = ano

    def exibir_informacoes(self):
        print(f'\nMarca: {self.marca}')
        print(f'Ano: {self.ano}')


class Carro(Veiculo):
    def __init__(self, marca, ano, portas):
        super().__init__(marca, ano)
        self.portas = portas

    def exibir_informacoes(self):
        super().exibir_informacoes()
        print(f'Portas: {self.portas}\n')    

class Caminhao(Veiculo):
    def __init__(self, marca, ano, carga):
        super().__init__(marca, ano)
        self.carga = carga

    def exibir_informacoes(self):
        super().exibir_informacoes()
        print(f'Carga: {self.carga}\n')     

class Estoque:
    def __init__(self):
        self.estoque = []

    def adicionar_veiculo(self, veiculo):
        self.estoque.append(veiculo)

    def imprimir(self):
        print('\n\t ESTOQUE')
        for veiculo in self.estoque:
            veiculo.exibir_informacoes()

carro = Carro('A', 1, 1)
caminhao = Caminhao('B', 2, 2)   

veiculos = Estoque()

veiculos.adicionar_veiculo(carro)
veiculos.adicionar_veiculo(caminhao)

veiculos.imprimir()