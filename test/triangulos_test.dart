import 'package:triangulos/triangulos.dart';
import 'package:test/test.dart';

void main() {
  test('No es un triangulo', () {
    var triangulo = [1,2,0];
    expect(() => calcularTriangulo(triangulo), throwsA(isA<EsUnTrianguloExcepcion>()));
  });

  test('Esta vacio', () {
    var triangulo = [];
    expect(() => calcularTriangulo(triangulo), throwsA(isA<EsUnTrianguloExcepcion>()));
  });

  test('debe de ser equilatero', () {
    var triangulo = [3,3,3];
    expect(()=> calcularTriangulo(triangulo), 'Equilatero');
  });
    test('debe de ser escaleno', () {
    var triangulo = [3,4,2];
    expect(()=> calcularTriangulo(triangulo), 'Escaleno');
  });
    test('debe de ser isoceles', () {
    var triangulo = [2,2,1];
    expect(()=> calcularTriangulo(triangulo), 'Isoceles');
  });


}
