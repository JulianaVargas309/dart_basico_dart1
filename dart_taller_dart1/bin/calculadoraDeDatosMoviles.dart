import 'dart:io';

void main() {
  const int planMensualMB = 2048; // 2 GB en MB
  const int diasMes = 30;

  // Aqui solicita los datos consumidos en MB durante una semana
  stdout.write("Ingrese la cantidad total de datos consumidos en la última semana (MB): ");
  double datosSemana = double.parse(stdin.readLineSync()!);

  // Calcula el promedio diario
  double promedioDiario = datosSemana / 7;

  // Calcula el consumo mensual estimado
  double consumoMensualEstimado = promedioDiario * diasMes;

  // Determina si excede el plan de 2 GB
  bool excedePlan = consumoMensualEstimado > planMensualMB;

  // Calcular los días que le quedarían si mantiene el consumo
  double diasDisponibles = planMensualMB / promedioDiario;

  // Mostrar resultados
  print("\n📊 RESULTADOS:");
  print("Promedio diario de consumo: ${promedioDiario.toStringAsFixed(2)} MB");
  print("Consumo mensual estimado: ${consumoMensualEstimado.toStringAsFixed(2)} MB");

  if (excedePlan) {
    print("⚠ Atención: Su consumo estimado EXCEDE el plan mensual de 2 GB.");
  } else {
    print("Su consumo estimado está dentro del límite de su plan mensual.");
  }

  print("Días estimados de uso antes de agotar el plan: ${diasDisponibles.toStringAsFixed(0)} días");
}