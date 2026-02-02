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
  late final ResultadosParenterales resultados;
  late final ResumenFinalParenteral resumenFinal;
  late final RecetaParenteralFinal receta;
  int _currentPage = 0;
  final int totalPaginas = 5;

  late final SuplementoParenteral suplemento;

  // Variable para almacenar la solución seleccionada
  late String solucionSeleccionada;

  // Definición de las soluciones parenterales con sus componentes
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
    final datos = widget.datos;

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
                  datos: datos,
                  soluciones: soluciones,
                  suplemento: suplemento,
                ),
                paso2.ResultadosParenteralPage(
                  datos: datos,
                  solucionSeleccionada: solucionSeleccionada,
                  soluciones: soluciones,
                  suplemento: suplemento,
                  resultados: resultados,
                ),
                paso3.Paso3Componentes(
                  datos: datos,
                  suplemento: suplemento,
                  tipoSolucionSeleccionada: solucionSeleccionada,
                  solucionesDisponibles: soluciones,
                ),
                paso4.Paso4ResumenLiquidos(
                  // Aquí se pasan los resultados y resumen final
                  resultados:
                      resultados, // Placeholder, se debe inicializar correctamente
                  resumenFinal:
                      resumenFinal, // Placeholder, se debe inicializar correctamente
                ),
                paso5.Paso5RecetaFinal(
                  receta:
                      receta, // Placeholder, se debe inicializar correctamente
                ),
              ],
            ),
          ),
          _buildBotonesNavegacion(),
        ],
      ),
    );
  }
}

class Paso1SolucionMadre extends StatefulWidget {
  final DatosParenterales datos;
  final Map<String, Map<String, double>> soluciones;
  final SuplementoParenteral suplemento;

  const Paso1SolucionMadre({
    super.key,
    required this.datos,
    required this.soluciones,
    required this.suplemento,
  });

  @override
  State<Paso1SolucionMadre> createState() => _Paso1SolucionMadre();
}

class _Paso1SolucionMadre extends State<Paso1SolucionMadre> {
  String? solucionSeleccionada;

  late TextEditingController solucionController;
  late TextEditingController sg50Controller;
  late TextEditingController protController;
  late TextEditingController naclController;
  late TextEditingController kclController;
  late TextEditingController lipidController;

  @override
  void initState() {
    super.initState();
    //solucionSeleccionada = widget.soluciones.keys.first;
    solucionController = TextEditingController(
      text:
          widget.suplemento.solucion == 0
              ? ''
              : widget.suplemento.solucion.toString(),
    );
    sg50Controller = TextEditingController(
      text:
          widget.suplemento.sg50 == 0 ? '' : widget.suplemento.sg50.toString(),
    );
    protController = TextEditingController(
      text:
          widget.suplemento.proteinaExtra == 0
              ? ''
              : widget.suplemento.proteinaExtra.toString(),
    );
    naclController = TextEditingController(
      text:
          widget.suplemento.nacl4M == 0
              ? ''
              : widget.suplemento.nacl4M.toString(),
    );
    kclController = TextEditingController(
      text:
          widget.suplemento.kcl2M == 0
              ? ''
              : widget.suplemento.kcl2M.toString(),
    );
    lipidController = TextEditingController(
      text:
          widget.suplemento.intralipid == 0
              ? ''
              : widget.suplemento.intralipid.toString(),
    );

    solucionSeleccionada =
        widget.suplemento.tipoSolucionMadre ?? widget.soluciones.keys.first;
    widget.suplemento.pesoPaciente =
        widget.datos.pesoPaciente; // Persistencia del peso
    widget.suplemento.tipoSolucionMadre =
        solucionSeleccionada; // Persistencia del tipo de solución madre
  }

  @override
  void dispose() {
    solucionController.dispose();
    sg50Controller.dispose();
    protController.dispose();
    naclController.dispose();
    kclController.dispose();
    lipidController.dispose();
    super.dispose();
  }

  double _parse(TextEditingController c) =>
      double.tryParse(c.text.replaceAll(',', '.')) ?? 0;

  double get peso => widget.datos.pesoPaciente;
  double get liquidoSolucion => _parse(solucionController) * peso;
  double get liquidoSG50 => _parse(sg50Controller);
  double get liquidoProteina => _parse(protController) * 10;
  double get liquidoNaCl => _parse(naclController);
  double get liquidoKCl => _parse(kclController);
  double get liquidoIL => (_parse(lipidController) * peso) / 0.2;
  double get totalLiquido =>
      liquidoSolucion +
      liquidoSG50 +
      liquidoProteina +
      liquidoNaCl +
      liquidoKCl +
      liquidoIL;

