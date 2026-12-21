import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:marquee/marquee.dart';
import 'package:telebirrbybr7/colors.dart';
import 'package:telebirrbybr7/screens/main_screen.dart';

void main() {
  runApp(const MyApp());
}

const ColorFilter _crispBrandLogoFilter = ColorFilter.matrix(<double>[
  1.12, 0, 0, 0, -12,
  0, 1.12, 0, 0, -12,
  0, 0, 1.12, 0, -12,
  0, 0, 0, 1, 0,
]);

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

// 1. Splash Screen (With Real Telebirr Dim Overlay + Spinning Green Dots Box)
class TelebirrSplashScreen extends StatefulWidget {
  const TelebirrSplashScreen({super.key});

  @override
  State<TelebirrSplashScreen> createState() => _TelebirrSplashScreenState();
}

class _TelebirrSplashScreenState extends State<TelebirrSplashScreen> {
  bool _showSpinner = false;

  @override
  void initState() {
    super.initState();
    Timer(const Duration(milliseconds: 450), () {
      if (!mounted) return;
      setState(() => _showSpinner = true);
    });
    Timer(const Duration(milliseconds: 2100), () {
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
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'images/splash.jpg',
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
            filterQuality: FilterQuality.high,
            isAntiAlias: true,
            gaplessPlayback: true,
            errorBuilder: (_, __, ___) => Image.asset(
              'images/splash.jpg ',
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
              filterQuality: FilterQuality.high,
              errorBuilder: (_, __, ___) => const _FallbackTelebirrSplash(),
            ),
          ),
          if (_showSpinner)
            Container(
              color: Colors.black.withOpacity(0.28),
              alignment: Alignment.center,
              child: const _SplashLoadingBox(),
            ),
        ],
      ),
    );
  }
}

class _SplashLoadingBox extends StatefulWidget {
  const _SplashLoadingBox();

  @override
  State<_SplashLoadingBox> createState() => _SplashLoadingBoxState();
}

class _SplashLoadingBoxState extends State<_SplashLoadingBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      height: 90,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
      ),
      alignment: Alignment.center,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (_, __) {
          return CustomPaint(
            size: const Size(42, 42),
            painter: _SplashDotsSpinnerPainter(progress: _controller.value),
          );
        },
      ),
    );
  }
}

class _SplashDotsSpinnerPainter extends CustomPainter {
  final double progress;
  const _SplashDotsSpinnerPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    const int dotCount = 8;
    const double ringRadius = 15.0;

