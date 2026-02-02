import 'package:proyecto_salud/models/DatosParenterales.dart';
import 'package:proyecto_salud/models/RecetaParenteralFinal.dart';
import 'package:proyecto_salud/models/ResumenFinalParenteral.dart';
import 'package:proyecto_salud/models/suplemento_parenteral.dart';

class ResultadosParenterales {
  final DatosParenterales datos;
  final SuplementoParenteral suplemento;
  final String solucionSeleccionada;
  final Map<String, Map<String, double>> soluciones;
  final Map<String, double> ajustesManuales;

  ResultadosParenterales({
    required this.datos,
    required this.suplemento,
    required this.solucionSeleccionada,
    required this.soluciones,
    this.ajustesManuales = const {},
  });

  Map<String, double> get detalleSolucionMadre =>
      soluciones[suplemento.tipoSolucionMadre] ?? {};

  double get CHOMadreOriginal => detalleSolucionMadre['CHO (gr)'] ?? 0;
  double get KcalOriginal => detalleSolucionMadre['Kcal'] ?? 0;

  //------------------------------------------------------------------
  //  1 - Solución Madre
  //------------------------------------------------------------------
  // CHO
  double get choMadre {
    final concentracionCHO = detalleSolucionMadre['CHO (gr)'] ?? 0;
    return suplemento.liquidoSolucion *
        concentracionCHO /
        suplemento.pesoPaciente;
  }

  // PROT
  double get protMadre {
    final concentracionPROT = detalleSolucionMadre['PROT. (GR)'] ?? 0;
    return suplemento.liquidoSolucion *
        concentracionPROT /
        suplemento.pesoPaciente;
  }

  // LIP
  double get lipMadre {
    return 0;
  }

  // SODIO
  double get sodioMadre {
    final concentracion = detalleSolucionMadre['NA++ (mEq)'] ?? 0;
    return suplemento.liquidoSolucion * concentracion / suplemento.pesoPaciente;
  }

  // POTASIO
  double get potasioMadre {
    final concentracion = detalleSolucionMadre['K+ (mEq)'] ?? 0;
    return suplemento.liquidoSolucion * concentracion / suplemento.pesoPaciente;
  }

  // CLORO
  double get cloroMadre {
    final concentracion = detalleSolucionMadre['Cl- (mEq)'] ?? 0;
    return suplemento.liquidoSolucion * concentracion / suplemento.pesoPaciente;
  }

  // CALCIO
  double get calcioMadre {
    final concentracion = detalleSolucionMadre['Ca++ (mg)'] ?? 0;
    return suplemento.liquidoSolucion * concentracion / suplemento.pesoPaciente;
  }

  // FÓSFORO
  double get fosforoMadre {
    final concentracion = detalleSolucionMadre['P- (mEq)'] ?? 0;
    return suplemento.liquidoSolucion * concentracion / suplemento.pesoPaciente;
  }

  // MAGNESIO
  double get magnesioMadre {
    final concentracion = detalleSolucionMadre['Mg++ (mEq)'] ?? 0;
    return suplemento.liquidoSolucion * concentracion / suplemento.pesoPaciente;
  }

  // ZINC
  double get zincMadre {
    final concentracion = detalleSolucionMadre['Zn (ug)'] ?? 0;
    return suplemento.liquidoSolucion * concentracion / suplemento.pesoPaciente;
  }

  // COBRE
  double get cobreMadre {
    final concentracion = detalleSolucionMadre['Cu (ug)'] ?? 0;
    return suplemento.liquidoSolucion * concentracion / suplemento.pesoPaciente;
  }

  // YODO
  double get yodoMadre {
    final concentracion = detalleSolucionMadre['I (ug)'] ?? 0;
    return suplemento.liquidoSolucion * concentracion / suplemento.pesoPaciente;
  }

  // CROMO
  double get cromoMadre {
    final concentracion = detalleSolucionMadre['Cr (ug)'] ?? 0;
    return suplemento.liquidoSolucion * concentracion / suplemento.pesoPaciente;
  }

