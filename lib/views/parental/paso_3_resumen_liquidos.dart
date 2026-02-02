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
import 'package:proyecto_salud/views/parental/paso_5_componentes.dart' as paso3;
import 'package:proyecto_salud/views/parental/paso_4_receta_final.dart'
    as paso5;
import 'package:proyecto_salud/views/parental/paso_3_resumen_liquidos.dart'
    as paso4;

class ParenteralMainPage extends StatefulWidget {
  final DatosParenterales datos;
  // Constructor que recibe los datos necesarios
  const ParenteralMainPage({super.key, required this.datos});

  @override
  State<ParenteralMainPage> createState() => _ParenteralMainPageState();
}

class _ParenteralMainPageState extends State<ParenteralMainPage> {
  final PageController _pageController = PageController();
  final suplemento = SuplementoParenteral();
  late final ResultadosParenterales resultados;
  late final ResumenFinalParenteral resumenFinal;
  late final RecetaParenteralFinal receta;

  int _currentPage = 0;

  final int totalPaginas = 5;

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

class Paso4ResumenLiquidos extends StatelessWidget {
  final ResultadosParenterales resultados;
  final ResumenFinalParenteral resumenFinal;

  const Paso4ResumenLiquidos({
    super.key,
    required this.resultados,
    required this.resumenFinal,
  });

  @override
  Widget build(BuildContext context) {
    final resumen = resultados.resumenFinal;
    print('Resumen: ${resumen.caloriasFormula}');

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Paso 3: Resumen de líquidos y calorías',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
          const SizedBox(height: 20),

          _buildTarjetaLiquidos(
            inicial: resumen.liquidoInicial,
            nueva: resumen.liquidoNuevo,
            total: resumen.liquidoTotal,
            glucosaMgKgMin: resumen.glucosaMgKgMin,
          ),

          const SizedBox(height: 16),

          _buildTarjetaConcentracion(
            glucosaInicial: resumen.glucosaInicial,
            glucosaNueva: resumen.glucosaNueva,
            relacionProteCal: resumen.relacionProteinaCalorias,
          ),

          const SizedBox(height: 16),

          _buildTarjetaCalorias(
            parenteral: resumen.caloriasParenteral,
            formula: resumen.caloriasFormula,
            total: resumen.caloriasTotales,
          ),
        ],
      ),
    );
  }

  // --- TARJETA 1: LÍQUIDOS ---
  Widget _buildTarjetaLiquidos({
    required double inicial,
    required double nueva,
    required double total,
    required double glucosaMgKgMin,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: Colors.lightBlue.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Líquidos por Kg",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 30, 30, 31),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                //  _buildDatoValor("Inicial", inicial),
                _buildDatoValor("Nueva", nueva),
                _buildDatoValor("Total", total),
                _buildDatoValor(
                  "Glu mg/kg/min",
                  glucosaMgKgMin,
                  color: Colors.deepOrange,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // --- TARJETA 2: CONCENTRACIÓN Y RELACIÓN ---
  Widget _buildTarjetaConcentracion({
    required double glucosaInicial,
    required double glucosaNueva,
    required double relacionProteCal,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: Colors.green.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Concentración de Glucosa y Relación P/CAL",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 30, 30, 31),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                //   _buildDatoValor("GLUC Inicial", glucosaInicial),
                _buildDatoValor("GLUC Nueva", glucosaNueva),
                _buildDatoValor(
                  "R. P/CAL",
                  relacionProteCal,
                  color: Colors.blue,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // --- TARJETA 3: CALORÍAS ---
  Widget _buildTarjetaCalorias({
    required double parenteral,
    required double formula,
    required double total,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: Colors.brown.shade100,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Total Calorías",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 30, 30, 31),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildDatoValor(
                  "Parenteral",
                  parenteral,
                  color: Colors.orange.shade900,
                ),
                _buildDatoValor(
                  "Fórmula",
                  formula,
                  color: Colors.orange.shade900,
                ),
                _buildDatoValor("Total", total, color: Colors.red.shade900),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // --- WIDGET REUTILIZABLE DE DATO ---
  Widget _buildDatoValor(String label, double valor, {Color? color}) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: color ?? Colors.black87,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          valor.toStringAsFixed(2),
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color ?? Colors.black,
          ),
        ),
      ],
    );
  }
}
