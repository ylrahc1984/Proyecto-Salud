import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:proyecto_salud/views/parental/FormulaLacteaStepForm.dart';
import 'package:proyecto_salud/views/parental/InfusionContinuaStepForm.dart';
import 'package:proyecto_salud/views/parental/MedicamentosIVStepForm.dart';
import 'package:proyecto_salud/models/DatosParenterales.dart'; // Asegúrate que esta ruta sea correcta


class VerificacionPreviaParenteralPage extends StatefulWidget {
  const VerificacionPreviaParenteralPage({super.key});

  @override
  State<VerificacionPreviaParenteralPage> createState() => _VerificacionPreviaParenteralPageState();
}

class _VerificacionPreviaParenteralPageState extends State<VerificacionPreviaParenteralPage> {
  final TextEditingController pesoController = TextEditingController();
  int _currentStep = 0;

  EstadoPaso estadoInfusion = EstadoPaso.pendiente;
  EstadoPaso estadoMedicamentos = EstadoPaso.pendiente;
  EstadoPaso estadoFormula = EstadoPaso.pendiente;

  double datosInfusion = 0.0;
  double datosMedicamentos = 0.0;
  double datosFormula = 0.0;
  double caloriasFormula = 0.0;
  double volumenFormula = 0.0;

  bool get todoListo =>
      estadoInfusion == EstadoPaso.completado &&
      //estadoMedicamentos == EstadoPaso.completado &&
      estadoFormula == EstadoPaso.completado &&
      double.tryParse(pesoController.text) != null &&
      double.tryParse(pesoController.text)! > 0;

  @override
  void dispose() {
    pesoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF00B4D8),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(top: 64, left: 16, right: 16, bottom: 5),
            width: double.infinity,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Verificación Previa al Cálculo Parenteral',
                  style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  'Asegúrese de haber completado los siguientes pasos antes de continuar.',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),

          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🩺 Campo de peso en card
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF4FCFD),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.indigo.withOpacity(0.2)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Ícono en fondo circular
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.indigo.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.monitor_weight, color: Colors.indigo, size: 20),
                        ),
                        const SizedBox(width: 12),

                        // Campo único compacto con etiqueta embebida
                        Expanded(
                          child: TextFormField(
                            controller: pesoController,
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            style: const TextStyle(fontSize: 15, color: Colors.black87),
                            decoration: InputDecoration(
                              labelText: 'Peso (kg)',
                              hintText: 'Ej. 3.5',
                              labelStyle: const TextStyle(color: Colors.indigo),
                              isDense: true,
                              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                              prefixIcon: const Icon(Icons.edit, color: Colors.indigo, size: 20),
                              filled: true,
                              fillColor: Colors.white,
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
                                borderSide: BorderSide(color: Colors.indigo.shade400, width: 1.3),
                              ),
                            ),
                            onChanged: (_) => setState(() {}),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Divider estilizado antes del Stepper
                  const Divider(thickness: 1, color: Colors.grey, indent: 8, endIndent: 8,),

                  // 🧬 Stepper con encabezados estilizados
                  Expanded(
                    child: Stepper(
                      type: StepperType.vertical,
                      currentStep: _currentStep,
                      onStepTapped: (index) => setState(() => _currentStep = index),
                      controlsBuilder: (context, _) => const SizedBox.shrink(),
                      steps: [
                        Step(
                          title: Row(
                            children: const [
                              Icon(Icons.local_hospital, color: Colors.teal),
                              SizedBox(width: 8),
                              Text('Infusion continua', style: TextStyle(fontSize: 18, color: Colors.black87)),
                            ],
                          ),
                          isActive: true,
                          state: estadoInfusion == EstadoPaso.completado ? StepState.complete : StepState.indexed,
                          content: InfusionContinuaStepForm(
                            pesoController: pesoController,
                            onComplete: (completo, resultado) {
                              setState(() {
                                estadoInfusion = completo ? EstadoPaso.completado : EstadoPaso.pendiente;
                                datosInfusion = resultado;
                              });
                            },
                          ),
                        ),
                        Step(
                          title: Row(
                            children: const [
                              Icon(Icons.local_drink, color: Colors.orange),
                              SizedBox(width: 8),
                              Text('Fórmula láctea', style: TextStyle(fontSize: 18, color: Colors.black87)),
                            ],
                          ),
                          isActive: true,
                          state: estadoFormula == EstadoPaso.completado ? StepState.complete : StepState.indexed,
                          content: FormulaLacteaStepForm(
                            pesoController: pesoController,
                            onComplete: (completo, resultado, calorias, volumen ) {
                              setState(() {
                                estadoFormula = completo ? EstadoPaso.completado : EstadoPaso.pendiente;
                                datosFormula = resultado;
                                caloriasFormula = calorias; // Ejemplo de cálculo de calorías
                                volumenFormula = volumen;
                              });
                            },
                          ),
                        ),
                      

                        Step(
                          title: Row(
                            children: const [
                              Icon(Icons.medication_liquid, color: Colors.deepPurple),
                              SizedBox(width: 8),
                              Text('Medicamentos intravenosos', style: TextStyle(fontSize: 18, color: Colors.black87)),
                            ],
                          ),
                          isActive: true,
                          state: estadoMedicamentos == EstadoPaso.completado ? StepState.complete : StepState.indexed,
                          content: MedicamentosIVStepForm(
                            onComplete: (completo, resultado) {
                              setState(() {
                                estadoMedicamentos = completo ? EstadoPaso.completado : EstadoPaso.pendiente;
                                datosMedicamentos = resultado;
                              });
                            },
                          ),
                        ),
                     
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ✅ Botón final
                  SizedBox(
                    height: 50.0,
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        elevation: 1,
                        backgroundColor: todoListo ? const Color(0xFFB2DFDB) : const Color(0xFFE0E0E0), // verde menta suave vs gris
                        foregroundColor: todoListo ? Colors.teal.shade900 : Colors.grey.shade600, // texto/ícono
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: BorderSide(
                            color: todoListo ? Colors.teal : Colors.grey.shade400,
                            width: 1.5,
                          ),
                        ),
                      ),
                      onPressed: todoListo
                          ? () {
                              final peso = double.tryParse(pesoController.text)!;
                              final datos = DatosParenterales(
                                pesoPaciente: peso,
                                infusionContinua: datosInfusion,
                                medicamentosIV: datosMedicamentos,
                                caloriasPorKgDia: caloriasFormula,
                                formulaLactea: datosFormula,
                                totalVolumen: volumenFormula,
                              );

                              Navigator.pushNamed(
                                context,
                                '/calculo/parenteral',
                                arguments: datos,
                              );
                            }
                          : null,
                      icon: Icon(
                        Icons.check_circle_outline,
                        size: 24,
                        color: todoListo ? Colors.teal.shade700 : Colors.grey.shade500,
                      ),
                      label: Text(
                        'Iniciar cálculo parenteral',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                          color: todoListo ? Colors.teal.shade900 : Colors.grey.shade600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}


enum EstadoPaso { pendiente, completado }

class PasoVerificacion {
  final String titulo;
  final EstadoPaso estado;
  final String ruta;

  PasoVerificacion({required this.titulo, required this.estado, required this.ruta});
}
