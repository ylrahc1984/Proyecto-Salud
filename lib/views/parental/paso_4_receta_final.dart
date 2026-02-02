import 'package:flutter/material.dart';
import 'package:proyecto_salud/models/RecetaParenteralFinal.dart';

class ParenteralMainPage extends StatefulWidget {
  const ParenteralMainPage({super.key});

  @override
  State<ParenteralMainPage> createState() => _ParenteralMainPageState();
}

class _ParenteralMainPageState extends State<ParenteralMainPage> {
  final PageController _pageController = PageController();

  late final RecetaParenteralFinal receta;

  int _currentPage = 0;

  final int totalPaginas = 5;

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
                Paso1SolucionMadre(),
                Paso2Suplementos(),
                Paso3Componentes(),
                Paso4ResumenLiquidos(),
                Paso5RecetaFinal(receta: receta),
              ],
            ),
          ),
          _buildBotonesNavegacion(),
        ],
      ),
    );
  }
}

class Paso1SolucionMadre extends StatelessWidget {
  const Paso1SolucionMadre({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Paso 1: Solución Madre'));
  }
}

class Paso2Suplementos extends StatelessWidget {
  const Paso2Suplementos({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Paso 2: Suplementos'));
  }
}

class Paso3Componentes extends StatelessWidget {
  const Paso3Componentes({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Paso 3: Componentes'));
  }
}

class Paso4ResumenLiquidos extends StatelessWidget {
  const Paso4ResumenLiquidos({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Paso 4: Resumen de Líquidos'));
  }
}

class Paso5RecetaFinal extends StatelessWidget {
  final RecetaParenteralFinal receta;

  const Paso5RecetaFinal({super.key, required this.receta});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFE3F2FD), Color(0xFFFFFFFF)],
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Paso 4: Receta final para expediente clínico',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 20),
            Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              color: Colors.white,
              shadowColor: Colors.black12,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Componentes parenterales',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildDetalleFila(
                      'Solución base (${receta.tipoSolucion})',
                      '${receta.volumenSolucion.toStringAsFixed(1)} cc',
                    ),
                    _buildDetalleFila(
                      'SG 50%',
                      '${receta.sg50.toStringAsFixed(1)} cc',
                    ),
                    _buildDetalleFila(
                      'Proteína extra',
                      '${receta.proteinaExtra.toStringAsFixed(1)} cc',
                    ),
                    _buildDetalleFila(
                      'NaCl 4M',
                      '${receta.nacl4M.toStringAsFixed(1)} cc',
                    ),
                    _buildDetalleFila(
                      'KCl 2M',
                      '${receta.kcl2M.toStringAsFixed(1)} cc',
                    ),
                    const Divider(height: 32),
                    const Text(
                      'Intralipid 20%',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildDetalleFila(
                      'Cantidad en gramos',
                      '${receta.intralipidGramos.toStringAsFixed(1)} g',
                    ),
                    _buildDetalleFila(
                      'Volumen equivalente',
                      '${receta.intralipidCC.toStringAsFixed(1)} cc',
                    ),
                    const Divider(height: 32),
                    const Text(
                      '',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      receta.recetaTexto,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetalleFila(String titulo, String valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            titulo,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
          ),
          Text(
            valor,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.indigo,
            ),
          ),
        ],
      ),
    );
  }
}
