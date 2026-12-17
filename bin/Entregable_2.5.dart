import 'dart:io';

void main() {
  // 1. Solicitar la temperatura en grados Celsius
  print("Ingrese la temperatura ambiental en grados Celsius:");
  double celsius = double.parse(stdin.readLineSync()!);

  // 2. Aplicar la fórmula F = (C * 9 / 5) + 32
  double fahrenheit = (celsius * 9 / 5) + 32;

  // 3. Mostrar el resultado en consola
  print("$celsius °C equivalen a $fahrenheit °F");
}