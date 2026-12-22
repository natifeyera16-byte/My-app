import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:telebirrbybr7/main.dart';

const Color _tbGreen = Color(0xFF8CC63F);
const Color _tbGreenDeep = Color(0xFF7BB632);
const Color _tbBlue = Color(0xFF0084D6);
const Color _tbBg = Color(0xFFF3F5F7);
const Color _tbDark = Color(0xFF1A1D21);
const Color _tbMuted = Color(0xFF6B7280);
const Color _zemenDark = Color(0xFF0B3B2B);

class _SessionFlags {
  static bool faydaPopupDismissedForever = false;
  static bool faydaPopupShownOnce = false;
  static bool zemenTermsAgreed = false;
  static String language = 'English';
  static bool accessOnWifi = true;
}

// ============================================================================
// SHARED REAL TELEBIRR WHITE LOADING BOX WITH SPINNING GREEN DOTS
// ============================================================================
Future<void> showTelebirrLoadingDialog(
  BuildContext context, {
  int milliseconds = 850,
}) async {
  showDialog(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black.withOpacity(0.36),
    builder: (_) => const PopScope(
      canPop: false,
      child: Center(child: _TelebirrDotsLoadingCard()),
    ),
  );
  await Future.delayed(Duration(milliseconds: milliseconds));
  if (context.mounted && Navigator.of(context, rootNavigator: true).canPop()) {
    Navigator.of(context, rootNavigator: true).pop();
  }
}

class _TelebirrDotsLoadingCard extends StatefulWidget {
  const _TelebirrDotsLoadingCard();

  @override
  State<_TelebirrDotsLoadingCard> createState() =>
      _TelebirrDotsLoadingCardState();
}

class _TelebirrDotsLoadingCardState extends State<_TelebirrDotsLoadingCard>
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
            painter: _TelebirrGreenDotsPainter(progress: _controller.value),
          );
        },
      ),
    );
  }
}

class _TelebirrGreenDotsPainter extends CustomPainter {
  final double progress;
  const _TelebirrGreenDotsPainter({required this.progress});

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
        ..color = _tbGreen.withOpacity(opacity)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true;

      final dx = center.dx + ringRadius * math.cos(angle);
      final dy = center.dy + ringRadius * math.sin(angle);
      canvas.drawCircle(Offset(dx, dy), dotRadius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _TelebirrGreenDotsPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

PreferredSizeWidget _buildGreenAppBar({
  required String title,
  Widget? leading,
  VoidCallback? onSearch,
}) {
  return AppBar(
    backgroundColor: _tbGreen,
    elevation: 0,
    scrolledUnderElevation: 0,
    centerTitle: true,
    systemOverlayStyle: const SystemUiOverlayStyle(
      statusBarColor: _tbGreen,
      statusBarIconBrightness: Brightness.light,
    ),
    leading: leading,
    title: Text(
      title,
      style: const TextStyle(
        fontFamily: 'sans-serif-medium',
        color: Colors.white,
        fontSize: 19.5,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.25,
      ),
    ),
    actions: [
      IconButton(
        onPressed: onSearch ?? () {},
        icon: const _ThinWhiteSearchIcon(),
      ),
    ],
  );
}

class _ThinWhiteSearchIcon extends StatelessWidget {
  const _ThinWhiteSearchIcon();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 20,
      height: 20,
      child: CustomPaint(painter: _ThinSearchPainter()),
    );
  }
}

class _ThinSearchPainter extends CustomPainter {
  const _ThinSearchPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.75
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;
    final c = Offset(size.width * 0.43, size.height * 0.43);
    final r = size.width * 0.34;
    canvas.drawCircle(c, r, paint);
    canvas.drawLine(
      Offset(c.dx + r * 0.72, c.dy + r * 0.72),
      Offset(size.width * 0.90, size.height * 0.90),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ============================================================================
// CUSTOM VECTOR LOGOS
// ============================================================================
class _EthioSwooshLogo extends StatelessWidget {
  final double size;
  const _EthioSwooshLogo({this.size = 36});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size * 0.78,
      child: const CustomPaint(painter: _EthioSwooshPainter()),
    );
  }
}

class _EthioSwooshPainter extends CustomPainter {
  const _EthioSwooshPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final green = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF9AD43A), Color(0xFF68B62D)],
      ).createShader(Offset.zero & size)
      ..style = PaintingStyle.fill;
    final blue = Paint()
      ..color = const Color(0xFF007BC4)
      ..style = PaintingStyle.fill;

    final topArc = Path()
      ..moveTo(w * 0.14, h * 0.62)
      ..cubicTo(w * 0.04, h * 0.16, w * 0.56, h * -0.06, w * 0.90, h * 0.20)
      ..cubicTo(w * 0.98, h * 0.28, w * 0.94, h * 0.52, w * 0.72, h * 0.56)
      ..cubicTo(w * 0.54, h * 0.58, w * 0.44, h * 0.46, w * 0.56, h * 0.34)
      ..cubicTo(w * 0.38, h * 0.28, w * 0.22, h * 0.46, w * 0.14, h * 0.62)
      ..close();
    canvas.drawPath(topArc, green);

    final bottomArc = Path()
      ..moveTo(w * 0.12, h * 0.56)
      ..cubicTo(w * 0.18, h * 0.96, w * 0.66, h * 1.04, w * 0.86, h * 0.74)
      ..cubicTo(w * 0.62, h * 0.84, w * 0.34, h * 0.76, w * 0.24, h * 0.52)
      ..close();
    canvas.drawPath(bottomArc, blue);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ElectricUtilityVector extends StatelessWidget {
  final double size;
  const _ElectricUtilityVector({this.size = 36});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: const CustomPaint(painter: _ElectricUtilityPainter()),
    );
  }
}

class _ElectricUtilityPainter extends CustomPainter {
  const _ElectricUtilityPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.width * 0.46;
    canvas.save();
    canvas.clipPath(Path()..addOval(Rect.fromCircle(center: c, radius: r)));
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height * 0.48),
      Paint()..color = const Color(0xFFF59E2D),
    );
    canvas.drawRect(
      Rect.fromLTWH(0, size.height * 0.48, size.width, size.height * 0.52),
      Paint()..color = const Color(0xFF4CA847),
    );
    final white = Paint()
      ..color = Colors.white
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    canvas.drawLine(
        Offset(c.dx, size.height * 0.18), Offset(c.dx, size.height * 0.92), white);
    canvas.drawLine(Offset(size.width * 0.24, size.height * 0.44),
        Offset(size.width * 0.76, size.height * 0.44), white);
    canvas.drawLine(Offset(size.width * 0.30, size.height * 0.62),
        Offset(size.width * 0.70, size.height * 0.62), white);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _AawsaVectorLogo extends StatelessWidget {
  const _AawsaVectorLogo();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 36,
      height: 36,
      child: CustomPaint(painter: _AawsaPainter()),
    );
  }
}

