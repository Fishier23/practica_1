import 'dart:io';

void main() {
  // 1. Solicitar el apodo o nickname (puede ser nulo)
  print("Ingrese su apodo o nickname (o presione Enter para entrar como invitado):");
  String? entrada = stdin.readLineSync();

  // 2. Si el usuario presiona Enter, readLineSync() devuelve "" (texto vacío), no null.
  //    Lo convertimos a null si está vacío para poder usar el operador ??
  String? nickname = (entrada != null && entrada.trim().isNotEmpty) ? entrada.trim() : null;

  // 3. Aplicar el operador de coalescencia nula (??) para asignar "Invitado_01"
  String usuarioFinal = nickname ?? "Invitado_01";

  // 4. Mostrar el mensaje de bienvenida
  print("¡Bienvenido a la plataforma web, $usuarioFinal!");
}