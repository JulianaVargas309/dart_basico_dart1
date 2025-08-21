import 'dart:io';

void main() {
  // Lista para almacenar los contactos (cada contacto es un mapa)
  List<Map<String, String>> contactos = [];

  // Ingresar información de 5 contactos
  print("📒 Registro de 5 contactos:");
  for (int i = 0; i < 5; i++) {
    print("\nContacto ${i + 1}:");
    stdout.write("Nombre: ");
    String nombre = stdin.readLineSync()!;
    stdout.write("Teléfono: ");
    String telefono = stdin.readLineSync()!;
    stdout.write("Email: ");
    String email = stdin.readLineSync()!;

    // Guardar en la lista como un mapa
    contactos.add({
      "nombre": nombre,
      "telefono": telefono,
      "email": email,
    });
  }

  // Mostrar todos los contactos
  print(" Lista de contactos registrados:");
  for (var contacto in contactos) {
    print("Nombre: ${contacto['nombre']}, Teléfono: ${contacto['telefono']}, Email: ${contacto['email']}");
  }

  // Buscar un contacto por nombre
  stdout.write("\n🔍 Ingrese el nombre del contacto a buscar: ");
  String nombreBuscado = stdin.readLineSync()!;
  bool encontrado = false;

  for (var contacto in contactos) {
    if (contacto['nombre']!.toLowerCase() == nombreBuscado.toLowerCase()) {
      print(" Contacto encontrado:");
      print("Nombre: ${contacto['nombre']}, Teléfono: ${contacto['telefono']}, Email: ${contacto['email']}");
      encontrado = true;
      break;
    }
  }

  if (!encontrado) {
    print(" No se encontró un contacto con el nombre '$nombreBuscado'.");
  }

  // Mostrar cuántos contactos hay registrados
  print(" Total de contactos registrados: ${contactos.length}");
}