import 'package:curso_arquitetura_deivid_willian/layers/data/datasource/local/get_carros_por_cor_datasource_imp.dart';
import 'package:curso_arquitetura_deivid_willian/layers/data/repositories/get_carros_por_cor_repository_imp.dart';
import 'package:curso_arquitetura_deivid_willian/layers/domain/usecases/get_carros_por_cor/get_carros_por_cor_usecase_imp.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final usecase = GetCarrosPorCorUsecaseImp(
    repository: GetCarrosPorCorRepositoryImp(
      localDatasource: GetCarrosPorCorDatasourceImp(),
    ),
  );

  test(
    'Retornar um carro de quatro portas quando a cor do carro for vermelha',
    () {
      final result = usecase.call('vermelho');

      expect(result.qtdPortas, 4);
    },
  );
  test(
    'Retornar um carro de duas portas quando a cor do carro não for vermelho',
    () {
      final result = usecase.call('azul');

      expect(result.qtdPortas, 2);
    },
  );
}
