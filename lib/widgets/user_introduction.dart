import 'package:flutter/material.dart';

class UserIntroduction extends StatelessWidget {
  const UserIntroduction({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 26,
          height: 26,
          child: CustomPaint(
            painter: _TelebirrUserAvatarPainter(),
          ),
        ),
        SizedBox(width: 9),
        Text(
          'Selam, Natnael',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16.5,
            fontWeight: FontWeight.w400,
            letterSpacing: 0.1,
          ),
        ),
      ],
    );
  }
}

class _TelebirrUserAvatarPainter extends CustomPainter {
  const _TelebirrUserAvatarPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Solid white head circle
    canvas.drawCircle(Offset(w * 0.50, h * 0.27), w * 0.215, paint);

    // Solid white shoulders with real Telebirr V-neck collar notch
    final torso = Path()
      ..moveTo(w * 0.13, h * 0.90)
      ..lineTo(w * 0.13, h * 0.74)
      ..quadraticBezierTo(w * 0.13, h * 0.55, w * 0.36, h * 0.55)
      ..lineTo(w * 0.50, h * 0.67)
      ..lineTo(w * 0.64, h * 0.55)
      ..quadraticBezierTo(w * 0.87, h * 0.55, w * 0.87, h * 0.74)
      ..lineTo(w * 0.87, h * 0.90)
      ..quadraticBezierTo(w * 0.87, h * 0.95, w * 0.81, h * 0.95)
      ..lineTo(w * 0.19, h * 0.95)
      ..quadraticBezierTo(w * 0.13, h * 0.95, w * 0.13, h * 0.90)
      ..close();
    canvas.drawPath(torso, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
