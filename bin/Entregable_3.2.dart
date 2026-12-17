import 'dart:io';

void main() {
  // 1. Solicitar datos del estudiante
  print("Ingrese el nombre del estudiante:");
  String nombre = stdin.readLineSync()!;

  print("Ingrese la nota final (entre 0 y 20):");
  double nota = double.parse(stdin.readLineSync()!);

  print("Ingrese el porcentaje de asistencia (entre 0 y 100):");
  double asistencia = double.parse(stdin.readLineSync()!);

  // 2. Evaluar con if / else if / else y operadores lógicos
  print("Estudiante: $nombre");
  if (nota >= 18 && asistencia >= 90) {
    print("Rendimiento excelente.");
  } else if (nota >= 14 && asistencia >= 80) {
    print("Rendimiento satisfactorio.");
  } else if (nota >= 11 && asistencia >= 70) {
    print("Rendimiento básico.");
  } else {
    print("Debe mejorar su rendimiento académico.");
  }
}