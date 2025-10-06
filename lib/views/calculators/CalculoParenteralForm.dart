import 'package:flutter/material.dart';

class CalculoParenteralForm extends StatefulWidget {
  const CalculoParenteralForm({super.key});

  @override
  State<CalculoParenteralForm> createState() => _CalculoParenteralFormState();
}

class _CalculoParenteralFormState extends State<CalculoParenteralForm> {
  final pesoController = TextEditingController();
  String? solucionSeleccionada;

  final Map<String, Map<String, double>> soluciones = {
    'P5':  {'CHO': 5, 'PROT': 1, 'Na': 2, 'K': 2},
    'P10': {'CHO': 10, 'PROT': 2, 'Na': 4, 'K': 4},
    'P15': {'CHO': 15, 'PROT': 3, 'Na': 6, 'K': 6},
    'A':   {'CHO': 12, 'PROT': 2.5, 'Na': 3, 'K': 4},
    'B':   {'CHO': 8, 'PROT': 1.5, 'Na': 2, 'K': 3},
    'C':   {'CHO': 6, 'PROT': 1, 'Na': 1.5, 'K': 2},
    '911': {'CHO': 20, 'PROT': 4, 'Na': 8, 'K': 8},
  };

  @override
  void dispose() {
    pesoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final seleccion = solucionSeleccionada != null ? soluciones[solucionSeleccionada!] : null;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Paso 1: Datos del paciente y solución madre',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: pesoController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black,
              fontWeight: FontWeight.w500,
            ),
            decoration: const InputDecoration(
              labelText: 'Peso del paciente (kg)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            value: solucionSeleccionada,
            style: const TextStyle(
              fontSize: 16, 
              color: Colors.black
            ),
            decoration: const InputDecoration(
              labelText: 'Tipo de solución madre',
              border: OutlineInputBorder(),
            ),
            items: soluciones.keys.map((tipo) {
              return DropdownMenuItem(
                value: tipo,
                child: Text(tipo),
              );
            }).toList(),
            onChanged: (value) => setState(() => solucionSeleccionada = value),
          ),
          const SizedBox(height: 24),

          if (seleccion != null)
            Card(
              margin: const EdgeInsets.only(bottom: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Componentes de la solución seleccionada:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text('Carbohidratos (CHO): ${seleccion['CHO']} g'),
                    Text('Proteínas (PROT): ${seleccion['PROT']} g'),
                    Text('Sodio (Na+): ${seleccion['Na']} mEq'),
                    Text('Potasio (K+): ${seleccion['K']} mEq'),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