  // MOLIBDENO
  double get molibdenoMadre {
    final concentracion = detalleSolucionMadre['Mvi (ml)'] ?? 0;
    return suplemento.liquidoSolucion * concentracion / suplemento.pesoPaciente;
  }

  // HEPARINA
  double get heparinaMadre {
    final concentracion = detalleSolucionMadre['Heparina'] ?? 0;
    return suplemento.liquidoSolucion * concentracion / suplemento.pesoPaciente;
  }

  // KCAL
  double get kcalMadre {
    // final concentracion = detalleSolucionMadre['Kcal'] ?? 0;
    // return suplemento.liquidoSolucion * concentracion / suplemento.pesoPaciente;
    final concentracion = choMadre * 4 + protMadre * 4 + lipMadre * 9;
    return concentracion;
  }
  //------------------------------------------------------------------
  // FIN => SOLUCIÓN MADRE
  //------------------------------------------------------------------

  //------------------------------------------------------------------
  // 2 - Solución Extra
  //------------------------------------------------------------------
  double get choExtra => suplemento.sg50;
  double get protExtra => suplemento.proteinaExtra;
  double get lipExtra => suplemento.intralipid;
  double get sodExtra => suplemento.nacl4M;
  double get potExtra => suplemento.kcl2M;
  double get kcalExtra => (choExtra * 4) + (protExtra * 4) + (lipExtra * 9);
  //------------------------------------------------------------------
  // FIN => SUPLEMENTOS EXTRAS
  //------------------------------------------------------------------

  //------------------------------------------------------------------
  // 3 - Fórmula
  //------------------------------------------------------------------
  double get choFormula =>
      datos.totalVolumen * 0.075 / suplemento.pesoPaciente; // 7.5% de CHO
  double get protFormula =>
      datos.totalVolumen * 0.021 / suplemento.pesoPaciente; // 4% de PROT
  double get lipFormula =>
      datos.totalVolumen * 0.042 / suplemento.pesoPaciente; // 2% de LIP
  double get naclFormula =>
      datos.totalVolumen * 0.0106 / suplemento.pesoPaciente; // 1.5% de NaCl
  double get kclFormula =>
      datos.totalVolumen * 0.0276 / suplemento.pesoPaciente; // 0.3% de KCl

  double get kcalFormula {
    final choCal = choFormula * 4;
    final protCal = protFormula * 4;
    final lipCal = lipFormula * 9;
    return choCal + protCal + lipCal;
  }
  //------------------------------------------------------------------
  // FIN => Fórmulas
  //------------------------------------------------------------------

  //------------------------------------------------------------------
  // 5 - Total Parenteral BASE
  //------------------------------------------------------------------
  double get choTotal => choMadre + suplemento.sg50;
  double get protTotal => protMadre + suplemento.proteinaExtra;
  double get lipTotal => suplemento.intralipid;
  double get sodTotal => sodioMadre + suplemento.nacl4M;
  double get potTotal => potasioMadre + suplemento.kcl2M;
  double get clTotal => cloroMadre; // Cloro no tiene suplemento extra
  double get caTotal => calcioMadre; // Calcio no tiene suplemento extra
  double get pTotal => fosforoMadre; // Fósforo no tiene suplemento extra
  double get mgTotal => magnesioMadre; // Magnesio no tiene suplemento
  double get znTotal => zincMadre; // Zinc no tiene suplemento extra
  double get cuTotal => cobreMadre; // Cobre no tiene suplemento extra
  double get iTotal => yodoMadre; // Yodo no tiene suplemento extra
  double get crTotal => cromoMadre; // Cromo no tiene suplemento extra
  double get moTotal => molibdenoMadre; // Molibdeno no tiene suplemento extra
  double get heparinaTotal => heparinaMadre; // Heparina no
  double get kcalTotalP => kcalMadre; // Kcal no tiene suplemento extra
  //------------------------------------------------------------------
  // FIN => Totales Parenteral Base
  //------------------------------------------------------------------

