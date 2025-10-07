
String calcularTriangulo(num a, num b, num c) {
  if (a <= 0 || b <= 0 || c <= 0 || (a + b <= c) || (a + c <= b) || (b + c <= a)) {
    throw NoEsUnTrianguloExcepcion();
  }
  if (a == b && b == c) {
    return 'Equilatero'; 
  } else if (a == b || a == c || b == c) {
    return 'Isoceles'; 
  } else {
    return 'Escaleno'; 
  }
}
class NoEsUnTrianguloExcepcion extends Error{}