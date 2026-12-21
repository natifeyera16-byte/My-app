import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:telebirrbybr7/screens/home_screen.dart';
import 'package:telebirrbybr7/screens/other_tabs.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _tabs = const [
    HomeScreen(),
    PaymentTab(),
    AppsTab(),
    EngageTab(),
    AccountTab(),
  ];

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final bool isTablet = MediaQuery.of(context).size.width >= 500;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F5F7),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: MediaQuery.removePadding(
                  context: context,
                  removeBottom: true,
                  child: IndexedStack(
                    index: _currentIndex,
                    children: _tabs,
                  ),
                ),
              ),
              _TelebirrBottomNavBar(
                currentIndex: _currentIndex,
                onTap: (value) => setState(() => _currentIndex = value),
              ),
            ],
          ),
          if (_currentIndex == 0)
            Positioned(
              right: isTablet ? 12 : 8,
              bottom: (isTablet ? 52 : 49) + bottomPadding,
              child: const _TelebirrLocationButton(),
            ),
        ],
      ),
    );
  }
}

class _TelebirrLocationButton extends StatelessWidget {
  const _TelebirrLocationButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(
          color: const Color(0xFFE6E8EC),
          width: 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.14),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: const Center(
        child: Icon(
          Icons.location_on,
          color: Color(0xFF8BC63E),
          size: 28,
        ),
      ),
    );
  }
}

class _TelebirrBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _TelebirrBottomNavBar({
    required this.currentIndex,
    required this.onTap,
  });

  static const Color _barGreen = Color(0xFF8CC63F);
  static const List<String> _labels = [
    'Home',
    'Payment',
    'Apps',
    'Engage',
    'Account',
  ];

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final bool isTablet = MediaQuery.of(context).size.width >= 500;
    final totalHeight = (isTablet ? 70.0 : 68.0) + bottomPadding;

    return Container(
      height: totalHeight,
      color: Colors.white,
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(end: currentIndex.toDouble()),
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        builder: (context, animatedIndex, _) {
          return Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: _TelebirrNavBarPainter(
                    selectedIndex: animatedIndex,
                    itemCount: _labels.length,
                    barColor: _barGreen,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 15, bottom: bottomPadding + 5),
                child: Row(
                  children: List.generate(_labels.length, (index) {
                    final isSelected = index == currentIndex;
                    final itemColor = isSelected
                        ? Colors.white
                        : const Color(0xFFEAF7D8);

                    return Expanded(
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => onTap(index),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 23,
                              height: 23,
                              child: CustomPaint(
                                painter: _buildIconPainter(
                                  index: index,
                                  color: itemColor,
                                  barColor: _barGreen,
                                  isSelected: isSelected,
                                ),
                              ),
                            ),
                            const SizedBox(height: 3.5),
                            Text(
                              _labels[index],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontFamily: 'sans-serif',
                                color: itemColor,
                                fontSize: isTablet ? 13.0 : 12.2,
                                letterSpacing: 0.25,
                                fontWeight: isSelected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  CustomPainter _buildIconPainter({
    required int index,
    required Color color,
    required Color barColor,
    required bool isSelected,
  }) {
    final strokeW = isSelected ? 1.7 : 1.5;
    switch (index) {
      case 0:
        return _HomeNavPainter(color, strokeW);
      case 1:
        return _PaymentNavPainter(color, barColor, strokeW);
      case 2:
        return _AppsNavPainter(color, strokeW);
      case 3:
        return _EngageNavPainter(color, strokeW);
      default:
        return _AccountNavPainter(color, strokeW);
    }
  }
}

class _TelebirrNavBarPainter extends CustomPainter {
  final double selectedIndex;
  final int itemCount;
  final Color barColor;

  const _TelebirrNavBarPainter({
    required this.selectedIndex,
    required this.itemCount,
    required this.barColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF90CA41),
          Color(0xFF88C23B),
        ],
      ).createShader(Offset.zero & size)
      ..style = PaintingStyle.fill;

    const double topY = 9.0;
    const double notchHalfWidth = 22.0;
    const double notchDepth = 10.0;

    final tabWidth = size.width / itemCount;
    final cx = tabWidth * (selectedIndex + 0.5);

    final path = Path()
      ..moveTo(0, topY)
      ..lineTo(cx - notchHalfWidth, topY)
      ..cubicTo(
        cx - notchHalfWidth * 0.52,
        topY,
        cx - notchHalfWidth * 0.42,
        topY + notchDepth,
        cx,
        topY + notchDepth,
      )
      ..cubicTo(
        cx + notchHalfWidth * 0.42,
        topY + notchDepth,
        cx + notchHalfWidth * 0.52,
        topY,
        cx + notchHalfWidth,
        topY,
      )
      ..lineTo(size.width, topY)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(path, paint);
    canvas.drawCircle(
      Offset(cx, topY - 1.5),
      5.0,
      Paint()..color = const Color(0xFF8CC63F),
    );
  }

  @override
  bool shouldRepaint(covariant _TelebirrNavBarPainter oldDelegate) {
    return oldDelegate.selectedIndex != selectedIndex ||
        oldDelegate.barColor != barColor;
  }
}

class _HomeNavPainter extends CustomPainter {
  final Color color;
  final double strokeW;
  const _HomeNavPainter(this.color, this.strokeW);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeW
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final roof = Path()
      ..moveTo(w * 0.12, h * 0.48)
      ..lineTo(w * 0.50, h * 0.14)
      ..lineTo(w * 0.88, h * 0.48);
    canvas.drawPath(roof, stroke);

    final body = Path()
      ..moveTo(w * 0.22, h * 0.41)
      ..lineTo(w * 0.22, h * 0.86)
      ..lineTo(w * 0.78, h * 0.86)
      ..lineTo(w * 0.78, h * 0.41);
    canvas.drawPath(body, stroke);

    final door = Path()
      ..moveTo(w * 0.41, h * 0.86)
      ..lineTo(w * 0.41, h * 0.59)
      ..quadraticBezierTo(w * 0.50, h * 0.53, w * 0.59, h * 0.59)
      ..lineTo(w * 0.59, h * 0.86);
    canvas.drawPath(door, stroke);
  }

  @override
  bool shouldRepaint(covariant _HomeNavPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.strokeW != strokeW;
}

class _PaymentNavPainter extends CustomPainter {
  final Color color;
  final Color barColor;
  final double strokeW;
  const _PaymentNavPainter(this.color, this.barColor, this.strokeW);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeW
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final card = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.12, h * 0.20, w * 0.82, h * 0.72),
      const Radius.circular(2.5),
    );
    canvas.drawRRect(card, stroke);

    canvas.drawLine(
      Offset(w * 0.12, h * 0.36),
      Offset(w * 0.82, h * 0.36),
      stroke,
    );
    canvas.drawLine(
      Offset(w * 0.24, h * 0.54),
      Offset(w * 0.44, h * 0.54),
      stroke,
    );

    final coinCenter = Offset(w * 0.74, h * 0.70);
    final coinRadius = w * 0.16;
    canvas.drawCircle(
      coinCenter,
      coinRadius + 1.2,
      Paint()
        ..color = barColor
        ..style = PaintingStyle.fill,
    );
    canvas.drawCircle(coinCenter, coinRadius, stroke);
    canvas.drawCircle(
      coinCenter,
      1.1,
      Paint()
        ..color = color
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant _PaymentNavPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.strokeW != strokeW;
}

class _AppsNavPainter extends CustomPainter {
  final Color color;
  final double strokeW;
  const _AppsNavPainter(this.color, this.strokeW);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeW;

    const r = Radius.circular(2.0);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
          Rect.fromLTRB(w * 0.17, h * 0.17, w * 0.45, h * 0.45), r),
      stroke,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
          Rect.fromLTRB(w * 0.55, h * 0.17, w * 0.83, h * 0.45), r),
      stroke,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
          Rect.fromLTRB(w * 0.17, h * 0.55, w * 0.45, h * 0.83), r),
      stroke,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
          Rect.fromLTRB(w * 0.55, h * 0.55, w * 0.83, h * 0.83), r),
      stroke,
    );
  }

  @override
  bool shouldRepaint(covariant _AppsNavPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.strokeW != strokeW;
}

