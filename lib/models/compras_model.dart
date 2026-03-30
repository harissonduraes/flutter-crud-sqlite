import 'package:bolos/models/base_model.dart';

class CompraModel extends BaseModel {
  @override
  final int? id;
  @override
  final String produto;
  @override
  final String cliente;
  @override
  final int quantidade;
  @override
  final num valor;
  final String? createdAt;

  CompraModel({
    this.id,
    required this.produto,
    required this.cliente,
    required this.quantidade,
    required this.valor,
    this.createdAt,
  });

  @override
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      ' id': id,
      'produto': produto,
      'cliente': cliente,
      'quantidade': quantidade,
      'valor': valor,
    };
  }

  factory CompraModel.fromMap(Map<String, dynamic> map) {
    return CompraModel(
      produto: map['produto'],
      cliente: map['cliente'],
      quantidade: map['quantidade'],
      valor: map['valor'],
      createdAt: map['createdAt'],
    );
  }
}
