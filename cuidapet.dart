import 'dart:io';

void main() {
  bool sistemaAtivo = true;
  int totalVendas = 0;
  double valorTotalVendas = 0.0;

  while (sistemaAtivo) {
    exibirCabecalho();

    stdout.write("\nDigite o nome do cliente: ");
    String nomeCliente = stdin.readLineSync() ?? "";

    if (nomeCliente.toLowerCase() == "cuidapetrestrito") {
      Map<String, dynamic> resultado = areaRestrita(
        totalVendas,
        valorTotalVendas,
      );
      sistemaAtivo = resultado['sistemaAtivo'];
      totalVendas = resultado['totalVendas'];
      valorTotalVendas = resultado['valorTotalVendas'];
    } else if (nomeCliente.isEmpty) {
      print("Nome não pode estar vazio! Tente novamente.\n");
      continue;
    } else {
      Map<String, dynamic> resultado = atenderCliente(
        nomeCliente,
        totalVendas,
        valorTotalVendas,
      );
      totalVendas = resultado['totalVendas'];
      valorTotalVendas = resultado['valorTotalVendas'];
    }
  }
}

void exibirCabecalho() {
  print("\n==========================================");
 print(" CENTRAL DE ATENDIMENTO CUIDAPET");
  print("==========================================");
}

void exibirMenuFuncionario() {
  print("\n=== ÁREA RESTRITA - FUNCIONÁRIOS CUIDAPET ===");
  print("1 - Registrar venda acompanhada");
  print("2 - Fechar sistema ");
  print("0 - Voltar ao menu principal");
  print("=============================================");
}

void exibirMenuCliente() {
  print("\n=== CUIDA PET ===");
  print("\n=== CENTRAL DO CLIENTE ===");
  print("Opção 1 - Ver promoções");
  print("Opção 2 - Solicitar serviço");
  print("Opção 3 - Listar carrinho de compra");
  print("Opção 4 - Finalizar carrinho de compra");
  print("Opção 0 - Sair");
  print("======================");
}

void exibirPromocoes() {
  print("\n=== PROMOÇÕES ===");
  print(
    "Código 101 - Ração Royal Canin Indoor Para Cães Adultos De Porte Mini De Ambientes Internos 7,5kg - R\$ 290,00",
  );
  print(
    "Código 102 - Ração Royal Canin Sterilised para Gatos Adultos Castrados - R\$ 492,00",
  );
  print(
    "Código 103 - Bifinho Keldog para Cães Porte Pequeno Sabor Carne e Cereais - R\$ 23,92",
  );
  print(
    "Código 104 - Fraldas Descartáveis Super Secão para Cães Machos com 12 Unidades - R\$ 38,61",
  );
  print("8 - Adicionar ao carrinho de compras");
  print("0 - Voltar");
  print("=================");
}

void exibirServicos() {
  print("\n=== SERVIÇOS DISPONÍVEIS ===");
  print("Código 201 - Banho e tosa - R\$ 55,99");
  print("Código 202 - Tosa higiênica - R\$ 12,99");
  print("Código 203 - Hidratação dos pelos - R\$ 20,99");
  print("8 - Adicionar ao carrinho de compras");
  print("0 - Voltar");
  print("============================");
}

void exibirCarrinho(List<Map<String, dynamic>> carrinho) {
  print("\n=== CARRINHO DE COMPRAS ===");
  if (carrinho.isEmpty) {
    print("Nenhum item foi adicionado ao carrinho.");
  } else {
    double total = 0;
    print("Itens no carrinho: ${carrinho.length}/3\n");
    for (int i = 0; i < carrinho.length; i++) {
      print(
        "${i + 1}. ${carrinho[i]['nome']} - R\$ ${carrinho[i]['valor'].toStringAsFixed(2)}",
      );
      total += carrinho[i]['valor'];
    }
    print("---------------------------");
    print("Total: R\$ ${total.toStringAsFixed(2)}");
  }
  print("===========================\n");
}

