import 'package:flutter/material.dart';
import 'package:proyecto_salud/views/calculators/solucion_electrolitos_form.dart';

class SolucionElectrolitosPage extends StatelessWidget {
  const SolucionElectrolitosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Color(0xFF00B4D8), // azul bebé
      body: Column(
        children: [
          // Encabezado visual (puede sustituir al AppBar)
          Container(
            padding: const EdgeInsets.only(top: 48, left: 16, right: 16, bottom: 24),
            width: double.infinity,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Cálculo de Solución',
                  style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  'Complete los datos para calcular la solución intravenosa',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),

          // Contenedor blanco redondeado que contiene el formulario
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: const SolucionElectrolitosForm(),
            ),
          ),
        ],
      ),
    );
  }
}
