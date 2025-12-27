class Produto:
    def __init__(self, cod, desc, val):
        self.cod = cod
        self.desc = desc
        self.val = val

    def imprimir(self):
        print(f'\nCodigo:{self.cod}')
        print(f'Descricao:{self.desc}')
        print(f'Valor:{self.val}')


class Eletronico(Produto):
    def __init__(self, cod, desc, val, voltagem):
        super().__init__(cod, desc, val)
        self.voltagem = voltagem

    def imprimir(self):
        super().imprimir()
        print(f'Voltagem:{self.voltagem}')


class Vestuario(Produto):
    def __init__(self, cod, desc, val, nome, cor, tamanho):
        super().__init__(cod, desc, val)
        self.nome = nome
        self.cor = cor
        self.tamanho = tamanho

    def imprimir(self):
        super().imprimir()
        print(f'Nome:{self.nome}')
        print(f'Cor:{self.cor}')
        print(f'Tamanho:{self.tamanho}')    


class Calcado(Vestuario):
    def __init__(self, cod, desc, val, nome, cor, tamanho, ms, mps, mi):
        super().__init__(cod, desc, val, nome, cor, tamanho)
        self.ms = ms
        self.mps = mps
        self.mi = mi

    def imprimir(self):
        super().imprimir()
        print(f'Material Sola:{self.ms}')
        print(f'Material Parte Superior:{self.mps}')
        print(f'Material Inferior:{self.mi}')


class Roupa(Vestuario):
    def __init__(self, cod, desc, val, nome, cor, tamanho, tecido):
        super().__init__(cod, desc, val, nome, cor, tamanho)
        self.tecido = tecido

    def imprimir(self):
        super().imprimir()
        print(f'Tecido:{self.tecido}')    


class Loja:
    def __init__(self, numero_venda = 1, total_venda = 0):
        self.numero_venda = numero_venda
        self.total_venda = total_venda

    def vender_produto(self, produto, quantidade):
        self.total_venda = produto.val * quantidade

    def imprimir_recido(self):
        print('\n\t..:: RECIBO ::..')
        print(f'Numero:{self.numero_venda}')
        print(f'Total:{self.total_venda}\n')    

        self.numero_venda += 1


eletronico = Eletronico('1', 'A', 1, 'A')
calcado = Calcado('2', 'B', 2, 'B', '2', 'B', '2', 'B', '2')
roupa = Roupa('3', 'C', 3, 'C', '3', 'C', '3')

venda = Loja()

venda.vender_produto(eletronico, 1)
venda.imprimir_recido()

venda.vender_produto(calcado, 2)
venda.imprimir_recido()

venda.vender_produto(roupa, 3)
venda.imprimir_recido()