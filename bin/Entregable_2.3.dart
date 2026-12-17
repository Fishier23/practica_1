import 'dart:io';

void main() {
  // 1. Solicitar el nombre del estudiante
  print("Ingrese el nombre del estudiante:");
  String nombre = stdin.readLineSync()!;

  // 2. Solicitar las tres notas parciales (usamos double por si tienen decimales)
  print("Ingrese la primera nota parcial:");
  double nota1 = double.parse(stdin.readLineSync()!);

  print("Ingrese la segunda nota parcial:");
  double nota2 = double.parse(stdin.readLineSync()!);

  print("Ingrese la tercera nota parcial:");
  double nota3 = double.parse(stdin.readLineSync()!);

  // 3. Calcular el promedio respetando la jerarquía de operadores con paréntesis
  double promedio = (nota1 + nota2 + nota3) / 3;

  // 4. Mostrar el resultado final en consola
  print("Estudiante: $nombre");
  print("Promedio final: $promedio");
}