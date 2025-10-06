class ComponenteNutricional {
  final String nombre;
  double solucionMadre;
  double solucionExtra;
  double formula;
  double aumentoManual;

  ComponenteNutricional({
    required this.nombre,
    this.solucionMadre = 0,
    this.solucionExtra = 0,
    this.formula = 0,
    this.aumentoManual = 0,
  });

  double get totalParenteral => solucionMadre + solucionExtra;
  double get totalParenteralMasFormula => totalParenteral + formula;
  double get totalConAumento => totalParenteral + aumentoManual;
  double get totalConAumentoMasFormula => totalConAumento + formula;
}