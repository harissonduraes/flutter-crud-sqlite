abstract class BaseModel {
  int? get id;

  String get produto;

  String get cliente;

  int get quantidade;

  num get valor;

  Map<String, dynamic> toMap();
}
