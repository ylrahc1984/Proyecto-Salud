import 'package:flutter/material.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();

}
class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 5), () {
      Navigator.pushReplacementNamed(context, '/calculo');
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final textScale = MediaQuery.of(context).textScaleFactor;
    final isSmall = size.height < 600;

    return Scaffold(
      backgroundColor: const Color(0xFF00B4D8), // verde menta exacto
      body: SafeArea(
        child: Stack(
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: ClipPath(
                clipper: InvertedVAsymmetricalClipper(),
                child: Container(
                  height: size.height * 0.95,
                  width: double.infinity,
                  color: Colors.white,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final altura = constraints.maxHeight;
                      final ancho = constraints.maxWidth;

                      return Stack(
                        children: [
                          // Imagen centrada
                          Align(
                            alignment: Alignment.topCenter,
                            child: Padding(
                              padding: EdgeInsets.only(top: altura * 0.05),
                              child: Image.asset(
                                'assets/images/logo_v11.png',
                                width: ancho * 0.65,
                              ),
                            ),
                          ),

                          // Título sobre la imagen
                          Positioned(
                            top: altura * 0.5,
                            left: 0,
                            right: 0,
                            child: Column(
                              children: [
                                Text(
                                  'Calculadora Parenteral',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: isSmall ? 18 * textScale : 24 * textScale,
                                    color: const Color(0xFF00B4D8),
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.1,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Cuidado preciso para los más pequeños',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: isSmall ? 12 * textScale : 14 * textScale,
                                    color: Colors.black54,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/*
class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 5), () {
      Navigator.pushReplacementNamed(context, '/calculo');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF00B4D8), // verde menta exacto
      body: Stack(
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: ClipPath(
              clipper: InvertedVAsymmetricalClipper(),
              child: Container(
                height: MediaQuery.of(context).size.height * 0.95,
                color: Colors.white,
                child: Stack(
                  children: [
                    // Imagen centrada
                    Align(
                      alignment: Alignment.topCenter,
                      child: Padding(
                        padding: EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.15),
                        child: Image.asset(
                          'assets/images/logo_v11.png',
                          width: MediaQuery.of(context).size.width * 0.65,
                        ),
                      ),
                    ),

                    // Título sobre la imagen
                    Positioned(
                      top: MediaQuery.of(context).size.height * 0.55,
                      left: 0,
                      right: 0,
                      child: Column(
                        children: const [
                          Text(
                            'Calculadora Parenteral',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 24,
                              color: Color(0xFF00B4D8),
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.1,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Cuidado preciso para los más pequeños',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.black54,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),

    );
  }
}
*/
class InvertedVAsymmetricalClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final Path path = Path();

    path.lineTo(0, size.height * 0.55);

    path.quadraticBezierTo(
      size.width * 0.25,
      size.height * 0.65,
      size.width * 0.48,
      size.height * 0.85,
    );

    path.quadraticBezierTo(
      size.width * 0.75,
      size.height * 1.05,
      size.width,
      size.height * 0.70,
    );

    path.lineTo(size.width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
