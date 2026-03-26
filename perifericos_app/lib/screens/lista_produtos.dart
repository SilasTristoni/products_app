import 'package:flutter/material.dart';

import '../models/produto.dart';
import 'cadastro_produto.dart';
import 'detalhe_produto.dart';

class ListaProdutosScreen extends StatefulWidget {
  const ListaProdutosScreen({super.key});

  @override
  State<ListaProdutosScreen> createState() => _ListaProdutosScreenState();
}

class _ListaProdutosScreenState extends State<ListaProdutosScreen> {
  final List<Produto> _produtos = [];

  String _formatarPreco(double preco) {
    return 'R\$ ${preco.toStringAsFixed(2).replaceAll('.', ',')}';
  }

  IconData _iconeCategoria(String categoria) {
    switch (categoria) {
      case 'Mouse':
        return Icons.mouse;
      case 'Teclado':
        return Icons.keyboard;
      case 'Headset':
        return Icons.headphones;
      case 'Monitor':
        return Icons.monitor;
      case 'Webcam':
        return Icons.videocam;
      case 'Caixa de Som':
        return Icons.speaker;
      case 'Microfone':
        return Icons.mic;
      default:
        return Icons.devices;
    }
  }

  Future<void> _abrirCadastro() async {
    final Produto? produto = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const CadastroProdutoScreen(),
      ),
    );

    if (produto != null) {
      setState(() {
        _produtos.add(produto);
      });

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${produto.nome} adicionado com sucesso!'),
        ),
      );
    }
  }

  void _abrirDetalhes(Produto produto) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetalheProdutoScreen(produto: produto),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Periféricos de Computador'),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _abrirCadastro,
        icon: const Icon(Icons.add),
        label: const Text('Cadastrar'),
      ),
      body: _produtos.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(
                      Icons.devices_other,
                      size: 90,
                      color: Colors.indigo,
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Nenhum periférico cadastrado ainda.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Toque no botão + para adicionar mouse, teclado, headset e muito mais.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _produtos.length,
              itemBuilder: (context, index) {
                final produto = _produtos[index];
                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: CircleAvatar(
                      radius: 26,
                      backgroundColor: Colors.indigo.shade100,
                      child: Icon(
                        _iconeCategoria(produto.categoria),
                        color: Colors.indigo,
                      ),
                    ),
                    title: Text(
                      produto.nome,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        '${produto.categoria} • ${_formatarPreco(produto.preco)}',
                      ),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                    onTap: () => _abrirDetalhes(produto),
                  ),
                );
              },
            ),
    );
  }
}
