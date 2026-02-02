import 'package:flutter/material.dart';

class MedicamentosPage extends StatefulWidget {
  final Function(double) onTotalChanged;

  const MedicamentosPage({super.key, required this.onTotalChanged});

  @override
  State<MedicamentosPage> createState() => _MedicamentosPageState();
}

class _MedicamentosPageState extends State<MedicamentosPage> {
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
      final List<Widget> detalleWidgets = [];

      for (var med in medicamentos) {
        final nombre = med.nombre ?? '';
        final mg = double.tryParse(med.mgController.text) ?? 0;
        final frecuencia = double.tryParse(med.frecuenciaController.text) ?? 0;
        final concentracion = concentraciones[nombre] ?? 1;

        final cc = (mg / concentracion) * (24 / frecuencia);
        totalCc += cc;

        detalleWidgets.add(
          _itemResultado(
            nombre,
            '${mg.toStringAsFixed(1)} mg x ${frecuencia.toStringAsFixed(1)} → ${cc.toStringAsFixed(2)} cc',
          ),
        );
      }

      // Notificar total calculado
      widget.onTotalChanged(totalCc);

      // Mostrar el diálogo refinado
      showDialog(
        context: context,
        builder:
            (_) => AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: const Text(
                'Resultado del cálculo de medicamentos',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              content: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _seccionTitulo('📋 Detalle por Medicamento'),
                    ...detalleWidgets,
                    const Divider(height: 24),
                    _seccionTitulo('🔹 Total'),
                    _itemResultado(
                      'Volumen total',
                      '${totalCc.toStringAsFixed(2)} cc',
                    ),
                  ],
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

  Widget _seccionTitulo(String titulo) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 6),
      child: Text(
        titulo,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _itemResultado(String titulo, String valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Text(titulo)),
          const SizedBox(width: 8),
          Text(
            valor,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    for (var med in medicamentos) {
      med.dispose();
    }
    super.dispose();
  }

  Widget _buildNumberField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        style: const TextStyle(color: Colors.black87, fontSize: 16),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(
            fontWeight: FontWeight.w500,
            color: Colors.indigo,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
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
            borderSide: BorderSide(color: Colors.indigo.shade400, width: 1.8),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Colors.redAccent),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Colors.red, width: 1.5),
          ),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Este campo es obligatorio';
          }
          final number = double.tryParse(value);
          if (number == null || number < 0) {
            return 'Ingrese un número válido';
          }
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
                dropdownColor: Colors.white,
                icon: const Icon(Icons.arrow_drop_down, color: Colors.indigo),
                decoration: InputDecoration(
                  labelText: 'Medicamento',
                  labelStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.indigo,
                  ),
                  isDense: true,
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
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
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: Colors.redAccent),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: Colors.red, width: 1.5),
                  ),
                ),
                items:
                    concentraciones.keys.map((nombre) {
                      return DropdownMenuItem(
                        value: nombre,
                        child: Text(
                          nombre,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.black87,
                          ),
                        ),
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
              'Registro de Medicamentos',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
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
              child: Container(
                // width: double.infinity,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF26C6DA), Color(0xFF00ACC1)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.teal.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ElevatedButton.icon(
                  onPressed: calcular,
                  icon: const Icon(Icons.auto_fix_high_rounded),
                  label: const Text(
                    'Calcular',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    foregroundColor: Colors.white,
                    shadowColor: Colors.transparent,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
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
