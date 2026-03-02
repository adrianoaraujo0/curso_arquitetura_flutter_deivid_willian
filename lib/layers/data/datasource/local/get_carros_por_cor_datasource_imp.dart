import 'package:curso_arquitetura_deivid_willian/layers/data/datasource/get_carros_por_cor_datasource.dart';
import 'package:curso_arquitetura_deivid_willian/layers/data/dto/carro_dto.dart';

class GetCarrosPorCorDatasourceImp implements GetCarrosPorCorDatasource {
  @override
  CarroDto call(String cor) {
    var carroVermelho = {
      'placaCarro': 'ABC123',
      'quantidadeDePortas': 4,
      'valorFinal': 5000.00
    };

    var carroAny = {
      'placaCarro': 'QWE',
      'quantidadeDePortas': 2,
      'valorFinal': 2000.00
    };

    if (cor.contains('vermelho')) {
      return CarroDto.fromJson(carroVermelho);
    }

    return CarroDto.fromJson(carroAny);
  }
}
