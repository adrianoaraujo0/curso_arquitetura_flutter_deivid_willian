import 'package:curso_arquitetura_deivid_willian/layers/domain/entities/carro_entity.dart';
import 'package:curso_arquitetura_deivid_willian/layers/domain/repositories/get_carros_por_cor_repository.dart';
import 'package:curso_arquitetura_deivid_willian/layers/domain/usecases/get_carros_por_cor/get_carros_por_cor_usecase.dart';

class GetCarrosPorCorUsecaseImp implements GetCarrosPorCorUsecase {
  GetCarrosPorCorUsecaseImp({required GetCarrosPorCorRepository repository})
      : _repository = repository;

  final GetCarrosPorCorRepository _repository;

  @override
  CarroEntity call(String cor) {
    return _repository.call(cor);
  }
}
