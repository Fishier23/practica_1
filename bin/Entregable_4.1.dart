import 'dart:io';

void main() {
  double suma = 0;

  for (int i = 1; i <= 5; i++) {
    stdout.write('Ingrese la nota $i: ');
    double nota = double.parse(stdin.readLineSync()!);
    suma += nota;
  }

  double promedio = suma / 5;

  print('--- RESULTADOS ---');
  print('Suma total de notas: $suma');
  print('Promedio final: ${promedio.toStringAsFixed(2)}');

  if (promedio >= 13) {
    print('Estado: APROBADO');
  } else {
    print('Estado: DESAPROBADO');
  }
}