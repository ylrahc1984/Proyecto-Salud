import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class FormulaLacteaForm extends StatefulWidget {
  const FormulaLacteaForm({super.key});

  @override
  State<FormulaLacteaForm> createState() => _FormulaLacteaFormState();
}

class _FormulaLacteaFormState extends State<FormulaLacteaForm> {
  final _formKey = GlobalKey<FormState>();

  final pesoController = TextEditingController();
  final volumenController = TextEditingController();

  String resultado = '';
  String? tipoLeche;

  final Map<String, double> caloriasPorCc = {
    'Fla pp': 0.7,
    'LM': 0.8,
    'Fla': 0.66,
  };

  final Map<String, double> conversionVoIv = {
    'Fla pp': 0.75,
    'LM': 0.75,
    'Fla': 0.75,
  };

  @override
  void dispose() {
    pesoController.dispose();
    volumenController.dispose();
    super.dispose();
  }

  void calcular() {
    if (_formKey.currentState!.validate() && tipoLeche != null) {
      final peso = double.tryParse(pesoController.text) ?? 0;
      final ccKgDia = double.tryParse(volumenController.text) ?? 0;

      final ccPorToma = (ccKgDia * peso) / 8;
      final calPorKgDia = ccKgDia * (caloriasPorCc[tipoLeche] ?? 0);
      final voConvertidoIV = ccKgDia * (conversionVoIv[tipoLeche] ?? 0);

      final resultadoTexto = '''
      🍼 Tipo de Leche: $tipoLeche
      📏 Volumen: ${ccKgDia.toStringAsFixed(1)} cc/kg/día
      🥄 Por toma (8 al día): ${ccPorToma.toStringAsFixed(1)} cc
      🔥 Calorías por kg/día: ${calPorKgDia.toStringAsFixed(1)} kcal
      💧 Conversión VO a IV: ${voConvertidoIV.toStringAsFixed(1)} cc
      ''';

      showDialog(
        context: context,
        builder:
            (_) => AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: const Text(
                '🍼 Resultado de la fórmula láctea',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              content: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _seccionTitulo('📋 Detalles de la Fórmula'),
                    _itemResultado('Tipo de Leche', '$tipoLeche'),
                    _itemResultado(
                      'Volumen',
                      '${ccKgDia.toStringAsFixed(1)} cc/kg/día',
                    ),
                    _itemResultado(
                      'Por toma (8 al día)',
                      '${ccPorToma.toStringAsFixed(1)} cc',
                    ),
                    _itemResultado(
                      'Calorías por kg/día',
                      '${calPorKgDia.toStringAsFixed(1)} kcal',
                    ),
                    _itemResultado(
                      'Conversión VO a IV',
                      '${voConvertidoIV.toStringAsFixed(1)} cc',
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
              'Cálculo de Fórmula Láctea para Neonatos',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),
            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              initialValue: tipoLeche,
              dropdownColor: Colors.white,
              icon: const Icon(Icons.arrow_drop_down, color: Colors.indigo),
              style: const TextStyle(fontSize: 16, color: Colors.black87),
              decoration: InputDecoration(
                labelText: 'Tipo de leche',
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
                  caloriasPorCc.keys.map((tipo) {
                    return DropdownMenuItem(
                      value: tipo,
                      child: Text(
                        tipo,
                        style: const TextStyle(
                          fontSize: 15,
                          color: Colors.black87,
                        ),
                      ),
                    );
                  }).toList(),
              onChanged: (value) => setState(() => tipoLeche = value),
              validator:
                  (value) =>
                      value == null ? 'Seleccione un tipo de leche' : null,
            ),
            const SizedBox(height: 16),
            _buildNumberField(
              pesoController,
              'Peso del paciente (kg)',
              min: 0.5,
              max: 10,
            ),
            _buildNumberField(
              volumenController,
              'Cantidad de leche (cc/kg/día)',
              min: 10,
              max: 200,
            ),
            const SizedBox(height: 24),
            Center(
              child: Container(
                // width: double.infinity,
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
                    'Calcular',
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
          final number = double.tryParse(value);
          if (number == null || number < 0) {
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

  Widget _buildResultadoBox(String texto) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.indigo.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: SelectableText(
        texto,
        style: const TextStyle(fontSize: 14, color: Colors.black87),
      ),
    );
  }
}
