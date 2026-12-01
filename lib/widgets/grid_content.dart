import 'package:flutter/material.dart';
import '../send_money_page.dart';

class GridContent extends StatelessWidget {
  const GridContent({
    super.key,
    required this.gridIcon,
    required this.gridLabel,
  });

  final List<Widget> gridIcon;
  final List<String> gridLabel;

  void _showSendMoneyMenu(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black45,
      builder: (ctx) => Align(
        alignment: Alignment.centerLeft,
        child: Padding(
          padding: const EdgeInsets.only(left: 16, bottom: 40),
          child: Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            elevation: 6,
            child: SizedBox(
              width: 210,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    leading: const Icon(Icons.person_outline,
                        color: Color(0xFF8CC63F), size: 26),
                    title: const Text(
                      'To Individual',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: Colors.black87,
                      ),
                    ),
                    onTap: () {
                      Navigator.pop(ctx);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SendMoneyPage(),
                        ),
                      );
                    },
                  ),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  ListTile(
                    leading: const Icon(Icons.groups_outlined,
                        color: Color(0xFF8CC63F), size: 26),
                    title: const Text(
                      'To Group',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: Colors.black87,
                      ),
                    ),
                    onTap: () {
                      Navigator.pop(ctx);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SendMoneyPage(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          mainAxisSpacing: 10,
          crossAxisSpacing: 8,
          mainAxisExtent: 108,
        ),
        itemCount: gridLabel.length,
        itemBuilder: (context, index) {
          final label = gridLabel[index];
          final isAirtime = label.toLowerCase().contains('airtime');

          return GestureDetector(
            onTap: () {
              if (label.toLowerCase().contains('send money')) {
                _showSendMoneyMenu(context);
              }
            },
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: double.infinity,
                  height: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(11),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.045),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 42,
                        child: Center(child: gridIcon[index]),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        label,
                        maxLines: 3,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Color(0xFF1F1F1F),
                          overflow: TextOverflow.ellipsis,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w500,
                          height: 1.22,
                        ),
                      ),
                    ],
                  ),
                ),
                if (isAirtime)
                  Positioned(
                    top: -7,
                    left: 3,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0B44C),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: const Text(
                        'Up to 35%',
                        style: TextStyle(
                          fontSize: 9.5,
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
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

class GridIcons extends StatelessWidget {
  final IconData icon;
  final Color? color;
  const GridIcons({
    super.key,
    required this.icon,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(2.0),
      child: Icon(
        icon,
        color: color ?? const Color(0xFF8CC63F),
        size: 30,
      ),
    );
  }
}

// Contrast & white-cleanup filter to make cropped logo images pop cleanly
const ColorFilter _crispLogoFilter = ColorFilter.matrix(<double>[
  1.18, 0, 0, 0, -20,
  0, 1.18, 0, 0, -20,
  0, 0, 1.18, 0, -20,
  0, 0, 0, 1, 0,
]);

class GridLogoImage extends StatelessWidget {
  final String assetPath;
  final String? secondaryAssetPath;
  final IconData fallbackIcon;
  final Color fallbackColor;
  final double width;
  final double height;
  final double scale;

  const GridLogoImage({
    super.key,
    required this.assetPath,
    this.secondaryAssetPath,
    required this.fallbackIcon,
    required this.fallbackColor,
    this.width = 42,
    this.height = 42,
    this.scale = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ClipRect(
        child: Transform.scale(
          scale: scale,
          child: ColorFiltered(
            colorFilter: _crispLogoFilter,
            child: Image.asset(
              assetPath,
              fit: BoxFit.contain,
              filterQuality: FilterQuality.high,
              isAntiAlias: true,
              errorBuilder: (_, __, ___) {
                if (secondaryAssetPath != null) {
                  return Image.asset(
                    secondaryAssetPath!,
                    fit: BoxFit.contain,
                    filterQuality: FilterQuality.high,
                    isAntiAlias: true,
                    errorBuilder: (_, __, ___) => Icon(
                      fallbackIcon,
                      color: fallbackColor,
                      size: 30,
                    ),
                  );
                }
                return Icon(
                  fallbackIcon,
                  color: fallbackColor,
                  size: 30,
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

// 1. Crisp Vector: Send Money (Wallet + Up Arrow)
class _SendMoneyVectorIcon extends StatelessWidget {
  const _SendMoneyVectorIcon();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 36,
      height: 36,
      child: CustomPaint(painter: _SendMoneyPainter()),
    );
  }
}

class _SendMoneyPainter extends CustomPainter {
  const _SendMoneyPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final stroke = Paint()
      ..color = const Color(0xFF8CC63F)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final fillWhite = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    final fillGreen = Paint()
      ..color = const Color(0xFF8CC63F)
      ..style = PaintingStyle.fill;

    final body = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.14, h * 0.34, w * 0.84, h * 0.86),
      const Radius.circular(4.5),
    );
    canvas.drawRRect(body, stroke);

    canvas.drawLine(
      Offset(w * 0.42, h * 0.34),
      Offset(w * 0.56, h * 0.34),
      Paint()
        ..color = Colors.white
        ..strokeWidth = 3.0,
    );

    final clasp = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.63, h * 0.52, w * 0.87, h * 0.68),
      const Radius.circular(3.0),
    );
    canvas.drawRRect(clasp, fillWhite);
    canvas.drawRRect(clasp, stroke);
    canvas.drawCircle(Offset(w * 0.72, h * 0.60), 1.6, fillGreen);

    final arrowX = w * 0.49;
    canvas.drawLine(Offset(arrowX, h * 0.44), Offset(arrowX, h * 0.12), stroke);
    final arrowHead = Path()
      ..moveTo(arrowX - w * 0.12, h * 0.24)
      ..lineTo(arrowX, h * 0.12)
      ..lineTo(arrowX + w * 0.12, h * 0.24);
    canvas.drawPath(arrowHead, stroke);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// 2. Crisp Vector: Cash In/Out (Wallet + Plus Coin)
class _CashInOutVectorIcon extends StatelessWidget {
  const _CashInOutVectorIcon();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 36,
      height: 36,
      child: CustomPaint(painter: _CashInOutPainter()),
    );
  }
}

class _CashInOutPainter extends CustomPainter {
  const _CashInOutPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final stroke = Paint()
      ..color = const Color(0xFF8CC63F)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final fillWhite = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    final fillGreen = Paint()
      ..color = const Color(0xFF8CC63F)
      ..style = PaintingStyle.fill;

    final body = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.15, h * 0.40, w * 0.83, h * 0.88),
      const Radius.circular(4.5),
    );
    canvas.drawRRect(body, stroke);

    final clasp = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.63, h * 0.56, w * 0.86, h * 0.72),
      const Radius.circular(3.0),
    );
    canvas.drawRRect(clasp, fillWhite);
    canvas.drawRRect(clasp, stroke);
    canvas.drawCircle(Offset(w * 0.72, h * 0.64), 1.6, fillGreen);

    final coinCenter = Offset(w * 0.49, h * 0.30);
    final coinRadius = w * 0.19;
    canvas.drawCircle(coinCenter, coinRadius, fillWhite);
    canvas.drawCircle(coinCenter, coinRadius, stroke);

    final plusLen = w * 0.085;
    canvas.drawLine(
      Offset(coinCenter.dx - plusLen, coinCenter.dy),
      Offset(coinCenter.dx + plusLen, coinCenter.dy),
      stroke,
    );
    canvas.drawLine(
      Offset(coinCenter.dx, coinCenter.dy - plusLen),
      Offset(coinCenter.dx, coinCenter.dy + plusLen),
      stroke,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// 3. Crisp Vector: Airtime/Buy Package (Open Gift Box + Sparkles)
class _AirtimeGiftVectorIcon extends StatelessWidget {
  const _AirtimeGiftVectorIcon();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 38,
      height: 38,
      child: CustomPaint(painter: _AirtimeGiftPainter()),
    );
  }
}

