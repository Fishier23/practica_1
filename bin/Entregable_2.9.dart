import 'dart:io';

void main() {
  // 1. Solicitar nombre del producto, precio unitario y cantidad
  print("Ingrese el nombre del producto:");
  String producto = stdin.readLineSync()!;

  print("Ingrese el precio unitario:");
  double precioUnitario = double.parse(stdin.readLineSync()!);

  print("Ingrese la cantidad de unidades compradas:");
  int cantidad = int.parse(stdin.readLineSync()!);

  // 2. Calcular subtotal, descuento del 5% y total final
  double subtotal = precioUnitario * cantidad;
  double descuento = subtotal * 0.05;
  double totalFinal = subtotal - descuento;

  // 3. Imprimir la boleta detallada en consola
  print("--- BOLETA DE VENTA ---");
  print("Producto: $producto");
  print("Precio unitario: S/ $precioUnitario");
  print("Cantidad: $cantidad");
  print("Subtotal: S/ $subtotal");
  print("Descuento (5%): S/ $descuento");
  print("Total a cobrar: S/ $totalFinal");
}