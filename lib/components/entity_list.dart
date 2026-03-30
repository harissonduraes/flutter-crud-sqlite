import 'package:flutter/material.dart';

import '../models/base_model.dart';

class EntityList<T extends BaseModel> extends StatelessWidget {
  final List<T> items;
  final void Function(int id) onEdit;
  final void Function(int id) onDelete;

  const EntityList({
    super.key,
    required this.items,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const Center(child: Text('Nenhum item'));
    }

    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];

        Widget title;
        Widget subtitle;
        title = Text('${item.produto} - ${item.cliente}');
        subtitle = Text(
          'Valor: R\$ ${item.valor} - Quantidade: ${item.quantidade}',
        );

        return Card(
          color: Colors.lightGreen,
          margin: const EdgeInsets.all(10),
          child: ListTile(
            title: title,
            subtitle: subtitle,
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => onEdit(item.id!),
                ),
                IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => onDelete(item.id!),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
