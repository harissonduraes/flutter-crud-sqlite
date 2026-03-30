import '../models/compras_model.dart';
import '../repository/compra_repository.dart';

class CompraController {
  final repository = CompraRepository();

  Future<List<CompraModel>> getAllAsync() async {
    return await repository.getAllAsync();
  }

  Future<CompraModel?> getAsync(int id) async {
    return await repository.getAsync(id);
  }

  Future<num> getValorTotalAsync() async {
    return await repository.getValorTotalAsync();
  }

  Future<int> getQuantidadeTotalAsync() async {
    return await repository.getQuantidadeTotalAsync();
  }

  Future<void> insertAsync(CompraModel model) async {
    await repository.insertAsync(model);
  }

  Future<void> updateAsync(CompraModel entity) async {
    await repository.updateAsync(entity);
  }

  Future<void> deleteAsync(int id) async {
    var entity = await repository.getAsync(id);
    await repository.deleteAsync(entity!);
  }
}
