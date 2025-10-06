import 'package:flutter/material.dart';
import 'package:proyecto_salud/views/solucionesIntravenosas/infusion_continua_page.dart' as page1;
import 'package:proyecto_salud/views/solucionesIntravenosas/MedicamentosPage.dart' as page2;
import 'package:proyecto_salud/views/solucionesIntravenosas/TotalOtrasSolucionesPage.dart' as page3;

class OtrasSolucionesView extends StatefulWidget {
  const OtrasSolucionesView({super.key});

  @override
  State<OtrasSolucionesView> createState() => _OtrasSolucionesViewState();
}

class _OtrasSolucionesViewState extends State<OtrasSolucionesView> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  double totalInfusiones = 0.0;
  double totalMedicamentos = 0.0;

  final List<String> _titles = [
    'Infusión Continua',
    'Medicamentos / Antibióticos',
    'Ver Total Combinado',
  ];

  void _nextPage() {
    if (_currentIndex < _titles.length - 1) {
      setState(() => _currentIndex++);
      _pageController.animateToPage(
        _currentIndex,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousPage() {
    if (_currentIndex > 0) {
      setState(() => _currentIndex--);
      _pageController.animateToPage(
        _currentIndex,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  Widget _getCurrentPage(int index) {
    switch (index) {
      case 0:
        return page1.InfusionContinuaPage(
          onTotalChanged: (valor) {
            setState(() => totalInfusiones = valor);
          },
        );
      case 1:
        return page2.MedicamentosPage(
          onTotalChanged: (valor) {
            setState(() => totalMedicamentos = valor);
          },
        );
      case 2:
        return page3.TotalOtrasSolucionesPage(
          totalInfusiones: totalInfusiones,
          totalMedicamentos: totalMedicamentos,
          embedded: true, // Para usar como parte de la vista
        );
      default:
        return const SizedBox();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF00B4D8),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(top: 64, left: 16, right: 16, bottom: 24),
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Otras Soluciones Intravenosas',
                  style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  _titles[_currentIndex],
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _titles.length,
                      itemBuilder: (_, index) => _getCurrentPage(index),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (_currentIndex > 0)
                        ElevatedButton(
                          onPressed: _previousPage,
                          child: const Text('Anterior'),
                        ),
                      if (_currentIndex < _titles.length - 1)
                        ElevatedButton(
                          onPressed: _nextPage,
                          child: const Text('Siguiente'),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
