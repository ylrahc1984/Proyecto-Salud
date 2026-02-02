class SuplementoParenteral {
  // --- Ingresados por el usuario ---
  double solucion;
  double sg50;
  double proteinaExtra;
  double nacl4M;
  double kcl2M;
  double intralipid;
  // --- Parámetro adicional necesario para los cálculos ---
  double pesoPaciente;
  // <-- Nuevo campo
  String? tipoSolucionMadre;

  SuplementoParenteral({
    this.solucion = 0,
    this.sg50 = 0,
    this.proteinaExtra = 0,
    this.nacl4M = 0,
    this.kcl2M = 0,
    this.intralipid = 0,
    this.pesoPaciente = 0,
    this.tipoSolucionMadre,
  });

  //------------------------------------------------------------------
  // --- Cálculos individuales ---
  //------------------------------------------------------------------
  double get liquidoSolucion => solucion * pesoPaciente;
  double get liquidoSG50 => sg50;
  double get liquidoProteina => proteinaExtra * 10;
  double get liquidoNaCl => nacl4M;
  double get liquidoKCl => kcl2M;
  double get liquidoIL => (intralipid * pesoPaciente) / 0.2;
  //------------------------------------------------------------------
  // FIN => Cálculos individuales ---
  //------------------------------------------------------------------

  // --- Totales y porcentajes ---
  double get volumenTotal =>
      liquidoSolucion +
      liquidoSG50 +
      liquidoProteina +
      liquidoNaCl +
      liquidoKCl +
      liquidoIL;

  double get porcentajeLiqParenteral =>
      volumenTotal > 0 ? (volumenTotal / 1000) * 100 : 0;

  // --- Otros indicadores útiles ---
  double get glucosaPorKg => sg50 * 0.5;
  double get proteinaPorKg => proteinaExtra;

  // --- Map para depuración o exportación ---
  Map<String, dynamic> toMap() {
    return {
      'solucion': solucion,
      'sg50': sg50,
      'proteinaExtra': proteinaExtra,
      'nacl4M': nacl4M,
      'kcl2M': kcl2M,
      'intralipid': intralipid,
      'pesoPaciente': pesoPaciente,
      'liquidoSolucion': liquidoSolucion,
      'liquidoSG50': liquidoSG50,
      'liquidoProteina': liquidoProteina,
      'liquidoNaCl': liquidoNaCl,
      'liquidoKCl': liquidoKCl,
      'liquidoIL': liquidoIL,
      'volumenTotal': volumenTotal,
      'porcentajeLiqParenteral': porcentajeLiqParenteral,
      'glucosaPorKg': glucosaPorKg,
      'proteinaPorKg': proteinaPorKg,
      'tipoSolucionMadre': tipoSolucionMadre,
    };
  }

  @override
  String toString() {
    final map = toMap();
    return map.entries.map((e) => '${e.key}: ${e.value}').join('\n');
  }
}

 
/*class SuplementoParenteral {
  // --- Valores ingresados por el usuario ---
  double solucion;
  double sg50;
  double proteinaExtra;
  double nacl4M;
  double kcl2M;
  double intralipid;

  // --- Valores calculados automáticamente ---
  double get volumenTotal =>
      solucion + sg50 + proteinaExtra + nacl4M + kcl2M + intralipid;

  double get porcentajeLiqParenteral =>
      volumenTotal > 0 ? (volumenTotal / 1000) * 100 : 0;

  double get glucosaPorKg => sg50 * 0.5; // ejemplo de cálculo
  double get proteinaPorKg => proteinaExtra; // directamente proporcional

  // Constructor
  SuplementoParenteral({
    this.solucion = 0.0,
    this.sg50 = 0.0,
    this.proteinaExtra = 0.0,
    this.nacl4M = 0.0,
    this.kcl2M = 0.0,
    this.intralipid = 0.0,
  });

  // --- Métodos de utilidad ---

  Map<String, dynamic> toMap() {
    return {
      'solucion': solucion,
      'sg50': sg50,
      'proteinaExtra': proteinaExtra,
      'nacl4M': nacl4M,
      'kcl2M': kcl2M,
      'intralipid': intralipid,
      'volumenTotal': volumenTotal,
      'porcentajeLiqParenteral': porcentajeLiqParenteral,
      'glucosaPorKg': glucosaPorKg,
      'proteinaPorKg': proteinaPorKg,
    };
  }
}
*/