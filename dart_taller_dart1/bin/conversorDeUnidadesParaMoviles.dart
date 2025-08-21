import 'dart:io';

void main() {
  int opcion;

  do {
    print("\n📏 CONVERSOR DE UNIDADES");
    print("1. Temperatura (Celsius ↔ Fahrenheit)");
    print("2. Distancia (Metros ↔ Kilómetros ↔ Millas)");
    print("3. Peso (Gramos ↔ Kilogramos ↔ Libras)");
    print("4. Almacenamiento (KB ↔ MB ↔ GB)");
    print("5. Salir");
    stdout.write("Seleccione una opción: ");

    opcion = int.tryParse(stdin.readLineSync()!) ?? 0;

    switch (opcion) {
      case 1:
        convertirTemperatura();
        break;
      case 2:
        convertirDistancia();
        break;
      case 3:
        convertirPeso();
        break;
      case 4:
        convertirAlmacenamiento();
        break;
      case 5:
        print("👋 Saliendo del conversor. ¡Hasta luego!");
        break;
      default:
        print("⚠ Opción no válida, intente de nuevo.");
    }
  } while (opcion != 5);
}

void convertirTemperatura() {
  print("\n🌡 Conversor de Temperatura");
  stdout.write("Ingrese la temperatura: ");
  double valor = double.tryParse(stdin.readLineSync()!) ?? 0;

  print("1. Celsius a Fahrenheit");
  print("2. Fahrenheit a Celsius");
  stdout.write("Seleccione una opción: ");
  int tipo = int.tryParse(stdin.readLineSync()!) ?? 0;

  if (tipo == 1) {
    double fahrenheit = (valor * 9 / 5) + 32;
    print("$valor °C = ${fahrenheit.toStringAsFixed(2)} °F");
  } else if (tipo == 2) {
    double celsius = (valor - 32) * 5 / 9;
    print("$valor °F = ${celsius.toStringAsFixed(2)} °C");
  } else {
    print("⚠ Opción inválida.");
  }
}

void convertirDistancia() {
  print("\n📏 Conversor de Distancia");
  stdout.write("Ingrese la distancia: ");
  double valor = double.tryParse(stdin.readLineSync()!) ?? 0;

  print("1. Metros a Kilómetros");
  print("2. Kilómetros a Metros");
  print("3. Metros a Millas");
  print("4. Millas a Metros");
  stdout.write("Seleccione una opción: ");
  int tipo = int.tryParse(stdin.readLineSync()!) ?? 0;

  switch (tipo) {
    case 1:
      print("$valor m = ${(valor / 1000).toStringAsFixed(4)} km");
      break;
    case 2:
      print("$valor km = ${(valor * 1000).toStringAsFixed(2)} m");
      break;
    case 3:
      print("$valor m = ${(valor / 1609.34).toStringAsFixed(4)} mi");
      break;
    case 4:
      print("$valor mi = ${(valor * 1609.34).toStringAsFixed(2)} m");
      break;
    default:
      print("⚠ Opción inválida.");
  }
}

void convertirPeso() {
  print("\n⚖ Conversor de Peso");
  stdout.write("Ingrese el peso: ");
  double valor = double.tryParse(stdin.readLineSync()!) ?? 0;

  print("1. Gramos a Kilogramos");
  print("2. Kilogramos a Gramos");
  print("3. Gramos a Libras");
  print("4. Libras a Gramos");
  stdout.write("Seleccione una opción: ");
  int tipo = int.tryParse(stdin.readLineSync()!) ?? 0;

  switch (tipo) {
    case 1:
      print("$valor g = ${(valor / 1000).toStringAsFixed(4)} kg");
      break;
    case 2:
      print("$valor kg = ${(valor * 1000).toStringAsFixed(2)} g");
      break;
    case 3:
      print("$valor g = ${(valor / 453.592).toStringAsFixed(4)} lb");
      break;
    case 4:
      print("$valor lb = ${(valor * 453.592).toStringAsFixed(2)} g");
      break;
    default:
      print("⚠ Opción inválida.");
  }
}

void convertirAlmacenamiento() {
  print("\n💾 Conversor de Almacenamiento");
  stdout.write("Ingrese el tamaño: ");
  double valor = double.tryParse(stdin.readLineSync()!) ?? 0;

  print("1. KB a MB");
  print("2. MB a KB");
  print("3. MB a GB");
  print("4. GB a MB");
  stdout.write("Seleccione una opción: ");
  int tipo = int.tryParse(stdin.readLineSync()!) ?? 0;

  switch (tipo) {
    case 1:
      print("$valor KB = ${(valor / 1024).toStringAsFixed(4)} MB");
      break;
    case 2:
      print("$valor MB = ${(valor * 1024).toStringAsFixed(2)} KB");
      break;
    case 3:
      print("$valor MB = ${(valor / 1024).toStringAsFixed(4)} GB");
      break;
    case 4:
      print("$valor GB = ${(valor * 1024).toStringAsFixed(2)} MB");
      break;
    default:
      print("⚠ Opción inválida.");
  }
}