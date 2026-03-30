import 'package:flutter/material.dart';

class TotalCard extends StatelessWidget {
  final num valorTotal;
  final int quantidadeTotal;

  const TotalCard({
    required this.valorTotal,
    required this.quantidadeTotal,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: SizedBox(
        width: double.infinity,
        height: 100,
        child: Center(
          child: Text(
            'Valor total: $valorTotal\nQuantidade total: $quantidadeTotal',
          ),
        ),
      ),
    );
  }
}
