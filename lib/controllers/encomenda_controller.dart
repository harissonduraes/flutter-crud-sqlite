import 'package:bolos/models/encomenda_model.dart';
import 'package:bolos/repository/encomenda_repository.dart';

class EncomendaController {
  final repository = EncomendaRepository();

  Future<List<EncomendaModel>> getAllAsync() async {
    return await repository.getAllAsync();
  }

  Future<EncomendaModel?> getAsync(int id) async {
    return await repository.getAsync(id);
  }

  Future<num> getValorTotalAsync() async {
    return await repository.getValorTotalAsync();
  }

  Future<int> getQuantidadeTotalAsync() async {
    return await repository.getQuantidadeTotalAsync();
  }

  Future<void> insertAsync(EncomendaModel model) async {
    await repository.insertAsync(model);
  }

  Future<void> updateAsync(EncomendaModel entity) async {
    await repository.updateAsync(entity);
  }

  Future<void> deleteAsync(int id) async {
    var entity = await repository.getAsync(id);
    await repository.deleteAsync(entity!);
  }
}
