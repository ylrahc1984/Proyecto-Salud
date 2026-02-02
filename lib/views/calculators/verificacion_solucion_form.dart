import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class VerificacionSolucionForm extends StatefulWidget {
  const VerificacionSolucionForm({super.key});

  @override
  State<VerificacionSolucionForm> createState() =>
      _VerificacionSolucionFormState();
}

class _VerificacionSolucionFormState extends State<VerificacionSolucionForm> {
  final _formKey = GlobalKey<FormState>();

  final pesoController = TextEditingController();
  final volumenSolucionController = TextEditingController();
  final sg50Controller = TextEditingController();
  final naclController = TextEditingController();
  final kclController = TextEditingController();
  final gluconatoController = TextEditingController();

  String resultado = '';
  String _tipoGlucosa = '10%'; // ✅ Valor por defecto

  @override
  void dispose() {
    pesoController.dispose();
    volumenSolucionController.dispose();
    sg50Controller.dispose();
    naclController.dispose();
    kclController.dispose();
    gluconatoController.dispose();
    super.dispose();
  }

  void calcular() {
    if (_formKey.currentState!.validate()) {
      final peso = double.tryParse(pesoController.text) ?? 0;
      final volumenBase = double.tryParse(volumenSolucionController.text) ?? 0;
      final sg50 = double.tryParse(sg50Controller.text) ?? 0;
      final nacl = double.tryParse(naclController.text) ?? 0;
      final kcl = double.tryParse(kclController.text) ?? 0;
      final gluconato = double.tryParse(gluconatoController.text) ?? 0;

      final factor = _tipoGlucosa == '10%' ? 0.10 : 0.05;

      final aporteGlucosa = (volumenBase * factor) + (sg50 * 0.5);
      final glucosaMgKgMin = (aporteGlucosa * 1000) / (peso * 1440);
      final liquidosCcKg = (volumenBase + sg50 + nacl + kcl) / peso;
      final concentracion =
          (((volumenBase * factor) + (sg50 * 0.5)) * 100) /
          (volumenBase + sg50);
      final sodioMmolKg = (nacl * 4) / peso;
      final potasioMmolKg = (kcl * 2) / peso;
      final calcioMgKg = (gluconato * 100) / peso;

      final gramosGlucosaKg = aporteGlucosa / peso;

      final receta = '''
      📋 Verificación de Solución:
      - Peso: ${peso.toStringAsFixed(2)} kg
      - Tipo de Glucosada: SG $_tipoGlucosa
      - Volumen base: ${volumenBase.toStringAsFixed(1)} cc
      - SG 50%: ${sg50.toStringAsFixed(1)} cc

      🧪 Resultados por kg:
      - Glucosa: ${glucosaMgKgMin.toStringAsFixed(2)} mg/kg/min
      - Líquidos: ${liquidosCcKg.toStringAsFixed(2)} cc/kg
      - Concentración: ${concentracion.toStringAsFixed(2)}%
      - Na⁺: ${sodioMmolKg.toStringAsFixed(2)} mEq/kg
      - K⁺: ${potasioMmolKg.toStringAsFixed(2)} mEq/kg
      - Ca⁺⁺: ${calcioMgKg.toStringAsFixed(2)} mg/kg
      - Gramos glucosa/kg: ${gramosGlucosaKg.toStringAsFixed(2)}
      ''';

      showDialog(
        context: context,
        builder:
            (_) => AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: const Text(
                '🧾 Resultado de la receta',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.white54,
                ),
              ),
              content: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _seccionTitulo('📋 Verificación de Solución'),
                    _itemResultado('Peso', '${peso.toStringAsFixed(2)} kg'),
                    _itemResultado('Tipo de Glucosada', 'SG $_tipoGlucosa'),
                    _itemResultado(
                      'Volumen base',
                      '${volumenBase.toStringAsFixed(1)} cc',
                    ),
                    _itemResultado('SG 50%', '${sg50.toStringAsFixed(1)} cc'),

                    const Divider(height: 24),

                    _seccionTitulo('🧪 Resultados por kg'),
                    _itemResultado(
                      'Glucosa',
                      '${glucosaMgKgMin.toStringAsFixed(2)} mg/kg/min',
                    ),
                    _itemResultado(
                      'Líquidos',
                      '${liquidosCcKg.toStringAsFixed(2)} cc/kg',
                    ),
                    _itemResultado(
                      'Concentración',
                      '${concentracion.toStringAsFixed(2)} %',
                    ),
                    _itemResultado(
                      'Na⁺',
                      '${sodioMmolKg.toStringAsFixed(2)} mEq/kg',
                    ),
                    _itemResultado(
                      'K⁺',
                      '${potasioMmolKg.toStringAsFixed(2)} mEq/kg',
                    ),
                    _itemResultado(
                      'Ca⁺⁺',
                      '${calcioMgKg.toStringAsFixed(2)} mg/kg',
                    ),
                    _itemResultado(
                      'Gramos glucosa/kg',
                      gramosGlucosaKg.toStringAsFixed(2),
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
      padding: const EdgeInsets.only(top: 12, bottom: 8),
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
      padding: const EdgeInsets.symmetric(vertical: 2.5),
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
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Verificación de Solución Existente',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),
            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              initialValue: _tipoGlucosa,
              style: const TextStyle(color: Colors.black87, fontSize: 16),
              icon: const Icon(Icons.arrow_drop_down, color: Colors.indigo),
              dropdownColor: Colors.white,
              decoration: InputDecoration(
                labelText: 'Tipo de Glucosada',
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
              ),
              items: const [
                DropdownMenuItem(
                  value: '10%',
                  child: Text(
                    'SG 10%',
                    style: TextStyle(fontSize: 15, color: Colors.black87),
                  ),
                ),
                DropdownMenuItem(
                  value: '5%',
                  child: Text(
                    'SG 5%',
                    style: TextStyle(fontSize: 15, color: Colors.black87),
                  ),
                ),
              ],
              onChanged: (value) {
                setState(() => _tipoGlucosa = value!);
              },
            ),

            const SizedBox(height: 16),
            _buildNumberField(pesoController, 'Peso del paciente (kg)'),

            _buildNumberField(volumenSolucionController, 'Volumen base (cc)'),
            _buildNumberField(sg50Controller, 'SG al 50% (cc)'),
            _buildNumberField(naclController, 'NaCl (cc)'),
            _buildNumberField(kclController, 'KCl (cc)'),
            _buildNumberField(gluconatoController, 'Gluconato de calcio (cc)'),
            const SizedBox(height: 24),
            Center(
              child: Container(
                //width: double.infinity,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF42A5F5), Color(0xFF1E88E5)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blueAccent.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ElevatedButton.icon(
                  onPressed: calcular,
                  icon: const Icon(Icons.calculate_outlined),
                  label: const Text(
                    'Verificar solución',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.transparent,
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
            if (resultado.isNotEmpty) _buildResultadoBox(resultado),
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
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
        ],
      ),
    );
  }

  Widget _buildResultadoBox(String texto) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE3F2FD),
        borderRadius: BorderRadius.circular(20),
      ),
      child: SelectableText(
        texto,
        style: const TextStyle(fontSize: 14, color: Colors.black87),
      ),
    );
  }
}