class _AawsaPainter extends CustomPainter {
  const _AawsaPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.width * 0.46;
    final blue = Paint()
      ..color = const Color(0xFF0B68A8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;
    canvas.drawCircle(c, r, Paint()..color = const Color(0xFFEBF6FD));
    canvas.drawCircle(c, r, blue);
    canvas.drawCircle(c, r * 0.74, blue..strokeWidth = 1.0);
    final wave = Path()
      ..moveTo(size.width * 0.24, size.height * 0.60)
      ..quadraticBezierTo(size.width * 0.38, size.height * 0.48,
          size.width * 0.50, size.height * 0.58)
      ..quadraticBezierTo(size.width * 0.64, size.height * 0.68,
          size.width * 0.76, size.height * 0.54);
    canvas.drawPath(wave, blue..strokeWidth = 1.8);
    final drop = Path()
      ..moveTo(c.dx, size.height * 0.25)
      ..quadraticBezierTo(size.width * 0.62, size.height * 0.42, c.dx,
          size.height * 0.48)
      ..quadraticBezierTo(size.width * 0.38, size.height * 0.42, c.dx,
          size.height * 0.25);
    canvas.drawPath(drop, Paint()..color = const Color(0xFF1584CE));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _DerashVectorLogo extends StatelessWidget {
  const _DerashVectorLogo();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 19,
          height: 19,
          decoration: BoxDecoration(
            color: const Color(0xFFE11D48),
            borderRadius: BorderRadius.circular(5),
          ),
          alignment: Alignment.center,
          child: const Text(
            'D',
            style: TextStyle(
              color: Colors.white,
              fontSize: 11.5,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        const SizedBox(width: 4),
        const Text(
          'Derash',
          style: TextStyle(
            color: Color(0xFFE11D48),
            fontSize: 9.5,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

class _WeBirrVectorLogo extends StatelessWidget {
  const _WeBirrVectorLogo();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 44,
      height: 28,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            left: 2,
            child: Container(
              width: 22,
              height: 22,
              decoration: const BoxDecoration(
                color: Color(0xFF111111),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: const Text(
                'We',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 8.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
          Positioned(
            right: 2,
            child: Container(
              width: 22,
              height: 22,
              decoration: const BoxDecoration(
                color: Color(0xFF8CC63F),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: const Text(
                'ብር',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 8.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WmTradingVectorLogo extends StatelessWidget {
  const _WmTradingVectorLogo();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: const Color(0xFFE7F3D8),
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: const Color(0xFF538E31), width: 1.5),
      ),
      alignment: Alignment.center,
      child: Container(
        width: 24,
        height: 24,
        decoration: const BoxDecoration(
          color: Color(0xFF538E31),
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: const Text(
          'WM',
          style: TextStyle(
            color: Colors.white,
            fontSize: 8.5,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}

class _UniCashVectorLogo extends StatelessWidget {
  const _UniCashVectorLogo();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 36,
      height: 36,
      child: CustomPaint(painter: _UniCashPainter()),
    );
  }
}

class _UniCashPainter extends CustomPainter {
  const _UniCashPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromCircle(
      center: Offset(size.width / 2, size.height / 2),
      radius: size.width * 0.36,
    );
    canvas.drawArc(
      rect,
      0.55,
      math.pi * 1.65,
      false,
      Paint()
        ..color = const Color(0xFF66A82E)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6.5
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      size.width * 0.14,
      Paint()..color = const Color(0xFFF0D47A),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _WebSprixVectorLogo extends StatelessWidget {
  final double size;
  const _WebSprixVectorLogo({this.size = 36});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size + 8,
      height: size - 4,
      decoration: BoxDecoration(
        color: const Color(0xFF0A0A0A),
        borderRadius: BorderRadius.circular(4),
      ),
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'WS',
            style: TextStyle(
              color: const Color(0xFFF7C91E),
              fontSize: size * 0.42,
              fontWeight: FontWeight.w900,
              height: 0.95,
              letterSpacing: -0.5,
            ),
          ),
          Text(
            'WebSprix',
            style: TextStyle(
              color: Colors.white70,
              fontSize: size * 0.14,
              fontWeight: FontWeight.w600,
              height: 1.0,
            ),
          ),
        ],
      ),
    );
  }
}

class _PalabaVectorLogo extends StatelessWidget {
  const _PalabaVectorLogo();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        RichText(
          text: const TextSpan(
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w900,
              height: 0.95,
              letterSpacing: -0.5,
            ),
            children: [
              TextSpan(text: 'P', style: TextStyle(color: Color(0xFF1D4ED8))),
              TextSpan(text: 'a', style: TextStyle(color: Color(0xFF0EA5E9))),
            ],
          ),
        ),
        const Text(
          'Palaba',
          style: TextStyle(
            color: Color(0xFF1E3A8A),
            fontSize: 8.5,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

class _FaydaEmblemVector extends StatelessWidget {
  final bool withCard;
  const _FaydaEmblemVector({this.withCard = false});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 34,
      height: 32,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: const BoxDecoration(
              color: Color(0xFF12465E),
              shape: BoxShape.circle,
            ),
            child: const CustomPaint(painter: _FaydaSwirlPainter()),
          ),
          Positioned(
            right: 1,
            bottom: 1,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 3.5, vertical: 1),
              decoration: BoxDecoration(
                color: withCard
                    ? const Color(0xFFE2E8F0)
                    : const Color(0xFFE86A24),
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: Colors.white, width: 1.2),
              ),
              child: Text(
                withCard ? 'ID' : 'e',
                style: TextStyle(
                  color: withCard ? const Color(0xFF12465E) : Colors.white,
                  fontSize: 7.5,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FaydaSwirlPainter extends CustomPainter {
  const _FaydaSwirlPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.7
      ..strokeCap = StrokeCap.round;
    final c = Offset(size.width / 2, size.height / 2);
    canvas.drawArc(Rect.fromCircle(center: c, radius: 4.5), -1.2, 4.2, false, p);
    canvas.drawArc(Rect.fromCircle(center: c, radius: 8.2), 0.4, 4.4, false, p);
    canvas.drawCircle(c, 1.8, Paint()..color = const Color(0xFF8CC63F));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _EthiopianAirlinesLogo extends StatelessWidget {
  const _EthiopianAirlinesLogo();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Text(
              'Ethiopian',
              style: TextStyle(
                color: Color(0xFFB45348),
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.2,
              ),
            ),
            const SizedBox(width: 2),
            SizedBox(
              width: 12,
              height: 12,
              child: CustomPaint(painter: _EtTailPainter()),
            ),
          ],
        ),
        const Text(
          'የኢትዮጵያ',
          style: TextStyle(
            color: Color(0xFF888888),
            fontSize: 6.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _EtTailPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawLine(
      Offset(0, size.height * 0.8),
      Offset(size.width, size.height * 0.1),
      Paint()
        ..color = const Color(0xFF2E8B57)
        ..strokeWidth = 2.6
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      Offset(size.width * 0.15, size.height * 0.95),
      Offset(size.width, size.height * 0.45),
      Paint()
        ..color = const Color(0xFFF5C518)
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      Offset(size.width * 0.35, size.height),
      Offset(size.width, size.height * 0.78),
      Paint()
        ..color = const Color(0xFFD92B2B)
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _EslWheelLogo extends StatelessWidget {
  const _EslWheelLogo();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 36,
      height: 36,
      child: CustomPaint(painter: _EslWheelPainter()),
    );
  }
}

class _EslWheelPainter extends CustomPainter {
  const _EslWheelPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height * 0.45);
    final p = Paint()
      ..color = const Color(0xFF0A5C43)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;
    canvas.drawCircle(c, 8.5, p);
    for (int i = 0; i < 8; i++) {
      final a = i * math.pi / 4;
      canvas.drawLine(
        Offset(c.dx + 4 * math.cos(a), c.dy + 4 * math.sin(a)),
        Offset(c.dx + 12.5 * math.cos(a), c.dy + 12.5 * math.sin(a)),
        p,
      );
    }
    canvas.drawCircle(c, 3.5, Paint()..color = const Color(0xFF8CC63F));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _EServicesStarLogo extends StatelessWidget {
  const _EServicesStarLogo();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 36,
      height: 36,
      child: CustomPaint(painter: _EServicesStarPainter()),
    );
  }
}

class _EServicesStarPainter extends CustomPainter {
  const _EServicesStarPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.width * 0.46;
    canvas.drawCircle(c, r, Paint()..color = const Color(0xFF0F4C97));
    final starPaint = Paint()
      ..color = const Color(0xFFFACC15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    final pts = List.generate(5, (i) {
      final a = -math.pi / 2 + i * 2 * math.pi / 5;
      return Offset(
          c.dx + r * 0.68 * math.cos(a), c.dy + r * 0.68 * math.sin(a));
    });
    final path = Path()
      ..moveTo(pts[0].dx, pts[0].dy)
      ..lineTo(pts[2].dx, pts[2].dy)
      ..lineTo(pts[4].dx, pts[4].dy)
      ..lineTo(pts[1].dx, pts[1].dy)
      ..lineTo(pts[3].dx, pts[3].dy)
      ..close();
    canvas.drawPath(path, starPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SitotaVectorLogo extends StatelessWidget {
  const _SitotaVectorLogo();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 34,
      height: 34,
      child: CustomPaint(painter: _SitotaPainter()),
    );
  }
}

class _SitotaPainter extends CustomPainter {
  const _SitotaPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = const Color(0xFF00B865)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromLTWH(size.width * 0.24, size.height * 0.40, size.width * 0.52,
          size.height * 0.56),
      math.pi,
      math.pi,
      false,
      p,
    );
    canvas.drawLine(Offset(size.width * 0.24, size.height * 0.68),
        Offset(size.width * 0.24, size.height * 0.88), p);
    canvas.drawLine(Offset(size.width * 0.76, size.height * 0.68),
        Offset(size.width * 0.76, size.height * 0.88), p);
    canvas.drawArc(
      Rect.fromLTWH(size.width * 0.14, size.height * 0.14, size.width * 0.36,
          size.height * 0.30),
      0.3,
      math.pi * 1.2,
      false,
      p..strokeWidth = 3.0,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _EngageDualBubbleLogo extends StatelessWidget {
  const _EngageDualBubbleLogo();

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 146,
          height: 112,
          child: CustomPaint(painter: _EngageDualBubblePainter()),
        ),
        SizedBox(height: 2),
        Text(
          'Engage',
          style: TextStyle(
            fontFamily: 'sans-serif-medium',
            color: Color(0xFFF5C223),
            fontSize: 33,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
            height: 1.0,
          ),
        ),
      ],
    );
  }
}

class _EngageDualBubblePainter extends CustomPainter {
  const _EngageDualBubblePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final blueStroke = Paint()
      ..color = const Color(0xFF0D71B3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;

    final ringRect =
        Rect.fromCircle(center: Offset(w * 0.50, h * 0.52), radius: h * 0.45);
    canvas.drawArc(ringRect, -math.pi * 0.82, math.pi * 0.64, false, blueStroke);
    canvas.drawArc(ringRect, math.pi * 0.18, math.pi * 0.64, false, blueStroke);

    final yellowRect = Rect.fromCenter(
        center: Offset(w * 0.33, h * 0.50), width: w * 0.52, height: h * 0.48);
    final yellowBubble = Path()
      ..addOval(yellowRect)
      ..moveTo(w * 0.22, h * 0.68)
      ..lineTo(w * 0.14, h * 0.82)
      ..lineTo(w * 0.33, h * 0.72)
      ..close();
    canvas.drawPath(yellowBubble, Paint()..color = const Color(0xFFF9C526));

    final blueDot = Paint()
      ..color = const Color(0xFF0A66A6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;
    for (final dx in [0.19, 0.31, 0.43]) {
      canvas.drawCircle(Offset(w * dx, h * 0.50), 3.3, blueDot);
    }

    final blueRect = Rect.fromCenter(
        center: Offset(w * 0.68, h * 0.50), width: w * 0.52, height: h * 0.48);
    final blueBubble = Path()
      ..addOval(blueRect)
      ..moveTo(w * 0.78, h * 0.68)
      ..lineTo(w * 0.86, h * 0.82)
      ..lineTo(w * 0.67, h * 0.72)
      ..close();
    canvas.drawPath(blueBubble, Paint()..color = const Color(0xFF0077BE));
    canvas.drawPath(
      blueBubble,
      Paint()
        ..color = const Color(0xFF06568A)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );

    final whiteDot = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;
    for (final dx in [0.57, 0.69, 0.81]) {
      canvas.drawCircle(Offset(w * dx, h * 0.50), 3.3, whiteDot);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ============================================================================
// BOLD CUSTOM VECTOR ICONS FOR ACCOUNT PAGE (Matching Real Telebirr Image 5)
// ============================================================================
class _AccBoldPinIcon extends StatelessWidget {
  const _AccBoldPinIcon();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 28,
      height: 28,
      child: CustomPaint(painter: _AccBoldPinPainter()),
    );
  }
}

class _AccBoldPinPainter extends CustomPainter {
  const _AccBoldPinPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final fill = Paint()..color = _tbGreen;
    final darkFill = Paint()..color = _tbGreenDeep;
    final white = Paint()..color = Colors.white;

    // Shackle
    canvas.drawArc(
      Rect.fromLTRB(w * 0.30, h * 0.08, w * 0.70, h * 0.50),
      math.pi,
      math.pi,
      false,
      Paint()
        ..color = _tbGreen
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.6
        ..strokeCap = StrokeCap.round,
    );
    // Lock body
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(w * 0.21, h * 0.33, w * 0.79, h * 0.72),
        const Radius.circular(4),
      ),
      fill,
    );
    // Keyhole
    canvas.drawCircle(Offset(w * 0.50, h * 0.49), 2.3, white);
    canvas.drawRect(
        Rect.fromCenter(center: Offset(w * 0.50, h * 0.58), width: 2.2, height: 4.5),
        white);
    // Bottom PIN bar with 4 bold dots
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(w * 0.12, h * 0.67, w * 0.88, h * 0.90),
        const Radius.circular(3.5),
      ),
      darkFill,
    );
    for (final dx in [0.27, 0.42, 0.58, 0.73]) {
      canvas.drawCircle(Offset(w * dx, h * 0.785), 1.65, white);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _AccBoldLanguageIcon extends StatelessWidget {
  const _AccBoldLanguageIcon();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 28,
      height: 28,
      child: Stack(
        children: [
          Positioned(
            left: 1,
            top: 1,
            child: Container(
              width: 17,
              height: 17,
              decoration: BoxDecoration(
                color: _tbGreen,
                borderRadius: BorderRadius.circular(3),
              ),
              alignment: Alignment.center,
              child: const Text(
                'A',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
          Positioned(
            right: 1,
            bottom: 1,
            child: Container(
              width: 17,
              height: 17,
              decoration: BoxDecoration(
                color: _tbGreenDeep,
                borderRadius: BorderRadius.circular(3),
                border: Border.all(color: Colors.white, width: 1.2),
              ),
              alignment: Alignment.center,
              child: const Text(
                '文',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 9.5,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AccBoldSecurityIcon extends StatelessWidget {
  const _AccBoldSecurityIcon();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 28,
      height: 28,
      child: Stack(
        children: [
          Positioned(
            left: 1,
            top: 2,
            child: Container(
              width: 20,
              height: 24,
              decoration: BoxDecoration(
                color: _tbGreen,
                borderRadius: BorderRadius.circular(3.5),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 5),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(height: 2.2, width: 10, color: Colors.white),
                  Container(height: 2.2, width: 8, color: Colors.white),
                  Container(height: 2.2, width: 10, color: Colors.white),
                ],
              ),
            ),
          ),
          Positioned(
            right: 0,
            bottom: 1,
            child: Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                color: _tbGreenDeep,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1.3),
              ),
              alignment: Alignment.center,
              child: const Text(
                '?',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 9.0,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AccBoldFaqIcon extends StatelessWidget {
  const _AccBoldFaqIcon();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 28,
      height: 28,
      child: Stack(
        children: [
          Positioned(
            right: 1,
            bottom: 2,
            child: Container(
              width: 17,
              height: 15,
              decoration: BoxDecoration(
                color: _tbGreenDeep,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          Positioned(
            left: 1,
            top: 2,
            child: Container(
              width: 19,
              height: 18,
              decoration: BoxDecoration(
                color: _tbGreen,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1.2),
              ),
              alignment: Alignment.center,
              child: const Text(
                '?',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AccBoldFeedbackIcon extends StatelessWidget {
  const _AccBoldFeedbackIcon();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 28,
      height: 28,
      child: Stack(
        children: [
          Positioned(
            left: 1,
            top: 2,
            child: Container(
              width: 18,
              height: 15,
              decoration: BoxDecoration(
                color: _tbGreen,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          Positioned(
            right: 1,
            bottom: 2,
            child: Container(
              width: 18,
              height: 15,
              decoration: BoxDecoration(
                color: _tbGreenDeep,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: Colors.white, width: 1.2),
              ),
              child: const Icon(Icons.check, color: Colors.white, size: 11),
            ),
          ),
        ],
      ),
    );
  }
}

class _AccBoldContactIcon extends StatelessWidget {
  const _AccBoldContactIcon();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 28,
      height: 28,
      child: CustomPaint(painter: _AccBoldContactPainter()),
    );
  }
}

class _AccBoldContactPainter extends CustomPainter {
  const _AccBoldContactPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final fill = Paint()..color = _tbGreen;
    final stroke = Paint()
      ..color = _tbGreenDeep
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round;

    // Headset arc
    canvas.drawArc(
      Rect.fromLTRB(w * 0.22, h * 0.12, w * 0.78, h * 0.64),
      math.pi,
      math.pi,
      false,
      stroke,
    );
    // Ear cups
    canvas.drawRRect(
      RRect.fromRectAndRadius(
          Rect.fromLTRB(w * 0.16, h * 0.32, w * 0.28, h * 0.50),
          const Radius.circular(2)),
      fill,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
          Rect.fromLTRB(w * 0.72, h * 0.32, w * 0.84, h * 0.50),
          const Radius.circular(2)),
      fill,
    );
    // Head
    canvas.drawCircle(Offset(w * 0.50, h * 0.40), w * 0.17, fill);
    // Shoulders
    final shoulders = Path()
      ..moveTo(w * 0.18, h * 0.88)
      ..quadraticBezierTo(w * 0.20, h * 0.62, w * 0.50, h * 0.62)
      ..quadraticBezierTo(w * 0.80, h * 0.62, w * 0.82, h * 0.88)
      ..close();
    canvas.drawPath(shoulders, fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _AccBoldAboutIcon extends StatelessWidget {
  const _AccBoldAboutIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 26,
      height: 26,
      decoration: const BoxDecoration(
        color: _tbGreen,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(13),
          topRight: Radius.circular(13),
          bottomLeft: Radius.circular(13),
          bottomRight: Radius.circular(3),
        ),
      ),
      alignment: Alignment.center,
      child: const Text(
        'i',
        style: TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _AccBoldShareIcon extends StatelessWidget {
  const _AccBoldShareIcon();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 28,
      height: 28,
      child: Stack(
        children: [
          Positioned(
            left: 1,
            top: 3,
            child: Container(
              width: 19,
              height: 21,
              decoration: BoxDecoration(
                color: _tbGreen,
                borderRadius: BorderRadius.circular(3.5),
              ),
              child: const Icon(Icons.qr_code_2, color: Colors.white, size: 15),
            ),
          ),
          Positioned(
            right: 0,
            bottom: 2,
            child: Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                color: _tbGreenDeep,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1.2),
              ),
              child: const Icon(Icons.share, color: Colors.white, size: 8.5),
            ),
          ),
        ],
      ),
    );
  }
}

class _AccBoldBillShareIcon extends StatelessWidget {
  const _AccBoldBillShareIcon();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 28,
      height: 28,
      child: Stack(
        children: [
          Positioned(
            left: 2,
            top: 2,
            child: Container(
              width: 19,
              height: 23,
              decoration: BoxDecoration(
                color: _tbGreen,
                borderRadius: BorderRadius.circular(3.5),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 5),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(height: 2.3, width: 10, color: Colors.white),
                  Container(height: 2.3, width: 7, color: Colors.white),
                  Container(height: 2.3, width: 9, color: Colors.white),
                ],
              ),
            ),
          ),
          Positioned(
            right: 0,
            bottom: 2,
            child: Container(
              width: 13,
              height: 13,
              decoration: BoxDecoration(
                color: _tbGreenDeep,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1.2),
              ),
              child: const Icon(Icons.share, color: Colors.white, size: 8),
            ),
          ),
        ],
      ),
    );
  }
}

class _AccBoldVerifyPaymentIcon extends StatelessWidget {
  const _AccBoldVerifyPaymentIcon();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 28,
      height: 28,
      child: CustomPaint(painter: _AccBoldShieldPainter()),
    );
  }
}

class _AccBoldShieldPainter extends CustomPainter {
  const _AccBoldShieldPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final shield = Path()
      ..moveTo(w * 0.50, h * 0.08)
      ..lineTo(w * 0.86, h * 0.22)
      ..lineTo(w * 0.86, h * 0.52)
      ..quadraticBezierTo(w * 0.84, h * 0.78, w * 0.50, h * 0.93)
      ..quadraticBezierTo(w * 0.16, h * 0.78, w * 0.14, h * 0.52)
      ..lineTo(w * 0.14, h * 0.22)
      ..close();
    canvas.drawPath(shield, Paint()..color = _tbGreen);

    final check = Path()
      ..moveTo(w * 0.34, h * 0.50)
      ..lineTo(w * 0.46, h * 0.62)
      ..lineTo(w * 0.68, h * 0.38);
    canvas.drawPath(
      check,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.8
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _AccBoldWifiIcon extends StatelessWidget {
  const _AccBoldWifiIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 27,
      height: 27,
      decoration: const BoxDecoration(
        color: _tbGreen,
        shape: BoxShape.circle,
      ),
      child: const Icon(Icons.wifi_rounded, color: Colors.white, size: 18),
    );
  }
}

// ============================================================================
// 1. SHARP-CORNERED SQUARE FAYDA POPUP (Exact Match to Image 6)
// ============================================================================
void showFaydaHomePopup(BuildContext context) {
  if (_SessionFlags.faydaPopupDismissedForever ||
      _SessionFlags.faydaPopupShownOnce) {
    return;
  }
  _SessionFlags.faydaPopupShownOnce = true;

  bool doNotShowAgain = false;

  showDialog(
    context: context,
    barrierDismissible: true,
    barrierColor: Colors.black.withOpacity(0.58),
    builder: (ctx) {
      return StatefulBuilder(
        builder: (ctx, setModalState) {
          final double screenW = MediaQuery.of(context).size.width;
          final double boxSize = (screenW * 0.72).clamp(260.0, 360.0);

          return Dialog(
            backgroundColor: Colors.transparent,
            elevation: 0,
            insetPadding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () async {
                    Navigator.pop(ctx);
                    await showTelebirrLoadingDialog(context, milliseconds: 750);
                    if (!context.mounted) return;
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const UpgradeLevelScreen(),
                      ),
                    );
                  },
                  child: Container(
                    width: boxSize,
                    height: boxSize,
                    clipBehavior: Clip.hardEdge,
                    // Sharp square edges (አራት ማዕዘን)
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.zero,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFF0A4967),
                          Color(0xFF125A75),
                          Color(0xFF1A6B82),
                        ],
                      ),
                    ),
                    child: Stack(
                      children: [
                        // Lower diagonal vibrant telebirr green band
                        Positioned.fill(
                          child: CustomPaint(
                            painter: _FaydaPopupSlopePainter(),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(14, 12, 14, 0),
                          child: Column(
                            children: [
                              // Top brand row
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      _EthioSwooshLogo(size: 18),
                                      SizedBox(width: 4),
                                      Text(
                                        'ethio telecom',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 9.5,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Text(
                                    'telebirr',
                                    style: TextStyle(
                                      color: Color(0xFFB5EC67),
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        width: 15,
                                        height: 15,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                              color: Colors.white, width: 1.2),
                                        ),
                                        alignment: Alignment.center,
                                        child: const Text(
                                          'ID',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 6.5,
                                            fontWeight: FontWeight.w900,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 3),
                                      const Text(
                                        'National ID',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 8.5,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                "If you haven't linked your telebirr\naccount with your Fayda ID,",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14.2,
                                  fontWeight: FontWeight.w700,
                                  height: 1.26,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF15475C),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.55),
                                    width: 1.0,
                                  ),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.touch_app_rounded,
                                      color: Color(0xFFD6F487),
                                      size: 16,
                                    ),
                                    SizedBox(width: 6),
                                    Text(
                                      'click here to link it now!',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 11.8,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 12),
                              // Crisp VeriFayda 2.0 Phone Preview Card
                              Expanded(
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Container(
                                      width: boxSize * 0.34,
                                      height: boxSize * 0.44,
                                      margin: const EdgeInsets.only(bottom: 10),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF0A3952),
                                        borderRadius: BorderRadius.circular(11),
                                        border: Border.all(
                                            color: const Color(0xFF1E293B),
                                            width: 3.2),
                                        boxShadow: [
                                          BoxShadow(
                                            color:
                                                Colors.black.withOpacity(0.28),
                                            blurRadius: 8,
                                            offset: const Offset(0, 3),
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        children: [
                                          Container(
                                            width: double.infinity,
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 3),
                                            decoration: const BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.vertical(
                                                top: Radius.circular(7),
                                              ),
                                            ),
                                            alignment: Alignment.center,
                                            child: const Text(
                                              'VeriFayda 2.0',
                                              style: TextStyle(
                                                color: _tbDark,
                                                fontSize: 6.5,
                                                fontWeight: FontWeight.w800,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          const Text(
                                            'ETHIO TELECOM S C',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 5.5,
                                              fontWeight: FontWeight.w800,
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          Expanded(
                                            child: Container(
                                              margin: const EdgeInsets.fromLTRB(
                                                  6, 0, 6, 8),
                                              padding: const EdgeInsets.all(5),
                                              decoration: BoxDecoration(
                                                color: Colors.white
                                                    .withOpacity(0.88),
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Container(
                                                    height: 10,
                                                    color: Colors.white,
                                                  ),
                                                  const SizedBox(height: 5),
                                                  Container(
                                                    height: 11,
                                                    decoration: BoxDecoration(
                                                      color: const Color(
                                                          0xFF155E75),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              3),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Crisp square visual preview on right
                                    Container(
                                      width: boxSize * 0.44,
                                      height: boxSize * 0.46,
                                      margin: const EdgeInsets.only(bottom: 0),
                                      child: Image.asset(
                                        'images/banner-1.jpg',
                                        fit: BoxFit.cover,
                                        alignment: Alignment.centerRight,
                                        filterQuality: FilterQuality.high,
                                        isAntiAlias: true,
                                        errorBuilder: (_, __, ___) =>
                                            const Icon(
                                          Icons.verified_user_rounded,
                                          color: Colors.white,
                                          size: 56,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: () {
                    _SessionFlags.faydaPopupDismissedForever = doNotShowAgain;
                    Navigator.pop(ctx);
                  },
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withOpacity(0.32),
                      border: Border.all(color: Colors.white, width: 1.7),
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 21,
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                GestureDetector(
                  onTap: () =>
                      setModalState(() => doNotShowAgain = !doNotShowAgain),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: doNotShowAgain
                            ? const Icon(
                                Icons.check,
                                size: 16,
                                color: _tbGreen,
                              )
                            : null,
                      ),
                      const SizedBox(width: 9),
                      const Text(
                        'do not popup again',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}

class _FaydaPopupSlopePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, size.height * 0.78)
      ..lineTo(size.width, size.height * 0.64)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
      path,
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFF8CC63F), Color(0xFF9AD445)],
        ).createShader(Offset.zero & size),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ============================================================================
// 2. PAYMENT TAB
// ============================================================================
class PaymentTab extends StatefulWidget {
  const PaymentTab({super.key});

  @override
  State<PaymentTab> createState() => _PaymentTabState();
}

class _PaymentTabState extends State<PaymentTab> {
  int _expandedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final bool isTablet = MediaQuery.of(context).size.width >= 500;
    final List<(String, List<(String, Widget)>)> categories = [
      (
        'Utility',
        [
          ('Pay Ethio telecom\nBill', const _EthioSwooshLogo(size: 36)),
          ('Electric Utility', const _ElectricUtilityVector(size: 34)),
          ('Addis Ababa\nWater utility', const _AawsaVectorLogo()),
          ('Water Utility by\nDerash', const _DerashVectorLogo()),
          ('Water Utility by\nWeBirr', const _WeBirrVectorLogo()),
          ('W M GENERAL\nTRADING PLC', const _WmTradingVectorLogo()),
          ('Water utility by\nUniCash', const _UniCashVectorLogo()),
          ('Ethiopian Electric\nUtility', const _ElectricUtilityVector(size: 36)),
          ('WebSprix', const _WebSprixVectorLogo(size: 36)),
          ('Water utility by\npalaba', const _PalabaVectorLogo()),
        ],
      ),
      (
        'Tax and Goverment Service',
        [
          (
            'Ministry of\nRevenue',
            const CircleAvatar(
              radius: 17,
              backgroundColor: _tbBlue,
              child: Icon(Icons.account_balance, color: Colors.white, size: 19),
            ),
          ),
          (
            'AA Traffic\nPenalty',
            Image.asset('images/traffic.jpg',
                width: 34,
                height: 34,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const CircleAvatar(
                      radius: 17,
                      backgroundColor: _tbBlue,
                      child: Text('TP',
                          style: TextStyle(color: Colors.white, fontSize: 10)),
                    )),
          ),
          (
            'AATMA Parking',
            Image.asset('images/parking.jpg',
                width: 34,
                height: 34,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const CircleAvatar(
                      radius: 17,
                      backgroundColor: _tbBlue,
                      child: Text('PK',
                          style: TextStyle(color: Colors.white, fontSize: 10)),
                    )),
          ),
        ],
      ),
      (
        'MESOB One-stop Service Center',
        [
          (
            'MESOB Services',
            const CircleAvatar(
              radius: 17,
              backgroundColor: _tbGreen,
              child: Icon(Icons.apartment, color: Colors.white, size: 19),
            ),
          ),
          ('Fayda NID', const _FaydaEmblemVector()),
        ],
      ),
      (
        'Transport Service',
        [
          ('Ethiopian\nAirlines', const _EthiopianAirlinesLogo()),
          ('RIDE', const _RideAppLogo()),
          ('Public\nTransport', const _PublicTransportLogo()),
        ],
      ),
      (
        'Entertainment Service',
        [
          ('MyDStv', const _MyDstvAppLogo()),
          (
            'Canal+',
            Container(
              width: 36,
              height: 26,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(5),
              ),
              alignment: Alignment.center,
              child: const Text('C+',
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 12)),
            ),
          ),
        ],
      ),
      (
        'E-commerce',
        [
          (
            'Zemen GEBEYA',
            Image.asset('images/zemen.jpg',
                width: 34,
                height: 34,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const CircleAvatar(
                    radius: 17,
                    backgroundColor: _zemenDark,
                    child: Text('ዘመን',
                        style: TextStyle(color: Colors.white, fontSize: 8)))),
          ),
          ('Zmall', const _ZmallAppLogo()),
          ('Ashewa', const _AshewaAppLogo()),
        ],
      ),
      (
        'Event and Ticketing',
        [
          (
            'Cinema Tickets',
            const CircleAvatar(
              radius: 17,
              backgroundColor: Color(0xFF6D28D9),
              child: Icon(Icons.movie_outlined, color: Colors.white, size: 19),
            ),
          ),
          (
            'Events',
            const CircleAvatar(
              radius: 17,
              backgroundColor: _tbBlue,
              child: Icon(Icons.confirmation_number_outlined,
                  color: Colors.white, size: 19),
            ),
          ),
        ],
      ),
    ];

    return Scaffold(
      backgroundColor: _tbBg,
      appBar: _buildGreenAppBar(title: 'Payment'),
      body: ListView.separated(
        padding: EdgeInsets.fromLTRB(
            isTablet ? 14 : 12, 12, isTablet ? 14 : 12, 16),
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(height: 11),
        itemBuilder: (context, index) {
          final isExpanded = _expandedIndex == index;
          final cat = categories[index];
          return Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(11),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.035),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                InkWell(
                  onTap: () => setState(
                    () => _expandedIndex = isExpanded ? -1 : index,
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: isExpanded
                          ? const LinearGradient(
                              colors: [Color(0xFF0088DA), Color(0xFF007BC7)],
                            )
                          : null,
                      color: isExpanded ? null : Colors.white,
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: isTablet ? 16 : 14.5,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            cat.$1,
                            style: TextStyle(
                              fontFamily: 'sans-serif-medium',
                              color: isExpanded
                                  ? Colors.white
                                  : const Color(0xFF14171A),
                              fontSize: isTablet ? 16.0 : 15.0,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Icon(
                          isExpanded
                              ? Icons.keyboard_arrow_up_rounded
                              : Icons.keyboard_arrow_down_rounded,
                          color: isExpanded
                              ? Colors.white
                              : const Color(0xFFA0A5AD),
                          size: 22,
                        ),
                      ],
                    ),
                  ),
                ),
                if (isExpanded)
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                        10, 14, 10, isTablet ? 16 : 12),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: cat.$2.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 14,
                        mainAxisExtent: isTablet ? 94 : 86,
                      ),
                      itemBuilder: (context, i) {
                        final item = cat.$2[i];
                        return InkWell(
                          borderRadius: BorderRadius.circular(8),
                          onTap: () async {
                            if (item.$1.contains('Zemen')) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const ZemenGebeyaScreen(),
                                ),
                              );
                            } else if (item.$1.contains('Fayda')) {
                              await showTelebirrLoadingDialog(context,
                                  milliseconds: 750);
                              if (!context.mounted) return;
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const VeriFaydaScreen(),
                                ),
                              );
                            }
                          },
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: 38,
                                child: Center(child: item.$2),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                item.$1,
                                textAlign: TextAlign.center,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: isTablet ? 11.8 : 10.8,
                                  color: const Color(0xFF2B2F36),
                                  fontWeight: FontWeight.w400,
                                  height: 1.18,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ============================================================================
// 3. APPS TAB
// ============================================================================
class _MyDstvAppLogo extends StatelessWidget {
  const _MyDstvAppLogo();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 36,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF002B5C), Color(0xFF0084D4)],
        ),
        borderRadius: BorderRadius.circular(5),
      ),
      alignment: Alignment.center,
      child: const Text(
        'MyDStv',
        style: TextStyle(
          color: Colors.white,
          fontSize: 8.5,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _RideAppLogo extends StatelessWidget {
  const _RideAppLogo();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 24,
      decoration: const BoxDecoration(
        color: Color(0xFFFFD000),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(18),
          topRight: Radius.circular(18),
          bottomLeft: Radius.circular(3),
          bottomRight: Radius.circular(3),
        ),
      ),
      alignment: Alignment.center,
      child: const Text(
        'RIDE',
        style: TextStyle(
          color: Color(0xFF111111),
          fontSize: 12,
          fontWeight: FontWeight.w900,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}

class _PublicTransportLogo extends StatelessWidget {
  const _PublicTransportLogo();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFF4CAF50), width: 1.5),
        color: const Color(0xFFF6FBF6),
      ),
      child: const Icon(Icons.directions_bus_filled_outlined,
          color: Color(0xFF0072BC), size: 20),
    );
  }
}

class _ZmallAppLogo extends StatelessWidget {
  const _ZmallAppLogo();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: const BoxDecoration(
        color: Color(0xFFD91432),
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: const Text(
        'Z',
        style: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _AshewaAppLogo extends StatelessWidget {
  const _AshewaAppLogo();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                  color: Color(0xFF009B55), shape: BoxShape.circle),
            ),
            Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                  color: Color(0xFFEF4444), shape: BoxShape.circle),
            ),
            Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                  color: Color(0xFF009B55), shape: BoxShape.circle),
            ),
          ],
        ),
        const SizedBox(height: 2),
        const Text(
          'ASHEWA',
          style: TextStyle(
            color: Color(0xFF009B55),
            fontSize: 8.5,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }
}

class AppsTab extends StatelessWidget {
  const AppsTab({super.key});

  Widget _placeholderImg() {
    return Container(
      width: 38,
      height: 38,
      decoration: const BoxDecoration(
        color: Color(0xFFE9ECF0),
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.image_outlined,
        color: Color(0xFFC2C8D1),
        size: 20,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isTablet = MediaQuery.of(context).size.width >= 500;
    final List<(String, Widget)> apps = [
      ('My Ethiotel', const _EthioSwooshLogo(size: 38)),
      ('telebirrRemit', _placeholderImg()),
      ('tele-Online Fixed Service', _placeholderImg()),
      ('Ethiopian Airlines', const _EthiopianAirlinesLogo()),
      ('NID (Fayda) Digital ID', const _FaydaEmblemVector()),
      ('Ethiopian Shipping and\nLogistics', const _EslWheelLogo()),
      (
        'Teninete',
        const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.location_on, color: Color(0xFF0077C2), size: 28),
            Text('TENINETE',
                style: TextStyle(
                    fontSize: 6.0,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0077C2))),
          ],
        ),
      ),
      ('NID (Fayda) printing', const _FaydaEmblemVector(withCard: true)),
      ('MyDStv', const _MyDstvAppLogo()),
      (
        'HOWLOW',
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 3, height: 14, color: _tbGreen),
            const SizedBox(width: 2),
            Container(width: 3, height: 20, color: _tbGreenDeep),
            const SizedBox(width: 2),
            Container(width: 3, height: 12, color: _tbGreen),
            const SizedBox(width: 4),
            const Text(
              'HOWLOW',
              style: TextStyle(
                color: _tbGreen,
                fontSize: 9.5,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
      ('SITOTA', const _SitotaVectorLogo()),
      ('E-Services', const _EServicesStarLogo()),
      (
        'Medhin Link',
        const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.favorite, color: Color(0xFF5FA8D3), size: 17),
            SizedBox(width: 3),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Medhin',
                    style: TextStyle(
                        color: Color(0xFF1E3A5F),
                        fontSize: 9.5,
                        fontWeight: FontWeight.w900,
                        height: 1.0)),
                Text('Link',
                    style: TextStyle(
                        color: _tbGreen,
                        fontSize: 9.0,
                        fontWeight: FontWeight.w800,
                        height: 1.0)),
              ],
            ),
          ],
        ),
      ),
      ('RIDE', const _RideAppLogo()),
      ('Public Transport', const _PublicTransportLogo()),
      (
        'Hulu beje',
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: const Color(0xFF3E2315),
            borderRadius: BorderRadius.circular(9),
          ),
          alignment: Alignment.center,
          child: const Text(
            'HB',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ),
      ('WebSprix', const _WebSprixVectorLogo(size: 38)),
      ('Zmall', const _ZmallAppLogo()),
      (
        'Digital Equb',
        Container(
          width: 36,
          height: 34,
          decoration: BoxDecoration(
            color: const Color(0xFF2E9E5B),
            borderRadius: BorderRadius.circular(11),
          ),
          child: const Icon(Icons.savings_outlined,
              color: Color(0xFFFFD54F), size: 22),
        ),
      ),
      ('Ashewa', const _AshewaAppLogo()),
      (
        'ACT American',
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: const Color(0xFF3FA0D8),
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFBEE3F8), width: 2.5),
          ),
          alignment: Alignment.center,
          child: const Text(
            'ACT',
            style: TextStyle(
              color: Colors.white,
              fontSize: 9.5,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ),
    ];

    return Scaffold(
      backgroundColor: _tbBg,
      appBar: _buildGreenAppBar(title: 'Apps'),
      body: GridView.builder(
        padding: EdgeInsets.fromLTRB(
            isTablet ? 14 : 12, 14, isTablet ? 14 : 12, 16),
        itemCount: apps.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: isTablet ? 12 : 10,
          mainAxisSpacing: isTablet ? 12 : 10,
          mainAxisExtent: isTablet ? 112 : 98,
        ),
        itemBuilder: (context, i) {
          final app = apps[i];
          return Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(11),
            elevation: 0.4,
            shadowColor: Colors.black12,
            child: InkWell(
              borderRadius: BorderRadius.circular(11),
              onTap: () async {
                if (app.$1.contains('Fayda')) {
                  await showTelebirrLoadingDialog(context, milliseconds: 750);
                  if (!context.mounted) return;
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const VeriFaydaScreen()),
                  );
                }
              },
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 38, child: Center(child: app.$2)),
                    const SizedBox(height: 8),
                    Text(
                      app.$1,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: isTablet ? 12.6 : 11.4,
                        color: const Color(0xFF2B2F36),
                        fontWeight: FontWeight.w400,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ============================================================================
// 4. ENGAGE TAB
// ============================================================================
class EngageTab extends StatefulWidget {
  const EngageTab({super.key});

  @override
  State<EngageTab> createState() => _EngageTabState();
}

class _EngageTabState extends State<EngageTab> {
  bool _started = false;

  @override
  Widget build(BuildContext context) {
    final bool isTablet = MediaQuery.of(context).size.width >= 500;
    return Scaffold(
      backgroundColor: _started ? _tbBg : Colors.white,
      appBar: _buildGreenAppBar(
        title: 'Engage',
        leading: IconButton(
          onPressed: () {
            if (_started) setState(() => _started = false);
          },
          icon: Icon(
            _started ? Icons.arrow_back : Icons.menu,
            color: Colors.white,
            size: 24,
          ),
        ),
      ),
      body: _started
          ? _buildMessagesView()
          : SafeArea(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Column(
                    children: [
                      SizedBox(height: isTablet ? 64 : 44),
                      const _EngageDualBubbleLogo(),
                      SizedBox(height: isTablet ? 28 : 22),
                      Text(
                        'Welcome to telebirr Engage',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'sans-serif-medium',
                          color: const Color(0xFF111111),
                          fontSize: isTablet ? 21.5 : 19.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: isTablet ? 68 : 48),
                      Text(
                        'Engage with your friends\nand family and experience\nthe power of telebirr!!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: const Color(0xFF91959B),
                          fontSize: isTablet ? 16.0 : 14.5,
                          height: 1.38,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const Spacer(),
                      SizedBox(
                        width: isTablet ? 196 : 178,
                        height: 48,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _tbGreen,
                            foregroundColor: Colors.white,
                            elevation: 3,
                            shadowColor: Colors.black26,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(9),
                            ),
                          ),
                          onPressed: () => setState(() => _started = true),
                          child: const Text(
                            'Start Engaging',
                            style: TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: isTablet ? 52 : 36),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  Widget _buildMessagesView() {
    const items = [
      (
        'telebirr',
        'Dear Natnael, welcome to telebirr Engage! Chat, split bills, and send pocket money directly to friends and family.',
        'Just now',
      ),
      (
        'ethio telecom',
        'Link your telebirr account with Fayda National ID (FAN/FCN) via VeriFayda 2.0 to enjoy upgraded transaction limits.',
        'Today',
      ),
    ];
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (_, i) {
        final m = items[i];
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CircleAvatar(
                radius: 21,
                backgroundColor: Color(0xFFEAF6D7),
                child: Icon(Icons.chat_bubble_outline,
                    color: _tbGreen, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(m.$1,
                            style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14.5,
                                color: _tbDark)),
                        Text(m.$3,
                            style: const TextStyle(
                                fontSize: 11.5, color: _tbMuted)),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(m.$2,
                        style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF374151),
                            height: 1.35)),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ============================================================================
// 5. ACCOUNT TAB (13 Bold Custom Vector Icons Matching Real Telebirr Image 5)
// ============================================================================
class AccountTab extends StatefulWidget {
  const AccountTab({super.key});

  @override
  State<AccountTab> createState() => _AccountTabState();
}

class _AccountTabState extends State<AccountTab> {
  @override
  Widget build(BuildContext context) {
    final bool isTablet = MediaQuery.of(context).size.width >= 500;

    final List<(Widget, String, String?, VoidCallback)> rows = [
      (
        const _FaydaEmblemVector(),
        'Verify/Upgrade with Fayda (NID)',
        null,
        () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const UpgradeLevelScreen()),
            ),
      ),
      (const _AccBoldPinIcon(), 'Change PIN', null, () {}),
      (
        const _AccBoldLanguageIcon(),
        'Change Language',
        _SessionFlags.language,
        () {
          setState(() {
            _SessionFlags.language =
                _SessionFlags.language == 'English' ? 'አማርኛ' : 'English';
          });
        },
      ),
      (const _AccBoldSecurityIcon(), 'Security Question', null, () {}),
      (const _AccBoldFaqIcon(), 'FAQ', null, () {}),
      (const _AccBoldFeedbackIcon(), 'Feedback', null, () {}),
      (const _AccBoldContactIcon(), 'Contact Us', null, () {}),
      (const _AccBoldAboutIcon(), 'About', null, () {}),
      (const _AccBoldShareIcon(), 'Share', null, () {}),
      (const _EthioSwooshLogo(size: 30), 'My Coupon', null, () {}),
      (const _AccBoldBillShareIcon(), 'Bill Share History', null, () {}),
      (const _AccBoldVerifyPaymentIcon(), 'Verify Payment', null, () {}),
      (
        const _AccBoldWifiIcon(),
        'Access on WI-FI',
        null,
        () => setState(
            () => _SessionFlags.accessOnWifi = !_SessionFlags.accessOnWifi),
      ),
    ];

    return Scaffold(
      backgroundColor: _tbBg,
      appBar: _buildGreenAppBar(title: 'Account'),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
            isTablet ? 14 : 12, 12, isTablet ? 14 : 12, 18),
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(13),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 16),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 27,
                  backgroundColor: _tbGreen,
                  child: Icon(Icons.person, color: Colors.white, size: 36),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Natnael',
                        style: TextStyle(
                          fontFamily: 'sans-serif-medium',
                          fontSize: 18.5,
                          fontWeight: FontWeight.w600,
                          color: _tbDark,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 2.5,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF3B71B),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text(
                              'Level 3',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            '+251968202653',
                            style: TextStyle(
                              color: Color(0xFF4B5563),
                              fontSize: 13.8,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.qr_code_2_rounded,
                    color: _tbGreen, size: 32),
                const SizedBox(width: 4),
                const Icon(Icons.chevron_right,
                    color: Color(0xFF9EA2A8), size: 22),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Column(
              children: List.generate(rows.length, (i) {
                final r = rows[i];
                return Column(
                  children: [
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 2.0,
                      ),
                      leading: SizedBox(
                        width: 34,
                        height: 32,
                        child: Center(child: r.$1),
                      ),
                      title: Text(
                        r.$2,
                        style: TextStyle(
                          fontSize: isTablet ? 15.5 : 14.8,
                          color: _tbDark,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (r.$3 != null)
                            Padding(
                              padding: const EdgeInsets.only(right: 4),
                              child: Text(
                                r.$3!,
                                style: const TextStyle(
                                  color: _tbMuted,
                                  fontSize: 13.5,
                                ),
                              ),
                            ),
                          const Icon(
                            Icons.chevron_right,
                            color: Color(0xFFC0C4CA),
                            size: 20,
                          ),
                        ],
                      ),
                      onTap: r.$4,
                    ),
                    if (i < rows.length - 1)
                      const Divider(
                        height: 1,
                        indent: 16,
                        endIndent: 16,
                        color: Color(0xFFF0F1F3),
                      ),
                  ],
                );
              }),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: _tbBlue,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (_) => const TelebirrLoginPage(),
                  ),
                  (_) => false,
                );
              },
              child: const Text(
                'Logout',
                style: TextStyle(
                  fontSize: 16.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// 6. UPGRADE LEVEL & VERIFAYDA 2.0 SCREENS
// ============================================================================
class UpgradeLevelScreen extends StatelessWidget {
  const UpgradeLevelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF6F7F8),
        foregroundColor: _tbDark,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: const Text(
          'Upgrade Level',
          style: TextStyle(
            fontSize: 18.5,
            fontWeight: FontWeight.w600,
            color: Color(0xFF111111),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
        child: Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () async {
              await showTelebirrLoadingDialog(context, milliseconds: 900);
              if (!context.mounted) return;
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const VeriFaydaScreen()),
              );
            },
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 21,
                    backgroundColor: _tbGreen,
                    child: Text(
                      'ID',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 13.5,
                      ),
                    ),
                  ),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'National ID Upgrade',
                          style: TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF111111),
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Prompt message for selecting National ID for information upgrade',
                          style: TextStyle(
                            fontSize: 11.8,
                            color: Color(0xFF4B5563),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right, color: Color(0xFFB5B8BE)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class VeriFaydaScreen extends StatefulWidget {
  const VeriFaydaScreen({super.key});

  @override
  State<VeriFaydaScreen> createState() => _VeriFaydaScreenState();
}

class _VeriFaydaScreenState extends State<VeriFaydaScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _fanController = TextEditingController();
  late final AnimationController _webProgressController;
  bool _webFinished = false;
  bool _darkMode = false;

  @override
  void initState() {
    super.initState();
    _webProgressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1450),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed && mounted) {
          setState(() => _webFinished = true);
        }
      });
    _webProgressController.forward();
  }

  @override
  void dispose() {
    _webProgressController.dispose();
    _fanController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: _tbDark,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: const Text(
          'VeriFayda 2.0',
          style: TextStyle(fontSize: 17.5, fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close),
          ),
        ],
      ),
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: _darkMode
                    ? const [Color(0xFF071A26), Color(0xFF102F42)]
                    : const [Color(0xFF0B425E), Color(0xFF2882A0)],
              ),
            ),
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.14),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.white.withOpacity(0.28)),
                    ),
                    child: const Text(
                      'ENG  ▾',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 12.5,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _iconTile('telebirr'),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 14),
                      child: Icon(Icons.swap_horiz,
                          color: Colors.white70, size: 28),
                    ),
                    _iconTile('Fayda'),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  'Service Authentication Request',
                  style: TextStyle(
                    color: Color(0xFFB5DF6F),
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'ETHIO TELECOM S C',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.4,
                  ),
                ),
                const SizedBox(height: 26),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.76),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: Colors.white),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Enter Identification Number',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: _tbDark,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: const Text(
                              'Code (OTP)',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        'FAN/FCN',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: _tbDark,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _fanController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: Colors.white,
                                hintText: '1234 1234 1234 1234',
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 13,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            height: 48,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.85),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Row(
                              children: [
                                Icon(Icons.qr_code_scanner,
                                    size: 18, color: _tbBlue),
                                SizedBox(width: 4),
                                Text(
                                  'Scan QR',
                                  style: TextStyle(
                                    color: _tbBlue,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 46,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFD0C38A),
                            foregroundColor: _tbDark,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                    'One-Time Code (OTP) request submitted.'),
                              ),
                            );
                          },
                          child: const Text(
                            'Get One-Time Code (OTP) →',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(width: 72),
                    const Text(
                      'Powered by VeriFayda 2.0',
                      style: TextStyle(color: Colors.white70, fontSize: 12.5),
                    ),
                    GestureDetector(
                      onTap: () => setState(() => _darkMode = !_darkMode),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.18),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          _darkMode ? 'Light mode' : 'Dark mode',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (!_webFinished)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: AnimatedBuilder(
                animation: _webProgressController,
                builder: (_, __) {
                  final v = Curves.easeOutQuart
                      .transform(_webProgressController.value);
                  return LinearProgressIndicator(
                    value: v,
                    minHeight: 3.0,
                    backgroundColor: Colors.transparent,
                    valueColor: const AlwaysStoppedAnimation<Color>(_tbGreen),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  Widget _iconTile(String text) {
    return Container(
      width: 68,
      height: 68,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.16),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.32)),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFFB5DF6F),
          fontWeight: FontWeight.w800,
          fontSize: 12.5,
        ),
      ),
    );
  }
}

