import 'package:curso_arquitetura_deivid_willian/layers/domain/entities/carro_entity.dart';
import 'package:curso_arquitetura_deivid_willian/layers/domain/repositories/salvar_carro_favorito_repository.dart';
import 'package:curso_arquitetura_deivid_willian/layers/domain/usecases/salvar_carro_favorito/salvar_carro_favorito.dart';

class SalvarCarroFavoritoUsecaseImp implements SalvarCarroFavoritoUsecase {
  SalvarCarroFavoritoUsecaseImp(this._salvarCarroFavoritoRepository);
  final SalvarCarroFavoritoRepository _salvarCarroFavoritoRepository;

  @override
  Future<bool> call(CarroEntity carroEntity) async {
    return await _salvarCarroFavoritoRepository.call(carroEntity);
  }
}
