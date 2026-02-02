import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SolucionElectrolitosForm extends StatefulWidget {
  const SolucionElectrolitosForm({super.key});

  @override
  State<SolucionElectrolitosForm> createState() =>
      _SolucionElectrolitosFormState();
}

class _SolucionElectrolitosFormState extends State<SolucionElectrolitosForm> {
  final _formKey = GlobalKey<FormState>();

  final pesoController = TextEditingController();
  final liquidoController = TextEditingController();
  final glucosaController = TextEditingController();
  final sodioController = TextEditingController();
  final potasioController = TextEditingController();
  final calcioController = TextEditingController();

  String resultado = '';
  String sgSeleccionada = 'SG 5%';

  double get factorSG => sgSeleccionada == 'SG 5%' ? 0.05 : 0.10;

  @override
  void dispose() {
    pesoController.dispose();
    liquidoController.dispose();
    glucosaController.dispose();
    sodioController.dispose();
    potasioController.dispose();
    calcioController.dispose();
    super.dispose();
  }

  void calcular() {
    if (_formKey.currentState!.validate()) {
      final peso = double.parse(pesoController.text); // A3
      final volumenKg = double.parse(liquidoController.text); // B3
      final glucosa = double.parse(glucosaController.text); // C3
      final sodio = double.parse(sodioController.text); // D3
      final potasio = double.parse(potasioController.text); // E3
      final calcio = double.parse(calcioController.text); // F3

      // Base
      final volumenTotal = peso * volumenKg; // B14 = C3 * A3

      // SG 50%
      /*final cantidadSG50 =
          (((glucosa * peso) * 1.44) - (factorSG * peso * volumenKg)) / 0.45;
      */
      final double resultadoSG50 =
          (((glucosa * peso) * 1.44) - (factorSG * peso * volumenKg)) / 0.45;

      final double cantidadSG50 = resultadoSG50 < 0 ? 0 : resultadoSG50;

      // SG 5% o SG 10%
      final cantidadSGx = volumenTotal - resultadoSG50;

      // Electrolitos
      final cantidadNaCl = (sodio * peso) / 4;
      final cantidadKCl = (potasio * peso) / 2;
      final cantidadCaGluconato = (calcio * peso) / 100;

      // Concentración final de glucosa
      final concentracionFinal =
          ((((cantidadSGx * factorSG) + (resultadoSG50 * 0.5)) * 100) /
              (cantidadSGx + resultadoSG50)) /
          100;

      // Líquidos totales por kg
      final liquidosTotales =
          (cantidadSGx +
              cantidadSG50 +
              cantidadNaCl +
              cantidadKCl +
              cantidadCaGluconato) /
          peso;

      // Glucosa a gastar
      final cantidadAGastar = (peso * glucosa) - resultadoSG50;

      showDialog(
        context: context,
        builder:
            (_) => AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: const Text('Resultado de la receta'),
              content: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '📋 Parámetros Base',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    _dato('Peso', '${peso.toStringAsFixed(2)} kg'),
                    _dato(
                      'Volumen total',
                      '${volumenKg.toStringAsFixed(1)} cc/kg/día',
                    ),
                    _dato('Glucosa', '${glucosa.toStringAsFixed(2)} mg/kg/min'),
                    const SizedBox(height: 12),
                    Text(
                      '🧪 $sgSeleccionada + SG 50%',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    _dato(
                      sgSeleccionada,
                      '${cantidadSGx.toStringAsFixed(1)} cc',
                    ),
                    _dato('SG 50%', '${cantidadSG50.toStringAsFixed(1)} cc'),
                    _dato('NaCl 4M', '${cantidadNaCl.toStringAsFixed(1)} cc'),
                    _dato('KCl 2M', '${cantidadKCl.toStringAsFixed(1)} cc'),
                    _dato(
                      'Ca Gluconato',
                      '${cantidadCaGluconato.toStringAsFixed(1)} cc',
                    ),
                    _dato(
                      'Concentración final',
                      '${(concentracionFinal * 100).toStringAsFixed(2)} %',
                    ),
                    _dato(
                      'Líquidos Totales',
                      '${liquidosTotales.toStringAsFixed(2)} cc/kg',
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

  // Método de utilidad
  Widget _dato(String titulo, String valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(titulo),
          Text(valor, style: const TextStyle(fontWeight: FontWeight.w600)),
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
              'Datos del Paciente',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),
            const SizedBox(height: 16),
            _buildNumberField(
              pesoController,
              'Peso del paciente (kg)',
              min: 0.5,
              max: 10,
            ),
            _buildNumberField(
              liquidoController,
              'Volumen (cc/kg/día)',
              min: 10,
              max: 150,
            ),
            _buildNumberField(
              glucosaController,
              'Glucosa (mg/kg/min)',
              min: 3,
              max: 20,
            ),
            _buildNumberField(
              sodioController,
              'Sodio (mEq/kg)',
              min: 0,
              max: 10,
            ),
            _buildNumberField(
              potasioController,
              'Potasio (mEq/kg)',
              min: 0,
              max: 10,
            ),
            _buildNumberField(
              calcioController,
              'Gluconato de calcio (mg)',
              min: 0,
              max: 400,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: sgSeleccionada,
              style: const TextStyle(color: Colors.black87, fontSize: 16),
              dropdownColor: Colors.white,
              icon: const Icon(Icons.arrow_drop_down, color: Colors.indigo),
              decoration: InputDecoration(
                labelText: 'Tipo de solución glucosada',
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Colors.indigo,
                  fontSize: 16,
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
              items:
                  ['SG 5%', 'SG 10%']
                      .map(
                        (tipo) => DropdownMenuItem(
                          value: tipo,
                          child: Text(
                            tipo,
                            style: const TextStyle(fontSize: 15),
                          ),
                        ),
                      )
                      .toList(),
              onChanged: (valor) {
                sgSeleccionada = valor!;
              },
            ),

            const SizedBox(height: 24),
            Center(
              child: Container(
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
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: ElevatedButton.icon(
                  onPressed: calcular,
                  icon: const Icon(Icons.calculate_outlined),
                  label: const Text(
                    'Calcular receta',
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

  Widget _buildNumberField(
    TextEditingController controller,
    String label, {
    required double min,
    required double max,
  }) {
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

          final number = double.tryParse(value.replaceAll(',', '.'));
          if (number == null) {
            return 'Ingrese un número válido';
          }

          if (number < min || number > max) {
            return 'Debe estar entre $min y $max';
          }

          return null;
        },
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
        ],
      ),
    );
  }

  /*
  Widget _buildNumberField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        style: const TextStyle(
          color: Colors.black87,
          fontSize: 16,
        ),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(
            fontWeight: FontWeight.w500,
            color: Colors.indigo,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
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
          // Permitir solo números y un punto decimal
          FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
        ],
      ),
    );
  }

*/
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