  @override
  Widget build(BuildContext context) {
    final pesoController = TextEditingController(text: peso.toStringAsFixed(2));
    final seleccion =
        solucionSeleccionada != null
            ? widget.soluciones[solucionSeleccionada!]
            : null;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Paso 1: Datos del paciente y solución madre',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.teal,
            ),
          ),
          const SizedBox(height: 10),
          TextFormField(
            controller: pesoController,
            readOnly: true,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            style: const TextStyle(fontSize: 16, color: Colors.black87),
            decoration: InputDecoration(
              labelText: 'Peso del paciente (kg)',
              labelStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.indigo,
              ),
              filled: true,
              fillColor: Colors.grey.shade100,
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 12,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
          const SizedBox(height: 15),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: solucionSeleccionada,
                  dropdownColor: Colors.white,
                  style: const TextStyle(fontSize: 16, color: Colors.black87),
                  icon: const Icon(Icons.arrow_drop_down, color: Colors.indigo),
                  decoration: InputDecoration(
                    labelText: 'Tipo de solución madre',
                    labelStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.indigo,
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    isDense: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  items:
                      widget.soluciones.keys
                          .map(
                            (tipo) => DropdownMenuItem(
                              value: tipo,
                              child: Text(tipo),
                            ),
                          )
                          .toList(),
                  onChanged: (nuevoValor) {
                    setState(() {
                      solucionSeleccionada = nuevoValor;
                      widget.suplemento.tipoSolucionMadre =
                          nuevoValor; // Persistencia
                    });
                  },
                ),
              ),
              const SizedBox(width: 10),
              IconButton(
                icon: const Icon(Icons.info_outline, color: Colors.indigo),
                onPressed:
                    seleccion == null
                        ? null
                        : () {
                          showDialog(
                            context: context,
                            builder:
                                (_) => AlertDialog(
                                  title: Text(
                                    'Componentes de $solucionSeleccionada (cc)',
                                  ),
                                  content: SingleChildScrollView(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children:
                                          seleccion.entries
                                              .map(
                                                (e) => Padding(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        vertical: 4,
                                                      ),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Text(e.key),
                                                      Text('${e.value}'),
                                                    ],
                                                  ),
                                                ),
                                              )
                                              .toList(),
                                    ),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed:
                                          () => Navigator.of(context).pop(),
                                      child: const Text('Cerrar'),
                                    ),
                                  ],
                                ),
                          );
                        },
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            'Paso 2: Agregar Liquidos',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.teal,
            ),
          ),
          const SizedBox(height: 10),
          _buildField(solucionController, 'Solución (cc/kg)', (val) {
            widget.suplemento.solucion = _parse(solucionController);
            setState(() {});
          }),
          /*
          _buildField(sg50Controller, 'SG 50% (cc/kg)', (val) {
            widget.suplemento.sg50 = _parse(sg50Controller);
            setState(() {}); 
          }),
          _buildField(protController, 'Proteína extra (g/kg)', (val) {
            widget.suplemento.proteinaExtra = _parse(protController);
            setState(() {});
          }),
          _buildField(naclController, 'NaCl 4M (cc/kg)', (val) {
            widget.suplemento.nacl4M = _parse(naclController);
            setState(() {});
          }),
          _buildField(kclController, 'KCl 2M (cc/kg)', (val) {
            widget.suplemento.kcl2M = _parse(kclController);
            setState(() {});
          }),
          _buildField(lipidController, 'Intralipid 20% (g/kg)', (val) {
            widget.suplemento.intralipid = _parse(lipidController);
            setState(() {});
          }),
*/
          const SizedBox(height: 5),

          ExpansionTile(
            title: const Text(
              'Ver cálculos de líquidos',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.teal),
            ),
            initiallyExpanded: true,
            children: [
              _buildResultado('Líquido solución', liquidoSolucion),
              _buildResultado('Líquido SG 50%', liquidoSG50),
              _buildResultado('Líquido proteína extra', liquidoProteina),
              _buildResultado('Líquido NaCl 4M', liquidoNaCl),
              _buildResultado('Líquido KCl 2M', liquidoKCl),
              _buildResultado('Líquido Intralipid', liquidoIL),
              const Divider(),
              _buildResultado(
                'Total Líquido Suplementos',
                totalLiquido,
                isBold: true,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildField(
    TextEditingController controller,
    String label,
    void Function(String) onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: TextFormField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        style: const TextStyle(fontSize: 15, color: Colors.black87),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.indigo,
          ),
          isDense: true,
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 10,
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
        onChanged: onChanged,
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
        ],
      ),
    );
  }

  Widget _buildResultado(String label, double value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: isBold ? Colors.teal : Colors.black87,
            ),
          ),
          Text(
            value.toStringAsFixed(2),
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: isBold ? Colors.teal : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}

 
/*
  const SizedBox(height: 10),
  Card(
    color: const Color(0xFFE3F2FD),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Resultados previos:',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.teal),
          ),
          const SizedBox(height: 8),
          Text('💧 Infusión continua: ${datos.infusionContinua.toStringAsFixed(2)} cc/kg/día', style: TextStyle( color: Colors.black54 ), ),
          Text('💊 Medicamentos IV: ${datos.medicamentosIV.toStringAsFixed(2)} cc/kg/día', style: TextStyle( color: Colors.black54 ),),
          Text('💧 Cantidad Leche: ${datos.totalVolumen} cc/kg/día', style: TextStyle( color: Colors.black54 )),
          Text('🍼 Fórmula láctea: ${datos.formulaLactea.toStringAsFixed(2)} cc/kg/día', style: TextStyle( color: Colors.black54 )),
        ],
      ),
    ),
  ),
  */