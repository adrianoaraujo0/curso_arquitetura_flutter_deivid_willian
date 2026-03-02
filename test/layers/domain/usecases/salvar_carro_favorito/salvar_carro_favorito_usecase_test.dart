import 'package:curso_arquitetura_deivid_willian/layers/domain/entities/carro_entity.dart';
import 'package:curso_arquitetura_deivid_willian/layers/domain/repositories/salvar_carro_favorito_repository.dart';
import 'package:curso_arquitetura_deivid_willian/layers/domain/usecases/salvar_carro_favorito/salvar_carro_favorito.dart';
import 'package:curso_arquitetura_deivid_willian/layers/domain/usecases/salvar_carro_favorito/salvar_carro_favorito_imp.dart';
import 'package:flutter_test/flutter_test.dart';

class SalvarCarroFavoritoRepositoryImp
    implements SalvarCarroFavoritoRepository {
  @override
  Future<bool> call(CarroEntity carroEntity) async {
    return carroEntity.valor > 0;
  }
}

void main() {
  test(
    'Salvar carro caso o valor seja maior que 0',
    () async {
      SalvarCarroFavoritoUsecase usecase =
          SalvarCarroFavoritoUsecaseImp(SalvarCarroFavoritoRepositoryImp());

      final mock = CarroEntity(placa: 'placa', qtdPortas: 0, valor: 1);

      final result = await usecase.call(mock);

      expect(result, true);
    },
  );

  test(
    'Não salvar o carro caso o valor seja igual ou menor que zero',
    () async {
      SalvarCarroFavoritoUsecase usecase =
          SalvarCarroFavoritoUsecaseImp(SalvarCarroFavoritoRepositoryImp());

      final mock = CarroEntity(placa: 'placa', qtdPortas: 0, valor: 0);

      final result = await usecase.call(mock);

      expect(result, false);
    },
  );
}
