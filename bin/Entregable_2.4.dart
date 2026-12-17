import 'dart:io';

void main() {
  // 1. Solicitar horas trabajadas y costo por hora
  print("Ingrese las horas trabajadas en la semana:");
  double horasTrabajadas = double.parse(stdin.readLineSync()!);

  print("Ingrese el costo por hora:");
  double costoPorHora = double.parse(stdin.readLineSync()!);

  // 2. Calcular salario bruto, descuento (10%) y salario neto
  double salarioBruto = horasTrabajadas * costoPorHora;
  double descuento = salarioBruto * 0.10;
  double salarioNeto = salarioBruto - descuento;

  // 3. Mostrar los resultados en consola
  print("Salario bruto: S/ $salarioBruto");
  print("Descuento por seguro de salud (10%): S/ $descuento");
  print("Salario neto a pagar: S/ $salarioNeto");
}