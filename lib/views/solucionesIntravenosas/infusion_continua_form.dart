import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class InfusionContinuaForm extends StatefulWidget {
  const InfusionContinuaForm({super.key});

  @override
  State<InfusionContinuaForm> createState() => _InfusionContinuaFormState();
}

class _InfusionContinuaFormState extends State<InfusionContinuaForm> {
  
  final _formKey = GlobalKey<FormState>();

  final pesoController = TextEditingController();
  final heparinaController = TextEditingController();
  final dopaController = TextEditingController();
  final adrenaController = TextEditingController();
  final dobutController = TextEditingController();
  final hco3Controller = TextEditingController();
  final insulinaController = TextEditingController();
  final aguaController = TextEditingController();

  late final List<CampoNumerico> camposNumericos;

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

    for (var campo in camposNumericos) {
      campo.controller.dispose();
      campo.focusNode.dispose();
    }
    super.dispose();
  }



@override
void initState() {
  super.initState();

  camposNumericos = [
    CampoNumerico(
      controller: TextEditingController(),
      focusNode: FocusNode(),
      label: 'Peso del paciente (kg)',
      min: 0.5,
      max: 10,
    ),
    CampoNumerico(
      controller: TextEditingController(),
      focusNode: FocusNode(),
      label: 'Solución Heparina (cc/h)',
      min: 0,
      max: 1,
    ),
    CampoNumerico(
      controller: TextEditingController(),
      focusNode: FocusNode(),
      label: 'Dopamina (cc/h)',
      min: 0,
      max: 10,
    ),
    CampoNumerico(
      controller: TextEditingController(),
      focusNode: FocusNode(),
      label: 'Adrenalina (cc/h)',
      min: 0,
      max: 10,
    ),
    CampoNumerico(
      controller: TextEditingController(),
      focusNode: FocusNode(),
      label: 'Dobutamina (cc/h)',
      min: 0,
      max: 10,
    ),
    CampoNumerico(
      controller: TextEditingController(),
      focusNode: FocusNode(),
      label: 'HCO3 (cc/h)',
      min: 0,
      max: 10,
    ),
    CampoNumerico(
      controller: TextEditingController(),
      focusNode: FocusNode(),
      label: 'Insulina (cc/h)',
      min: 0,
      max: 5,
    ),
    CampoNumerico(
      controller: TextEditingController(),
      focusNode: FocusNode(),
      label: 'Agua Biodestilada (cc/h)',
      min: 0,
      max: 100,
    ),
  ];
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

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Resultado de la infusión continua'),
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
                color: Colors.black26
                ),
            ),
            const SizedBox(height: 10),
            
/*
            _buildNumberField(pesoController, 'Peso del paciente (kg) 24', min: 0.5, max: 10),
            _buildNumberField(heparinaController, 'Solución Heparina (cc/h)', min: 0, max: 1),
            _buildNumberField(dopaController, 'Dopamina (cc/h)',  min: 0, max: 10),
            _buildNumberField(adrenaController, 'Adrenalina (cc/h)', min: 0, max: 10),
            _buildNumberField(dobutController, 'Dobutamina (cc/h)', min: 0, max: 10),
            _buildNumberField(hco3Controller, 'HCO3 (cc/h)', min: 0, max: 10),
            _buildNumberField(insulinaController, 'Insulina (cc/h)', min: 0, max: 5),
            _buildNumberField(aguaController, 'Agua Biodestilada (cc/h)', min: 0, max: 100),
*/
            const SizedBox(height: 10),
            Center(
              child: Container(
                width: double.infinity,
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
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              )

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

Widget _buildNumberField(CampoNumerico campo, BuildContext context) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Focus(
      focusNode: campo.focusNode,
      onFocusChange: (hasFocus) {
        if (!hasFocus) {
          final value = campo.controller.text;
          final number = double.tryParse(value.replaceAll(',', '.'));
          if (number == null || number < campo.min || number > campo.max) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                    '⚠ El valor para "${campo.label}" debe estar entre ${campo.min} y ${campo.max}'),
                backgroundColor: Colors.red.shade400,
                duration: const Duration(seconds: 3),
              ),
            );
          }
        }
      },
      child: TextFormField(
        controller: campo.controller,
        keyboardType:
            const TextInputType.numberWithOptions(decimal: true),
        style: const TextStyle(
          color: Colors.black87,
          fontSize: 16,
        ),
        decoration: InputDecoration(
          labelText: campo.label,
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Este campo es obligatorio';
          }
          final number = double.tryParse(value.replaceAll(',', '.'));
          if (number == null || number < 0) {
            return 'Ingrese un número válido';
          }
          if (number < campo.min || number > campo.max) {
            return 'Debe estar entre ${campo.min} y ${campo.max}';
          }
          return null;
        },
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
        ],
      ),
    ),
  );
}


/*
  Widget _buildNumberField(
    TextEditingController controller, 
    String label,
    {
      required double min,
      required double max,
    }
    ) {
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
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          
          if (value == null || value.isEmpty) 
          {
            return 'Este campo es obligatorio';
          }
          final number = double.tryParse(value);
          if (number == null || number < 0) 
          {
            return 'Ingrese un número válido';
          }
          if (number < min || number > max) 
          {
            return 'Debe estar entre $min y $max';
          }
          return null;
        },
      ),
    );
  }
*/

}

class CampoNumerico {
  final TextEditingController controller;
  final FocusNode focusNode;
  final String label;
  final double min;
  final double max;

  CampoNumerico({
    required this.controller,
    required this.focusNode,
    required this.label,
    required this.min,
    required this.max,
  });
}