void exibirRelatorioEncerramento(int totalVendas, double valorTotalVendas) {
  print("\n=========================================");
  print("         SISTEMA ENCERRADO");
  print("=========================================");
  print("RELATÓRIO DO DIA:");
  print("   Total de vendas realizadas: $totalVendas");
  print(
    "   Valor total das vendas: R\$ ${valorTotalVendas.toStringAsFixed(2)}",
  );
  print("=========================================");
  print("Obrigado por utilizar o sistema Cuidapet!");
}

double registrarPagamento(double valorGasto) {
  String formaPagamento = "";
  while (formaPagamento != "D" && formaPagamento != "C") {
    stdout.write("Forma de pagamento (D - dinheiro ou C - cartão): ");
    formaPagamento = stdin.readLineSync()?.toUpperCase() ?? "";

    if (formaPagamento != "D" && formaPagamento != "C") {
      print("Opção inválida! Digite D para dinheiro ou C para cartão.");
    }
  }

  double valorFinal = valorGasto;
  if (formaPagamento == "D") {
    double desconto = valorGasto * 0.10;
    valorFinal = valorGasto - desconto;
    print("\nPagamento em DINHEIRO - Desconto de 10% aplicado!");
    print("  Valor original: R\$ ${valorGasto.toStringAsFixed(2)}");
    print("  Desconto: R\$ ${desconto.toStringAsFixed(2)}");
  } else {
    print("\nPagamento em CARTÃO - Sem desconto.");
  }

  return valorFinal;
}

double registrarPagamentoCliente(double total) {
  String formaPagamento = "";
  while (formaPagamento != "dinheiro" && formaPagamento != "cartao") {
    stdout.write("\nForma de pagamento (Por favor, digite: Dinheiro ou cartao): ");
    formaPagamento = stdin.readLineSync()?.toLowerCase() ?? "";

    if (formaPagamento != "dinheiro" && formaPagamento != "cartao") {
      print("Opção inválida! Por favor, digite 'dinheiro' ou 'cartão'.");
    }
  }

  double valorFinal = total;
  if (formaPagamento == "dinheiro") {
    double desconto = total * 0.10;
    valorFinal = total - desconto;
    print("\nPagamento em dinheiro selecionado!");
    print("   Desconto de 10%: -R\$ ${desconto.toStringAsFixed(2)}");
    print("   Total a pagar: R\$ ${valorFinal.toStringAsFixed(2)}");
  } else {
    print("\nPagamento em CARTÃO selecionado!");
    print("   Total a pagar: R\$ ${valorFinal.toStringAsFixed(2)}");
  }

  return valorFinal;
}

void adicionarAoCarrinho(
  List<Map<String, dynamic>> carrinho,
  String codigo,
  String nome,
  double valor,
) {
  carrinho.add({'nome': nome, 'valor': valor, 'codigo': int.parse(codigo)});
  print("Produto/serviço adicionado com sucesso.");
  print("Itens no carrinho: ${carrinho.length}/3\n");
}

Map<String, dynamic> areaRestrita(int totalVendas, double valorTotalVendas) {
  bool areaFuncionarioAtiva = true;
  bool sistemaAtivo = true;

  while (areaFuncionarioAtiva) {
    exibirMenuFuncionario();

    stdout.write("Digite sua opção: ");
    String opcaoFuncionario = stdin.readLineSync() ?? "";

    if (opcaoFuncionario == "1") {
      Map<String, dynamic> resultado = registrarVendaAcompanhada(
        totalVendas,
        valorTotalVendas,
      );
      totalVendas = resultado['totalVendas'];
      valorTotalVendas = resultado['valorTotalVendas'];

      stdout.write("Tecle Enter para prosseguir...");
      stdin.readLineSync();
    } else if (opcaoFuncionario == "2") {
      exibirRelatorioEncerramento(totalVendas, valorTotalVendas);
      sistemaAtivo = false;
      areaFuncionarioAtiva = false;
      break;
    } else if (opcaoFuncionario == "0") {
      print("\nVoltando ao menu principal...\n");
      areaFuncionarioAtiva = false;
    } else {
      print("\nOpção inválida! Digite 1, 2 ou 0.\n");
      stdout.write("Tecle Enter para prosseguir...");
      stdin.readLineSync();
    }
  }

  return {
    'sistemaAtivo': sistemaAtivo,
    'totalVendas': totalVendas,
    'valorTotalVendas': valorTotalVendas,
  };
}

