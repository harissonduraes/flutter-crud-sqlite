import 'package:bolos/components/entity_form_sheet.dart';
import 'package:bolos/components/entity_list.dart';
import 'package:bolos/components/total_card.dart';
import 'package:flutter/material.dart';

import '../controllers/encomenda_controller.dart';
import '../models/encomenda_model.dart';

class EncomendaPage extends StatefulWidget {
  const EncomendaPage({super.key});

  @override
  State<EncomendaPage> createState() => _EncomendaPageState();
}

class _EncomendaPageState extends State<EncomendaPage> {
  final controller = EncomendaController();

  List<EncomendaModel> _items = [];
  num valorTotal = 0;
  int quantidadeTotal = 0;

  final TextEditingController produtoController = TextEditingController();
  final TextEditingController clienteController = TextEditingController();
  final TextEditingController quantidadeController = TextEditingController();
  final TextEditingController valorController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _refreshAll();
  }

  @override
  void dispose() {
    produtoController.dispose();
    clienteController.dispose();
    quantidadeController.dispose();
    valorController.dispose();
    super.dispose();
  }

  Future<void> _refreshAll() async {
    _items = await controller.getAllAsync();
    valorTotal = await controller.getValorTotalAsync();
    quantidadeTotal = await controller.getQuantidadeTotalAsync();

    setState(() {});
  }

  void _openForm({int? id}) {
    if (id != null) {
      final item = _items.firstWhere((w) => w.id == id);
      produtoController.text = item.produto;
      clienteController.text = item.cliente;
      quantidadeController.text = item.quantidade.toString();
      valorController.text = item.valor.toString();
    } else {
      produtoController.clear();
      clienteController.clear();
      quantidadeController.clear();
      valorController.clear();
    }

    showModalBottomSheet(
      context: context,
      builder: (_) => EntityFormSheet(
        produtoController: produtoController,
        clienteController: clienteController,
        quantidadeController: quantidadeController,
        valorController: valorController,
        onSubmit: (values) async {
          if (id == null) {
            final model = EncomendaModel(
              produto: produtoController.text,
              cliente: clienteController.text,
              quantidade: int.parse(quantidadeController.text),
              valor: num.parse(valorController.text),
            );
            await controller.insertAsync(model);
            _refreshAll();
          } else {
            var entity = await controller.getAsync(id);
            if (entity != null) {
              await controller.updateAsync(
                EncomendaModel(
                  id: id,
                  produto: produtoController.text,
                  cliente: clienteController.text,
                  quantidade: int.parse(quantidadeController.text),
                  valor: num.parse(valorController.text),
                ),
              );
              _refreshAll();
            }
          }
          Navigator.of(context).pop();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TotalCard(valorTotal: valorTotal, quantidadeTotal: quantidadeTotal),
        const SizedBox(height: 8),
        Expanded(
          child: EntityList(
            items: _items,
            onEdit: (id) => _openForm(id: id),
            onDelete: (id) async {
              await controller.deleteAsync(id);
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: FloatingActionButton(
            child: const Icon(Icons.add),
            onPressed: () => _openForm(),
          ),
        ),
      ],
    );
  }
}
