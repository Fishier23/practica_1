import 'dart:io';

void main() {
  List<String> productos = [
    "Laptop",
    "Mouse",
    "Teclado",
    "Monitor",
    "Impresora"
  ];

  print('--- LISTA DE PRODUCTOS ---');
  for (int i = 0; i < productos.length; i++) {
    print('${i + 1}. ${productos[i]}');
  }

  stdout.write('\nIngrese el nombre de un nuevo producto: ');
  String nuevoProducto = stdin.readLineSync()!;

  productos.add(nuevoProducto);

  print('\n--- LISTA ACTUALIZADA ---');
  for (int i = 0; i < productos.length; i++) {
    print('${i + 1}. ${productos[i]}');
  }

  print('\nCantidad total de productos: ${productos.length}');

}