import 'package:flutter/material.dart';
import 'package:proyecto_salud/models/ComponenteParenteral.dart';
import 'package:proyecto_salud/models/DatosParenterales.dart';
import 'package:proyecto_salud/models/RecetaParenteralFinal.dart';
import 'package:proyecto_salud/models/ResultadosParenterales.dart';
import 'package:proyecto_salud/models/ResumenFinalParenteral.dart';
import 'package:proyecto_salud/models/suplemento_parenteral.dart';

import 'package:proyecto_salud/views/parental/paso_1_solucion_madre.dart' as paso1;
import 'package:proyecto_salud/views/parental/paso_2_calculoComponentes.dart' as paso2;  
import 'package:proyecto_salud/views/parental/paso_5_componentes.dart' as paso3;
import 'package:proyecto_salud/views/parental/paso_3_resumen_liquidos.dart' as paso4;
import 'package:proyecto_salud/views/parental/paso_4_receta_final.dart' as paso5;


class ParenteralMainPage extends StatefulWidget {
  final DatosParenterales datos;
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

  String? solucionSeleccionada;

  final Map<String, Map<String, double>> soluciones = {
    'P5': {
      'CHO (gr)'  : 0.05,  'PROT. (GR)': 0.02, 'NA++ (mEq)': 0.02,   'K+ (mEq)'  : 0.02,
      'Cl- (mEq)' : 0.04,  'Ca++ (mg)' : 0.01, 'P- (mEq)'  : 0.0075, 'Mg++ (mEq)': 0.003,
      'Zn (ug)'   : 1.5,   'Cu (ug)'   : 0.5,  'I (ug)'    : 0.028,  'Cr (ug)'   : 0.005,
      'Mvi (ml)'  : 0.001, 'Heparina'  : 1.0,  'Kcal'      : 0.24
    },
    'P10': {
      'CHO (gr)'  : 0.1,   'PROT. (GR)': 0.02, 'NA++ (mEq)': 0.02,   'K+ (mEq)'  : 0.02,
      'Cl- (mEq)' : 0.04,  'Ca++ (mg)' : 0.01, 'P- (mEq)'  : 0.0075, 'Mg++ (mEq)': 0.003,
      'Zn (ug)'   : 1.5,   'Cu (ug)'   : 0.5,  'I (ug)'    : 0.028,  'Cr (ug)'   : 0.005,
      'Mvi (ml)'  : 0.001, 'Heparina'  : 1.0,  'Kcal'      : 0.48
    },
    'P15': {
      'CHO (gr)'  : 0.15,  'PROT. (GR)': 0.025,  'NA++ (mEq)': 0.02,  'K+ (mEq)'  : 0.02,
      'Cl- (mEq)' : 0.05,  'Ca++ (mg)' : 0.0075, 'P- (mEq)'  : 0.01,  'Mg++ (mEq)': 0.003,
      'Zn (ug)'   : 1.0,   'Cu (ug)'   : 0.5,    'I (ug)'    : 0.028, 'Cr (ug)'   : 0.005,
      'Mvi (ml)'  : 0.001, 'Heparina'  : 1.0,    'Kcal'      : 0.48
    },
    'A': {
      'CHO (gr)'  : 0.1,   'PROT. (GR)': 0.02,   'NA++ (mEq)': 0.02,  'K+ (mEq)'  : 0.02,
      'Cl- (mEq)' : 0.05,  'Ca++ (mg)' : 0.0075, 'P- (mEq)'  : 0.01,  'Mg++ (mEq)': 0.003,
      'Zn (ug)'   : 1.0,   'Cu (ug)'   : 0.5,    'I (ug)'    : 0.028, 'Cr (ug)'   : 0.005,
      'Mvi (ml)'  : 0.001, 'Heparina'  : 1.0,    'Kcal'      : 0.64
    },
    'B': {
      'CHO (gr)'  : 0.15,  'PROT. (GR)': 0.02,   'NA++ (mEq)': 0.03,  'K+ (mEq)'  : 0.03,
      'Cl- (mEq)' : 0.05,  'Ca++ (mg)' : 0.0075, 'P- (mEq)'  : 0.01,  'Mg++ (mEq)': 0.003,
      'Zn (ug)'   : 1.0,   'Cu (ug)'   : 0.5,    'I (ug)'    : 0.028, 'Cr (ug)'   : 0.005,
      'Mvi (ml)'  : 0.001, 'Heparina'  : 1.0,    'Kcal'      : 0.92
    },
    'C': {
      'CHO (gr)'  : 0.2, 'PROT. (GR)' : 0.03, 'NA++ (mEq)': 0.03, 'K+ (mEq)'  : 0.03,
      'Cl- (mEq)' : 0.0, 'Ca++ (mg)'  : 0.0,  'P- (mEq)'  : 0.0,  'Mg++ (mEq)': 0.0,
      'Zn (ug)'   : 0.2, 'Cu (ug)'    : 0.0,  'I (ug)'    : 0.0,  'Cr (ug)'   : 0.0,
      'Mvi (ml)'  : 0.0, 'Heparina'   : 0.0,  'Kcal'      : 0.0
    },
    '911(10%)': {
      'CHO (gr)'  : 0.1, 'PROT. (GR)' : 0.03, 'NA++ (mEq)': 0.03, 'K+ (mEq)'  : 0.03,
      'Cl- (mEq)' : 0.0, 'Ca++ (mg)'  : 0.0,  'P- (mEq)'  : 0.0,  'Mg++ (mEq)': 0.0,
      'Zn (ug)'   : 0.1, 'Cu (ug)'    : 0.0,  'I (ug)'    : 0.0,  'Cr (ug)'   : 0.0,
      'Mvi (ml)'  : 0.0, 'Heparina'   : 0.0,  'Kcal'      : 0.0
    },
    '911(5%)': {
      'CHO (gr)'  : 0.05, 'PROT. (GR)': 0.03, 'NA++ (mEq)': 0.0, 'K+ (mEq)'   : 0.0,
      'Cl- (mEq)' : 0.0,  'Ca++ (mg)' : 0.0,  'P- (mEq)'  : 0.0, 'Mg++ (mEq)' : 0.0,
      'Zn (ug)'   : 0.05, 'Cu (ug)'   : 0.0,  'I (ug)'    : 0.0, 'Cr (ug)'    : 0.0,
      'Mvi (ml)'  : 0.0,  'Heparina'  : 0.0,  'Kcal'      : 0.0
    },
    'SG 10%': {
      'CHO (gr)'  : 0.05, 'PROT. (GR)': 0.0, 'NA++ (mEq)' : 0.0, 'K+ (mEq)'   : 0.0,
      'Cl- (mEq)' : 0.0,  'Ca++ (mg)' : 0.0, 'P- (mEq)'   : 0.0, 'Mg++ (mEq)' : 0.0,
      'Zn (ug)'   : 0.05, 'Cu (ug)'   : 0.0, 'I (ug)'     : 0.0, 'Cr (ug)'    : 0.0,
      'Mvi (ml)'  : 0.0,  'Heparina'  : 0.0, 'Kcal'       : 0.0
    },
    'SG 5%': {
      'CHO (gr)'  : 0.05, 'PROT. (GR)': 0.0, 'NA++ (mEq)' : 0.0, 'K+ (mEq)'   : 0.0,
      'Cl- (mEq)' : 0.0,  'Ca++ (mg)' : 0.0, 'P- (mEq)'   : 0.0, 'Mg++ (mEq)' : 0.0,
      'Zn (ug)'   : 0.05, 'Cu (ug)'   : 0.0, 'I (ug)'     : 0.0, 'Cr (ug)'    : 0.0,
      'Mvi (ml)'  : 0.0,  'Heparina'  : 0.0, 'Kcal'       : 0.0
    },/*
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
    },*/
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
            backgroundColor: index == _currentPage ? Colors.teal : Colors.grey[300],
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
            label: Text(_currentPage == totalPaginas - 1 ? 'Finalizar' : 'Siguiente'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cálculo Parenteral'),
      ),
      body: Column(
        children: [
          _buildIndicadorPasos(),
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children:  [
                paso1.Paso1SolucionMadre(
                  datos: widget.datos,  
                  soluciones: soluciones,
                  suplemento: suplemento,
                  ),
                paso2.ResultadosParenteralPage(
                  datos: widget.datos, 
                  solucionSeleccionada: solucionSeleccionada ?? '', 
                  soluciones: soluciones, 
                  suplemento: suplemento, 
                  resultados: resultados,
                ),
                paso3.Paso3Componentes(
                   datos: widget.datos, 
                   suplemento: suplemento,
                  tipoSolucionSeleccionada: solucionSeleccionada ?? '', 
                  solucionesDisponibles: soluciones, ),
                paso4.Paso4ResumenLiquidos(
                  resultados: resultados,
                  resumenFinal: resumenFinal,
                ),
                paso5.Paso5RecetaFinal(
                  receta: receta,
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
 
 

class Paso3Componentes extends StatefulWidget {
  final DatosParenterales datos;
  final SuplementoParenteral suplemento;
  final String tipoSolucionSeleccionada;
  final Map<String, Map<String, double>> solucionesDisponibles;

  const Paso3Componentes({
    super.key,
    required this.datos,
    required this.suplemento,
    required this.tipoSolucionSeleccionada,
    required this.solucionesDisponibles,
  });

  @override
  State<Paso3Componentes> createState() => _Paso3ComponentesState();
}

class _Paso3ComponentesState extends State<Paso3Componentes> {
  late List<ComponenteNutricional> componentes;
  int _paginaActual = 0;


  @override
  void initState() {
    super.initState();
    print("==> Peso paciente: ${widget.datos.pesoPaciente}");
    print("==> Fórmula láctea: ${widget.datos.formulaLactea}");
    print("==> SuplementoParenteral: ${widget.suplemento}");
    print("==> Tipo solución seleccionada: ${widget.tipoSolucionSeleccionada}");
    print("==> Concentraciones disponibles:");
    widget.solucionesDisponibles[widget.tipoSolucionSeleccionada]?.forEach((k, v) {
      print("   $k => $v");
    });
    _inicializarComponentes();
  }


  void _inicializarComponentes() {
    final p = widget.datos.pesoPaciente;
    final f = widget.datos.formulaLactea;
    final s = widget.suplemento;
    final volTotal = s.liquidoSolucion;
    final factorVolumen = volTotal * p; // Convertir a litros
    final factorSolucionMadre = widget.solucionesDisponibles[widget.tipoSolucionSeleccionada] ?? {};
    double c(String key) => factorSolucionMadre[key] ?? 0;


    print("==> Factor volumen: $factorVolumen");
    print("==> Liquido volumen: $volTotal");


    componentes = [
      ComponenteNutricional(nombre: 'CHO', solucionMadre: volTotal * c('CHO (gr)') / p, solucionExtra: s.sg50 * 0.5 / p, formula: f * 0.1),
      ComponenteNutricional(nombre: 'PROT.', solucionMadre: volTotal * c('PROT. (GR)') / p, solucionExtra: s.proteinaExtra /p, formula: f * 0.03),
      ComponenteNutricional(nombre: 'LIP', solucionMadre: volTotal * c('LIP') / p, solucionExtra: s.intralipid * p, formula: f * 0.05),
      ComponenteNutricional(nombre: 'SODIO', solucionMadre: volTotal * c('NA++ (mEq)') / p, solucionExtra: s.nacl4M * 4 / p),
      ComponenteNutricional(nombre: 'POTASIO', solucionMadre: volTotal * c('K+ (mEq)') / p, solucionExtra: s.kcl2M * 2 / p),
      ComponenteNutricional(nombre: 'Cloro', solucionMadre: volTotal * c('Cl- (mEq)') / p),
      ComponenteNutricional(nombre: 'Calcio', solucionMadre: volTotal * c('Ca++ (mg)') / p),
      ComponenteNutricional(nombre: 'Fósforo', solucionMadre: volTotal * c('P- (mEq)') / p),
      ComponenteNutricional(nombre: 'Magnesio', solucionMadre: volTotal * c('Mg++ (mEq)') / p),
      ComponenteNutricional(nombre: 'Zinc', solucionMadre: volTotal * c('Zn (ug)') / p),
      ComponenteNutricional(nombre: 'Cobre', solucionMadre: volTotal * c('Cu (ug)') / p),
      ComponenteNutricional(nombre: 'Yodo', solucionMadre: volTotal * c('I (ug)') / p),
      ComponenteNutricional(nombre: 'Cromo', solucionMadre: volTotal * c('Cr (ug)') / p),
      ComponenteNutricional(nombre: 'Multivitamínico', solucionMadre: volTotal * c('Mvi (ml)') / p),
      ComponenteNutricional(nombre: 'Heparina', solucionMadre: volTotal * c('Heparina') / p),
      ComponenteNutricional(nombre: 'Kcal', solucionMadre: volTotal * c('Kcal') / p),
    ];
  }



  double _calcularKcal(String nombre, double cantidad) {
    switch (nombre) {
      case 'CHO':
      case 'PROT.':
        return cantidad * 4;
      case 'LIP':
        return cantidad * 9;
      default:
        return 0;
    }
  }

  Widget _buildCard(ComponenteNutricional c) {
    final aumentoController = TextEditingController(
      text: c.aumentoManual.toStringAsFixed(2),

      );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),


      child: Card(
              
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF4FCFD), // fondo uniforme, coherente con el resto de la app
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Título del componente
              Text(
                c.nombre,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87, // mayor contraste para buena legibilidad
                ),
              ),
              const SizedBox(height: 16),

              // Datos clínicos
              _buildDato('Solución madre', c.solucionMadre),
              _buildDato('Solución extra', c.solucionExtra),
              _buildDato('Fórmula', c.formula),

              const SizedBox(height: 20),

              // Campo editable: Aumento
              const Text(
                'Aumento',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 20),
              _buildDato('Total Parenteral', c.totalParenteral),
              _buildDato('Total Parenteral + FLa', c.totalParenteralMasFormula),
              _buildDato('Total con aumento', c.totalConAumento),
              _buildDato('Total con aumento + FLa', c.totalConAumentoMasFormula),

              if (["CHO", "PROT.", "LIP"].contains(c.nombre)) ...[
                const SizedBox(height: 12),
                _buildDato('Calorías', _calcularKcal(c.nombre, c.totalParenteral)),
              ],
            ],
          ),
        ),
      ),

    );
  }

  Widget _buildDato(String label, double valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle( fontWeight: FontWeight.w500, color: Colors.teal),),
          Text(valor.toStringAsFixed(2), style: const TextStyle(fontWeight: FontWeight.w500, color: Colors.teal)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'Paso 5: Resumen de Componentes',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal),
          ),
        ),
        Expanded(
          child: PageView.builder(
            itemCount: componentes.length,
            controller: PageController(viewportFraction: 0.85),
            onPageChanged: (index) {
              setState(() => _paginaActual = index);
            },
            itemBuilder: (context, index) {
              return _buildCard(componentes[index]);
            },
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(componentes.length, (index) => _buildIndicador(index == _paginaActual)),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildIndicador(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isActive ? 16 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive ? Colors.teal : Colors.teal.shade200,
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}
