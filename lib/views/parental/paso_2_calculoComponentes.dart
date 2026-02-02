import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:proyecto_salud/models/DatosParenterales.dart';
import 'package:proyecto_salud/models/RecetaParenteralFinal.dart';
import 'package:proyecto_salud/models/ResultadosParenterales.dart';
import 'package:proyecto_salud/models/ResumenFinalParenteral.dart';
import 'package:proyecto_salud/models/suplemento_parenteral.dart';

import 'package:proyecto_salud/views/parental/paso_1_solucion_madre.dart'
    as paso1;
import 'package:proyecto_salud/views/parental/paso_2_calculoComponentes.dart'
    as paso2;
import 'package:proyecto_salud/views/parental/paso_5_componentes.dart' as paso3;
import 'package:proyecto_salud/views/parental/paso_3_resumen_liquidos.dart'
    as paso4;
import 'package:proyecto_salud/views/parental/paso_4_receta_final.dart'
    as paso5;

class ParenteralMainPage extends StatefulWidget {
  final DatosParenterales datos;
  const ParenteralMainPage({super.key, required this.datos});

  @override
  State<ParenteralMainPage> createState() => _ParenteralMainPageState();
}

class _ParenteralMainPageState extends State<ParenteralMainPage> {
  final PageController _pageController = PageController();
  late final SuplementoParenteral suplemento;
  late ResultadosParenterales resultados;
  late final ResumenFinalParenteral resumenFinal;
  late final RecetaParenteralFinal receta;

  final int totalPaginas = 5;

  late String solucionSeleccionada;

  int _currentPage = 0;

