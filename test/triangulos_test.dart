import 'package:triangulos/triangulos.dart';
import 'package:test/test.dart';

void main() {
  test('No es un triangulo', () {
    expect(() => calcularTriangulo(1,2,0), throwsA(isA<NoEsUnTrianguloExcepcion>()));
  });

  test('Esta vacio', () {
    expect(() => calcularTriangulo(0,0,0), throwsA(isA<NoEsUnTrianguloExcepcion>()));
  });

  test('debe de ser equilatero', () {
    expect(calcularTriangulo(4,4,4), 'Equilatero');
  });
    test('debe de ser escaleno', () {
    expect(calcularTriangulo(3,4,5), 'Escaleno');
  });
    test('debe de ser isoceles', () {
    expect(calcularTriangulo(2,5,5), 'Isoceles');
  });
  
  test('no puede tener numeros negativos', () {
    expect(()=>calcularTriangulo(-1, -1, -1), throwsA(isA<NoEsUnTrianguloExcepcion>()));
    expect(()=>calcularTriangulo(-6, -4, -3), throwsA(isA<NoEsUnTrianguloExcepcion>()));
  });
  test('debe funcionar con números grandes', () {
      expect(calcularTriangulo(999, 1000, 1001), 'Escaleno');
      expect(calcularTriangulo(999, 999, 999), 'Equilatero');
      expect(calcularTriangulo(777, 777, 500), 'Isoceles');
    });
    
    test('Numeros decimales', () {
      expect(calcularTriangulo(2.5, 2.5, 2.5), 'Equilatero');
      expect(calcularTriangulo(5.5, 5.5, 2.5), 'Isoceles');
      expect(calcularTriangulo(6.6, 4.4, 3.3), 'Escaleno');
    });

    test('Solo hay un numero valido', () {
      expect(()=> calcularTriangulo(1, 0, 0), throwsA(isA<NoEsUnTrianguloExcepcion>()));
    });

    test('Hay un numero negativo y uno decimal', () {
      expect(()=> calcularTriangulo(5, -5, 5.5), throwsA(isA<NoEsUnTrianguloExcepcion>()));
    });
}
