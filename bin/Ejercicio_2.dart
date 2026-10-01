import 'dart:io';

void main() {
  print('=== CLASIFICACIÓN DEL RENDIMIENTO ACADÉMICO ===');

  print('Ingrese el nombre del estudiante:');
  String? nombre = stdin.readLineSync();

  print('Ingrese la nota final (0 - 20):');
  double nota = double.parse(stdin.readLineSync()!);

  print('Ingrese el porcentaje de asistencia (0 - 100):');
  double asistencia = double.parse(stdin.readLineSync()!);

  print('\nEstudiante: $nombre');

  if (nota >= 18 && asistencia >= 90) {
    print('Rendimiento excelente.');
  } else if (nota >= 14 && asistencia >= 80) {
    print('Rendimiento satisfactorio.');
  } else if (nota >= 11 && asistencia >= 70) {
    print('Rendimiento básico.');
  } 
    else {
    print('Debe mejorar su rendimiento académico.');
  }
}