  //Soluciones parenterales disponibles - Madres
  final Map<String, Map<String, double>> soluciones = {
    'P5': {
      'CHO (gr)': 0.05,
      'PROT. (GR)': 0.02,
      'NA++ (mEq)': 0.02,
      'K+ (mEq)': 0.02,
      'Cl- (mEq)': 0.04,
      'Ca++ (mg)': 0.01,
      'P- (mEq)': 0.0075,
      'Mg++ (mEq)': 0.003,
      'Zn (ug)': 1.5,
      'Cu (ug)': 0.5,
      'I (ug)': 0.028,
      'Cr (ug)': 0.005,
      'Mvi (ml)': 0.001,
      'Heparina': 1.0,
      'Kcal': 0.24,
    },
    'P10': {
      'CHO (gr)': 0.1,
      'PROT. (GR)': 0.02,
      'NA++ (mEq)': 0.02,
      'K+ (mEq)': 0.02,
      'Cl- (mEq)': 0.04,
      'Ca++ (mg)': 0.01,
      'P- (mEq)': 0.0075,
      'Mg++ (mEq)': 0.003,
      'Zn (ug)': 1.5,
      'Cu (ug)': 0.5,
      'I (ug)': 0.028,
      'Cr (ug)': 0.005,
      'Mvi (ml)': 0.001,
      'Heparina': 1.0,
      'Kcal': 0.48,
    },
    'P15': {
      'CHO (gr)': 0.15,
      'PROT. (GR)': 0.025,
      'NA++ (mEq)': 0.02,
      'K+ (mEq)': 0.02,
      'Cl- (mEq)': 0.05,
      'Ca++ (mg)': 0.0075,
      'P- (mEq)': 0.01,
      'Mg++ (mEq)': 0.003,
      'Zn (ug)': 1.0,
      'Cu (ug)': 0.5,
      'I (ug)': 0.028,
      'Cr (ug)': 0.005,
      'Mvi (ml)': 0.001,
      'Heparina': 1.0,
      'Kcal': 0.48,
    },
    'A': {
      'CHO (gr)': 0.1,
      'PROT. (GR)': 0.02,
      'NA++ (mEq)': 0.02,
      'K+ (mEq)': 0.02,
      'Cl- (mEq)': 0.05,
      'Ca++ (mg)': 0.0075,
      'P- (mEq)': 0.01,
      'Mg++ (mEq)': 0.003,
      'Zn (ug)': 1.0,
      'Cu (ug)': 0.5,
      'I (ug)': 0.028,
      'Cr (ug)': 0.005,
      'Mvi (ml)': 0.001,
      'Heparina': 1.0,
      'Kcal': 0.64,
    },
    'B': {
      'CHO (gr)': 0.15,
      'PROT. (GR)': 0.02,
      'NA++ (mEq)': 0.03,
      'K+ (mEq)': 0.03,
      'Cl- (mEq)': 0.05,
      'Ca++ (mg)': 0.0075,
      'P- (mEq)': 0.01,
      'Mg++ (mEq)': 0.003,
      'Zn (ug)': 1.0,
      'Cu (ug)': 0.5,
      'I (ug)': 0.028,
      'Cr (ug)': 0.005,
      'Mvi (ml)': 0.001,
      'Heparina': 1.0,
      'Kcal': 0.92,
    },
    'C': {
      'CHO (gr)': 0.2,
      'PROT. (GR)': 0.03,
      'NA++ (mEq)': 0.03,
      'K+ (mEq)': 0.03,
      'Cl- (mEq)': 0.0,
      'Ca++ (mg)': 0.0,
      'P- (mEq)': 0.0,
      'Mg++ (mEq)': 0.0,
      'Zn (ug)': 0.2,
      'Cu (ug)': 0.0,
      'I (ug)': 0.0,
      'Cr (ug)': 0.0,
      'Mvi (ml)': 0.0,
      'Heparina': 0.0,
      'Kcal': 0.0,
    },
    '911(10%)': {
      'CHO (gr)': 0.1,
      'PROT. (GR)': 0.03,
      'NA++ (mEq)': 0.03,
      'K+ (mEq)': 0.03,
      'Cl- (mEq)': 0.0,
      'Ca++ (mg)': 0.0,
      'P- (mEq)': 0.0,
      'Mg++ (mEq)': 0.0,
      'Zn (ug)': 0.1,
      'Cu (ug)': 0.0,
      'I (ug)': 0.0,
      'Cr (ug)': 0.0,
      'Mvi (ml)': 0.0,
      'Heparina': 0.0,
      'Kcal': 0.0,
    },
    '911(5%)': {
      'CHO (gr)': 0.05,
      'PROT. (GR)': 0.03,
      'NA++ (mEq)': 0.0,
      'K+ (mEq)': 0.0,
      'Cl- (mEq)': 0.0,
      'Ca++ (mg)': 0.0,
      'P- (mEq)': 0.0,
      'Mg++ (mEq)': 0.0,
      'Zn (ug)': 0.05,
      'Cu (ug)': 0.0,
      'I (ug)': 0.0,
      'Cr (ug)': 0.0,
      'Mvi (ml)': 0.0,
      'Heparina': 0.0,
      'Kcal': 0.0,
    },
    'SG 10%': {
      'CHO (gr)': 0.05,
      'PROT. (GR)': 0.0,
      'NA++ (mEq)': 0.0,
      'K+ (mEq)': 0.0,
      'Cl- (mEq)': 0.0,
      'Ca++ (mg)': 0.0,
      'P- (mEq)': 0.0,
      'Mg++ (mEq)': 0.0,
      'Zn (ug)': 0.05,
      'Cu (ug)': 0.0,
      'I (ug)': 0.0,
      'Cr (ug)': 0.0,
      'Mvi (ml)': 0.0,
      'Heparina': 0.0,
      'Kcal': 0.0,
    },
    'SG 5%': {
      'CHO (gr)': 0.05,
      'PROT. (GR)': 0.0,
      'NA++ (mEq)': 0.0,
      'K+ (mEq)': 0.0,
      'Cl- (mEq)': 0.0,
      'Ca++ (mg)': 0.0,
      'P- (mEq)': 0.0,
      'Mg++ (mEq)': 0.0,
      'Zn (ug)': 0.05,
      'Cu (ug)': 0.0,
      'I (ug)': 0.0,
      'Cr (ug)': 0.0,
      'Mvi (ml)': 0.0,
      'Heparina': 0.0,
      'Kcal': 0.0,
    },
    'Sol 2 Cte': {
      'CHO (gr)': 0.1,
      'PROT. (GR)': 0.0,
      'NA++ (mEq)': 0.0,
      'K+ (mEq)': 0.0,
      'Cl- (mEq)': 0.0,
      'Ca++ (mg)': 0.0,
      'P- (mEq)': 0.0,
      'Mg++ (mEq)': 0.0,
      'Zn (ug)': 0.1,
      'Cu (ug)': 0.0,
      'I (ug)': 0.0,
      'Cr (ug)': 0.0,
      'Mvi (ml)': 0.0,
      'Heparina': 0.0,
      'Kcal': 0.0,
    },
    'Sol 2 Hip': {
      'CHO (gr)': 0.15,
      'PROT. (GR)': 0.0,
      'NA++ (mEq)': 0.0,
      'K+ (mEq)': 0.0,
      'Cl- (mEq)': 0.0,
      'Ca++ (mg)': 0.0,
      'P- (mEq)': 0.0,
      'Mg++ (mEq)': 0.0,
      'Zn (ug)': 0.15,
      'Cu (ug)': 0.0,
      'I (ug)': 0.0,
      'Cr (ug)': 0.0,
      'Mvi (ml)': 0.0,
      'Heparina': 0.0,
      'Kcal': 0.0,
    },
  };

