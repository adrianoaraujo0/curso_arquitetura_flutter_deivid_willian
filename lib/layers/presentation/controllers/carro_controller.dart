import 'package:curso_arquitetura_deivid_willian/layers/domain/entities/carro_entity.dart';
import 'package:curso_arquitetura_deivid_willian/layers/domain/usecases/get_carros_por_cor/get_carros_por_cor_usecase.dart';
import 'package:curso_arquitetura_deivid_willian/layers/domain/usecases/salvar_carro_favorito/salvar_carro_favorito.dart';

class CarroController {
  final GetCarrosPorCorUsecase _getCarrosPorCorUsecase;
  final SalvarCarroFavoritoUsecase _salvarCarroFavoritoUsecase;

  CarroController({
    required GetCarrosPorCorUsecase getCarrosPorCorUsecase,
    required SalvarCarroFavoritoUsecase salvarCarroFavoritoUsecase,
  })  : _getCarrosPorCorUsecase = getCarrosPorCorUsecase,
        _salvarCarroFavoritoUsecase = salvarCarroFavoritoUsecase;

  late CarroEntity carro;

  getCarrosPorCor(String cor) {
    carro = _getCarrosPorCorUsecase.call(cor);
  }

  salvarCarro(CarroEntity carro) {
    _salvarCarroFavoritoUsecase.call(carro);
  }
}
