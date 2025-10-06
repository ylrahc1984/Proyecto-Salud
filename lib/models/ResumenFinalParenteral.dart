class ResumenFinalParenteral {
  final double formulaLactea;
  final double liquidoInicial;
  final double liquidoNuevo;
  final double glucosaInicial;
  final double glucosaNueva;
  final double caloriasParenteral;
  final double caloriasFormula;
  final double pesoPaciente;
  final double liquidoTotal;
  final double glucosaMgKgMin;
  final double relacionProteinaCalorias;
  final double caloriasTotales;

  ResumenFinalParenteral({
    required this.formulaLactea,
    required this.liquidoInicial,
    required this.liquidoNuevo,
    required this.glucosaInicial,
    required this.glucosaNueva,
    required this.caloriasParenteral,
    required this.caloriasFormula,
    required this.pesoPaciente,
    required this.liquidoTotal,
    required this.glucosaMgKgMin,
    required this.relacionProteinaCalorias,
    required this.caloriasTotales,
  });

  // Total líquidos: suma de todas las fuentes (medicamentos + fórmula + parenteral)
  

  // Glucosa en mg/kg/min: usando glucosaNueva (mg/ml) * volumen (ml) / peso / tiempo
  /*
  double get glucosaMgKgMin {
    // suposición: glucosaNueva en g/L → convertir a mg/ml
    // este valor se adaptará si ya viene en mg/ml
    final glucosaMgMl = glucosaNueva * 1000; // de g/ml a mg/ml
    final volumenMlDia = liquidoNuevo * pesoPaciente; // cc/kg * kg = ml/día
    final glucosaTotalDia = glucosaMgMl * volumenMlDia;
    return glucosaTotalDia / (pesoPaciente * 1440); // minutos por día
  } 

  // Relación proteína / calorías
  double get relacionProteinaCalorias {
    final proteinas = glucosaNueva; // esto se ajustará si se tiene valor específico
    final totalCal = caloriasTotales;
    if (totalCal == 0) return 0;
    return (proteinas / totalCal) * 100;
  }
  */
  // Calorías totales


}
