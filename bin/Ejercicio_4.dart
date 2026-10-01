import 'dart:io';

void main() {
  print('===================================');
  print('=== CÁLCULO DE COSTO DE ENVÍO ===');
  print('=' * 35 );

  print('Ingrese el monto total de la compra:');
  double montoCompra = double.parse(stdin.readLineSync()!);

  print('\n===== ZONA DE ENTREGA =====');
  print('1. Zona urbana');
  print('2. Zona periférica');
  print('3. Zona rural');

  print('Seleccione el número de la zona de entrega:');
  int zona = int.parse(stdin.readLineSync()!);

  double costoEnvio = 0;
  String estadoZona = '';

  if (montoCompra >= 200 && (zona >= 1 && zona <= 3)) {
    costoEnvio = 0.0;
    estadoZona = 'Zona válida';
  } else if (zona == 1) {
    costoEnvio = 8.0;
    estadoZona = 'Zona válida';
  } else if (zona == 2) {
    costoEnvio = 15.0;
    estadoZona = 'Zona válida';
  } else if (zona == 3) {
    costoEnvio = 25.0;
    estadoZona = 'Zona válida';
  } else {
    costoEnvio = 0.0;
    estadoZona = 'Zona de entrega no válida';
  }

  double totalPagar = montoCompra + costoEnvio;

  print('\n=== RESUMEN DE LA COMPRA ===');
  print('Monto de compra: S/ $montoCompra');
  print('Costo de envío: S/ $costoEnvio');
  print('Total a pagar: S/ $totalPagar');
  print('Estado: $estadoZona');
}