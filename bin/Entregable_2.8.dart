import 'dart:io';

void main() {
  // 1. Solicitar consumo total, porcentaje de propina y número de personas
  print("Ingrese el consumo total de la mesa:");
  double consumoTotal = double.parse(stdin.readLineSync()!);

  print("Ingrese el porcentaje de propina que desean agregar:");
  double porcentajePropina = double.parse(stdin.readLineSync()!);

  print("Ingrese el número de personas presentes:");
  int personas = int.parse(stdin.readLineSync()!);

  // 2. Calcular propina, total acumulado y pago por persona
  double propina = consumoTotal * (porcentajePropina / 100);
  double totalConPropina = consumoTotal + propina;
  double pagoPorPersona = totalConPropina / personas;

  // 3. Mostrar resultados en consola
  print("Propina ($porcentajePropina%): S/ $propina");
  print("Monto total con propina: S/ $totalConPropina");
  print("Monto a pagar por persona ($personas personas): S/ $pagoPorPersona");
}