class _AirtimeGiftPainter extends CustomPainter {
  const _AirtimeGiftPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final stroke = Paint()
      ..color = const Color(0xFF8CC63F)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.9
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final fillGreen = Paint()
      ..color = const Color(0xFF8CC63F)
      ..style = PaintingStyle.fill;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(w * 0.20, h * 0.48, w * 0.80, h * 0.60),
        const Radius.circular(2.0),
      ),
      stroke,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(w * 0.26, h * 0.60, w * 0.74, h * 0.88),
        const Radius.circular(2.0),
      ),
      stroke,
    );

    canvas.drawLine(Offset(w * 0.46, h * 0.48), Offset(w * 0.46, h * 0.88), stroke);
    canvas.drawLine(Offset(w * 0.54, h * 0.48), Offset(w * 0.54, h * 0.88), stroke);

    final thinStroke = Paint()
      ..color = const Color(0xFF8CC63F)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(Offset(w * 0.50, h * 0.41), Offset(w * 0.50, h * 0.24), thinStroke);
    canvas.drawLine(Offset(w * 0.42, h * 0.42), Offset(w * 0.30, h * 0.26), thinStroke);
    canvas.drawLine(Offset(w * 0.58, h * 0.42), Offset(w * 0.70, h * 0.26), thinStroke);
    canvas.drawLine(Offset(w * 0.34, h * 0.44), Offset(w * 0.20, h * 0.36), thinStroke);
    canvas.drawLine(Offset(w * 0.66, h * 0.44), Offset(w * 0.80, h * 0.36), thinStroke);

    canvas.drawCircle(Offset(w * 0.50, h * 0.14), 1.7, fillGreen);
    canvas.drawCircle(Offset(w * 0.24, h * 0.18), 1.5, fillGreen);
    canvas.drawCircle(Offset(w * 0.76, h * 0.18), 1.5, fillGreen);
    canvas.drawCircle(Offset(w * 0.37, h * 0.16), 1.3, fillGreen);
    canvas.drawCircle(Offset(w * 0.63, h * 0.16), 1.3, fillGreen);
    canvas.drawCircle(Offset(w * 0.15, h * 0.28), 1.4, fillGreen);
    canvas.drawCircle(Offset(w * 0.85, h * 0.28), 1.4, fillGreen);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// 4. Crisp Vector: Transfer to Bank (Solid Clean Green Bank Building)
