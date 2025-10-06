class RecetaParenteralFinal {
  
  final String tipoSolucion;
  final double volumenSolucion;
  final double sg50;
  final double proteinaExtra;
  final double nacl4M;
  final double kcl2M;
  final double intralipidGramos;
  final double intralipidCC;

  RecetaParenteralFinal({
    required this.tipoSolucion,
    required this.volumenSolucion,
    required this.sg50,
    required this.proteinaExtra,
    required this.nacl4M,
    required this.kcl2M,
    required this.intralipidGramos,
    required this.intralipidCC,
  });

  String get recetaTexto => 
      '$tipoSolucion ${volumenSolucion.toStringAsFixed(1)} cc + '
      'SG 50% ${sg50.toStringAsFixed(1)} cc + '
      'Proteína extra ${proteinaExtra.toStringAsFixed(1)} g + '
      'NACL 4M ${nacl4M.toStringAsFixed(1)} cc + '
      'KCL 2M ${kcl2M.toStringAsFixed(1)} cc + '
      'Intralipid ${intralipidCC.toStringAsFixed(1)} cc';
}
