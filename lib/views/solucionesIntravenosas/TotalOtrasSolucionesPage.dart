import 'package:flutter/material.dart';

class TotalOtrasSolucionesPage extends StatelessWidget {
  final double totalInfusiones;
  final double totalMedicamentos;
  final bool embedded; // <- bandera para saber si se incrusta en PageView

  const TotalOtrasSolucionesPage({
    super.key,
    required this.totalInfusiones,
    required this.totalMedicamentos,
    this.embedded = false,
  });

  @override
  Widget build(BuildContext context) {
    final total = totalInfusiones + totalMedicamentos;

    final contenido = Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '💧 Resumen de Líquidos por Otras Soluciones',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.indigo,
            ),
          ),
          const SizedBox(height: 24),
          _resumenItem('💧 Infusiones', '${totalInfusiones.toStringAsFixed(2)} cc/kg/día'),
          _resumenItem('💊 Medicamentos', '${totalMedicamentos.toStringAsFixed(2)} cc/kg/día'),
          const Divider(height: 30),
          _resumenItem(
            '🔷 Total',
            '${total.toStringAsFixed(2)} cc/kg/día',
            isTotal: true,
          ),
        ],
      ),
    );


    // ✅ Si es embebido, no usamos Scaffold ni AppBar
    if (embedded) {
      return Container(
        color: Colors.white, // Fondo blanco como el resto del diseño
        child: contenido,
      );
    }

    // Solo si se usa como pantalla independiente
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Resumen de Otras Soluciones'),
        backgroundColor: Colors.teal, // si se deja por si acaso
      ),
      body: contenido,
    );
  }

  Widget _resumenItem(String titulo, String valor, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            titulo,
            style: TextStyle(
              fontSize: 15,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? Colors.indigo[800] : Colors.black87,
            ),
          ),
          Text(
            valor,
            style: TextStyle(
              fontSize: 15,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w600,
              color: isTotal ? Colors.indigo[800] : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResumenBox(String texto) {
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
