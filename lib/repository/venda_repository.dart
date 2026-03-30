import 'package:bolos/models/venda_model.dart';
import 'package:bolos/repository/base_repository.dart';

class VendasRepository extends BaseRepository<VendaModel> {
  VendasRepository() : super(tableName: 'venda', fromMap: VendaModel.fromMap);

  Future<num> getValorTotalAsync() async {
    final entities = await getAllAsync();
    num valorTotal = 0;
    entities.forEach((element) => valorTotal += element.valor);

    return valorTotal;
  }

  Future<int> getQuantidadeTotalAsync() async {
    final entities = await getAllAsync();
    int quantidadeTotal = 0;
    entities.forEach((element) => quantidadeTotal += element.quantidade);

    return quantidadeTotal;
  }
}