  void _siguientePaso() {
    if (_currentPage < totalPaginas - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() => _currentPage++);
    }
  }

  void _pasoAnterior() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() => _currentPage--);
    }
  }

  Widget _buildIndicadorPasos() {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(totalPaginas, (index) {
          return CircleAvatar(
            radius: 14,
            backgroundColor:
                index == _currentPage ? Colors.teal : Colors.grey[300],
            child: Text('${index + 1}', style: const TextStyle(fontSize: 12)),
          );
        }),
      ),
    );
  }

  Widget _buildBotonesNavegacion() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (_currentPage > 0)
            ElevatedButton.icon(
              onPressed: _pasoAnterior,
              icon: const Icon(Icons.arrow_back),
              label: const Text('Anterior'),
            ),
          ElevatedButton.icon(
            onPressed: _siguientePaso,
            icon: const Icon(Icons.arrow_forward),
            label: Text(
              _currentPage == totalPaginas - 1 ? 'Finalizar' : 'Siguiente',
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cálculo Parenteral')),

      body: Column(
        children: [
          _buildIndicadorPasos(),
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                paso1.Paso1SolucionMadre(
                  datos: widget.datos,
                  soluciones: soluciones,
                  suplemento: SuplementoParenteral(),
                ),
                paso2.ResultadosParenteralPage(
                  datos: widget.datos,
                  solucionSeleccionada: solucionSeleccionada,
                  soluciones: soluciones,
                  suplemento: suplemento,
                  resultados: resultados,
                ),
                paso3.Paso3Componentes(
                  datos: widget.datos,
                  suplemento: suplemento,
                  tipoSolucionSeleccionada: solucionSeleccionada,
                  solucionesDisponibles: soluciones,
                ),
                paso4.Paso4ResumenLiquidos(
                  resultados: resultados,
                  resumenFinal: resumenFinal,
                ),
                paso5.Paso5RecetaFinal(receta: receta),
              ],
            ),
          ),
          _buildBotonesNavegacion(),
        ],
      ),
    );
  }
}

class ResultadosParenteralPage extends StatefulWidget {
  final DatosParenterales datos;
  final SuplementoParenteral suplemento;
  final String solucionSeleccionada;
  final Map<String, Map<String, double>> soluciones;
  final ResultadosParenterales resultados;

  const ResultadosParenteralPage({
    super.key,
    required this.datos,
    required this.solucionSeleccionada,
    required this.soluciones,
    required this.suplemento,
    required this.resultados,
  });

  @override
  State<ResultadosParenteralPage> createState() =>
      _ResultadosParenteralPageState();
}

class _ResultadosParenteralPageState extends State<ResultadosParenteralPage> {
  final PageController _pageController = PageController();
  late ResultadosParenterales resultados;

  int _currentPage = 0;
  Map<String, double> ajustesManuales = {};

  final List<String> componentes = [
    'CHO',
    'PROT.',
    'LIP',
    'SODIO',
    'POTASIO',
    'Cloro',
    'Calcio',
    'Fosforo',
    'Magnesio',
    'Zinc',
    'Cobre',
    'Yodo',
    'Cromo',
    'Moliveno',
    'Heparina',
    'Kcal',
  ];

  final List<String> unidadesComponentes = [
    'gr', // CHO
    'gr', // PROT.
    'gr', // LIP
    'mEq', // SODIO
    'mEq', // POTASIO
    'mEq', // Cloro
    'mg', // Clacio
    'mEq', // Fosforo
    'mEq', // magnesio
    'ug', // zinc
    'ug', // Cobre
    'ug', // yodo
    'ug', // Cromo
    'ml', // Moliveno (MVI)
    '', // Heparina (sin unidad definida)
    'Kcal', // Kcal
  ];

