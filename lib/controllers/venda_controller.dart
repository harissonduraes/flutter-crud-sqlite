import 'package:bolos/models/venda_model.dart';
import 'package:bolos/repository/venda_repository.dart';

class VendaController {
  final repository = VendasRepository();

  Future<List<VendaModel>> getAllAsync() async {
    return await repository.getAllAsync();
  }

  Future<VendaModel?> getAsync(int id) async {
    return await repository.getAsync(id);
  }

  Future<num> getValorTotalAsync() async {
    return await repository.getValorTotalAsync();
  }

  Future<int> getQuantidadeTotalAsync() async {
    return await repository.getQuantidadeTotalAsync();
  }

  Future<void> insertAsync(VendaModel model) async {
    await repository.insertAsync(model);
  }

  Future<void> updateAsync(VendaModel entity) async {
    await repository.updateAsync(entity);
  }

  Future<void> deleteAsync(int id) async {
    var entity = await repository.getAsync(id);
    await repository.deleteAsync(entity!);
  }
}
