import 'dart:async';
import 'package:flutter/material.dart';
import 'package:marquee/marquee.dart';
import 'package:telebirrbybr7/colors.dart';
import 'package:telebirrbybr7/screens/main_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Telebirr',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: mainColor,
          primary: mainColor,
        ),
        useMaterial3: true,
      ),
      home: const TelebirrSplashScreen(),
    );
  }
}

// 1. Splash Screen (2 Seconds - Never Blank)
class TelebirrSplashScreen extends StatefulWidget {
  const TelebirrSplashScreen({super.key});

  @override
  State<TelebirrSplashScreen> createState() => _TelebirrSplashScreenState();
}

class _TelebirrSplashScreenState extends State<TelebirrSplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const TelebirrLoginPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF93C951),
      body: Image.asset(
        'images/splash.jpg',
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        gaplessPlayback: true,
        errorBuilder: (_, __, ___) => Image.asset(
          'images/splash.jpg ',
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => const _FallbackTelebirrSplash(),
        ),
      ),
    );
  }
}

class _FallbackTelebirrSplash extends StatelessWidget {
  const _FallbackTelebirrSplash();

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.center,
              radius: 0.85,
              colors: [
                Color(0xFFF3F9EC),
                Color(0xFFC5E59F),
                Color(0xFF93C951),
              ],
            ),
          ),
        ),
        CustomPaint(painter: _SplashCirclesPainter()),
        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'images/telebirr.png',
                height: 68,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 16),
              RichText(
                text: const TextSpan(
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.4,
                  ),
                  children: [
                    TextSpan(
                      text: 'Super',
                      style: TextStyle(color: Color(0xFF0072BC)),
                    ),
                    TextSpan(
                      text: 'App',
                      style: TextStyle(color: Color(0xFFF3B71B)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SplashCirclesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.14)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    const double step = 76;
    for (double y = 0; y < size.height + step; y += step) {
      for (double x = 0; x < size.width + step; x += step) {
        for (double r = 10; r <= 34; r += 8) {
          canvas.drawCircle(Offset(x, y), r, paint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Custom Painter for the Subtle Twisted Wave Background on Telebirr Login Page
class _LoginWaveTwistPainter extends CustomPainter {
  const _LoginWaveTwistPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // 1. Left-side flowing twisted wave ribbon (top-left sweeping down past Mobile Number)
    const int leftLines = 28;
    for (int i = 0; i < leftLines; i++) {
      final t = i / (leftLines - 1);
      final alpha = 0.055 + 0.055 * (1 - (t - 0.5).abs() * 2);
      final paint = Paint()
        ..color = const Color(0xFF8CB369).withOpacity(alpha)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.95;

      final startX = w * (0.01 + t * 0.18);
      final startY = -h * 0.03;

      final cp1X = w * (0.26 - t * 0.09);
      final cp1Y = h * (0.14 + t * 0.05);

      final midX = w * (0.17 + (1 - t) * 0.08);
      final midY = h * (0.28 + t * 0.03);

      final cp2X = w * (0.11 + (1 - t) * 0.14);
      final cp2Y = h * (0.37 + t * 0.04);

      final cp3X = w * (0.40 - t * 0.14);
      final cp3Y = h * (0.47 + t * 0.05);

      final endX = -w * 0.06;
      final endY = h * (0.44 + t * 0.17);

      final path = Path()
        ..moveTo(startX, startY)
        ..quadraticBezierTo(cp1X, cp1Y, midX, midY)
        ..cubicTo(cp2X, cp2Y, cp3X, cp3Y, endX, endY);

      canvas.drawPath(path, paint);
    }

    // 2. Bottom-right soft concentric wave swirl
    const int rightLines = 26;
    for (int i = 0; i < rightLines; i++) {
      final t = i / (rightLines - 1);
      final paint = Paint()
        ..color = const Color(0xFF8CB369).withOpacity(0.05 + 0.045 * (1 - t * 0.5))
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.95;

      final radius = w * (0.20 + t * 0.36);
      final center = Offset(w * (0.98 - t * 0.06), h * (0.96 - t * 0.03));

      final rect = Rect.fromCenter(
        center: center,
        width: radius * 1.9,
        height: radius * 2.15,
      );

      canvas.drawOval(rect, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// 2. Login Page (White Header + Twisted Wave Background + Moving Marquee)
class TelebirrLoginPage extends StatefulWidget {
  const TelebirrLoginPage({super.key});

  @override
  State<TelebirrLoginPage> createState() => _TelebirrLoginPageState();
}

class _TelebirrLoginPageState extends State<TelebirrLoginPage> {
  final TextEditingController _phoneController =
      TextEditingController(text: '+251  968202653');

  static const Color telebirrGreen = Color(0xFF88C440);
  static const Color telebirrBlue = Color(0xFF0084D6);

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _goToPinPage() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const TelebirrPinPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Crisp White Top Logo Bar
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'images/ethio.png',
                    height: 30,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => Image.asset(
                      'images/ethio-logo.png',
                      height: 28,
                      fit: BoxFit.contain,
                    ),
                  ),
                  Image.asset(
                    'images/telebirr.png',
                    height: 32,
                    fit: BoxFit.contain,
                  ),
                ],
              ),
            ),

            // Soft Green-Tinted Body with Twisted Wave Background
            Expanded(
              child: ClipRect(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0xFFF6FAF2),
                            Color(0xFFF3F8ED),
                          ],
                        ),
                      ),
                    ),
                    const CustomPaint(
                      painter: _LoginWaveTwistPainter(),
                    ),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        return SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 14),
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              minHeight: constraints.maxHeight - 28,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    const Align(
                                      alignment: Alignment.centerRight,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            'English',
                                            style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.black87,
                                            ),
                                          ),
                                          SizedBox(width: 4),
                                          Icon(Icons.arrow_drop_down,
                                              color: Colors.black87),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 60),

                                    // Moving "Welcome to telebirr SuperApp!" text
                                    Center(
                                      child: SizedBox(
                                        width: 265,
                                        height: 34,
                                        child: Marquee(
                                          text:
                                              'Welcome to telebirr SuperApp!',
                                          style: const TextStyle(
                                            fontSize: 21.5,
                                            fontWeight: FontWeight.bold,
                                            color: telebirrBlue,
                                          ),
                                          scrollAxis: Axis.horizontal,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          blankSpace: 90.0,
                                          velocity: 38.0,
                                          startPadding: 16.0,
                                        ),
                                      ),
                                    ),

                                    const SizedBox(height: 14),
                                    const Text(
                                      'All-in-One',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: telebirrBlue,
                                      ),
                                    ),
                                    const SizedBox(height: 24),
                                    Column(
                                      children: [
                                        const Text(
                                          'Login',
                                          style: TextStyle(
                                            fontSize: 23,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.black87,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Container(
                                          width: 60,
                                          height: 2.5,
                                          color: telebirrGreen,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 36),
                                    const Text(
                                      'Mobile Number',
                                      style: TextStyle(
                                          fontSize: 14, color: Colors.black54),
                                    ),
                                    const SizedBox(height: 8),
                                    TextField(
                                      controller: _phoneController,
                                      readOnly: true,
                                      style: const TextStyle(
                                        fontSize: 15.5,
                                        color: Colors.black87,
                                      ),
                                      decoration: InputDecoration(
                                        filled: true,
                                        fillColor: const Color(0xFFF0F2F0),
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                          horizontal: 14,
                                          vertical: 14,
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade300),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          borderSide: const BorderSide(
                                            color: telebirrGreen,
                                            width: 1.5,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 34),
                                    SizedBox(
                                      height: 48,
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: telebirrBlue,
                                          foregroundColor: Colors.white,
                                          elevation: 0,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                        ),
                                        onPressed: _goToPinPage,
                                        child: const Text(
                                          'Next',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                    const Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "Don't have an account?  ",
                                          style: TextStyle(
                                            fontSize: 13.5,
                                            color: Colors.black87,
                                          ),
                                        ),
                                        Text(
                                          'Create New Account',
                                          style: TextStyle(
                                            fontSize: 13.5,
                                            color: telebirrGreen,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 28),
                                    const Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        Text(
                                          'teleHub',
                                          style: TextStyle(
                                            fontSize: 15,
                                            color: telebirrGreen,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        Text(
                                          'Help',
                                          style: TextStyle(
                                            fontSize: 15,
                                            color: telebirrGreen,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                const Padding(
                                  padding: EdgeInsets.only(top: 28),
                                  child: Column(
                                    children: [
                                      Text(
                                        'Terms and Conditions',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: telebirrGreen,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        '@2026 Ethio telecom. All rights reserved 1.3.3\nversion',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: 12.5,
                                          color: Colors.black38,
                                          height: 1.4,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 3. Full-Screen Enter PIN Page (Medium Title + Bold Numbers)
class TelebirrPinPage extends StatefulWidget {
  const TelebirrPinPage({super.key});

  @override
  State<TelebirrPinPage> createState() => _TelebirrPinPageState();
}

class _TelebirrPinPageState extends State<TelebirrPinPage> {
  String _pin = '';

  void _onKeyTap(String value) {
    if (_pin.length < 6) {
      setState(() => _pin += value);
    }
    if (_pin.length == 6) {
      Timer(const Duration(milliseconds: 250), () {
        if (!mounted) return;
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const MainScreen()),
          (route) => false,
        );
      });
    }
  }

  void _onBackspace() {
    if (_pin.isNotEmpty) {
      setState(() => _pin = _pin.substring(0, _pin.length - 1));
    }
  }

  Widget _buildKey(String value) {
    return Expanded(
      child: InkWell(
        onTap: () => _onKeyTap(value),
        child: Container(
          height: 76,
          alignment: Alignment.center,
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: Color(0xFF2B2B2B),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7FAF5),
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: IconButton(
                  icon:
                      const Icon(Icons.close, color: Colors.black54, size: 28),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'Enter PIN',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: Color(0xFF2B2B2B),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(6, (index) {
                final isFilled = index < _pin.length;
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color:
                        isFilled ? const Color(0xFF88C440) : Colors.transparent,
                    border: Border.all(
                      color:
                          isFilled ? const Color(0xFF88C440) : Colors.black26,
                      width: 1.5,
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 16),
            const Text(
              'Forgot PIN',
              style: TextStyle(
                color: Color(0xFF333333),
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                children: [
                  Row(children: [_buildKey('1'), _buildKey('2'), _buildKey('3')]),
                  Row(children: [_buildKey('4'), _buildKey('5'), _buildKey('6')]),
                  Row(children: [_buildKey('7'), _buildKey('8'), _buildKey('9')]),
                  Row(
                    children: [
                      const Expanded(child: SizedBox()),
                      _buildKey('0'),
                      Expanded(
                        child: InkWell(
                          onTap: _onBackspace,
                          child: Container(
                            height: 76,
                            alignment: Alignment.center,
                            child: const Icon(
                              Icons.arrow_back,
                              size: 26,
                              color: Color(0xFF3A3A3A),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