class _EngageNavPainter extends CustomPainter {
  final Color color;
  final double strokeW;
  const _EngageNavPainter(this.color, this.strokeW);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeW
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final rect = Rect.fromCircle(
      center: Offset(w * 0.50, h * 0.48),
      radius: w * 0.34,
    );

    final bubble = Path()
      ..arcTo(rect, 0.84 * math.pi, 1.78 * math.pi, false)
      ..lineTo(w * 0.17, h * 0.83)
      ..close();
    canvas.drawPath(bubble, stroke);

    final dotPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(w * 0.37, h * 0.48), 1.25, dotPaint);
    canvas.drawCircle(Offset(w * 0.50, h * 0.48), 1.25, dotPaint);
    canvas.drawCircle(Offset(w * 0.63, h * 0.48), 1.25, dotPaint);
  }

  @override
  bool shouldRepaint(covariant _EngageNavPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.strokeW != strokeW;
}

class _AccountNavPainter extends CustomPainter {
  final Color color;
  final double strokeW;
  const _AccountNavPainter(this.color, this.strokeW);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeW
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawCircle(Offset(w * 0.50, h * 0.31), w * 0.16, stroke);

    final shoulders = Path()
      ..moveTo(w * 0.19, h * 0.83)
      ..quadraticBezierTo(w * 0.19, h * 0.57, w * 0.50, h * 0.57)
      ..quadraticBezierTo(w * 0.81, h * 0.57, w * 0.81, h * 0.83)
      ..close();
    canvas.drawPath(shoulders, stroke);
  }

  @override
  bool shouldRepaint(covariant _AccountNavPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.strokeW != strokeW;
}
