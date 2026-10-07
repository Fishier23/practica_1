import 'dart:io';

void main() {
  const int numeroSecreto = 37;
  int numeroIngresado;
  int intentos = 0;

  do {
    stdout.write('Ingrese un número: ');
    numeroIngresado = int.parse(stdin.readLineSync()!);
    intentos++;

    if (numeroIngresado < numeroSecreto) {
      print('El número secreto es mayor');
    } else if (numeroIngresado > numeroSecreto) {
      print('El número secreto es menor');
    } else {
      print('\n¡Correcto!');
    }
  } while (numeroIngresado != numeroSecreto);

  print('Cantidad de intentos utilizados: $intentos');
}