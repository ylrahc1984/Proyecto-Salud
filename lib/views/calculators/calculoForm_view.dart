import 'package:flutter/material.dart';

class CalculoFormView extends StatelessWidget {
  const CalculoFormView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF00B4D8), // azul bebé
      body: Column(
        children: [
          // Encabezado visual
          Container(
            padding: const EdgeInsets.only(
              top: 48,
              left: 16,
              right: 16,
              bottom: 24,
            ),
            width: double.infinity,
            color: Color(0xFF00B4D8), // azul bebé
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                /*
                Hero(
                  tag: 'hero-calculo',
                  child: Icon(Icons.calculate, size: 48, color: Colors.white),
                ),
                */
                SizedBox(height: 16),
                Text(
                  'Tipos de Cálculo',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Seleccione el cálculo que desea realizar',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),

          // Contenedor blanco redondeado con botones de cálculo
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(
                    height: 24,
                  ), // Espacio entre el encabezado y el Grid
                  // Grid con opciones
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(
                        16.0,
                      ), // Espacio alrededor del Grid
                      child: GridView.count(
                        crossAxisCount: 2, // Dos columnas
                        crossAxisSpacing: 16, // Espacio entre columnas
                        mainAxisSpacing: 16, // Espacio entre filas
                        childAspectRatio:
                            0.82, // Relación de aspecto para que los botones sean más altos
                        padding: const EdgeInsets.all(
                          16,
                        ), // Espacio alrededor del Grid
                        children: const [
                          CalculoOptionItem(
                            icon: Icons.calculate,
                            label: 'Solución y Electrolitos',
                            routeName: '/calculo/solucion',
                            description:
                                'Calcula el volumen total de líquidos y la cantidad de electrolitos que debe recibir un paciente pediátrico.',
                          ),
                          CalculoOptionItem(
                            icon: Icons.fact_check,
                            label: 'Verificación Solución',
                            routeName: '/calculo/verificacion',
                            description:
                                'Permite verificar si una solución intravenosa ya preparada aporta adecuadamente glucosa, sodio, potasio y calcio según el peso del paciente.',
                          ),
                          CalculoOptionItem(
                            icon: Icons.local_drink,
                            label: 'Fórmula Láctea para neonatos',
                            routeName: '/calculo/formula',
                            description:
                                'Estima la cantidad diaria de leche que debe recibir un neonato según su peso y tipo de fórmula, calculando también el aporte calórico.',
                          ),
                          CalculoOptionItem(
                            icon: Icons.biotech,
                            label: 'Calculo Parenteral',
                            routeName: '/calculo/verificacion-previa',
                            description:
                                'Permite calcular el aporte total de nutrientes por vía parenteral (macronutrientes y electrolitos) en pacientes pediátricos hospitalizados.',
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Footer decorativo
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: Text(
                      'Versión 1.0.0 • Calculadora Parenteral',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[500],
                        fontStyle: FontStyle.italic,
                      ),
                      textAlign: TextAlign.center,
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

class CalculoOptionItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String routeName;
  final String description; // ✅ nueva propiedad

  const CalculoOptionItem({
    super.key,
    required this.icon,
    required this.label,
    required this.routeName,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        InkWell(
          onTap: () => Navigator.pushNamed(context, routeName),
          borderRadius: BorderRadius.circular(20),
          child: Container(
            constraints: const BoxConstraints(
              minHeight:
                  160, // Altura mínima para que los botones sean más altos
            ),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFB2EBF2), Color(0xFFE0F7FA)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF00B4D8).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 40, color: const Color(0xFF00B4D8)),
                ),
                const SizedBox(height: 15),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.indigo,
                  ),
                ),
              ],
            ),
          ),
        ),

        // ✅ Ícono de información refinado (estilo burbuja)
        Positioned(
          top: -8,
          right: -8,
          child: GestureDetector(
            onTap: () {
              showDialog(
                context: context,
                builder:
                    (_) => AlertDialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      title: Text(
                        label,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      content: Text(description),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cerrar'),
                        ),
                      ],
                    ),
              );
            },
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(
                Icons.info_outline,
                size: 18,
                color: Colors.teal,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