// ============================================================================
// 7. ZEMEN GEBEYA MINI-APP (With Real Reload Screen + Rotating Green Arc)
// ============================================================================
class ZemenGebeyaScreen extends StatefulWidget {
  const ZemenGebeyaScreen({super.key});

  @override
  State<ZemenGebeyaScreen> createState() => _ZemenGebeyaScreenState();
}

class _ZemenGebeyaScreenState extends State<ZemenGebeyaScreen>
    with SingleTickerProviderStateMixin {
  int _tab = 0;
  bool _isLoading = true;
  late final AnimationController _arcController;

  @override
  void initState() {
    super.initState();
    _arcController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat();

    Timer(const Duration(milliseconds: 1400), () {
      if (!mounted) return;
      setState(() => _isLoading = false);
      if (!_SessionFlags.zemenTermsAgreed) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _showTermsSheet();
        });
      }
    });
  }

  @override
  void dispose() {
    _arcController.dispose();
    super.dispose();
  }

  void _showTermsSheet() {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Welcome to Zemen Gebeya',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: _tbDark,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  "I agree to Zemen Gebeya's Terms and Conditions",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: _tbMuted),
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 46,
                        child: TextButton(
                          style: TextButton.styleFrom(
                            backgroundColor: const Color(0xFFF3F4F6),
                            foregroundColor: _tbDark,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                          ),
                          onPressed: () {
                            Navigator.pop(ctx);
                            Navigator.pop(context);
                          },
                          child: const Text(
                            'Quit',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SizedBox(
                        height: 46,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _zemenDark,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                          ),
                          onPressed: () {
                            _SessionFlags.zemenTermsAgreed = true;
                            Navigator.pop(ctx);
                          },
                          child: const Text(
                            'Agree',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildZemenReloadView() {
    final topGap = MediaQuery.of(context).size.height * 0.14;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              SizedBox(height: topGap),
              SizedBox(
                width: 74,
                height: 74,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 10,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                    ),
                    RotationTransition(
                      turns: _arcController,
                      child: const SizedBox(
                        width: 72,
                        height: 72,
                        child: CustomPaint(painter: _ZemenArcLoaderPainter()),
                      ),
                    ),
                    ClipOval(
                      child: Image.asset(
                        'images/zemen.jpg',
                        width: 54,
                        height: 54,
                        fit: BoxFit.cover,
                        filterQuality: FilterQuality.high,
                        errorBuilder: (_, __, ___) => Container(
                          width: 54,
                          height: 54,
                          color: _zemenDark,
                          alignment: Alignment.center,
                          child: const Text(
                            'ዘመን',
                            style: TextStyle(
                              color: Color(0xFFD6EE8A),
                              fontSize: 12,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Zemen GEBEYA',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF222222),
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return _buildZemenReloadView();
    }

    const stores = [
      ('LAVOCA\nCosmetics', Color(0xFF14532D)),
      ('Sunset\nCosmetics', Color(0xFF7C2D12)),
      ('Bephon', Color(0xFF1E293B)),
    ];

    return Scaffold(
      backgroundColor: _tbBg,
      body: Column(
        children: [
          Container(
            color: _zemenDark,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 8,
              left: 16,
              right: 12,
              bottom: 12,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ዘመን',
                      style: TextStyle(
                        color: Color(0xFFBCE664),
                        fontWeight: FontWeight.w900,
                        fontSize: 13,
                      ),
                    ),
                    Text(
                      'Zemen GEBEYA',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 18,
                      ),
                    ),
                    Text(
                      'Where Ethiopia Shops Digitally',
                      style: TextStyle(
                        color: Color(0xFFA7F3D0),
                        fontSize: 9.5,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.28),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: Colors.white.withOpacity(0.32)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.more_horiz,
                          color: Colors.white, size: 18),
                      const SizedBox(width: 8),
                      Container(width: 1, height: 14, color: Colors.white38),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(
                          Icons.radio_button_checked,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(14),
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 42,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'POTATO FOR CHIPS 1KG',
                              style: TextStyle(
                                color: _tbMuted,
                                fontSize: 12.5,
                              ),
                            ),
                            Icon(Icons.search, color: _zemenDark),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Icon(Icons.notifications,
                        color: Color(0xFFF4A825), size: 28),
                  ],
                ),
                const SizedBox(height: 14),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'All',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: _zemenDark,
                      ),
                    ),
                    Text('Groceries', style: TextStyle(color: _tbMuted)),
                    Text('Home Appliance', style: TextStyle(color: _tbMuted)),
                    Text('Electronics', style: TextStyle(color: _tbMuted)),
                  ],
                ),
                const SizedBox(height: 14),
                Container(
                  height: 118,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1D4ED8), Color(0xFF0F172A)],
                    ),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'GLORIOUS • Our Global Partners',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'SONY | Hisense | HITACHI | PHILIPS | TCL',
                        style: TextStyle(
                          color: Color(0xFFBFDBFE),
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Store Highlight',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text('View All >', style: TextStyle(color: _tbMuted)),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 148,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: stores.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 10),
                    itemBuilder: (_, i) {
                      return Container(
                        width: 122,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          children: [
                            Expanded(
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: stores[i].$2,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  Icons.storefront,
                                  color: Colors.white70,
                                  size: 32,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              stores[i].$1,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tab,
        onTap: (i) => setState(() => _tab = i),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: _zemenDark,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Store'),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'My',
          ),
        ],
      ),
    );
  }
}

class _ZemenArcLoaderPainter extends CustomPainter {
  const _ZemenArcLoaderPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(1.5);
    final paint = Paint()
      ..color = _tbGreen
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;
    canvas.drawArc(rect, -math.pi / 2, math.pi * 0.55, false, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
