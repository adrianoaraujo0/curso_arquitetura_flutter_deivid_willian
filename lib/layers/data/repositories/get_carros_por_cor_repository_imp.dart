import 'package:curso_arquitetura_deivid_willian/layers/data/datasource/get_carros_por_cor_datasource.dart';
import 'package:curso_arquitetura_deivid_willian/layers/domain/entities/carro_entity.dart';
import 'package:curso_arquitetura_deivid_willian/layers/domain/repositories/get_carros_por_cor_repository.dart';

class GetCarrosPorCorRepositoryImp implements GetCarrosPorCorRepository {
  GetCarrosPorCorRepositoryImp(
      {required GetCarrosPorCorDatasource localDatasource})
      : _localDatasource = localDatasource;
  final GetCarrosPorCorDatasource _localDatasource;

  @override
  CarroEntity call(String cor) {
    return _localDatasource.call(cor);
  }
}
