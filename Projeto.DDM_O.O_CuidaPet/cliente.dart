

class Cliente {
  String _nome;

  Cliente(this._nome);

  String get nome => _nome;

  set nome(String value) {
    if (value.isEmpty) {
      throw ArgumentError("Nome do cliente não pode ser vazio.");
    }
    _nome = value;
  }

  @override
  String toString() {
    return 'Cliente: $_nome';
  }
}
