import 'package:curso_arquitetura_deivid_willian/layers/domain/entities/carro_entity.dart';

abstract class SalvarCarroFavoritoUsecase {
  Future<bool> call(CarroEntity carroEntity);
}
