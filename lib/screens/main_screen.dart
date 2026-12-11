import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:telebirrbybr7/screens/home_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _tabs = const [
    HomeScreen(),
    Center(child: Text('Payment')),
    Center(child: Text('Apps')),
    Center(child: Text('Engage')),
    Center(child: Text('Account')),
  ];

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F6),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: MediaQuery.removePadding(
                  context: context,
                  removeBottom: true,
                  child: _tabs[_currentIndex],
                ),
              ),
              _TelebirrBottomNavBar(
                currentIndex: _currentIndex,
                onTap: (value) => setState(() => _currentIndex = value),
              ),
            ],
          ),

          // Floating White Circle with Green Location Pin (Above Account)
          if (_currentIndex == 0)
            Positioned(
              right: 8,
              bottom: 47 + bottomPadding,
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
          color: const Color(0xFFE8E8E8),
          width: 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: const Center(
        child: Icon(
          Icons.location_on,
          color: Color(0xFF8CC63F),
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
    final totalHeight = 68.0 + bottomPadding;

    return Container(
      height: totalHeight,
      color: const Color(0xFFF6F7F6),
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
                padding: EdgeInsets.only(top: 17, bottom: bottomPadding + 5),
                child: Row(
                  children: List.generate(_labels.length, (index) {
                    final isSelected = index == currentIndex;
                    final itemColor = isSelected
                        ? Colors.white
                        : Colors.white.withOpacity(0.76);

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
                              child: Center(
                                child: _buildNavIcon(
                                  index: index,
                                  color: itemColor,
                                  barColor: _barGreen,
                                ),
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              _labels[index],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: itemColor,
                                fontSize: 11.5,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.w400,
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

  Widget _buildNavIcon({
    required int index,
    required Color color,
    required Color barColor,
  }) {
    switch (index) {
      case 0:
        return Image.asset(
          'images/dJ.png',
          width: 21,
          height: 21,
          color: color,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => SizedBox(
            width: 23,
            height: 23,
            child: CustomPaint(painter: _HomeNavPainter(color)),
          ),
        );
      case 1:
        return SizedBox(
          width: 23,
          height: 23,
          child: CustomPaint(painter: _PaymentNavPainter(color, barColor)),
        );
      case 2:
        return Image.asset(
          'images/Wh.png',
          width: 20,
          height: 20,
          color: color,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => SizedBox(
            width: 23,
            height: 23,
            child: CustomPaint(painter: _AppsNavPainter(color)),
          ),
        );
      case 3:
        return SizedBox(
          width: 23,
          height: 23,
          child: CustomPaint(painter: _EngageNavPainter(color)),
        );
      default:
        return SizedBox(
          width: 23,
          height: 23,
          child: CustomPaint(painter: _AccountNavPainter(color)),
        );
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
      ..color = barColor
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
    canvas.drawCircle(Offset(cx, topY - 1.5), 5.0, paint);
  }

  @override
  bool shouldRepaint(covariant _TelebirrNavBarPainter oldDelegate) {
    return oldDelegate.selectedIndex != selectedIndex ||
        oldDelegate.barColor != barColor;
  }
}

class _HomeNavPainter extends CustomPainter {
  final Color color;
  const _HomeNavPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.55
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
      oldDelegate.color != color;
}

class _PaymentNavPainter extends CustomPainter {
  final Color color;
  final Color barColor;
  const _PaymentNavPainter(this.color, this.barColor);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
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
      oldDelegate.color != color;
}

class _AppsNavPainter extends CustomPainter {
  final Color color;
  const _AppsNavPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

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
      oldDelegate.color != color;
}

class _EngageNavPainter extends CustomPainter {
  final Color color;
  const _EngageNavPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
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
    canvas.drawCircle(Offset(w * 0.37, h * 0.48), 1.2, dotPaint);
    canvas.drawCircle(Offset(w * 0.50, h * 0.48), 1.2, dotPaint);
    canvas.drawCircle(Offset(w * 0.63, h * 0.48), 1.2, dotPaint);
  }

  @override
  bool shouldRepaint(covariant _EngageNavPainter oldDelegate) =>
      oldDelegate.color != color;
}

class _AccountNavPainter extends CustomPainter {
  final Color color;
  const _AccountNavPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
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
      oldDelegate.color != color;
}
