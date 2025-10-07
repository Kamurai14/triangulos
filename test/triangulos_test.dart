import 'package:triangulos/triangulos.dart';
import 'package:test/test.dart';

void main() {
  test('No es un triangulo', () {
    var triangulo = [1,2];
    expect(() => CalcularTriangulo(triangulo), throwsA(isA<EsUnTrianguloExcepcion>()));
  });
}