class _TransferToBankVectorIcon extends StatelessWidget {
  const _TransferToBankVectorIcon();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 36,
      height: 36,
      child: CustomPaint(painter: _TransferToBankPainter()),
    );
  }
}

class _TransferToBankPainter extends CustomPainter {
  const _TransferToBankPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final fill = Paint()
      ..color = const Color(0xFF8CC63F)
      ..style = PaintingStyle.fill;

    final roof = Path()
      ..moveTo(w * 0.50, h * 0.14)
      ..lineTo(w * 0.12, h * 0.37)
      ..lineTo(w * 0.88, h * 0.37)
      ..close();
    canvas.drawPath(roof, fill);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(w * 0.14, h * 0.38, w * 0.86, h * 0.44),
        const Radius.circular(1.0),
      ),
      fill,
    );

    canvas.drawRect(Rect.fromLTRB(w * 0.22, h * 0.48, w * 0.32, h * 0.72), fill);
    canvas.drawRect(Rect.fromLTRB(w * 0.45, h * 0.48, w * 0.55, h * 0.72), fill);
    canvas.drawRect(Rect.fromLTRB(w * 0.68, h * 0.48, w * 0.78, h * 0.72), fill);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(w * 0.17, h * 0.75, w * 0.83, h * 0.81),
        const Radius.circular(1.0),
      ),
      fill,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(w * 0.12, h * 0.83, w * 0.88, h * 0.89),
        const Radius.circular(1.5),
      ),
      fill,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// 5. Crisp Vector-Text: Siinqee Bank Logo (Zero Blur)
class _SiinqeeVectorLogo extends StatelessWidget {
  const _SiinqeeVectorLogo();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        RichText(
          text: const TextSpan(
            style: TextStyle(
              fontSize: 16.5,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3,
              height: 1.0,
            ),
            children: [
              TextSpan(text: 'S', style: TextStyle(color: Color(0xFF7B8D5E))),
              TextSpan(text: 'ii', style: TextStyle(color: Color(0xFFD98746))),
              TextSpan(text: 'nqee', style: TextStyle(color: Color(0xFF7B8D5E))),
            ],
          ),
        ),
        const SizedBox(height: 1.5),
        RichText(
          text: const TextSpan(
            style: TextStyle(
              fontSize: 5.2,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.4,
              height: 1.0,
            ),
            children: [
              TextSpan(
                text: 'SIINQEE BANK ',
                style: TextStyle(color: Color(0xFF8C8C8C)),
              ),
              TextSpan(
                text: 'S.C',
                style: TextStyle(color: Color(0xFFD98746)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// 6. Crisp Vector: Pay for Merchant (Solid Clean Green Storefront)
class _PayMerchantVectorIcon extends StatelessWidget {
  const _PayMerchantVectorIcon();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 36,
      height: 36,
      child: CustomPaint(painter: _PayMerchantPainter()),
    );
  }
}

class _PayMerchantPainter extends CustomPainter {
  const _PayMerchantPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final fillGreen = Paint()
      ..color = const Color(0xFF8CC63F)
      ..style = PaintingStyle.fill;
    final fillWhite = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    // Top Awning
    final awning = Path()
      ..moveTo(w * 0.20, h * 0.18)
      ..lineTo(w * 0.80, h * 0.18)
      ..lineTo(w * 0.88, h * 0.40)
      ..lineTo(w * 0.12, h * 0.40)
      ..close();
    canvas.drawPath(awning, fillGreen);

    // Awning bottom scallops
    final scallopRadius = w * 0.095;
    for (int i = 0; i < 4; i++) {
      final cx = w * (0.215 + i * 0.19);
      canvas.drawCircle(Offset(cx, h * 0.40), scallopRadius, fillGreen);
    }

    // Storefront body
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(w * 0.19, h * 0.46, w * 0.81, h * 0.84),
        const Radius.circular(2.5),
      ),
      fillGreen,
    );

    // Clean inner white cutouts (window + door)
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(w * 0.27, h * 0.54, w * 0.50, h * 0.72),
        const Radius.circular(1.5),
      ),
      fillWhite,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(w * 0.56, h * 0.54, w * 0.73, h * 0.84),
        const Radius.circular(1.5),
      ),
      fillWhite,
    );

    // Bottom base bar
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(w * 0.13, h * 0.83, w * 0.87, h * 0.89),
        const Radius.circular(1.5),
      ),
      fillGreen,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// 7. Crisp Vector: More (Clean Green Circle + Plus)