  //------------------------------------------------------------------
  // 4 - Total Parenteral + Fla (si hay fórmula láctea que agregue volumen)
  //------------------------------------------------------------------
  double get choTotalFla => choTotal + choFormula;
  double get protTotalFla => protTotal + protFormula;
  double get lipTotalFla => lipTotal + lipFormula;
  double get sodTotalFla => sodTotal + naclFormula;
  double get potTotalFla => potTotal + kclFormula;
  //------------------------------------------------------------------
  // FIN => Total Parenteral + Fla (si hay fórmula láctea que agregue volumen)
  //------------------------------------------------------------------

  // Líquidos (si estos se calculan con peso u otros campos del modelo)
  double get liquidoSolucion => suplemento.solucion * suplemento.pesoPaciente;
  double get liquidoSG50 => suplemento.sg50 * suplemento.pesoPaciente;
  double get liquidoTotal => liquidoSolucion + liquidoSG50; // y otros si aplica

  //------------------------------------------------------------------
  // 0 - Total Aumento Parenteral
  //------------------------------------------------------------------
  double get choTotalAumentado => choMadre + suplemento.sg50;
  double get protTotalAumentado => protMadre + suplemento.proteinaExtra;
  double get lipTotalAumentado => suplemento.intralipid;
  double get sodTotalAumentado => sodioMadre + suplemento.nacl4M;
  double get potTotalAumentado => potasioMadre + suplemento.kcl2M;
  double get kcalTotalAumentado => kcalMadre + kcalExtra;

  //------------------------------------------------------------------
  // 6 - Total Aumento + Fla
  //------------------------------------------------------------------
  double get choTotalFlaAumentado => choTotalAumentado + choFormula;
  double get protTotalFlaAumentado => protTotalAumentado + protFormula;
  double get lipTotalFlaAumentado => lipTotalAumentado + lipFormula;
  double get sodTotalFlaAumentado => sodTotalAumentado + naclFormula;
  double get potTotalFlaAumentado => potTotalAumentado + kclFormula;
  double get clTotalAumentado => cloroMadre;
  double get caTotalAumentado => calcioMadre;
  double get pTotalAumentado => fosforoMadre;
  double get mgTotalAumentado => magnesioMadre;
  double get znTotalAumentado => zincMadre;
  double get cuTotalAumentado => cobreMadre;
  double get iTotalAumentado => yodoMadre;
  double get crTotalAumentado => cromoMadre;
  double get moTotalAumentado => molibdenoMadre;
  double get heparinaTotalAumentado => heparinaMadre;
  double get kcalTotalPAumentado => kcalTotalAumentado + kcalFormula;
  //------------------------------------------------------------------
  // FIN =>  Total Aumento + Fla
  //------------------------------------------------------------------

  //------------------------------------------------------------------
  // Calculos Liq. NUEVA SOLcion Madre
  //------------------------------------------------------------------
  double get solucionNuevoLiquido => suplemento.liquidoSolucion;
  double get sg50NuevoLiquido =>
      (suplemento.sg50 * suplemento.pesoPaciente) * 2;
  double get proteinaNuevoLiquido =>
      (suplemento.proteinaExtra * suplemento.pesoPaciente) * 10;
  double get naClNuevoLiquido =>
      (suplemento.nacl4M * suplemento.pesoPaciente) / 4;
  double get kClNuevoLiquido =>
      (suplemento.kcl2M * suplemento.pesoPaciente) / 2;
  double get intralipidNuevoLiquido =>
      ((suplemento.liquidoIL * suplemento.pesoPaciente) / 0.2);
  //------------------------------------------------------------------
  // FIN => Calculos Liq. NUEVA SOLcion Madre
  //------------------------------------------------------------------

  // Total Líquidos NUEVA SOLución Madre
  double get liquidoTotalNuevo =>
      solucionNuevoLiquido +
      sg50NuevoLiquido +
      proteinaNuevoLiquido +
      naClNuevoLiquido +
      kClNuevoLiquido +
      intralipidNuevoLiquido;

  //CALORIAS Parenteral
  double get choCalParenteral => (choTotalAumentado * 4);
  double get proCalParenteral => (protTotalAumentado * 4);
  double get lipCalParenteral => (lipTotalAumentado * 9);
  double get kcalParenteralTotal =>
      choCalParenteral + proCalParenteral + lipCalParenteral;

