import 'package:flutter/material.dart';
import 'package:proyecto_salud/models/DatosParenterales.dart';
import 'package:proyecto_salud/models/RecetaParenteralFinal.dart';
import 'package:proyecto_salud/models/ResultadosParenterales.dart';
import 'package:proyecto_salud/models/ResumenFinalParenteral.dart';
import 'package:proyecto_salud/models/suplemento_parenteral.dart';
import 'package:proyecto_salud/views/parental/paso_1_solucion_madre.dart'
    as paso1;
import 'package:proyecto_salud/views/parental/paso_2_calculoComponentes.dart'
    as paso2;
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
  final SuplementoParenteral suplemento = SuplementoParenteral();

  late ResultadosParenterales resultados;
  Map<String, double> ajustesManuales = {};

  late final ResumenFinalParenteral resumenFinal = ResumenFinalParenteral(
    liquidoInicial: 0.0,
    liquidoNuevo: 0.0,
    glucosaInicial: 0.0,
    glucosaNueva: 0.0,
    caloriasParenteral: 0.0,
    caloriasFormula: 0.0,
    pesoPaciente: widget.datos.pesoPaciente,
    formulaLactea: widget.datos.formulaLactea,
    liquidoTotal: 0.0,
    glucosaMgKgMin: 0.0,
    relacionProteinaCalorias: 0.0,
    caloriasTotales: 0.0,
  );

  late final RecetaParenteralFinal receta = RecetaParenteralFinal(
    tipoSolucion: '',
    volumenSolucion: 0.0,
    sg50: 0.0,
    proteinaExtra: 0.0,
    nacl4M: 0.0,
    kcl2M: 0.0,
    intralipidGramos: 0.0,
    intralipidCC: 0.0,
  );

  // Variables para el manejo de la navegación
  final int totalPaginas = 4;
  int _currentPage = 0;
  late String solucionSeleccionada;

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
    } /*
    'Sol 2 Cte': {
      'CHO (gr)'  : 0.1, 'PROT. (GR)' : 0.0, 'NA++ (mEq)' : 0.0, 'K+ (mEq)'   : 0.0,
      'Cl- (mEq)' : 0.0, 'Ca++ (mg)'  : 0.0, 'P- (mEq)'   : 0.0, 'Mg++ (mEq)' : 0.0,
      'Zn (ug)'   : 0.1, 'Cu (ug)'    : 0.0, 'I (ug)'     : 0.0, 'Cr (ug)'    : 0.0,
      'Mvi (ml)'  : 0.0, 'Heparina'   : 0.0, 'Kcal'       : 0.0
    },
    'Sol 2 Hip': {
      'CHO (gr)'  : 0.15, 'PROT. (GR)': 0.0, 'NA++ (mEq)' : 0.0, 'K+ (mEq)'   : 0.0,
      'Cl- (mEq)' : 0.0,  'Ca++ (mg)' : 0.0, 'P- (mEq)'   : 0.0, 'Mg++ (mEq)' : 0.0,
      'Zn (ug)'   : 0.15, 'Cu (ug)'   : 0.0, 'I (ug)'     : 0.0, 'Cr (ug)'    : 0.0,
      'Mvi (ml)'  : 0.0,  'Heparina'  : 0.0, 'Kcal'       : 0.0
    },*/,
  };

  @override
  void initState() {
    super.initState();
    solucionSeleccionada =
        soluciones.keys.first; // Selecciona la primera solución por defecto

    resultados = ResultadosParenterales(
      datos: widget.datos,
      suplemento: suplemento,
      solucionSeleccionada: '',
      soluciones: soluciones,
      ajustesManuales: ajustesManuales,
    );
  }

  void _siguientePaso() {
    if (_currentPage < totalPaginas - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() => _currentPage++);
    } else {
      // Estás en la última página y presionaste "Finalizar"
      _pageController.animateToPage(
        0,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );

      setState(() {
        _currentPage = 0;
        // Aquí podés agregar más acciones si deseás reiniciar algún estado o modelo
        // Por ejemplo: resultados.resetear(); o ajustesManuales.clear();
      });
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
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(totalPaginas, (index) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 6),
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color:
                  index == _currentPage
                      ? const Color(0xFF00B4D8)
                      : Colors.grey.shade300,
            ),
            alignment: Alignment.center,
            child: Text(
              '${index + 1}',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: index == _currentPage ? Colors.white : Colors.black54,
              ),
            ),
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
      backgroundColor: const Color(0xFF00B4D8),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(
              top: 48,
              left: 16,
              right: 16,
              bottom: 24,
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Cálculo Parenteral',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Complete los pasos en orden para obtener la receta final',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
          _buildIndicadorPasos(),
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  paso1.Paso1SolucionMadre(
                    datos: widget.datos,
                    soluciones: soluciones,
                    suplemento: suplemento,
                  ),
                  paso2.ResultadosParenteralPage(
                    datos: widget.datos,
                    soluciones: soluciones,
                    solucionSeleccionada: solucionSeleccionada,
                    suplemento: suplemento,
                    resultados: resultados,
                  ),
                  paso4.Paso4ResumenLiquidos(
                    resultados: resultados,
                    resumenFinal: resumenFinal,
                  ),
                  paso5.Paso5RecetaFinal(receta: resultados.recetaFinal),
                  /*
                  paso3.Paso3Componentes(
                    datos: widget.datos, 
                    suplemento: suplemento, 
                    tipoSolucionSeleccionada: solucionSeleccionada, 
                    solucionesDisponibles: soluciones),  
                */
                ],
              ),
            ),
          ),
          Container(color: Colors.white, child: _buildBotonesNavegacion()),
        ],
      ),
    );
  }
}
