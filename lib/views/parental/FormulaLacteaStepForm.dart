import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class FormulaLacteaStepForm extends StatefulWidget {
  final TextEditingController pesoController;
  final void Function(
    bool completo,
    double totalCcConvertido,
    double caloriasFormula,
    double volumen,
  )?
  onComplete;

  const FormulaLacteaStepForm({
    super.key,
    required this.pesoController,
    this.onComplete,
  });

  @override
  State<FormulaLacteaStepForm> createState() => _FormulaLacteaStepFormState();
}

class _FormulaLacteaStepFormState extends State<FormulaLacteaStepForm> {
  final volumenController = TextEditingController();
  String? tipoLeche;
  String resultado = '';
  double resultadoCcConvertido = 0.0;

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
  void initState() {
    super.initState();
    volumenController.addListener(_recalcular);
    widget.pesoController.addListener(_recalcular);
  }

  void _recalcular() {
    final peso = double.tryParse(widget.pesoController.text);
    final volumen = double.tryParse(volumenController.text);

    if (tipoLeche == null ||
        peso == null ||
        peso <= 0 ||
        volumen == null ||
        volumen <= 0) {
      _notificarIncompleto();
      return;
    }

    final ccPorToma = (volumen * peso) / 8; // cc por toma (8 tomas al día)
    final calPorKgDia =
        volumen * (caloriasPorCc[tipoLeche] ?? 0); // Calorías por kg/día
    final voConvertidoIV =
        volumen * (conversionVoIv[tipoLeche] ?? 0); // Conversión de VO a IV

    final resultadoTexto = '''
    🍼 Tipo de Leche: $tipoLeche
    📏 Volumen: ${volumen.toStringAsFixed(1)} cc/kg/día
    🥄 Por toma (8 al día): ${ccPorToma.toStringAsFixed(1)} cc
    🔥 Calorías por kg/día: ${calPorKgDia.toStringAsFixed(1)} kcal
    💧 Conversión VO a IV: ${voConvertidoIV.toStringAsFixed(1)} cc
    ''';

    setState(() {
      resultado = resultadoTexto;
      resultadoCcConvertido = voConvertidoIV;
    });

    widget.onComplete?.call(true, voConvertidoIV, calPorKgDia, volumen);
  }

  void _notificarIncompleto() {
    setState(() {
      resultado = '';
      resultadoCcConvertido = 0;
    });
    widget.onComplete?.call(true, 0, 0, 0);
  }

  @override
  void dispose() {
    volumenController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DropdownButtonFormField<String>(
          initialValue: tipoLeche,
          style: const TextStyle(fontSize: 16, color: Colors.black87),
          dropdownColor: Colors.white,
          icon: const Icon(Icons.arrow_drop_down, color: Colors.indigo),
          decoration: InputDecoration(
            labelText: 'Tipo de leche',
            labelStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.indigo,
            ),
            isDense: true,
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
              borderSide: BorderSide(color: Colors.indigo.shade400, width: 1.5),
            ),
          ),
          items:
              caloriasPorCc.keys.map((tipo) {
                return DropdownMenuItem(
                  value: tipo,
                  child: Text(
                    tipo,
                    style: const TextStyle(fontSize: 15, color: Colors.black87),
                  ),
                );
              }).toList(),
          onChanged: (value) {
            setState(() {
              tipoLeche = value;
              _recalcular();
            });
          },
        ),

        const SizedBox(height: 12),
        _buildNumberField(volumenController, 'Cantidad de leche (cc/kg/día)'),
        const SizedBox(height: 16),
        if (resultado.isNotEmpty) _buildResultadoBox(resultado),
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
