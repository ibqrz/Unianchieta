# Polimorfismo:
# Adicione à classe base Veiculo um método chamado exibir_informacoes, que
# será sobrescrito nas classes derivadas Carro e Caminhao.
# O método da classe base deve exibir apenas os atributos comuns, enquanto os
# métodos sobrescritos devem exibir também os atributos específicos de cada
# classe derivada.
# Depois, crie instâncias de Carro e Caminhao e itere sobre ela chamando o
# método exibir_informacoes para cada objeto.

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

carro = Carro('A', 1, 1)
caminhao = Caminhao('B', 2, 2)   

carro.exibir_informacoes()
caminhao.exibir_informacoes()