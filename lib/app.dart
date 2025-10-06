import 'package:flutter/material.dart';
import 'package:proyecto_salud/models/DatosParenterales.dart';


import 'package:proyecto_salud/views/solucionesIntravenosas/OtrasSolucionesView.dart';
import 'package:proyecto_salud/views/calculators/VerificacionPreviaParenteralPage.dart';
import 'package:proyecto_salud/views/calculators/formula_lactea_page.dart';
import 'package:proyecto_salud/views/calculators/solucion_electrolitos_page.dart';
import 'package:proyecto_salud/views/calculators/verificacion_solucion_page.dart';
import 'package:proyecto_salud/views/parental/parenteral_main_page.dart';

// Importaciones de vistas
import 'views/splash/splash_view.dart';
import 'views/dashboard/dashboard_view.dart';
import 'package:proyecto_salud/views/calculators/calculoForm_view.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora Parenteral',
      debugShowCheckedModeBanner: false,
      // Tema general oscuro personalizado
      theme: ThemeData.dark().copyWith(
        primaryColor: Colors.teal,
        scaffoldBackgroundColor: Colors.blueGrey.shade900,
        textTheme: ThemeData.dark().textTheme.apply(
              bodyColor: Colors.white,
              displayColor: Colors.tealAccent,
            ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
        ),
      ),
      // Ruta inicial
      initialRoute: '/',

      // Rutas definidas
      routes: {
        
        // Rutas generales
        '/': (context) => const SplashView(),
        '/dashboard': (context) => const DashboardView(),

        // Cálculos principales
        '/calculo': (context) => const CalculoFormView(),
        '/calculo/solucion': (context) => const SolucionElectrolitosPage(),
        '/calculo/verificacion': (context) => const VerificacionSolucionPage(),
        '/calculo/formula': (context) => const FormulaLacteaPage(),

        // Submenú para otras soluciones
        '/calculo/otras-soluciones': (context) => const OtrasSolucionesView(),
        '/calculo/verificacion-previa': (context) => const VerificacionPreviaParenteralPage(),
        //'/calculo/parenteral': (context) => const ParenteralMainPage(),
        '/calculo/parenteral': (context) {
          final settings = ModalRoute.of(context)!.settings;
          if (settings.arguments is DatosParenterales) {
            return ParenteralMainPage(datos: settings.arguments as DatosParenterales);
          } else {
            return const Scaffold(
              body: Center(child: Text('Error: Datos inválidos')),
            );
          }
        },

      },
    );
  }
}
