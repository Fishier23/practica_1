import 'dart:io';

void main() {
  // 1. Solicitar el monto total de la compra
  print("Ingrese el monto total de la compra:");
  double montoCompra = double.parse(stdin.readLineSync()!);

  // 2. Mostrar el menú de zonas de entrega
  print("===== ZONA DE ENTREGA =====");
  print("1. Zona urbana");
  print("2. Zona periférica");
  print("3. Zona rural");
  print("Ingrese el número de la zona de entrega:");
  int zona = int.parse(stdin.readLineSync()!);

  double costoEnvio = 0;

  // 3. Validar zona y calcular envío con if / else if / else
  if (zona < 1 || zona > 3) {
    print("Zona de entrega no válida.");
    return;
  }

  if (montoCompra >= 200) {
    costoEnvio = 0;
  } else if (zona == 1) {
    costoEnvio = 8;
  } else if (zona == 2) {
    costoEnvio = 15;
  } else {
    costoEnvio = 25;
  }

  double totalPagar = montoCompra + costoEnvio;

  // 4. Mostrar resultados
  print("Monto de compra: S/ $montoCompra");
  print("Costo de envío: S/ $costoEnvio");
  print("Total a pagar: S/ $totalPagar");
}