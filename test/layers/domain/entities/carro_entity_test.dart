import 'package:curso_arquitetura_deivid_willian/layers/domain/entities/carro_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Espero que a entidade não seja nula', () {
    var carro = CarroEntity(placa: '', qtdPortas: 0, valor: 0);

    expect(carro, isNotNull);
  });
  test('Espero que a qtdPortas seja 2', () {
    var carro = CarroEntity(placa: '', qtdPortas: 2, valor: 0);

    expect(carro.qtdPortas, 2);
  });
  test('Espero que o valor real seja 2000', () {
    var carro = CarroEntity(placa: '', qtdPortas: 2, valor: 1000);

    var resultadoEsperado = 2000;
    expect(carro.valorReal, resultadoEsperado);
  });
  test('Espero que o valor real seja 20000 após executar setLogica', () {
    var carro = CarroEntity(placa: '', qtdPortas: 2, valor: 10000);

    carro.setLogica();

    var resultadoEsperado = 20000;
    expect(carro.valor, resultadoEsperado);
  });
}
