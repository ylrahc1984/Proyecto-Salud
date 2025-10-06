import 'package:flutter/material.dart';

class TotalOtrasSolucionesForm extends StatefulWidget {
  const TotalOtrasSolucionesForm({super.key});

  @override
  State<TotalOtrasSolucionesForm> createState() => _TotalOtrasSolucionesFormState();
}

class _TotalOtrasSolucionesFormState extends State<TotalOtrasSolucionesForm> {
  final infusionesController = TextEditingController(text: '3.60');
  final medicamentosController = TextEditingController(text: '2.40');
  String resultado = '';

  void calcularTotal() {
    final inf = double.tryParse(infusionesController.text) ?? 0;
    final med = double.tryParse(medicamentosController.text) ?? 0;
    final total = inf + med;

    setState(() {
      resultado = '💧 Infusiones: ${inf.toStringAsFixed(2)} cc/kg/día'
          '\n💊 Medicamentos: ${med.toStringAsFixed(2)} cc/kg/día'
          '\n\n🔷 Total: ${total.toStringAsFixed(2)} cc/kg/día';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Resumen de Líquidos por Otras Soluciones',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),

          _buildInputField(infusionesController, 'Líquido por Infusión Continua (cc/kg/día)'),
          _buildInputField(medicamentosController, 'Líquido por Medicamentos (cc/kg/día)'),

          const SizedBox(height: 16),
          Center(
            child: ElevatedButton.icon(
              onPressed: calcularTotal,
              icon: const Icon(Icons.summarize),
              label: const Text('Calcular Total'),
            ),
          ),

          const SizedBox(height: 24),
          if (resultado.isNotEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.indigo.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: SelectableText(
                resultado,
                style: const TextStyle(fontSize: 14, color: Colors.black87),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildInputField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  void dispose() {
    infusionesController.dispose();
    medicamentosController.dispose();
    super.dispose();
  }
}
