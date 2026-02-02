import 'package:flutter/material.dart';

class InfusionContinuaPage extends StatefulWidget {
  final Function(double) onTotalChanged;

  const InfusionContinuaPage({super.key, required this.onTotalChanged});

  @override
  State<InfusionContinuaPage> createState() => _InfusionContinuaPageState();
}

class _InfusionContinuaPageState extends State<InfusionContinuaPage> {
  final _formKey = GlobalKey<FormState>();

  final pesoController = TextEditingController();
  final heparinaController = TextEditingController();
  final dopaController = TextEditingController();
  final adrenaController = TextEditingController();
  final dobutController = TextEditingController();
  final hco3Controller = TextEditingController();
  final insulinaController = TextEditingController();
  final aguaController = TextEditingController();

  String resultado = '';

  @override
  void dispose() {
    pesoController.dispose();
    heparinaController.dispose();
    dopaController.dispose();
    adrenaController.dispose();
    dobutController.dispose();
    hco3Controller.dispose();
    insulinaController.dispose();
    aguaController.dispose();
    super.dispose();
  }

  void calcular() {
    if (_formKey.currentState!.validate()) {
      final peso = double.tryParse(pesoController.text) ?? 0;

      final soluciones = {
        'Sol. Heparina': double.tryParse(heparinaController.text) ?? 0,
        'Dopamina': double.tryParse(dopaController.text) ?? 0,
        'Adrenalina': double.tryParse(adrenaController.text) ?? 0,
        'Dobutamina': double.tryParse(dobutController.text) ?? 0,
        'HCO3': double.tryParse(hco3Controller.text) ?? 0,
        'Insulina': double.tryParse(insulinaController.text) ?? 0,
        'Agua Biodestilada': double.tryParse(aguaController.text) ?? 0,
      };

      double totalCcKgDia = 0;
      String detalle = '';

      soluciones.forEach((nombre, ccHora) {
        final cc24h = ccHora * 24;
        final ccKgDia = cc24h / peso;
        totalCcKgDia += ccKgDia;

        detalle +=
            '\n$nombre: ${ccHora.toStringAsFixed(2)} cc/h  →  ${ccKgDia.toStringAsFixed(2)} cc/kg/día';
      });

      final resultadoTexto = '''
      📋 Resultado por Solución:
      $detalle

      🔹 Total: ${totalCcKgDia.toStringAsFixed(2)} cc/kg/día
      ''';

      // ✅ Llamar al callback para comunicar el total
      widget.onTotalChanged(totalCcKgDia);

      showDialog(
        context: context,
        builder:
            (_) => AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: const Text(
                'Resultado de la infusión continua',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              content: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _seccionTitulo('📋 Detalle por Solución'),
                    ...soluciones.entries.map((entry) {
                      final cc24h = entry.value * 24;
                      final ccKgDia = cc24h / peso;
                      return _itemResultado(
                        entry.key,
                        '${entry.value.toStringAsFixed(2)} cc/h → ${ccKgDia.toStringAsFixed(2)} cc/kg/día',
                      );
                    }),
                    const Divider(height: 24),
                    _seccionTitulo('🔹 Total'),
                    _itemResultado(
                      'Líquidos totales',
                      '${totalCcKgDia.toStringAsFixed(2)} cc/kg/día',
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
              'Infusión Continua - Registro de Líquidos',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),
            const SizedBox(height: 16),
            _buildNumberField(pesoController, 'Peso del paciente (kg)'),
            _buildNumberField(heparinaController, 'Solución Heparina (cc/h)'),
            _buildNumberField(dopaController, 'Dopamina (cc/h)'),
            _buildNumberField(adrenaController, 'Adrenalina (cc/h)'),
            _buildNumberField(dobutController, 'Dobutamina (cc/h)'),
            _buildNumberField(hco3Controller, 'HCO3 (cc/h)'),
            _buildNumberField(insulinaController, 'Insulina (cc/h)'),
            _buildNumberField(aguaController, 'Agua Biodestilada (cc/h)'),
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
