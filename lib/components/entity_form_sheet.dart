import 'package:flutter/material.dart';

class EntityFormSheet extends StatelessWidget {
  final TextEditingController produtoController;
  final TextEditingController clienteController;
  final TextEditingController quantidadeController;
  final TextEditingController valorController;
  final Future<void> Function(Map<String, dynamic>) onSubmit;

  const EntityFormSheet({
    required this.produtoController,
    required this.clienteController,
    required this.quantidadeController,
    required this.valorController,
    required this.onSubmit,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
              controller: produtoController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Produto",
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: clienteController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Comprador",
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: quantidadeController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Quantidade",
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: valorController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Valor",
              ),
            ),
            const SizedBox(height: 10),
            Center(
              child: ElevatedButton(
                onPressed: () async {
                  final values = {
                    'produto': produtoController.text,
                    'cliente': clienteController.text,
                    'quantidade': quantidadeController.text,
                    'valor': valorController.text,
                  };
                  await onSubmit(values);
                },
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Text('Salvar'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
