import 'dart:io';

void main() {
  double saldo = 500.0;
  int opcion = 0;

  while (opcion != 4) {
    print('=============================');
    print('===== CAJERO AUTOMÁTICO =====');
    print('   Saldo Actual S/. $saldo');
    print('=============================');
    print('1. Consultar saldo');
    print('2. Retirar dinero');
    print('3. Depositar dinero');
    print('4. Salir');
    stdout.write('Seleccione una opción: ');
    
    opcion = int.parse(stdin.readLineSync()!);

    switch (opcion) {
      case 1:
        print('Su saldo disponible es: S/ $saldo');
        break;

      case 2:
        stdout.write('Ingrese el monto a retirar: S/ ');
        double retiro = double.parse(stdin.readLineSync()!);

        if (retiro > saldo) {
          print('Error: Fondos insuficientes. No puede retirar un monto mayor a su saldo.');
        } else if (retiro <= 0) {
          print('Error: El monto a retirar debe ser mayor que cero.');
        } else {
          saldo -= retiro;
          print('Operación realizada con éxito. Retiró: S/ $retiro');
        }
        break;

      case 3:
        stdout.write('Ingrese el monto a depositar: S/ ');
        double deposito = double.parse(stdin.readLineSync()!);

        if (deposito > 0) {
          saldo += deposito;
          print('Operación realizada con éxito. Depositó: S/ $deposito');
        } else {
          print('Error: El monto a depositar debe ser mayor que cero.');
        }
        break;

      case 4:
        print('Gracias por usar nuestro servicio.');
        break;

      default:
        print('Opción no válida. Intente de nuevo.');
    }
  }

  print('iestph');
}