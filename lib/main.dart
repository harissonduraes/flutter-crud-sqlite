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
  List<Map<String, dynamic>> _encomendas = [];
  List<Map<String, dynamic>> _compras = [];
  final TextEditingController _produtoEditingController = TextEditingController();
  final TextEditingController _clienteEditingController = TextEditingController();
  final TextEditingController _quantidadeEditingController = TextEditingController();
  final TextEditingController _valorEditingController = TextEditingController();
  double valorTotalVendas = 0;
  int quantidadeTotalVendas = 0;
  double valorTotalEncomendas = 0;
  int quantidadeTotalEncomendas = 0;
  double valorTotalCompras = 0;
  int quantidadeTotalCompras = 0;

  @override
  void initState() {
    super.initState();
    _refreshVendas();
    _atualizaTotaisVendas();
    _refreshEncomendas();
    _atualizaTotaisEncomendas();
    _refreshCompras();
    _atualizaTotaisCompras();
  }

  void _refreshVendas() async {
    final data = await SQLHelper.getVendas();
    setState(() {
      _vendas = data;
    });
  }

  void _refreshEncomendas() async {
    final data = await SQLHelper.getEncomendas();
    setState(() {
      _encomendas = data;
    });
  }

  void _refreshCompras() async {
    final data = await SQLHelper.getCompras();
    setState(() {
      _compras = data;
    });
  }

  Future<void> _addVenda() async {
    await SQLHelper.createVenda(
        _produtoEditingController.text,
        _clienteEditingController.text,
        int.parse(_quantidadeEditingController.text),
        double.parse(_valorEditingController.text)
    );
    _refreshVendas();
    _atualizaTotaisVendas();
    _resetForm();
  }

  Future<void> _addEncomenda() async {
    await SQLHelper.createEncomenda(
        _produtoEditingController.text,
        _clienteEditingController.text,
        int.parse(_quantidadeEditingController.text),
        double.parse(_valorEditingController.text)
    );
    _refreshEncomendas();
    _atualizaTotaisEncomendas();
    _resetForm();
  }

  Future<void> _addCompra() async {
    await SQLHelper.createCompra(
        _produtoEditingController.text,
        int.parse(_quantidadeEditingController.text),
        double.parse(_valorEditingController.text)
    );
    _refreshCompras();
    _atualizaTotaisCompras();
    _resetForm();
  }

  Future<void> _updateVenda(int id) async {
    await SQLHelper.updateVenda(
        id,
        _produtoEditingController.text,
        _clienteEditingController.text,
        int.parse(_quantidadeEditingController.text),
        double.parse(_valorEditingController.text)
    );
    _refreshVendas();
    _atualizaTotaisVendas();
    _resetForm();
  }

  Future<void> _updateEncomenda(int id) async {
    await SQLHelper.updateEncomenda(
        id,
        _produtoEditingController.text,
        _clienteEditingController.text,
        int.parse(_quantidadeEditingController.text),
        double.parse(_valorEditingController.text)
    );
    _refreshEncomendas();
    _atualizaTotaisEncomendas();
    _resetForm();
  }

  Future<void> _updateCompra(int id) async {
    await SQLHelper.updateCompra(
        id,
        _produtoEditingController.text,
        int.parse(_quantidadeEditingController.text),
        double.parse(_valorEditingController.text)
    );
    _refreshCompras();
    _atualizaTotaisCompras();
    _resetForm();
  }

  Future<void> _deleteVenda(int id) async {
    await SQLHelper.deleteVenda(id);
    _refreshVendas();
    _atualizaTotaisVendas();
    _resetForm();
  }

  Future<void> _deleteEncomenda(int id) async {
    await SQLHelper.deleteEncomenda(id);
    _refreshEncomendas();
    _atualizaTotaisEncomendas();
    _resetForm();
  }

  Future<void> _deleteCompra(int id) async {
    await SQLHelper.deleteCompra(id);
    _refreshCompras();
    _atualizaTotaisCompras();
  }

  void _atualizaTotaisVendas() async {
    var sumValor = await SQLHelper.getValorTotalVendas();
    var sumQuantidade = await SQLHelper.getQuantidadeTotalVendas();

    setState(() {
      valorTotalVendas = sumValor;
      quantidadeTotalVendas = sumQuantidade;
    });
  }

  void _atualizaTotaisEncomendas() async {
    var sumValor = await SQLHelper.getValorTotalEncomendas();
    var sumQuantidade = await SQLHelper.getQuantidadeTotalEncomendas();

    setState(() {
      valorTotalEncomendas = sumValor;
      quantidadeTotalEncomendas = sumQuantidade;
    });
  }

  void _atualizaTotaisCompras() async {
    var sumValor = await SQLHelper.getValorTotalCompras();
    var sumQuantidade = await SQLHelper.getQuantidadeTotalCompras();

    setState(() {
      valorTotalCompras = sumValor;
      quantidadeTotalCompras = sumQuantidade;
    });
  }

  void _resetForm() {
    setState(() {
      _produtoEditingController.clear();
      _clienteEditingController.clear();
      _quantidadeEditingController.clear();
      _valorEditingController.clear();
    });
  }

  void _showFormVendas(int? id) async {
    if(id != null) {
      final venda = _vendas.firstWhere((w) => w['id'] == id);
      _produtoEditingController.text = venda['produto'];
      _clienteEditingController.text = venda['cliente'];
      _quantidadeEditingController.text = venda['quantidade'].toString();
      _valorEditingController.text = venda['valor'].toString();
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

  void _showFormEncomendas(int? id) async {
    if(id != null) {
      final encomenda = _encomendas.firstWhere((w) => w['id'] == id);
      _produtoEditingController.text = encomenda['produto'];
      _clienteEditingController.text = encomenda['cliente'];
      _quantidadeEditingController.text = encomenda['quantidade'].toString();
      _valorEditingController.text = encomenda['valor'].toString();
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
          bottom: MediaQuery.of(context).viewInsets.bottom + 50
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
                      await _addEncomenda();
                    }
                    else {
                      await _updateEncomenda(id);
                    }
                  },
                  child: Padding(
                    padding: EdgeInsets.all(18),
                    child: Text(id == null ? "Adicionar encomenda" : "Editar encomenda")
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showFormCompras(int? id) async {
    if(id != null) {
      final compra = _compras.firstWhere((w) => w['id'] == id);
      _produtoEditingController.text = compra['produto'];
      _quantidadeEditingController.text = compra['quantidade'].toString();
      _valorEditingController.text = compra['valor'].toString();
    }
    
    showModalBottomSheet(
      elevation: 5,
        isScrollControlled: true,
        context: context, 
        builder:  (_) => Container(
          padding: EdgeInsets.only(
            top: 30,
            left: 15,
            right: 15,
            bottom: MediaQuery.of(context).viewInsets.bottom + 50
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: _produtoEditingController, 
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "Produto"
                  ),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: _quantidadeEditingController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Quantidade"
                    ),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: _valorEditingController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Valor"
                    ),
                ),
                SizedBox(height: 10),
                Center(
                  child: ElevatedButton(
                      onPressed: () async {
                        if(id == null){
                          await _addCompra();
                        }
                        else {
                          await _updateCompra(id);
                        }
                      }, 
                      child: Padding(
                          padding: EdgeInsets.all(18),
                          child: Text(id == null ? "Adicionar compra" : "Editar compra"),
                      )),
                )
              ],
            ),
          ),
        )
    );
  }

  Widget stackVendas() {
    return Column(
      children: [
        Card(
          child: SizedBox(
            width: double.infinity,
            height: 100,
            child: Center(
                child: Text(
                    "Valor total: $valorTotalVendas\nQuantidade total: $quantidadeTotalVendas"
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
                      onPressed: () => _showFormVendas(_vendas[index]['id']),
                    ),
                    IconButton(
                      icon: Icon(Icons.delete),
                      onPressed: () => _deleteVenda(_vendas[index]['id']),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        FloatingActionButton(
          child: const Icon(Icons.add),
          onPressed: () => _showFormVendas(null),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget stackEncomendas() {
    return Column(
      children: [
        Card(
          child: SizedBox(
            width: double.infinity,
            height: 100,
            child: Center(
                child: Text(
                    "Valor total: $valorTotalEncomendas\nQuantidade total: $quantidadeTotalEncomendas"
                )
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: ListView.builder(
            physics: BouncingScrollPhysics(),
            itemCount: _encomendas.length,
            itemBuilder: (context, index) => Card(
              color: Colors.lightGreen,
              margin: const EdgeInsets.all(10),
              child: ListTile(
                title: Text(
                  '${_encomendas[index]['produto']} - ${_encomendas[index]['cliente']}',
                ),
                subtitle: Text(
                  'Valor: R\$ ${_encomendas[index]['valor']} - Quantidade: ${_encomendas[index]['quantidade']}',
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min, // importante para encolher o Row ao tamanho dos filhos
                  children: [
                    IconButton(
                      icon: Icon(Icons.edit),
                      onPressed: () => _showFormEncomendas(_encomendas[index]['id']),
                    ),
                    IconButton(
                      icon: Icon(Icons.delete),
                      onPressed: () => _deleteEncomenda(_encomendas[index]['id']),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        FloatingActionButton(
          child: const Icon(Icons.add),
          onPressed: () => _showFormEncomendas(null),
        ),
      ],
    );
  }

  Widget stackCompras() {
    return Column(
      children: [
        Card(
          child: SizedBox(
            width: double.infinity,
            height: 100,
            child: Center(
              child: Text(
                "Valor total: $valorTotalCompras\nQuantidade total: $quantidadeTotalCompras"
              ),
            ),
          ),
        ),
        SizedBox(height: 8),
        Expanded(
            child: ListView.builder(
              physics: BouncingScrollPhysics(),
                itemCount: _compras.length,
                itemBuilder: (context, index) => Card(
                  color: Colors.lightGreen,
                  margin: EdgeInsets.all(10),
                  child: ListTile(
                    title: Text(
                      "${_compras[index]['produto']}"
                    ),
                    subtitle: Text(
                      "Valor: R\$ ${_compras[index]['valor']} - Quantidade: ${_compras[index]['quantidade']}"
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                            onPressed: () => _showFormCompras(_compras[index]['id']),
                            icon: Icon(Icons.edit)
                        ),
                        IconButton(
                            onPressed: () => _deleteCompra(_compras[index]['id']),
                            icon: Icon(Icons.delete)
                        )
                      ],
                    ),
                  ),
                )
            )
        ),
        FloatingActionButton(
            child: Icon(Icons.add),
            onPressed: () => _showFormCompras(null)
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
            title: Text(widget.title),
            bottom: const TabBar(
                tabs: [
                  Tab(icon: Icon(Icons.wallet)),
                  Tab(icon: Icon(Icons.delivery_dining)),
                  Tab(icon: Icon(Icons.shopping_cart))
            ]),
          ),
          body: TabBarView(
              children: [
                stackVendas(),
                stackEncomendas(),
                stackCompras()
              ]
          ),
        ),
      ),
    );
  }
}