    for (int i = 0; i < dotCount; i++) {
      final double fraction = i / dotCount;
      final double angle = (fraction + progress) * 2 * math.pi;

      final double dotRadius = 1.6 + (fraction * 2.9);
      final double opacity = 0.45 + (fraction * 0.55);

      final paint = Paint()
        ..color = const Color(0xFF8BC53F).withOpacity(opacity)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true;

      final dx = center.dx + ringRadius * math.cos(angle);
      final dy = center.dy + ringRadius * math.sin(angle);
      canvas.drawCircle(Offset(dx, dy), dotRadius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _SplashDotsSpinnerPainter oldDelegate) =>
      oldDelegate.progress != progress;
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
                filterQuality: FilterQuality.high,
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

// Exact Real Telebirr Login Flowing S-Ribbon Behind Mobile Number + Bottom-Right Swirl Behind Version
class _LoginWaveTwistPainter extends CustomPainter {
  const _LoginWaveTwistPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // 1. Silky flowing S-twist ribbon curving through "Mobile Number" & phone input
    const int leftLines = 36;
    for (int i = 0; i < leftLines; i++) {
      final t = i / (leftLines - 1);
      final smoothBell = math.sin(t * math.pi);
      final paint = Paint()
        ..color =
            const Color(0xFF93BC64).withOpacity(0.02 + 0.088 * smoothBell)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.88
        ..isAntiAlias = true;

      final startX = -w * 0.04 + t * w * 0.14;
      const startY = -14.0;

      // First bend outward toward upper-left/middle
      final cp1X = w * 0.08 + t * w * 0.22;
      final cp1Y = h * (0.09 + t * 0.02);

      // Gentle narrow pinch waist around "SuperApp!" level
      final midX = w * 0.12 + t * w * 0.10;
      final midY = h * (0.24 - t * 0.015);

      // Wide billow sweeping right behind "Mobile Number" and "+251 968202653"
      final cp2X = w * 0.16 + t * w * 0.34;
      final cp2Y = h * (0.37 - t * 0.03);

      final cp3X = w * 0.08 + t * w * 0.36;
      final cp3Y = h * (0.51 + t * 0.025);

      final endX = -w * 0.10;
      final endY = h * (0.48 + t * 0.16);

      final path = Path()
        ..moveTo(startX, startY)
        ..quadraticBezierTo(cp1X, cp1Y, midX, midY)
        ..cubicTo(cp2X, cp2Y, cp3X, cp3Y, endX, endY);

      canvas.drawPath(path, paint);
    }

    // 2. Smooth planetary oval swirl at bottom-right touching the version text
    canvas.save();
    canvas.translate(w * 0.98, h * 0.95);
    canvas.rotate(-0.28);

    const int rightLines = 32;
    for (int i = 0; i < rightLines; i++) {
      final t = i / (rightLines - 1);
      final smoothBell = math.sin(t * math.pi);
      final paint = Paint()
        ..color =
            const Color(0xFF93BC64).withOpacity(0.02 + 0.082 * smoothBell)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.88
        ..isAntiAlias = true;

      final rx = w * (0.09 + t * 0.32);
      final ry = w * (0.14 + t * 0.42);

      canvas.drawOval(
        Rect.fromCenter(center: Offset.zero, width: rx * 2, height: ry * 2),
        paint,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Thin Faded Spinning Arc Inside Login "Next" Button (Exact Real Telebirr Look)
class _TelebirrNextSpinner extends StatefulWidget {
  final double size;
  final Color color;
  const _TelebirrNextSpinner({
    this.size = 15.5,
    this.color = const Color(0x8CFFFFFF),
  });

  @override
  State<_TelebirrNextSpinner> createState() => _TelebirrNextSpinnerState();
}

class _TelebirrNextSpinnerState extends State<_TelebirrNextSpinner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 850),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: CustomPaint(
          painter: _TelebirrArcSpinnerPainter(color: widget.color),
        ),
      ),
    );
  }
}

class _TelebirrArcSpinnerPainter extends CustomPainter {
  final Color color;
  const _TelebirrArcSpinnerPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.45
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    canvas.drawArc(
      rect.deflate(1.1),
      0.2,
      1.52 * math.pi,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _TelebirrArcSpinnerPainter oldDelegate) =>
      oldDelegate.color != color;
}

// 2. Login Page
class TelebirrLoginPage extends StatefulWidget {
  const TelebirrLoginPage({super.key});

  @override
  State<TelebirrLoginPage> createState() => _TelebirrLoginPageState();
}

class _TelebirrLoginPageState extends State<TelebirrLoginPage> {
  final TextEditingController _phoneController =
      TextEditingController(text: '+251  968202653');

  static const Color telebirrGreen = Color(0xFF8BC53F);
  static const Color telebirrBlue = Color(0xFF0084D6);

