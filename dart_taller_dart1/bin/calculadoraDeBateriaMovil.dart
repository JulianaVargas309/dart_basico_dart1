import 'dart:io';

void main() {
  // Solicitar datos al usuario
  stdout.write("Ingrese el porcentaje actual de batería (0-100): ");
  double porcentajeBateria = double.parse(stdin.readLineSync()!);

  stdout.write("Ingrese las horas promedio de uso diario con batería completa: ");
  double horasUsoPromedio = double.parse(stdin.readLineSync()!);

  // Calcular horas restantes según el porcentaje actual
  double horasRestantes = (porcentajeBateria / 100) * horasUsoPromedio;

  // Mostrar horas sin ahorro
  print(" Duración estimada SIN modo de ahorro: ${horasRestantes.toStringAsFixed(2)} horas");

  // Opciones de modo de ahorro
  print("\nSeleccione un modo de ahorro de energía:");
  print("1. Bajo (10% más duración)");
  print("2. Medio (20% más duración)");
  print("3. Alto (30% más duración)");
  stdout.write("Opción: ");
  int opcion = int.parse(stdin.readLineSync()!);

  double factorAhorro = 1.0;

  switch (opcion) {
    case 1:
      factorAhorro = 1.10; // +10%
      break;
    case 2:
      factorAhorro = 1.20; // +20%
      break;
    case 3:
      factorAhorro = 1.30; // +30%
      break;
    default:
      print(" Opción no válida, se usará duración normal.");
  }

  // Calcular duración con ahorro
  double horasConAhorro = horasRestantes * factorAhorro;

  // Mostrar resultado
  print(" RESULTADOS:");
  print("Horas restantes sin ahorro: ${horasRestantes.toStringAsFixed(2)} horas");
  print("Horas restantes con ahorro: ${horasConAhorro.toStringAsFixed(2)} horas");
}