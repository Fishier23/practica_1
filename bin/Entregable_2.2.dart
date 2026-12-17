import 'dart:io';

void main() {
  // 1. Declarar la tasa de cambio como una constante fija
  const double tasaCambio = 3.75; // Puedes ajustar el valor si lo deseas

  // 2. Solicitar el monto en dólares y convertirlo a decimal
  print("Ingrese el monto en dólares (USD):");
  double dolares = double.parse(stdin.readLineSync()!);

  // 3. Operación aritmética (multiplicación)
  double soles = dolares * tasaCambio;

  // 4. Mostrar el resultado final
  print("Tipo de cambio fijo: S/ $tasaCambio");
  print("$dolares USD equivalen a S/ $soles PEN.");
}