  bool _isLoadingNext = false;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _goToPinPage() async {
    if (_isLoadingNext) return;
    setState(() => _isLoadingNext = true);

    await Future.delayed(const Duration(milliseconds: 850));
    if (!mounted) return;

    setState(() => _isLoadingNext = false);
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
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ColorFiltered(
                    colorFilter: _crispBrandLogoFilter,
                    child: Image.asset(
                      'images/ethio.png',
                      height: 26,
                      fit: BoxFit.contain,
                      filterQuality: FilterQuality.high,
                      isAntiAlias: true,
                      errorBuilder: (_, __, ___) => Image.asset(
                        'images/ethio-logo.png',
                        height: 25,
                        fit: BoxFit.contain,
                        filterQuality: FilterQuality.high,
                        isAntiAlias: true,
                      ),
                    ),
                  ),
                  ColorFiltered(
                    colorFilter: _crispBrandLogoFilter,
                    child: Image.asset(
                      'images/telebirr.png',
                      height: 28,
                      fit: BoxFit.contain,
                      filterQuality: FilterQuality.high,
                      isAntiAlias: true,
                    ),
                  ),
                ],
              ),
            ),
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
                            Color(0xFFF7FAF2),
                            Color(0xFFF3F8EC),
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
                                          velocity: 32.0,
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
                                          disabledBackgroundColor: telebirrBlue,
                                          foregroundColor: Colors.white,
                                          disabledForegroundColor: Colors.white,
                                          elevation: 0,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                        ),
                                        onPressed: _isLoadingNext
                                            ? null
                                            : _goToPinPage,
                                        child: _isLoadingNext
                                            ? Row(
                                                mainAxisSize: MainAxisSize.min,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  _TelebirrNextSpinner(
                                                    size: 15.5,
                                                    color: Colors.white
                                                        .withOpacity(0.55),
                                                  ),
                                                  const SizedBox(width: 9),
                                                  Text(
                                                    'Next',
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Colors.white
                                                          .withOpacity(0.55),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            : const Text(
                                                'Next',
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w500,
                                                  color: Colors.white,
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
                                      FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: Text(
                                          '@2026 Ethio telecom.All rights reserved 1.3.3 version',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 12.5,
                                            color: Colors.black38,
                                          ),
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

// 3. Full-Screen Login Enter PIN Page (Bold Keypad Numbers)
class TelebirrPinPage extends StatefulWidget {
  const TelebirrPinPage({super.key});

  @override
  State<TelebirrPinPage> createState() => _TelebirrPinPageState();
}

class _TelebirrPinPageState extends State<TelebirrPinPage> {
  static const Color _fadedDotGreen = Color(0xFFA2C66C);
  static const Color _fadedTapGreen = Color(0xFF98C35A);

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
      child: SizedBox(
        height: 76,
        child: Center(
          child: SizedBox(
            width: 62,
            height: 62,
            child: Material(
              color: Colors.transparent,
              shape: const CircleBorder(),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                customBorder: const CircleBorder(),
                splashColor: _fadedTapGreen.withOpacity(0.14),
                highlightColor: _fadedTapGreen.withOpacity(0.12),
                onTap: () => _onKeyTap(value),
                child: Center(
                  child: Text(
                    value,
                    style: const TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1A1A1A),
                    ),
                  ),
                ),
              ),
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
                  width: 12.5,
                  height: 12.5,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isFilled ? _fadedDotGreen : Colors.transparent,
                    border: Border.all(
                      color: isFilled
                          ? _fadedDotGreen
                          : const Color(0xFFC8CCC5),
                      width: 1.25,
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
                fontWeight: FontWeight.w600,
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
                        child: SizedBox(
                          height: 76,
                          child: Center(
                            child: SizedBox(
                              width: 62,
                              height: 62,
                              child: Material(
                                color: Colors.transparent,
                                shape: const CircleBorder(),
                                clipBehavior: Clip.antiAlias,
                                child: InkWell(
                                  customBorder: const CircleBorder(),
                                  splashColor: _fadedTapGreen.withOpacity(0.14),
                                  highlightColor:
                                      _fadedTapGreen.withOpacity(0.12),
                                  onTap: _onBackspace,
                                  child: const Center(
                                    child: Icon(
                                      Icons.arrow_back,
                                      size: 25,
                                      color: Color(0xFF3A3A3A),
                                    ),
                                  ),
                                ),
                              ),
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
