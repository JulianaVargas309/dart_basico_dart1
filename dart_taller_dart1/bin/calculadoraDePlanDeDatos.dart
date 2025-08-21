import 'dart:io';

class PlanDatos {
  String nombre;
  double gbIncluidos;
  double costoMensual;
  double costoPorGbExtra;

  PlanDatos(this.nombre, this.gbIncluidos, this.costoMensual, this.costoPorGbExtra);

  double calcularCosto(double consumoGb) {
    if (consumoGb <= gbIncluidos) {
      return costoMensual;
    } else {
      double gbExtra = consumoGb - gbIncluidos;
      return costoMensual + (gbExtra * costoPorGbExtra);
    }
  }

  void mostrarInfo() {
    print(" $nombre | Incluye: $gbIncluidos GB | Mensual: \$${costoMensual.toStringAsFixed(2)} | Extra: \$${costoPorGbExtra.toStringAsFixed(2)}/GB");
  }
}

void main() {
  // Lista de planes disponibles
  List<PlanDatos> planes = [
    PlanDatos("Plan Básico", 5, 20.0, 5.0),
    PlanDatos("Plan Medio", 10, 35.0, 4.0),
    PlanDatos("Plan Premium", 20, 50.0, 3.0),
  ];

  print(" COMPARADOR DE PLANES DE DATOS MÓVILES\n");

  // Mostrar los planes
  print("Planes disponibles:");
  planes.forEach((plan) => plan.mostrarInfo());

  // Solicitar consumo del usuario
  stdout.write("\nIngrese su consumo promedio mensual (en GB): ");
  double consumo = double.tryParse(stdin.readLineSync()!) ?? 0;

  // Calcular costos para cada plan
  PlanDatos mejorPlan = planes.first;
  double menorCosto = mejorPlan.calcularCosto(consumo);

  for (var plan in planes) {
    double costo = plan.calcularCosto(consumo);
    print(" Costo con ${plan.nombre}: \$${costo.toStringAsFixed(2)}");

    if (costo < menorCosto) {
      menorCosto = costo;
      mejorPlan = plan;
    }
  }

  // Mostrar recomendación
  print("\n El mejor plan para ti es: ${mejorPlan.nombre}");
  print("Costo estimado mensual: \$${menorCosto.toStringAsFixed(2)}");
}