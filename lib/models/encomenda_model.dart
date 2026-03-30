import 'package:bolos/models/base_model.dart';

class EncomendaModel extends BaseModel {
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
  final bool pago;
  final String? createdAt;

  EncomendaModel({
    this.id,
    required this.produto,
    required this.cliente,
    required this.quantidade,
    required this.valor,
    this.pago = false,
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
      'pago': pago == true ? 1 : 0,
    };
  }

  factory EncomendaModel.fromMap(Map<String, dynamic> map) {
    return EncomendaModel(
      produto: map['produto'],
      cliente: map['cliente'],
      quantidade: map['quantidade'],
      valor: map['valor'],
      pago: map['pago'] == 1 ? true : false,
      createdAt: map['createdAt'],
    );
  }
}