class _MoreVectorIcon extends StatelessWidget {
  const _MoreVectorIcon();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 36,
      height: 36,
      child: CustomPaint(painter: _MorePainter()),
    );
  }
}

class _MorePainter extends CustomPainter {
  const _MorePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final stroke = Paint()
      ..color = const Color(0xFF8CC63F)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, size.width * 0.36, stroke);

    final plusHalf = size.width * 0.14;
    canvas.drawLine(
      Offset(center.dx - plusHalf, center.dy),
      Offset(center.dx + plusHalf, center.dy),
      stroke,
    );
    canvas.drawLine(
      Offset(center.dx, center.dy - plusHalf),
      Offset(center.dx, center.dy + plusHalf),
      stroke,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

List<Widget> topGridIcon = const [
  _SendMoneyVectorIcon(),
  _CashInOutVectorIcon(),
  _AirtimeGiftVectorIcon(),
  GridLogoImage(
    assetPath: 'images/zemen.jpg',
    fallbackIcon: Icons.shopping_bag,
    fallbackColor: Color(0xFF0A4D3C),
    width: 42,
    height: 42,
  ),
  GridLogoImage(
    assetPath: 'images/dashen.png',
    fallbackIcon: Icons.account_balance,
    fallbackColor: Color(0xFF1A3A7E),
    width: 38,
    height: 38,
  ),
  GridLogoImage(
    assetPath: 'images/cbe.png',
    fallbackIcon: Icons.account_balance,
    fallbackColor: Color(0xFF7B3F00),
    width: 42,
    height: 42,
  ),
  _SiinqeeVectorLogo(),
  _TransferToBankVectorIcon(),
];

List<Widget> bottomGridIcon = const [
  GridLogoImage(
    assetPath: 'images/awash.jpg',
    fallbackIcon: Icons.account_balance,
    fallbackColor: Color(0xFFD96B27),
    width: 44,
    height: 44,
    scale: 1.08,
  ),
  _PayMerchantVectorIcon(),
  GridLogoImage(
    assetPath: 'images/teleev.jpg',
    fallbackIcon: Icons.ev_station_outlined,
    fallbackColor: Color(0xFF8CC63F),
    width: 62,
    height: 42,
    scale: 1.55,
  ),
  GridLogoImage(
    assetPath: 'images/tolo.jpg',
    fallbackIcon: Icons.payment_outlined,
    fallbackColor: Color(0xFF0055A4),
    width: 58,
    height: 42,
    scale: 1.45,
  ),
  GridLogoImage(
    assetPath: 'images/traffic.jpg',
    fallbackIcon: Icons.directions_car,
    fallbackColor: Color(0xFF0072BC),
    width: 44,
    height: 44,
    scale: 1.25,
  ),
  GridLogoImage(
    assetPath: 'images/parking.jpg',
    secondaryAssetPath: 'images/traffic.jpg',
    fallbackIcon: Icons.local_parking,
    fallbackColor: Color(0xFF0072BC),
    width: 44,
    height: 44,
    scale: 1.25,
  ),
  GridLogoImage(
    assetPath: 'images/device.jpg',
    fallbackIcon: Icons.phone_android_outlined,
    fallbackColor: Color(0xFF8CC63F),
    width: 62,
    height: 42,
    scale: 1.55,
  ),
  _MoreVectorIcon(),
];
