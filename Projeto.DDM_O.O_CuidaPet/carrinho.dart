

import 'item.dart';

class Carrinho {
  final List<Item> _itens = [];

  static const int limiteItens = 3;

  List<Item> get itens => List.unmodifiable(_itens);

  int get quantidade => _itens.length;

  bool get cheio => _itens.length >= limiteItens;

  void adicionarItem(Item item) {
    if (cheio) {
      print("\nSeu carrinho de compras já está cheio! Acesso restrito.");
      print("   Limite máximo de $limiteItens itens por cliente.\n");
      return;
    }
    _itens.add(item);
    print("Produto/serviço adicionado com sucesso.");
    print("Itens no carrinho: ${_itens.length}/$limiteItens\n");
  }

  double calcularTotal() {
    double total = 0.0;
    for (var item in _itens) {
      total += item.valor;
    }
    return total;
  }

  void limparCarrinho() {
    _itens.clear();
  }
}
