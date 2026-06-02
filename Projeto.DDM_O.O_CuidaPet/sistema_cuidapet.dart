
import 'dart:io';
import 'cliente.dart';
import 'carrinho.dart';
import 'item.dart';
import 'produto.dart';
import 'servico.dart';

class SistemaCuidaPet {
  bool _sistemaAtivo = true;
  int _totalVendas = 0;
  double _valorTotalVendas = 0.0;

  bool get sistemaAtivo => _sistemaAtivo;
  int get totalVendas => _totalVendas;
  double get valorTotalVendas => _valorTotalVendas;

  final List<Item> _produtos = [
    Produto(101, 'Ração Royal Canin Indoor 7,5kg', 290.00),
    Produto(102, 'Ração Royal Canin Sterilised', 492.00),
    Produto(103, 'Bifinho Keldog Carne e Cereais', 23.92),
    Produto(104, 'Fraldas Descartáveis Super Secão', 38.61),
  ];

  final List<Item> _servicos = [
    Servico(201, 'Banho e tosa', 55.99),
    Servico(202, 'Tosa higiênica', 12.99),
    Servico(203, 'Hidratação dos pelos', 20.99),
  ];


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
    for (var produto in _produtos) {
      produto.mostrarDados();
    }
    print("8 - Adicionar ao carrinho de compras");
    print("0 - Voltar");
    print("=================");
  }

  void exibirServicos() {
    print("\n=== SERVIÇOS DISPONÍVEIS ===");
    for (var servico in _servicos) {
      servico.mostrarDados();
    }
    print("8 - Adicionar ao carrinho de compras");
    print("0 - Voltar");
    print("============================");
  }

  void exibirCarrinho(Carrinho carrinho) {
    print("\n=== CARRINHO DE COMPRAS ===");
    if (carrinho.quantidade == 0) {
      print("Nenhum item foi adicionado ao carrinho.");
    } else {
      print("Itens no carrinho: ${carrinho.quantidade}/${Carrinho.limiteItens}\n");
      for (int i = 0; i < carrinho.itens.length; i++) {
        Item item = carrinho.itens[i];
        print(
          "${i + 1}. ${item.nome} - R\$ ${item.valor.toStringAsFixed(2)}",
        );
      }
      print("---------------------------");
      print("Total: R\$ ${carrinho.calcularTotal().toStringAsFixed(2)}");
    }
    print("===========================\n");
  }

  void exibirRelatorioEncerramento() {
    print("\n=========================================");
    print("         SISTEMA ENCERRADO");
    print("=========================================");
    print("RELATÓRIO DO DIA:");
    print("   Total de vendas realizadas: $_totalVendas");
    print(
      "   Valor total das vendas: R\$ ${_valorTotalVendas.toStringAsFixed(2)}",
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
      stdout.write(
        "\nForma de pagamento (Por favor, digite: Dinheiro ou cartao): ",
      );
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


  void adicionarAoCarrinho(Carrinho carrinho, String codigo) {
    for (var item in _produtos) {
      if (item.codigo.toString() == codigo) {
        carrinho.adicionarItem(item);
        return;
      }
    }
    for (var item in _servicos) {
      if (item.codigo.toString() == codigo) {
        carrinho.adicionarItem(item);
        return;
      }
    }
    print("Código inválido! Nenhum produto ou serviço encontrado.\n");
  }


  void areaRestrita() {
    bool areaFuncionarioAtiva = true;

    while (areaFuncionarioAtiva) {
      exibirMenuFuncionario();

      stdout.write("Digite sua opção: ");
      String opcaoFuncionario = stdin.readLineSync() ?? "";

      if (opcaoFuncionario == "1") {
        registrarVendaAcompanhada();

        stdout.write("Tecle Enter para prosseguir...");
        stdin.readLineSync();
      } else if (opcaoFuncionario == "2") {
        exibirRelatorioEncerramento();
        _sistemaAtivo = false;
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
  }


  void registrarVendaAcompanhada() {
    print("\n--- REGISTRAR VENDA ACOMPANHADA ---");

    stdout.write("Digite o nome do cliente: ");
    String nomeClienteRestrito = stdin.readLineSync() ?? "Cliente";

    if (nomeClienteRestrito.isEmpty) {
      print("Nome não pode estar vazio!\n");
      return;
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

    _totalVendas++;
    _valorTotalVendas += valorFinal;

    print("\nVenda registrada com sucesso!\n");
  }


  void atenderCliente(Cliente cliente) {
    bool clienteAtivo = true;
    Carrinho carrinho = Carrinho();

    print("\nOlá, ${cliente.nome}!");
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
        finalizarCompra(carrinho, cliente);
      } else if (opcao == "0") {
        print("\nAgradecemos sua visita, ${cliente.nome}.");
        print("Esperamos vê-lo novamente em breve!\n");
        clienteAtivo = false;
      } else {
        print(
          "A opção informada não existe. Tente novamente digitando uma opção válida.\n",
        );
        print("Entre 0 e 4, por favor.\n");
      }

      if (opcao != "0" && opcao != "4" && opcao != "3") {
        stdout.write("Tecle Enter para prosseguir...");
        stdin.readLineSync();
      }
    }
  }


  void gerenciarPromocoes(Carrinho carrinho) {
    bool loopPromocoes = true;

    while (loopPromocoes) {
      exibirPromocoes();

      stdout.write("Digite sua opção: ");
      String opPromocao = stdin.readLineSync() ?? "";

      if (opPromocao == "8") {
        if (carrinho.cheio) {
          print("\nSeu carrinho de compras já está cheio! Acesso restrito.");
          print(
            "   Limite máximo de ${Carrinho.limiteItens} itens por cliente.\n",
          );
        } else {
          stdout.write("Digite o código do produto: ");
          String codigo = stdin.readLineSync() ?? "";

          if (['101', '102', '103', '104'].contains(codigo)) {
            adicionarAoCarrinho(carrinho, codigo);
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


  void gerenciarServicos(Carrinho carrinho) {
    bool loopServicos = true;

    while (loopServicos) {
      exibirServicos();

      stdout.write("Digite sua opção: ");
      String opServico = stdin.readLineSync() ?? "";

      if (opServico == "8") {
        if (carrinho.cheio) {
          print("\nSeu carrinho de compras já está cheio! Acesso restrito.");
          print(
            "   Limite máximo de ${Carrinho.limiteItens} itens por cliente.\n",
          );
        } else {
          stdout.write("Digite o código do serviço: ");
          String codigo = stdin.readLineSync() ?? "";

          if (['201', '202', '203'].contains(codigo)) {
            adicionarAoCarrinho(carrinho, codigo);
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


  void finalizarCompra(Carrinho carrinho, Cliente cliente) {
    print("\n=== FINALIZAR COMPRA ===");

    if (carrinho.quantidade == 0) {
      print("Carrinho vazio! Adicione itens antes de finalizar.\n");
      return;
    }

    print("\nItens comprados:");
    for (var item in carrinho.itens) {
      print("   - ${item.nome}: R\$ ${item.valor.toStringAsFixed(2)}");
    }

    double total = carrinho.calcularTotal();
    print("\nSubtotal: R\$ ${total.toStringAsFixed(2)}");

    double valorFinal = registrarPagamentoCliente(total);

    print("\nPagamento confirmado!");
    print("Compra concluída com sucesso.");
    print("Cliente: ${cliente.nome}\n");

    _totalVendas++;
    _valorTotalVendas += valorFinal;

    carrinho.limparCarrinho();
  }


  void iniciar() {
    while (_sistemaAtivo) {
      exibirCabecalho();

      stdout.write("\nDigite o nome do cliente: ");
      String nomeDigitado = stdin.readLineSync() ?? "";

      if (nomeDigitado.toLowerCase() == "cuidapetrestrito") {
        areaRestrita();
      } else if (nomeDigitado.isEmpty) {
        print("Nome não pode estar vazio! Tente novamente.\n");
        continue;
      } else {
        // Cria objeto Cliente com o nome digitado
        Cliente cliente = Cliente(nomeDigitado);
        atenderCliente(cliente);
      }
    }
  }
}
