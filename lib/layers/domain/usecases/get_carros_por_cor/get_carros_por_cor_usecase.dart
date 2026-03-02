import 'package:curso_arquitetura_deivid_willian/layers/domain/entities/carro_entity.dart';

abstract class GetCarrosPorCorUsecase {
  CarroEntity call(String cor);
}
