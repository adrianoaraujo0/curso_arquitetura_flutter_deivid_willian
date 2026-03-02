import 'package:curso_arquitetura_deivid_willian/layers/data/datasource/local/get_carros_por_cor_datasource_imp.dart';
import 'package:curso_arquitetura_deivid_willian/layers/data/repositories/get_carros_por_cor_repository_imp.dart';
import 'package:curso_arquitetura_deivid_willian/layers/domain/repositories/get_carros_por_cor_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Devolver carro por cor', () {
    GetCarrosPorCorRepository repository = GetCarrosPorCorRepositoryImp(
      localDatasource: GetCarrosPorCorDatasourceImp(),
    );

    var result = repository.call('cor');

    expect(result, isNotNull);
  });
}
