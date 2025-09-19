import 'package:bolos/sql_helper.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bolos no pote',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightGreen),
      ),
      home: const MyHomePage(title: 'Bolos no pote'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Map<String, dynamic>> _vendas = [];
  bool _isLoading = true;
  final TextEditingController _produtoEditingController = TextEditingController();
  final TextEditingController _clienteEditingController = TextEditingController();
  final TextEditingController _quantidadeEditingController = TextEditingController();
  final TextEditingController _valorEditingController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _refreshVendas();
    _atualizaTotais();
  }

  int valorTotal = 0;
  int quantidadeTotal = 0;

  void _refreshVendas() async {
    final data = await SQLHelper.getVendas();
    setState(() {
      _vendas = data;
      _isLoading = false;
    });
  }

  Future<void> _addVenda() async {
    await SQLHelper.createVenda(_produtoEditingController.text, _clienteEditingController.text, int.parse(_quantidadeEditingController.text), int.parse(_valorEditingController.text));
    _refreshVendas();
    _atualizaTotais();
    _resetForm();
  }

  Future<void> _updateVenda(int id) async {
    await SQLHelper.updateVenda(id, _produtoEditingController.text, _clienteEditingController.text, int.parse(_quantidadeEditingController.text), int.parse(_valorEditingController.text));
    _refreshVendas();
    _atualizaTotais();
    _resetForm();
  }

  Future<void> _deleteVenda(int id) async {
    await SQLHelper.deleteVenda(id);
    _refreshVendas();
    _atualizaTotais();
    _resetForm();
  }

  void _atualizaTotais() async {
    var sumValor = await SQLHelper.getValorTotal();
    var sumQuantidade = await SQLHelper.getQuantidadeTotal();

    setState(() {
      valorTotal = sumValor;
      quantidadeTotal = sumQuantidade;
    });
  }

  void _resetForm() {
    setState(() {
      _produtoEditingController.text = "";
      _clienteEditingController.text = "";
      _quantidadeEditingController.text = "";
      _valorEditingController.text = "";
    });
  }

  void _showForm(int? id) async {
    if(id != null) {
      final venda = _vendas.firstWhere((w) => w['id'] == id);
      _produtoEditingController.text = venda['produto'];
      _clienteEditingController.text = venda['cliente'];
      _valorEditingController.text = venda['valor'].toString();
      _quantidadeEditingController.text = venda['quantidade'].toString();
    }

    showModalBottomSheet(
      elevation: 5,
      isScrollControlled: true,
      context: context,
      builder: (_) => Container(
        padding: EdgeInsets.only(
          top: 30,
          left: 15,
          right: 15,
          bottom: MediaQuery.of(context).viewInsets.bottom + 50,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _produtoEditingController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Produto",
                ),
              ),
              SizedBox(height: 10),
              TextField(
                controller: _clienteEditingController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Comprador",
                ),
              ),
              SizedBox(height: 10),
              TextField(
                controller: _quantidadeEditingController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Quantidade",
                ),
              ),
              SizedBox(height: 10),
              TextField(
                controller: _valorEditingController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Valor",
                ),
              ),
              SizedBox(height: 10),
              Center(
                child: ElevatedButton(
                  onPressed: () async {
                    if(id == null){
                      await _addVenda();
                    }
                    else {
                      await _updateVenda(id);
                    }
                  },
                  child: Padding(
                    padding: EdgeInsets.all(18),
                    child: Text(id == null ? "Adicionar produto" : "Editar produto"),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget stack() {
    return Column(
      children: [
        Card(
          child: SizedBox(
            width: double.infinity,
            height: 100,
            child: Center(
                child: Text(
                    "Valor total: $valorTotal\nQuantidade total: $quantidadeTotal"
                )
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: ListView.builder(
            physics: BouncingScrollPhysics(),
            itemCount: _vendas.length,
            itemBuilder: (context, index) => Card(
              color: Colors.lightGreen,
              margin: const EdgeInsets.all(10),
              child: ListTile(
                title: Text(
                  '${_vendas[index]['produto']} - ${_vendas[index]['cliente']}',
                ),
                subtitle: Text(
                  'Valor: R\$ ${_vendas[index]['valor']} - Quantidade: ${_vendas[index]['quantidade']}',
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min, // importante para encolher o Row ao tamanho dos filhos
                  children: [
                    IconButton(
                      icon: Icon(Icons.edit),
                      onPressed: () {
                        // indexEdit = index;
                        // _insereDadosForm(indexEdit);
                        _showForm(_vendas[index]['id']);
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.delete),
                      onPressed: () {
                        _deleteVenda(_vendas[index]['id']);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: stack(),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => _showForm(null),
      ),
    );
  }
}