  final List<String> _descripcionCategorias = [
    'Total calculado incluyendo los ajustes manuales aplicados en este paso.',
    'Aportes base que provienen de la solucion madre seleccionada.',
    'Suplementos o incrementos adicionales fuera de la solucion madre.',
    'Valores derivados de la formula lactea si se ingreso.',
    'Suma que combina el parenteral con la formula lactea cuando aplica.',
  ];

  final List<String> categorias = [
    'Solución Madre',
    'Solución Extra',
    'Parenteral + Ajustes',
    'Fórmula',
    'Total Parenteral + Fla',
    //'Total Parenteral Base',
    //'Total Aumento + Fla',
  ];

  // Resumen final de los resultados
  List<List<double>> get valoresCalculados {
    return [
      // 1 - Solución Madre
      [
        resultados.choMadre,
        resultados.protMadre,
        resultados.lipMadre,
        resultados.sodioMadre,
        resultados.potasioMadre,
        resultados.cloroMadre,
        resultados.calcioMadre,
        resultados.fosforoMadre,
        resultados.magnesioMadre,
        resultados.zincMadre,
        resultados.cobreMadre,
        resultados.yodoMadre,
        resultados.cromoMadre,
        resultados.molibdenoMadre,
        resultados.heparinaMadre,
        resultados.kcalMadre, // completar luego con sodio, potasio, etc.
      ],
      // 2 - Solución Extra
      [
        resultados.choExtra,
        resultados.protExtra,
        resultados.lipExtra,
        resultados.sodExtra,
        resultados.potExtra,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        resultados.kcalExtra,
      ],
      // 3 - Total Aumento Parenteral
      [
        resultados.choTotalAumentado, //1 + aumento si hay
        resultados.protTotalAumentado, //2
        resultados.lipTotalAumentado, //3
        resultados.sodTotalAumentado, //4
        resultados.potTotalAumentado, //5
        resultados.clTotal, //6
        resultados.caTotal, //7
        resultados.pTotal, //8
        resultados.mgTotal, //9
        resultados.znTotal, //10
        resultados.cuTotal, //11
        resultados.iTotal, //12
        resultados.crTotal, //13
        resultados.moTotal, //14
        resultados.heparinaTotal, //15
        resultados.kcalTotalAumentado, //16
      ],
      // 4 - Fórmula
      [
        resultados.choFormula,
        resultados.protFormula,
        resultados.lipFormula,
        resultados.naclFormula,
        resultados.kclFormula,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        resultados.kcalFormula,
      ],
      // 5 - Total Parenteral + Fla (si hay fórmula láctea que agregue volumen)
      [
        resultados.choTotalFla, // ejemplo temporal
        resultados.protTotalFla,
        resultados.lipTotalFla,
        resultados.sodTotalFla,
        resultados.potTotalFla,
        resultados.clTotalAumentado,
        resultados.caTotalAumentado,
        resultados.pTotalAumentado,
        resultados.mgTotalAumentado,
        resultados.znTotalAumentado,
        resultados.cuTotalAumentado,
        resultados.iTotalAumentado,
        resultados.crTotalAumentado,
        resultados.moTotalAumentado,
        resultados.heparinaTotalAumentado,
        resultados.kcalTotalPAumentado,
      ],
      // 5 - Total Parenteral BASE
      /*[
        resultados.choTotal, //1
        resultados.protTotal, //2
        resultados.lipTotal, //3
        resultados.sodTotal, //4
        resultados.potTotal, //5
        resultados.clTotal, //6
        resultados.caTotal, //7
        resultados.pTotal, //8
        resultados.mgTotal, //9
        resultados.znTotal, //10
        resultados.cuTotal, //11
        resultados.iTotal, //12
        resultados.crTotal, //13
        resultados.moTotal, //14
        resultados.heparinaTotal, //15
        resultados.kcalTotalP, //16
      ],
      // 6 - Total Aumento + Fla
      [
        resultados.choTotalFlaAumentado,
        resultados.protTotalFlaAumentado,
        resultados.lipTotalFlaAumentado,
        resultados.sodTotalFlaAumentado,
        resultados.potTotalFlaAumentado,
        resultados.clTotalAumentado,
        resultados.caTotalAumentado,
        resultados.pTotalAumentado,
        resultados.mgTotalAumentado,
        resultados.znTotalAumentado,
        resultados.cuTotalAumentado,
        resultados.iTotalAumentado,
        resultados.crTotalAumentado,
        resultados.moTotalAumentado,
        resultados.heparinaTotalAumentado,
        resultados.kcalTotalPAumentado,
      ],*/
    ];
  }

