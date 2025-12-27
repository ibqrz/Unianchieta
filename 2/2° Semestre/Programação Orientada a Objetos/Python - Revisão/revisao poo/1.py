# Herança:
# Crie uma classe base chamada Veiculo com os atributos marca e ano. Em
# seguida, crie duas classes derivadas: Carro e Caminhao. Ambas devem herdar
# de Veiculo e ter um atributo adicional específico para seu tipo. Por exemplo,
# Carro deve ter um atributo quantidade_portas e Caminhao deve ter um atributo
# capacidade_carga.
# Implemente as classes com seus respectivos construtores.

class Veiculo:
    def __init__(self, marca, ano):
        self.marca = marca
        self.ano = ano

class Carro(Veiculo):
    def __init__(self, marca, ano, portas):
        super().__init__(marca, ano)
        self.portas = portas

class Caminhao(Veiculo):
    def __init__(self, marca, ano, carga):
        super().__init__(marca, ano)
        self.carga = carga 

carro = Carro('A', 1, 1)
caminhao = Caminhao('B', 2, 2)                   