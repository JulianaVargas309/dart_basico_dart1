import 'dart:io';

void main() {
  print("SISTEMA DE REGISTRO DE USUARIO\n");

  // Nombre de usuario
  stdout.write("Ingrese su nombre de usuario: ");
  String usuario = stdin.readLineSync()!;

  // Contraseña (debe tener mínimo 8 caracteres)
  String contrasena;
  while (true) {
    stdout.write("Ingrese su contraseña (mínimo 8 caracteres): ");
    contrasena = stdin.readLineSync()!;
    if (contrasena.length >= 8) {
      break;
    } else {
      print("⚠ La contraseña debe tener al menos 8 caracteres.");
    }
  }

  // Email (debe contener "@")
  String email;
  while (true) {
    stdout.write("Ingrese su email: ");
    email = stdin.readLineSync()!;
    if (email.contains("@")) {
      break;
    } else {
      print("⚠ El email debe contener '@'.");
    }
  }

  // Edad (mayor de 13 años)
  int edad;
  while (true) {
    stdout.write("Ingrese su edad: ");
    edad = int.tryParse(stdin.readLineSync()!) ?? 0;
    if (edad > 13) {
      break;
    } else {
      print("⚠ Debe tener más de 13 años para registrarse.");
    }
  }

  // Teléfono (10 dígitos)
  String telefono;
  while (true) {
    stdout.write("Ingrese su número de teléfono (10 dígitos): ");
    telefono = stdin.readLineSync()!;
    if (telefono.length == 10 && int.tryParse(telefono) != null) {
      break;
    } else {
      print("⚠ El número de teléfono debe tener exactamente 10 dígitos numéricos.");
    }
  }

  // Registro exitoso
  print("\n✅ REGISTRO COMPLETADO CON ÉXITO");
  print("Usuario: $usuario");
  print("Email: $email");
  print("Edad: $edad años");
  print("Teléfono: $telefono");
}