Map<String, dynamic> registrarVendaAcompanhada(
  int totalVendas,
  double valorTotalVendas,
) {
  print("\n--- REGISTRAR VENDA ACOMPANHADA ---");

  stdout.write("Digite o nome do cliente: ");
  String nomeClienteRestrito = stdin.readLineSync() ?? "Cliente";

  if (nomeClienteRestrito.isEmpty) {
    print("Nome não pode estar vazio!\n");
    return {'totalVendas': totalVendas, 'valorTotalVendas': valorTotalVendas};
  }

  double valorGasto = 0;
  bool valorValido = false;

  while (!valorValido) {
    stdout.write("Digite o valor gasto na loja: R\$ ");
    String? valorInput = stdin.readLineSync();

    try {
      valorGasto = double.parse(valorInput!);
      if (valorGasto > 0) {
        valorValido = true;
      } else {
        print("Valor inválido! Digite um valor maior que zero.");
      }
    } catch (e) {
      print("Valor inválido! Digite um número válido.");
    }
  }

  double valorFinal = registrarPagamento(valorGasto);

  print("\n==== RESULTADO FINAL ====");
  print("Cliente: $nomeClienteRestrito");
  print("Valor a pagar: R\$ ${valorFinal.toStringAsFixed(2)}");
  print("==========================");

  totalVendas++;
  valorTotalVendas += valorFinal;

  print("\nVenda registrada com sucesso!\n");

  return {'totalVendas': totalVendas, 'valorTotalVendas': valorTotalVendas};
}

Map<String, dynamic> atenderCliente(
  String nomeCliente,
  int totalVendas,
  double valorTotalVendas,
) {
  bool clienteAtivo = true;
  List<Map<String, dynamic>> carrinho = [];

  print("\nOlá, $nomeCliente!");
print("Que bom ter você na CuidaPet.");

  while (clienteAtivo) {
    exibirMenuCliente();

    stdout.write("Digite sua opção desejada: ");
    String opcao = stdin.readLineSync() ?? "";

    if (opcao == "1") {
      gerenciarPromocoes(carrinho);
    } else if (opcao == "2") {
      gerenciarServicos(carrinho);
    } else if (opcao == "3") {
      exibirCarrinho(carrinho);
    } else if (opcao == "4") {
      Map<String, dynamic> resultado = finalizarCompra(
        carrinho,
        nomeCliente,
        totalVendas,
        valorTotalVendas,
      );
      totalVendas = resultado['totalVendas'];
      valorTotalVendas = resultado['valorTotalVendas'];
      carrinho = resultado['carrinho'];
    } else if (opcao == "0") {
      print("\nAgradecemos sua visita, $nomeCliente.");
      print("Esperamos vê-lo novamente em breve!\n");
      clienteAtivo = false;
    } else {
      print("A opção informada não existe. Tente novamente digitando uma opção válida.\n");
      print("Entre 0 e 4, por favor.\n");
    }

    if (opcao != "0" && opcao != "4" && opcao != "3") {
      stdout.write("Tecle Enter para prosseguir...");
      stdin.readLineSync();
    }
  }

  return {'totalVendas': totalVendas, 'valorTotalVendas': valorTotalVendas};
}

