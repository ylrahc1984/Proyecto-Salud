import 'package:flutter/material.dart';
import 'package:proyecto_salud/views/calculators/CalculoParenteralForm.dart';

class CalculoParenteralPage extends StatelessWidget {
  const CalculoParenteralPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF00B4D8),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(top: 64, left: 16, right: 16, bottom: 24),
            width: double.infinity,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Cálculo Parenteral',
                  style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  'Complete los siguientes campos para calcular la nutrición parenteral del paciente.',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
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
              child: const CalculoParenteralForm(),
            ),
          ),
        ],
      ),
    );
  }
}
