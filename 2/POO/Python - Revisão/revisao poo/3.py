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


veiculo1 = Carro("Honda", 2021, 4)
veiculo2 = Caminhao("Scania", 2022, 25)

veiculo1.exibir_informacoes()
veiculo2.exibir_informacoes()