void gerenciarPromocoes(List<Map<String, dynamic>> carrinho) {
  bool loopPromocoes = true;

  while (loopPromocoes) {
    exibirPromocoes();

    stdout.write("Digite sua opção: ");
    String opPromocao = stdin.readLineSync() ?? "";

    if (opPromocao == "8") {
      if (carrinho.length >= 3) {
        print("\nSeu carrinho de compras já está cheio! Acesso restrito.");
        print("   Limite máximo de 3 itens por cliente.\n");
      } else {
        stdout.write("Digite o código do produto: ");
        String codigo = stdin.readLineSync() ?? "";

        if (codigo == "101") {
          adicionarAoCarrinho(
            carrinho,
            codigo,
            'Ração Royal Canin Indoor 7,5kg',
            290.00,
          );
        } else if (codigo == "102") {
          adicionarAoCarrinho(
            carrinho,
            codigo,
            'Ração Royal Canin Sterilised',
            492.00,
          );
        } else if (codigo == "103") {
          adicionarAoCarrinho(
            carrinho,
            codigo,
            'Bifinho Keldog Carne e Cereais',
            23.92,
          );
        } else if (codigo == "104") {
          adicionarAoCarrinho(
            carrinho,
            codigo,
            'Fraldas Descartáveis Super Secão',
            38.61,
          );
        } else {
          print("Código inválido! Digite 101, 102, 103 ou 104.\n");
        }
      }
    } else if (opPromocao == "0") {
      loopPromocoes = false;
    } else {
      print("Opção inválida! Digite 8 para adicionar ou 0 para voltar.\n");
    }
  }
}

void gerenciarServicos(List<Map<String, dynamic>> carrinho) {
  bool loopServicos = true;

  while (loopServicos) {
    exibirServicos();

    stdout.write("Digite sua opção: ");
    String opServico = stdin.readLineSync() ?? "";

    if (opServico == "8") {
      if (carrinho.length >= 3) {
        print("\nSeu carrinho de compras já está cheio! Acesso restrito.");
        print("   Limite máximo de 3 itens por cliente.\n");
      } else {
        stdout.write("Digite o código do serviço: ");
        String codigo = stdin.readLineSync() ?? "";

        if (codigo == "201") {
          adicionarAoCarrinho(carrinho, codigo, 'Banho e tosa', 55.99);
        } else if (codigo == "202") {
          adicionarAoCarrinho(carrinho, codigo, 'Tosa higiênica', 12.99);
        } else if (codigo == "203") {
          adicionarAoCarrinho(carrinho, codigo, 'Hidratação dos pelos', 20.99);
        } else {
          print("Código inválido! Digite 201, 202 ou 203.\n");
        }
      }
    } else if (opServico == "0") {
      loopServicos = false;
    } else {
      print("Opção inválida! Digite 8 para adicionar ou 0 para voltar.\n");
    }
  }
}

Map<String, dynamic> finalizarCompra(
  List<Map<String, dynamic>> carrinho,
  String nomeCliente,
  int totalVendas,
  double valorTotalVendas,
) {
  print("\n=== FINALIZAR COMPRA ===");

  if (carrinho.isEmpty) {
    print("Carrinho vazio! Adicione itens antes de finalizar.\n");
    return {
      'carrinho': carrinho,
      'totalVendas': totalVendas,
      'valorTotalVendas': valorTotalVendas,
    };
  }

  double total = 0;
  print("\nItens comprados:");
  for (var item in carrinho) {
    print("   - ${item['nome']}: R\$ ${item['valor'].toStringAsFixed(2)}");
    total += item['valor'];
  }
  print("\nSubtotal: R\$ ${total.toStringAsFixed(2)}");

  double valorFinal = registrarPagamentoCliente(total);

 print("\nPagamento confirmado!");
print("Compra concluída com sucesso.");
print("Cliente: $nomeCliente\n");

  totalVendas++;
  valorTotalVendas += valorFinal;

  carrinho.clear();

  return {
    'carrinho': carrinho,
    'totalVendas': totalVendas,
    'valorTotalVendas': valorTotalVendas,
  };
}
