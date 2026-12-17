import 'dart:io';

void main() {
  // 1. Mostrar el menú de programas de estudio
  print("===== PROGRAMAS DE ESTUDIO =====");
  print("1. Desarrollo de Sistemas de Información");
  print("2. Enfermería Técnica");
  print("3. Contabilidad");
  print("4. Administración de Empresas");
  print("Ingrese el número correspondiente a su programa:");
  int opcion = int.parse(stdin.readLineSync()!);

  String programa = "";
  double precioOriginal = 0;

  // 2. Seleccionar el programa con switch
  switch (opcion) {
    case 1:
      programa = "Desarrollo de Sistemas de Información";
      precioOriginal = 180;
      break;
    case 2:
      programa = "Enfermería Técnica";
      precioOriginal = 150;
      break;
    case 3:
      programa = "Contabilidad";
      precioOriginal = 160;
      break;
    case 4:
      programa = "Administración de Empresas";
      precioOriginal = 140;
      break;
    default:
      print("Opción no válida.");
      return; // Finaliza el programa si la opción no es de 1 a 4
  }

  // 3. Preguntar por descuento y calcular con if
  print("¿Tiene descuento? (si/no):");
  String respuestaDescuento = stdin.readLineSync()!;

  double descuento = 0;
  if (respuestaDescuento.toLowerCase() == "si") {
    descuento = precioOriginal * 0.10;
  }

  double totalPagar = precioOriginal - descuento;

  // 4. Mostrar resultados
  print("Programa seleccionado: $programa");
  print("Precio original: S/ $precioOriginal");
  print("Descuento aplicado: S/ $descuento");
  print("Total a pagar: S/ $totalPagar");
}