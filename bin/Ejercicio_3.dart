import 'dart:io';

void main() {
  print('===== PROGRAMAS DE ESTUDIO =====');
  print('1. Desarrollo de Sistemas de Información');
  print('2. Enfermería Técnica');
  print('3. Contabilidad');
  print('4. Administración de Empresas');

  print('Seleccione el número de su programa:');
  int opcion = int.parse(stdin.readLineSync()!);

  String programa = '';
  double precioOriginal = 0;
  
  switch (opcion) {
    case 1:
      programa = 'Desarrollo de Sistemas de Información';
      precioOriginal = 180.0;
      break;
    case 2:
      programa = 'Enfermería Técnica';
      precioOriginal = 150.0;
      break;
    case 3:
      programa = 'Contabilidad';
      precioOriginal = 160.0;
      break;
    case 4:
      programa = 'Administración de Empresas';
      precioOriginal = 140.0;
      break;
    default:
      print('Opción no válida.');
      return;
  }

  print('¿Tiene descuento? (si/no):');
  String? tieneDescuento = stdin.readLineSync();

  double descuento = 0;

  if (tieneDescuento?.toLowerCase() == 'si') {
    descuento = precioOriginal * 0.10;
  }

  double totalPagar = precioOriginal - descuento;

  print('\n=== RESUMEN DE MATRÍCULA ===');
  print('Programa seleccionado: $programa');
  print('Precio original: S/ $precioOriginal');
  print('Descuento aplicado: S/ $descuento');
  print('Total a pagar: S/ $totalPagar');
}