import 'package:flutter/material.dart';

class MedicamentosForm extends StatefulWidget {
  const MedicamentosForm({super.key});

  @override
  State<MedicamentosForm> createState() => _MedicamentosFormState();
}

class _MedicamentosFormState extends State<MedicamentosForm> {
  final _formKey = GlobalKey<FormState>();

  final Map<String, double> concentraciones = {
    'Amikacina': 2,
    'Aminofilina': 1,
    'Ampicilina': 100,
    'Cefotaxime': 100,
    'Ceftacidime': 180,
    'Cimetidina': 15,
    'Clindamicina': 150,
    'FBB': 5,
    'Gentamicina': 40,
    'Imipenen': 100,
    'Oxacilina': 100,
    'Vancomicina': 50,
  };

  final List<MedicamentoEntry> medicamentos = [MedicamentoEntry()];
  String resultado = '';

  void agregarMedicamento() {
    setState(() => medicamentos.add(MedicamentoEntry()));
  }

  void eliminarMedicamento(MedicamentoEntry med) {
    setState(() => medicamentos.remove(med));
  }

  void calcular() {
    if (_formKey.currentState!.validate()) {
      double totalCc = 0;
      String detalle = '';

      for (var med in medicamentos) {
        final nombre = med.nombre ?? '';
        final mg = double.tryParse(med.mgController.text) ?? 0;
        final frecuencia = double.tryParse(med.frecuenciaController.text) ?? 0;
        final concentracion = concentraciones[nombre] ?? 1;

        final cc = (mg / concentracion) * (24 / frecuencia);
        totalCc += cc;

        detalle +=
            '\n$nombre: ${mg.toStringAsFixed(1)} mg x $frecuencia veces → ${cc.toStringAsFixed(2)} cc';
      }

      final resultadoTexto = '''
      📋 Resultado por medicamento:
      $detalle

      🔹 Total: ${totalCc.toStringAsFixed(2)} cc
      ''';

      showDialog(
        context: context,
        builder:
            (_) => AlertDialog(
              title: const Text('Resultado del cálculo de medicamentos'),
              content: SingleChildScrollView(
                child: SelectableText(
                  resultadoTexto,
                  style: const TextStyle(fontSize: 14),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cerrar'),
                ),
              ],
            ),
      );
    }
  }

  @override
  void dispose() {
    for (var med in medicamentos) {
      med.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Registro de Medicamentos IV',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),

            for (var med in medicamentos) _buildMedicamentoRow(med),

            TextButton.icon(
              onPressed: agregarMedicamento,
              icon: const Icon(Icons.add),
              label: const Text('Agregar medicamento'),
            ),

            const SizedBox(height: 24),
            Center(
              child: ElevatedButton.icon(
                onPressed: calcular,
                icon: const Icon(Icons.calculate),
                label: const Text('Calcular'),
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
      ),
    );
  }

  Widget _buildNumberField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        style: const TextStyle(fontSize: 16, color: Colors.black87),
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.isEmpty)
            return 'Este campo es obligatorio';
          final number = double.tryParse(value);
          if (number == null || number < 0) return 'Ingrese un número válido';
          return null;
        },
      ),
    );
  }

  Widget _buildMedicamentoRow(MedicamentoEntry med) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: DropdownButtonFormField<String>(
                initialValue: med.nombre,
                style: const TextStyle(fontSize: 16, color: Colors.black87),
                decoration: const InputDecoration(
                  labelText: 'Medicamento',
                  labelStyle: TextStyle(color: Colors.indigo),
                  border: OutlineInputBorder(),
                ),
                dropdownColor: Colors.white,
                items:
                    concentraciones.keys.map((nombre) {
                      return DropdownMenuItem(
                        value: nombre,
                        child: Text(nombre),
                      );
                    }).toList(),
                onChanged: (value) => setState(() => med.nombre = value ?? ''),
                validator:
                    (value) =>
                        value == null || value.isEmpty
                            ? 'Seleccione un medicamento'
                            : null,
              ),
            ),
            IconButton(
              onPressed: () => eliminarMedicamento(med),
              icon: const Icon(Icons.remove_circle, color: Colors.red),
              tooltip: 'Eliminar medicamento',
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _buildNumberField(med.mgController, 'MG administrados'),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildNumberField(
                med.frecuenciaController,
                'Frecuencia diaria',
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

class MedicamentoEntry {
  String? nombre;
  final TextEditingController mgController = TextEditingController();
  final TextEditingController frecuenciaController = TextEditingController();

  void dispose() {
    mgController.dispose();
    frecuenciaController.dispose();
  }
}
