import 'dart:io';

void main() {
  // 1. Solicitar la cantidad de horas trabajadas
  print("Ingrese la cantidad de horas trabajadas en la tarea:");
  double horas = double.parse(stdin.readLineSync()!);

  // 2. Calcular el equivalente en minutos y segundos
  double minutos = horas * 60;
  double segundos = minutos * 60;

  // 3. Mostrar el desglose formateado en consola
  print("Horas ingresadas: $horas h");
  print("Equivalente en minutos: $minutos min");
  print("Equivalente en segundos: $segundos s");
}