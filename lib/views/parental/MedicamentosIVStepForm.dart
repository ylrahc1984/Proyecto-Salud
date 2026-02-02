import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class MedicamentosIVStepForm extends StatefulWidget {
  final void Function(bool completo, double totalCc)? onComplete;

  const MedicamentosIVStepForm({super.key, this.onComplete});

  @override
  State<MedicamentosIVStepForm> createState() => _MedicamentosIVStepFormState();
}

class _MedicamentosIVStepFormState extends State<MedicamentosIVStepForm> {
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
  double totalCc = 0.0;

  @override
  void initState() {
    super.initState();
    _attachListeners();
  }

  void _attachListeners() {
    for (var med in medicamentos) {
      med.attachListeners(_recalcular);
    }
  }

  void agregarMedicamento() {
    setState(() {
      final nuevo = MedicamentoEntry();
      nuevo.attachListeners(_recalcular);
      medicamentos.add(nuevo);
    });
  }

  void eliminarMedicamento(MedicamentoEntry med) {
    setState(() {
      medicamentos.remove(med);
      med.dispose();
      _recalcular();
    });
  }

  void _recalcular() {
    bool formularioValido = true;
    double total = 0;
    String detalle = '';

    for (var med in medicamentos) {
      final nombre = med.nombre;
      final mg = double.tryParse(med.mgController.text);
      final frecuencia = double.tryParse(med.frecuenciaController.text);

      if (nombre == null ||
          nombre.isEmpty ||
          mg == null ||
          frecuencia == null ||
          frecuencia <= 0) {
        formularioValido = false;
        continue;
      }

      final concentracion = concentraciones[nombre] ?? 1;
      final cc = (mg / concentracion) * (24 / frecuencia);
      total += cc;

      detalle +=
          '\n$nombre: ${mg.toStringAsFixed(1)} mg x $frecuencia veces → ${cc.toStringAsFixed(2)} cc';
    }

    if (!formularioValido || total == 0) {
      widget.onComplete?.call(false, 0);
      setState(() {
        resultado = '';
        totalCc = 0;
      });
      return;
    }

    final resultadoTexto = '''
    📋 Resultado por medicamento:
    🔹 Total: ${total.toStringAsFixed(2)} cc
    ''';

    setState(() {
      resultado = resultadoTexto;
      totalCc = total;
    });

    widget.onComplete?.call(true, total);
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
    return Column(
      children: [
        for (var med in medicamentos) _buildMedicamentoRow(med),
        TextButton.icon(
          onPressed: agregarMedicamento,
          icon: const Icon(Icons.add),
          label: const Text('Agregar medicamento'),
        ),
        const SizedBox(height: 16),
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
    );
  }

  Widget _buildNumberField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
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
          isDense: true, // reduce altura vertical
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 10,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.indigo.shade100),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.indigo.shade100),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.indigo.shade400, width: 1.5),
          ),
        ),
        inputFormatters: [
          // Permitir solo números y un punto decimal
          FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
        ],
      ),
    );
  }

  Widget _buildMedicamentoRow(MedicamentoEntry med) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: med.nombre,
                  style: const TextStyle(fontSize: 16, color: Colors.black87),
                  dropdownColor: Colors.white,
                  icon: const Icon(Icons.arrow_drop_down, color: Colors.indigo),
                  decoration: InputDecoration(
                    labelText: 'Medicamento',
                    labelStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.indigo,
                    ),
                    isDense: true, // para mantenerlo compacto
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: Colors.indigo.shade100),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: Colors.indigo.shade100),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(
                        color: Colors.indigo.shade400,
                        width: 1.5,
                      ),
                    ),
                  ),
                  items:
                      concentraciones.keys
                          .where(
                            (nombre) =>
                                med.nombre == nombre || // permitir el actual
                                !medicamentos.any(
                                  (m) => m.nombre == nombre && m != med,
                                ),
                          ) // excluir si ya está usado
                          .map((nombre) {
                            return DropdownMenuItem(
                              value: nombre,
                              child: Text(
                                nombre,
                                style: const TextStyle(
                                  fontSize: 15,
                                  color: Colors.black87,
                                ),
                              ),
                            );
                          })
                          .toList(),

                  onChanged:
                      (value) => setState(() {
                        med.nombre = value ?? '';
                        _recalcular();
                      }),
                ),
              ),
              IconButton(
                onPressed: () => eliminarMedicamento(med),
                icon: const Icon(Icons.remove_circle, color: Colors.red),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _buildNumberField(med.mgController, 'MG administrados'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildNumberField(
                  med.frecuenciaController,
                  'Frecuencia diaria',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class MedicamentoEntry {
  String? nombre;
  final TextEditingController mgController = TextEditingController();
  final TextEditingController frecuenciaController = TextEditingController();

  void attachListeners(VoidCallback callback) {
    mgController.addListener(callback);
    frecuenciaController.addListener(callback);
  }

  void dispose() {
    mgController.dispose();
    frecuenciaController.dispose();
  }
}
