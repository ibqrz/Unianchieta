# Exceção:
# Adapte a função adicionar_veiculo para lidar com possíveis erros. Por exemplo,
# se o usuário tentar criar um veículo com um tipo inválido ou fornecer um valor
# inadequado para um atributo, como uma capacidade de carga negativa, a
# função deve levantar uma exceção personalizada chamada
# VeiculoInvalidoError.
# Mostre como tratar essa exceção ao tentar adicionar veículos à lista.

class Veiculo:
    def __init__(self, marca, ano):
        self.marca = marca
        self.ano = ano

    def adicionar_veiculo(lista, tipo, marca, ano, atributo):
        if tipo == "Carro":
            veiculo = Carro(marca, ano, atributo)
        elif tipo == "Caminhao":
            veiculo = Caminhao(marca, ano, atributo)
        else:
            raise ValueError("Tipo de veículo inválido")
        lista.append(veiculo)    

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


class VeiculoInvalidoError(Exception):
    pass

def adicionar_veiculo(lista, tipo, marca, ano, atributo):
    if tipo == "Carro":
        if not isinstance(atributo, int) or atributo <= 0:
            raise VeiculoInvalidoError("Quantidade de portas inválida")
        veiculo = Carro(marca, ano, atributo)
    elif tipo == "Caminhao":
        if not isinstance(atributo, (int, float)) or atributo <= 0:
            raise VeiculoInvalidoError("Capacidade de carga inválida")
        veiculo = Caminhao(marca, ano, atributo)
    else:
        raise VeiculoInvalidoError("Tipo de veículo inválido")
    lista.append(veiculo)

# Exemplo de uso com tratamento de exceções
veiculos = []

try:
    adicionar_veiculo(veiculos, "Carro", "Chevrolet", 2020, 4)
    adicionar_veiculo(veiculos, "Caminhao", "Mercedes", 2023, -5) # Deve gerar erro
except VeiculoInvalidoError as e:
    print(f"Erro ao adicionar veículo: {e}")
for veiculo in veiculos:
    print(veiculo.exibir_informacoes())