  @override
  void initState() {
    super.initState();
    resultados = ResultadosParenterales(
      datos: widget.datos,
      suplemento: widget.suplemento,
      solucionSeleccionada: widget.solucionSeleccionada,
      soluciones: widget.soluciones,
    );

    // Aquí verificás que los parámetros estén llegando correctamente:
    /*
    print('Nombre suplemento: ${widget.suplemento}');
    print('✅ [VERIFICACIÓN DE PARÁMETROS]');
    print('Peso del paciente: ${widget.datos.pesoPaciente}');
    print('Nombre suplemento: ${widget.suplemento}');
    print('FormulaLactea: ${widget.datos.formulaLactea}');
    print('CaloriasPorKgDia: ${widget.datos.caloriasPorKgDia}');
    
    print('InfusionContinua: ${widget.datos.infusionContinua}');
    print('MedicamentosIV: ${widget.datos.medicamentosIV}');
    print('TotalVolumen: ${widget.datos.totalVolumen}');

    print('Total Líquidos NUEVA SOLución: ${resultados.liquidoTotalNuevo}');
    print('solucionNuevoLiquido: ${resultados.solucionNuevoLiquido}');
    print('sg50NuevoLiquido: ${resultados.sg50NuevoLiquido}');
    print('proteinaNuevoLiquido: ${resultados.proteinaNuevoLiquido}');
    print('naClNuevoLiquido: ${resultados.naClNuevoLiquido}');
    print('kClNuevoLiquido: ${resultados.kClNuevoLiquido}');
    print('intralipidNuevoLiquido: ${resultados.intralipidNuevoLiquido}');
  */
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            const SizedBox(height: 10),
            const Text(
              'Calculo de Componentes',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 5),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: categorias.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  final categoria = categorias[index];
                  final valoresColumna = valoresCalculados[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Card(
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFFB2EBF2),
                              Color.fromARGB(255, 169, 229, 239),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: const EdgeInsets.all(15),
                        child: Stack(
                          children: [
                            Align(
                              alignment: Alignment.topRight,
                              child: IconButton(
                                icon: const Icon(Icons.info_outline),
                                color: Colors.teal.shade700,
                                tooltip: 'Ver informacion de $categoria',
                                onPressed:
                                    () =>
                                        _mostrarInfoCategoria(index, categoria),
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                const SizedBox(height: 4),
                                Center(
                                  child: Text(
                                    categoria,
                                    style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: ListView.separated(
                                    itemCount: componentes.length,
                                    separatorBuilder:
                                        (_, __) => const Divider(
                                          height: 7,
                                          color: Colors.white54,
                                        ),
                                    itemBuilder: (context, i) {
                                      final unidad =
                                          unidadesComponentes.length > i
                                              ? unidadesComponentes[i]
                                              : '';

                                      return Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              componentes[i],
                                              style: const TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black87,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: 70,
                                            child: Text(
                                              valoresColumna[i].toStringAsFixed(
                                                2,
                                              ),
                                              textAlign: TextAlign.right,
                                              style: const TextStyle(
                                                fontSize: 14.5,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.black87,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          SizedBox(
                                            width: 40,
                                            child: Text(
                                              unidad,
                                              style: const TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black87,
                                              ),
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                categorias.length,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 12,
                  ),
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color:
                        _currentPage == index
                            ? Colors.teal
                            : Colors.grey.shade300,
                  ),
                ),
              ),
            ),
          ],
        ),

        // 🔹 Botón flotante interno
        Positioned(
          bottom: 10,
          right: 16,
          child: FloatingActionButton.extended(
            heroTag: 'btn_aumento_parenteral',
            onPressed: _mostrarAjustesManuales,
            backgroundColor: const Color(0xFFB2DFDB), // Azul médico
            foregroundColor: Colors.teal.shade900,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(color: Colors.teal.shade700, width: 1.5),
            ),
            icon: const Icon(Icons.add_chart, size: 24, color: Colors.teal),
            label: const Text(
              'Agregar',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.teal),
            ),
            tooltip: 'Configurar aumento parenteral',
          ),
        ),
      ],
    );
  }

  void _mostrarInfoCategoria(int indice, String categoria) {
    final descripcion =
        indice >= 0 && indice < _descripcionCategorias.length
            ? _descripcionCategorias[indice]
            : 'Informacion no disponible.';

    showDialog<void>(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: Text(
              categoria,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            content: Text(descripcion),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Cerrar'),
              ),
            ],
          ),
    );
  }

  void _mostrarAjustesManuales() {
    final suplemento = widget.suplemento;

    final sg50Controller = TextEditingController(
      text: suplemento.sg50 != 0 ? suplemento.sg50.toStringAsFixed(2) : '',
    );
    final protController = TextEditingController(
      text:
          suplemento.proteinaExtra != 0
              ? suplemento.proteinaExtra.toStringAsFixed(2)
              : '',
    );
    final naclController = TextEditingController(
      text: suplemento.nacl4M != 0 ? suplemento.nacl4M.toStringAsFixed(2) : '',
    );
    final kclController = TextEditingController(
      text: suplemento.kcl2M != 0 ? suplemento.kcl2M.toStringAsFixed(2) : '',
    );
    final lipidController = TextEditingController(
      text:
          suplemento.intralipid != 0
              ? suplemento.intralipid.toStringAsFixed(2)
              : '',
    );

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor:
          Colors
              .transparent, // Importante para conservar bordes redondeados personalizados
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Color(0xFFE3F2FD), // 🎨 Fondo azul claro tipo médico
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Padding(
            padding: EdgeInsets.only(
              top: 24,
              left: 16,
              right: 16,
              bottom: MediaQuery.of(context).viewInsets.bottom + 24,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Completar suplementos manualmente',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
                const SizedBox(height: 20),

                _buildCampoAjuste('CHO (g)', sg50Controller, min: 0, max: 20),
                const SizedBox(height: 12),
                _buildCampoAjuste(
                  'Proteína extra (g/kg)',
                  protController,
                  min: 0,
                  max: 5,
                ),
                const SizedBox(height: 12),
                _buildCampoAjuste(
                  'NaCl 4M (mEq/kg)',
                  naclController,
                  min: 0,
                  max: 20,
                ),
                const SizedBox(height: 12),
                _buildCampoAjuste(
                  'KCl 2M (mEq/kg)',
                  kclController,
                  min: 0,
                  max: 20,
                ),
                const SizedBox(height: 12),
                _buildCampoAjuste(
                  'Intralipid 20% (g/kg)',
                  lipidController,
                  min: 0,
                  max: 5,
                ),
                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.check),
                    label: const Text('Aplicar ajustes'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(
                        0xFF2196F3,
                      ), // Botón azul médico
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        suplemento.sg50 =
                            double.tryParse(
                              sg50Controller.text.replaceAll(',', '.'),
                            ) ??
                            0;
                        suplemento.proteinaExtra =
                            double.tryParse(
                              protController.text.replaceAll(',', '.'),
                            ) ??
                            0;
                        suplemento.nacl4M =
                            double.tryParse(
                              naclController.text.replaceAll(',', '.'),
                            ) ??
                            0;
                        suplemento.kcl2M =
                            double.tryParse(
                              kclController.text.replaceAll(',', '.'),
                            ) ??
                            0;
                        suplemento.intralipid =
                            double.tryParse(
                              lipidController.text.replaceAll(',', '.'),
                            ) ??
                            0;

                        resultados = ResultadosParenterales(
                          datos: widget.datos,
                          suplemento: suplemento,
                          solucionSeleccionada: widget.solucionSeleccionada,
                          soluciones: widget.soluciones,
                        );
                      });

                      Navigator.pop(context);
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCampoAjuste(
    String label,
    TextEditingController controller, {
    required double min,
    required double max,
  }) {
    return TextFormField(
      controller: controller,
      style: const TextStyle(fontSize: 16, color: Colors.black87),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(
          fontWeight: FontWeight.w500,
          color: Colors.indigo,
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.indigo.shade100),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.indigo.shade100),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.indigo.shade400, width: 1.8),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Este campo es obligatorio';
        }

        final number = double.tryParse(value.replaceAll(',', '.'));
        if (number == null) {
          return 'Ingrese un número válido';
        }

        if (number < min || number > max) {
          return 'Debe estar entre $min y $max';
        }

        return null;
      },
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
      ],
    );
  }
}