  //Calorías Parenterla + Fla
  double get choCalParenteralFla => (choTotalFlaAumentado * 4);
  double get proCalParenteralFla => (protTotalFlaAumentado * 4);
  double get lipCalParenteralFla => (lipTotalFlaAumentado * 9);
  double get kcalParenteralFlaTotal =>
      choCalParenteralFla + proCalParenteralFla + lipCalParenteralFla;

  //PROT IDEAL
  double get proIdeal => (choCalParenteral + lipCalParenteral) / 25;

  // Resumen final de líquidos
  ResumenFinalParenteral get resumenFinal {
    print('datos.formulaLactea: ${datos.formulaLactea} ');

    return ResumenFinalParenteral(
      formulaLactea: datos.formulaLactea,

      // Líquidos calculados
      liquidoInicial: suplemento.volumenTotal / suplemento.pesoPaciente,
      liquidoNuevo: liquidoTotalNuevo / suplemento.pesoPaciente,
      liquidoTotal:
          (liquidoTotalNuevo / suplemento.pesoPaciente) +
          datos.formulaLactea +
          datos.infusionContinua +
          datos.medicamentosIV,
      glucosaMgKgMin:
          (((solucionNuevoLiquido * CHOMadreOriginal) / 1.44) /
              suplemento.pesoPaciente) +
          ((sg50NuevoLiquido * 0.5) / 1.44) / suplemento.pesoPaciente,

      // Calorías calculadas
      glucosaInicial:
          (((solucionNuevoLiquido * CHOMadreOriginal) +
                  (suplemento.sg50 * 0.5)) *
              100) /
          (suplemento.volumenTotal - suplemento.liquidoIL),
      glucosaNueva:
          (((solucionNuevoLiquido * CHOMadreOriginal) +
                  (sg50NuevoLiquido * 0.5)) *
              100) /
          (liquidoTotalNuevo - intralipidNuevoLiquido),
      relacionProteinaCalorias:
          (choCalParenteral + lipCalParenteral) / protTotalAumentado,

      // Minerales y otros
      caloriasParenteral: kcalTotalAumentado,
      caloriasFormula: kcalFormula,
      //  datos
      //      .caloriasPorKgDia, // Asumiendo que la fórmula es en L y queremos kcal
      pesoPaciente: suplemento.pesoPaciente,
      caloriasTotales: kcalTotalAumentado + kcalFormula,

      // kcalParenteralTotal + datos.caloriasPorKgDia, // Total de calorías
    );
  }

  // Receta final
  // Aquí se construye la receta final con los datos calculados
  RecetaParenteralFinal get recetaFinal {
    final tipoSolucion = suplemento.tipoSolucionMadre;
    final volumenSolucion = suplemento.liquidoSolucion;
    final sg50 = sg50NuevoLiquido;
    final proteinaExtra = proteinaNuevoLiquido;
    final nacl4M = naClNuevoLiquido;
    final kcl2M = kClNuevoLiquido;

    final intralipidGramos = lipTotalAumentado; // Suponiendo Intralipid 20%

    final intralipidCC = intralipidGramos / 0.2; // Suponiendo Intralipid 20%

    final recetaTexto =
        'Solución $tipoSolucion ${volumenSolucion.toStringAsFixed(1)} cc + '
        'SG 50% ${sg50.toStringAsFixed(1)} cc + '
        'Proteína extra ${proteinaExtra.toStringAsFixed(1)} g + '
        'NaCl 4M ${nacl4M.toStringAsFixed(1)} cc + '
        'KCl 2M ${kcl2M.toStringAsFixed(1)} cc + '
        'Intralipid ${intralipidCC.toStringAsFixed(1)} cc';

    return RecetaParenteralFinal(
      tipoSolucion: tipoSolucion ?? 'Solución Madre',
      volumenSolucion: volumenSolucion,
      sg50: sg50,
      proteinaExtra: proteinaExtra,
      nacl4M: nacl4M,
      kcl2M: kcl2M,
      intralipidGramos: intralipidGramos,
      intralipidCC: intralipidCC,
    );
  }
}
