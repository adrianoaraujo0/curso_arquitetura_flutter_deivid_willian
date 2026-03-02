import 'package:curso_arquitetura_deivid_willian/layers/domain/entities/carro_entity.dart';

class CarroDto extends CarroEntity {
  String placaCarro;
  int quantidadeDePortas;
  double valorFinal;

  CarroDto({
    required this.placaCarro,
    required this.quantidadeDePortas,
    required this.valorFinal,
  }) : super(
            placa: placaCarro,
            qtdPortas: quantidadeDePortas,
            valor: valorFinal);

  Map toJson() {
    return {
      'placaCarro': placaCarro,
      'quantidadeDePortas': quantidadeDePortas,
      'valorFinal': valorFinal,
    };
  }

  static fromJson(Map json) {
    return CarroDto(
      placaCarro: json['placaCarro'],
      quantidadeDePortas: json['quantidadeDePortas'],
      valorFinal: json['valorFinal'],
    );
  }
}
