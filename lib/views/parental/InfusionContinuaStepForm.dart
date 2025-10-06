import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class InfusionContinuaStepForm extends StatefulWidget {
  final TextEditingController pesoController;
  final void Function(bool completo, double totalCcKgDia)? onComplete;

  const InfusionContinuaStepForm({
    super.key,
    required this.pesoController,
    this.onComplete,
  });

  @override
  State<InfusionContinuaStepForm> createState() => _InfusionContinuaStepFormState();
}

class _InfusionContinuaStepFormState extends State<InfusionContinuaStepForm> {

  final heparinaController = TextEditingController();
  final dopaController = TextEditingController();
  final adrenaController = TextEditingController();
  final dobutController = TextEditingController();
  final hco3Controller = TextEditingController();
  final insulinaController = TextEditingController();
  final aguaController = TextEditingController();
 

  late final FocusNode heparinaFocus;
  late final FocusNode dopaFocus;
  late final FocusNode adrenaFocus;
  late final FocusNode dobutFocus;
  late final FocusNode hco3Focus;
  late final FocusNode insulinaFocus;
  late final FocusNode aguaFocus;


  String resultado = '';
  double totalResultado = 0.0;

  @override
  void initState() {
    super.initState();
    _attachListeners();
    heparinaFocus = FocusNode();
    dopaFocus = FocusNode();
    adrenaFocus = FocusNode();
    dobutFocus = FocusNode();
    hco3Focus = FocusNode();
    insulinaFocus = FocusNode();
    aguaFocus = FocusNode();
  }

  void _attachListeners() {
    final controllers = [
      heparinaController,
      dopaController,
      adrenaController,
      dobutController,
      hco3Controller,
      insulinaController,
      aguaController,
      widget.pesoController,
    ];

    for (var controller in controllers) {
      controller.addListener(_recalcular);
    }
  }

  void _recalcular() {
    final peso = double.tryParse(widget.pesoController.text);
    if (peso == null || peso <= 0) {
      _notifyIncomplete();
      return;
    }

    final soluciones = {
      'Sol. Heparina': double.tryParse(heparinaController.text) ?? 0,
      'Dopamina': double.tryParse(dopaController.text) ?? 0,
      'Adrenalina': double.tryParse(adrenaController.text) ?? 0,
      'Dobutamina': double.tryParse(dobutController.text) ?? 0,
      'HCO3': double.tryParse(hco3Controller.text) ?? 0,
      'Insulina': double.tryParse(insulinaController.text) ?? 0,
      'Agua Biodestilada': double.tryParse(aguaController.text) ?? 0,
    };

    if (soluciones.values.every((v) => v == 0)) {
      _notifyIncomplete();
      //return;
    }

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
    🔹 Total: ${totalCcKgDia.toStringAsFixed(2)} cc/kg/día
    ''';

    setState(() {
      resultado = resultadoTexto;
      totalResultado = totalCcKgDia;
    });

    widget.onComplete?.call(true, totalCcKgDia);
  
  }

  void _notifyIncomplete() {
    setState(() {
      resultado = '';
      totalResultado = 0.0;
    });
    widget.onComplete?.call(true, 0);
  }

  @override
  void dispose() {
    heparinaController.dispose();
    dopaController.dispose();
    adrenaController.dispose();
    dobutController.dispose();
    hco3Controller.dispose();
    insulinaController.dispose();
    aguaController.dispose();

    heparinaFocus.dispose();
    dopaFocus.dispose();
    adrenaFocus.dispose();
    dobutFocus.dispose();
    hco3Focus.dispose();
    insulinaFocus.dispose();
    aguaFocus.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        _buildNumberField(heparinaController, 'Solución Heparina (cc/h)', min: 0, max: 1, focusNode: heparinaFocus, context: context),
        _buildNumberField(dopaController, 'Dopamina (cc/h)', min: 0, max: 10, focusNode: dopaFocus, context: context),
        _buildNumberField(adrenaController, 'Adrenalina (cc/h)', min: 0, max: 10, focusNode: adrenaFocus, context: context),
        _buildNumberField(dobutController, 'Dobutamina (cc/h)', min: 0, max: 10, focusNode: dobutFocus, context: context),
        _buildNumberField(hco3Controller, 'HCO3 (cc/h)', min: 0, max: 10, focusNode: hco3Focus, context: context),
        _buildNumberField(insulinaController, 'Insulina (cc/h)', min: 0, max: 5, focusNode: insulinaFocus, context: context),
        _buildNumberField(aguaController, 'Agua Biodestilada (cc/h)', min: 0, max: 100, focusNode: aguaFocus, context: context),

        const SizedBox(height: 12),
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


Widget _buildNumberField(
  TextEditingController controller,
  String label, {
  required double min,
  required double max,
  required FocusNode focusNode,
  required BuildContext context,
}) {
  focusNode.addListener(() {
    if (!focusNode.hasFocus) {
      final text = controller.text.trim();
      final number = double.tryParse(text.replaceAll(',', '.'));

      if (number == null) {
        _mostrarSnackBar(context, '⚠ Ingrese un número válido en "$label".');
      } else if (number < min || number > max) {
        _mostrarSnackBar(context, '⚠ El valor de "$label" debe estar entre $min y $max.');
      }
    }
  });

  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: TextFormField(
      controller: controller,
      focusNode: focusNode,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      style: const TextStyle(fontSize: 15, color: Colors.black87),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Colors.indigo,
        ),
        isDense: true,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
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


void _mostrarSnackBar(BuildContext context, String mensaje) {
  ScaffoldMessenger.of(context).removeCurrentSnackBar();
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(mensaje),
      backgroundColor: Colors.red.shade400,
      duration: const Duration(seconds: 3),
    ),
  );
}


/*
  Widget _buildNumberField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        style: const TextStyle(
          fontSize: 15,
          color: Colors.black87,
        ),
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
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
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
*/
}
 