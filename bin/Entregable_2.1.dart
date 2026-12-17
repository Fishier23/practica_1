import 'dart:io';

void main() {
  // 1. Solicitar nombre completo
  print("Ingrese su nombre completo:");
  String nombre = stdin.readLineSync()!;

  // 2. Solicitar edad actual y convertirla a entero
  print("Ingrese su edad actual:");
  int edadActual = int.parse(stdin.readLineSync()!);

  // 3. Solicitar la cantidad de años a proyectar y convertirla a entero
  print("Ingrese la cantidad de años a proyectar:");
  int aniosProyectar = int.parse(stdin.readLineSync()!);

  // 4. Operación aritmética (suma)
  int edadFutura = edadActual + aniosProyectar;

  // 5. Mostrar el resultado usando interpolación de cadenas
  print("Hola $nombre, actualmente tienes $edadActual años.");
  print("En $aniosProyectar años tendrás $edadFutura años.");
}