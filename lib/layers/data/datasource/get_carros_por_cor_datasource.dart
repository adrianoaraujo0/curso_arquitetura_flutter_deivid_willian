import 'package:curso_arquitetura_deivid_willian/layers/data/dto/carro_dto.dart';

abstract class GetCarrosPorCorDatasource {
  CarroDto call(String cor);
}
