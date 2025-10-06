import 'package:flutter/material.dart';
import 'package:proyecto_salud/views/calculators/verificacion_solucion_form.dart';

class VerificacionSolucionPage extends StatelessWidget {
  const VerificacionSolucionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color(0xFF00B4D8), // azul bebé
      body: Column(
        children: [
          // Encabezado superior
          Container(
            padding: const EdgeInsets.only(top: 48, left: 16, right: 16, bottom: 24),
            width: double.infinity,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Verificación de Solución',
                  style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  'Ingrese los datos de la solución existente para verificar su aporte',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),

          // Contenedor blanco redondeado
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: const VerificacionSolucionForm(),
            ),
          ),
        ],
      ),
    );
  }
}
