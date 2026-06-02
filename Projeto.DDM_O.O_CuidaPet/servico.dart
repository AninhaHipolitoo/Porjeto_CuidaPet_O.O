
import 'item.dart';

class Servico extends Item {
  Servico(int codigo, String nome, double valor) : super(codigo, nome, valor);

  @override
  void mostrarDados() {
    print(
      "Código $codigo - $nome - R\$ ${valor.toStringAsFixed(2)}",
    );
  }
}
