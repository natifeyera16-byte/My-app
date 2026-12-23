import 'package:flutter/material.dart';
import '../colors.dart';
import '../screens/other_tabs.dart';
import '../screens/transfer_to_bank_page.dart';
import '../send_money_page.dart';

const Color _telebirrGreen = telebirrGreen;
const Color _softMenuGreen = telebirrGreen;

class GridContent extends StatelessWidget {
  const GridContent({
    super.key,
    required this.gridIcon,
    required this.gridLabel,
  });

  final List<Widget> gridIcon;
  final List<String> gridLabel;

  void _showSendMoneyMenu(BuildContext rootContext, BuildContext tileContext) {
    final RenderBox? box = tileContext.findRenderObject() as RenderBox?;
    final Offset? topLeft = box?.localToGlobal(Offset.zero);
    final Size? size = box?.size;
    final Size screenSize = MediaQuery.of(rootContext).size;

    final double menuLeft =
        (topLeft?.dx ?? 12.0).clamp(8.0, screenSize.width - 190.0);
    final double menuTop = topLeft != null && size != null
        ? (topLeft.dy + size.height + 8.0)
            .clamp(100.0, screenSize.height - 170.0)
        : 345.0;

    showGeneralDialog(
      context: rootContext,
      barrierDismissible: true,
      barrierLabel: 'Send Money Menu',
      barrierColor: Colors.black.withOpacity(0.38),
      transitionDuration: const Duration(milliseconds: 140),
      pageBuilder: (ctx, _, __) {
        return Stack(
          children: [
            Positioned(
              left: menuLeft,
              top: menuTop,
              child: Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                elevation: 6,
                shadowColor: Colors.black26,
                clipBehavior: Clip.antiAlias,
                child: SizedBox(
                  width: 182,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.pop(ctx);
                          Navigator.push(
                            rootContext,
                            MaterialPageRoute(
                              builder: (_) => const SendMoneyPage(),
                            ),
                          );
                        },
                        child: const Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 17,
                          ),
                          child: Row(
                            children: [
                              _ToIndividualVectorIcon(),
                              SizedBox(width: 13),
                              Expanded(
                                child: Text(
                                  'To Individual',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xFF555960),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const Divider(
                        height: 1,
                        thickness: 0.7,
                        indent: 14,
                        endIndent: 14,
                        color: Color(0xFFF2F2F2),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.pop(ctx);
                          Navigator.push(
                            rootContext,
                            MaterialPageRoute(
                              builder: (_) => const SendMoneyPage(),
                            ),
                          );
                        },
                        child: const Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 17,
                          ),
                          child: Row(
                            children: [
                              _ToGroupVectorIcon(),
                              SizedBox(width: 13),
                              Expanded(
                                child: Text(
                                  'To Group',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xFF555960),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
      transitionBuilder: (_, animation, __, child) {
        return FadeTransition(
          opacity: CurvedAnimation(
            parent: animation,
            curve: Curves.easeOut,
          ),
          child: child,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final double screenW = MediaQuery.of(context).size.width;
    final bool isTablet = screenW >= 500;
    final double tileExtent = isTablet ? 114.0 : 100.0;
    final double iconHeight = isTablet ? 42.0 : 38.0;
    final double labelSize = isTablet ? 13.0 : 11.2;

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          mainAxisSpacing: isTablet ? 20 : 10,
          crossAxisSpacing: isTablet ? 13 : 8,
          mainAxisExtent: tileExtent,
        ),
        itemCount: gridLabel.length,
        itemBuilder: (context, index) {
          final label = gridLabel[index];
          final lower = label.toLowerCase();
          final isAirtime = lower.contains('airtime');
          final displayLabel = isAirtime ? 'Airtime/Buy\nPackage' : label;

          return Builder(
            builder: (tileContext) {
              return GestureDetector(
                onTap: () {
                  if (lower.contains('send money')) {
                    _showSendMoneyMenu(context, tileContext);
                  } else if (lower.contains('zemen')) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ZemenGebeyaScreen(),
                      ),
                    );
                  } else if (lower.contains('transfer to bank')) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TransferToBankPage(),
                      ),
                    );
                  }
                },
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: double.infinity,
                      height: double.infinity,
                      padding: EdgeInsets.fromLTRB(
                          4, isAirtime ? 10 : 8, 4, 6),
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
                            height: iconHeight,
                            child: Center(child: gridIcon[index]),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            displayLabel,
                            maxLines: 3,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: const Color(0xFF1A1D21),
                              overflow: TextOverflow.ellipsis,
                              fontSize: labelSize,
                              fontWeight: FontWeight.w500,
                              height: 1.18,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (isAirtime)
                      Positioned(
                        top: -5,
                        left: 0,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: isTablet ? 9 : 7,
                            vertical: isTablet ? 2.8 : 2.2,
                          ),
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFFF6B545),
                                Color(0xFFF2A434),
                              ],
                            ),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(8),
                              topRight: Radius.circular(10),
                              bottomRight: Radius.circular(10),
                              bottomLeft: Radius.circular(3),
                            ),
                          ),
                          child: Text(
                            'Up to 35%',
                            style: TextStyle(
                              fontSize: isTablet ? 10.5 : 9.5,
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              height: 1.05,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _ToIndividualVectorIcon extends StatelessWidget {
  const _ToIndividualVectorIcon();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 28,
      height: 28,
      child: CustomPaint(painter: _ToIndividualPainter()),
    );
  }
}

class _ToIndividualPainter extends CustomPainter {
  const _ToIndividualPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final stroke = Paint()
      ..color = _softMenuGreen
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.25
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fillGreen = Paint()
      ..color = _softMenuGreen
      ..style = PaintingStyle.fill;

    final softYellowFill = Paint()
      ..color = const Color(0xFFF9E79F).withOpacity(0.42)
      ..style = PaintingStyle.fill;

    final fillWhite = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final topFlap = RRect.fromRectAndCorners(
      Rect.fromLTRB(w * 0.16, h * 0.25, w * 0.78, h * 0.36),
      topLeft: const Radius.circular(2.5),
      topRight: const Radius.circular(2.5),
    );
    canvas.drawRRect(topFlap, softYellowFill);
    canvas.drawRRect(topFlap, stroke);

    final body = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.08, h * 0.34, w * 0.88, h * 0.90),
      const Radius.circular(3.0),
    );
    canvas.drawRRect(body, fillWhite);
    canvas.drawRRect(body, stroke);

    canvas.drawLine(
      Offset(w * 0.40, h * 0.25),
      Offset(w * 0.56, h * 0.25),
      Paint()
        ..color = Colors.white
        ..strokeWidth = 2.4,
    );
    canvas.drawLine(
      Offset(w * 0.42, h * 0.34),
      Offset(w * 0.54, h * 0.34),
      Paint()
        ..color = Colors.white
        ..strokeWidth = 2.2,
    );

    final arrowX = w * 0.48;
    canvas.drawLine(Offset(arrowX, h * 0.42), Offset(arrowX, h * 0.08), stroke);
    final arrowHead = Path()
      ..moveTo(arrowX - w * 0.11, h * 0.19)
      ..lineTo(arrowX, h * 0.08)
      ..lineTo(arrowX + w * 0.11, h * 0.19);
    canvas.drawPath(arrowHead, stroke);

    final clasp = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.67, h * 0.54, w * 0.92, h * 0.72),
      const Radius.circular(2.5),
    );
    canvas.drawRRect(clasp, fillWhite);
    canvas.drawRRect(clasp, stroke);
    canvas.drawCircle(Offset(w * 0.76, h * 0.63), 1.3, fillGreen);

    final personX = w * 0.39;
    canvas.drawCircle(Offset(personX, h * 0.54), w * 0.085, fillGreen);
    final shoulders = Path()
      ..moveTo(personX - w * 0.145, h * 0.80)
      ..quadraticBezierTo(personX - w * 0.14, h * 0.65, personX, h * 0.65)
      ..quadraticBezierTo(
          personX + w * 0.14, h * 0.65, personX + w * 0.145, h * 0.80)
      ..close();
    canvas.drawPath(shoulders, fillGreen);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ToGroupVectorIcon extends StatelessWidget {
  const _ToGroupVectorIcon();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 28,
      height: 28,
      child: CustomPaint(painter: _ToGroupPainter()),
    );
  }
}

class _ToGroupPainter extends CustomPainter {
  const _ToGroupPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final stroke = Paint()
      ..color = _softMenuGreen
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.25
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fillGreen = Paint()
      ..color = _softMenuGreen
      ..style = PaintingStyle.fill;

    final softYellowFill = Paint()
      ..color = const Color(0xFFF9E79F).withOpacity(0.42)
      ..style = PaintingStyle.fill;

    final fillWhite = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final topFlap = RRect.fromRectAndCorners(
      Rect.fromLTRB(w * 0.16, h * 0.25, w * 0.78, h * 0.36),
      topLeft: const Radius.circular(2.5),
      topRight: const Radius.circular(2.5),
    );
    canvas.drawRRect(topFlap, softYellowFill);
    canvas.drawRRect(topFlap, stroke);

    final body = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.08, h * 0.34, w * 0.88, h * 0.90),
      const Radius.circular(3.0),
    );
    canvas.drawRRect(body, fillWhite);
    canvas.drawRRect(body, stroke);

    canvas.drawLine(
      Offset(w * 0.40, h * 0.25),
      Offset(w * 0.56, h * 0.25),
      Paint()
        ..color = Colors.white
        ..strokeWidth = 2.4,
    );
    canvas.drawLine(
      Offset(w * 0.42, h * 0.34),
      Offset(w * 0.54, h * 0.34),
      Paint()
        ..color = Colors.white
        ..strokeWidth = 2.2,
    );

    final arrowX = w * 0.48;
    canvas.drawLine(Offset(arrowX, h * 0.42), Offset(arrowX, h * 0.08), stroke);
    final arrowHead = Path()
      ..moveTo(arrowX - w * 0.11, h * 0.19)
      ..lineTo(arrowX, h * 0.08)
      ..lineTo(arrowX + w * 0.11, h * 0.19);
    canvas.drawPath(arrowHead, stroke);

    final clasp = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.67, h * 0.54, w * 0.92, h * 0.72),
      const Radius.circular(2.5),
    );
    canvas.drawRRect(clasp, fillWhite);
    canvas.drawRRect(clasp, stroke);
    canvas.drawCircle(Offset(w * 0.76, h * 0.63), 1.3, fillGreen);

    final p2X = w * 0.50;
    canvas.drawCircle(Offset(p2X, h * 0.57), w * 0.068, fillGreen);
    final p2Body = Path()
      ..moveTo(p2X - w * 0.11, h * 0.80)
      ..quadraticBezierTo(p2X - w * 0.10, h * 0.67, p2X, h * 0.67)
      ..quadraticBezierTo(p2X + w * 0.10, h * 0.67, p2X + w * 0.11, h * 0.80)
      ..close();
    canvas.drawPath(p2Body, fillGreen);

    final p1X = w * 0.31;
    canvas.drawCircle(Offset(p1X, h * 0.54), w * 0.08, fillGreen);
    final p1Body = Path()
      ..moveTo(p1X - w * 0.13, h * 0.80)
      ..quadraticBezierTo(p1X - w * 0.125, h * 0.655, p1X, h * 0.655)
      ..quadraticBezierTo(p1X + w * 0.125, h * 0.655, p1X + w * 0.13, h * 0.80)
      ..close();
    canvas.drawPath(p1Body, fillGreen);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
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
        color: color ?? _telebirrGreen,
        size: 30,
      ),
    );
  }
}

const ColorFilter _crispLogoFilter = ColorFilter.matrix(<double>[
  1.18, 0, 0, 0, -18,
  0, 1.18, 0, 0, -18,
  0, 0, 1.18, 0, -18,
  0, 0, 0, 1, 0,
]);

class GridLogoImage extends StatelessWidget {
  final String assetPath;
  final String? secondaryAssetPath;
  final IconData fallbackIcon;
  final Color fallbackColor;
  final Widget? fallbackWidget;
  final double width;
  final double height;
  final double scale;
  final bool applyFilter;

  const GridLogoImage({
    super.key,
    required this.assetPath,
    this.secondaryAssetPath,
    required this.fallbackIcon,
    required this.fallbackColor,
    this.fallbackWidget,
    this.width = 42,
    this.height = 42,
    this.scale = 1.0,
    this.applyFilter = true,
  });

  Widget _buildFallback() {
    if (fallbackWidget != null) return fallbackWidget!;
    return Icon(
      fallbackIcon,
      color: fallbackColor,
      size: 30,
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget img = Image.asset(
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
            errorBuilder: (_, __, ___) => _buildFallback(),
          );
        }
        return _buildFallback();
      },
    );

    if (applyFilter) {
      img = ColorFiltered(
        colorFilter: _crispLogoFilter,
        child: img,
      );
    }

    return SizedBox(
      width: width,
      height: height,
      child: ClipRect(
        child: Transform.scale(
          scale: scale,
          child: img,
        ),
      ),
    );
  }
}

class _SendMoneyVectorIcon extends StatelessWidget {
  const _SendMoneyVectorIcon();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 34,
      height: 34,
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
      ..color = _telebirrGreen
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final fillWhite = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    final fillGreen = Paint()
      ..color = _telebirrGreen
      ..style = PaintingStyle.fill;

    final body = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.14, h * 0.34, w * 0.84, h * 0.86),
      const Radius.circular(4.0),
    );
    canvas.drawRRect(body, stroke);

    canvas.drawLine(
      Offset(w * 0.42, h * 0.34),
      Offset(w * 0.56, h * 0.34),
      Paint()
        ..color = Colors.white
        ..strokeWidth = 2.6,
    );

    final clasp = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.63, h * 0.52, w * 0.87, h * 0.68),
      const Radius.circular(2.8),
    );
    canvas.drawRRect(clasp, fillWhite);
    canvas.drawRRect(clasp, stroke);
    canvas.drawCircle(Offset(w * 0.72, h * 0.60), 1.4, fillGreen);

    final arrowX = w * 0.49;
    canvas.drawLine(Offset(arrowX, h * 0.43), Offset(arrowX, h * 0.13), stroke);
    final arrowHead = Path()
      ..moveTo(arrowX - w * 0.11, h * 0.24)
      ..lineTo(arrowX, h * 0.13)
      ..lineTo(arrowX + w * 0.11, h * 0.24);
    canvas.drawPath(arrowHead, stroke);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _CashInOutVectorIcon extends StatelessWidget {
  const _CashInOutVectorIcon();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 31,
      height: 31,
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
      ..color = _telebirrGreen
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.38
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;
    final fillWhite = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    final softTint = Paint()
      ..color = const Color(0xFFF3FAE6)
      ..style = PaintingStyle.fill;
    final fillGreen = Paint()
      ..color = _telebirrGreen
      ..style = PaintingStyle.fill;

    final backFlap = RRect.fromRectAndCorners(
      Rect.fromLTRB(w * 0.21, h * 0.34, w * 0.79, h * 0.44),
      topLeft: const Radius.circular(2.6),
      topRight: const Radius.circular(2.6),
    );
    canvas.drawRRect(backFlap, softTint);
    canvas.drawRRect(backFlap, stroke);

    final body = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.15, h * 0.41, w * 0.84, h * 0.88),
      const Radius.circular(3.6),
    );
    canvas.drawRRect(body, fillWhite);
    canvas.drawRRect(body, stroke);

    final clasp = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.65, h * 0.57, w * 0.88, h * 0.73),
      const Radius.circular(2.4),
    );
    canvas.drawRRect(clasp, fillWhite);
    canvas.drawRRect(clasp, stroke);
    canvas.drawCircle(Offset(w * 0.74, h * 0.65), 1.35, fillGreen);

    final coinCenter = Offset(w * 0.50, h * 0.29);
    final coinRadius = w * 0.185;
    canvas.drawCircle(coinCenter, coinRadius + 0.8, fillWhite);
    canvas.drawCircle(coinCenter, coinRadius, softTint);
    canvas.drawCircle(coinCenter, coinRadius, stroke);

    final plusLen = w * 0.082;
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

class _AirtimeGiftVectorIcon extends StatelessWidget {
  const _AirtimeGiftVectorIcon();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 36,
      height: 36,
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
      ..color = _telebirrGreen
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.45
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final fillGreen = Paint()
      ..color = _telebirrGreen
      ..style = PaintingStyle.fill;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(w * 0.20, h * 0.48, w * 0.80, h * 0.60),
        const Radius.circular(1.8),
      ),
      stroke,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(w * 0.25, h * 0.60, w * 0.75, h * 0.88),
        const Radius.circular(2.0),
      ),
      stroke,
    );

    canvas.drawLine(
        Offset(w * 0.45, h * 0.48), Offset(w * 0.45, h * 0.88), stroke);
    canvas.drawLine(
        Offset(w * 0.55, h * 0.48), Offset(w * 0.55, h * 0.88), stroke);

    final thinStroke = Paint()
      ..color = _telebirrGreen
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.25
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
        Offset(w * 0.50, h * 0.42), Offset(w * 0.50, h * 0.25), thinStroke);
    canvas.drawLine(
        Offset(w * 0.41, h * 0.43), Offset(w * 0.30, h * 0.28), thinStroke);
    canvas.drawLine(
        Offset(w * 0.59, h * 0.43), Offset(w * 0.70, h * 0.28), thinStroke);
    canvas.drawLine(
        Offset(w * 0.33, h * 0.45), Offset(w * 0.20, h * 0.37), thinStroke);
    canvas.drawLine(
        Offset(w * 0.67, h * 0.45), Offset(w * 0.80, h * 0.37), thinStroke);

    canvas.drawCircle(Offset(w * 0.50, h * 0.14), 1.5, fillGreen);
    canvas.drawCircle(Offset(w * 0.24, h * 0.19), 1.35, fillGreen);
    canvas.drawCircle(Offset(w * 0.76, h * 0.19), 1.35, fillGreen);
    canvas.drawCircle(Offset(w * 0.37, h * 0.16), 1.1, fillGreen);
    canvas.drawCircle(Offset(w * 0.63, h * 0.16), 1.1, fillGreen);
    canvas.drawCircle(Offset(w * 0.15, h * 0.28), 1.2, fillGreen);
    canvas.drawCircle(Offset(w * 0.85, h * 0.28), 1.2, fillGreen);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TransferToBankVectorIcon extends StatelessWidget {
  const _TransferToBankVectorIcon();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 35,
      height: 35,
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
      ..color = _telebirrGreen
      ..style = PaintingStyle.fill;

    final roof = Path()
      ..moveTo(w * 0.50, h * 0.14)
      ..lineTo(w * 0.14, h * 0.36)
      ..lineTo(w * 0.86, h * 0.36)
      ..close();
    canvas.drawPath(roof, fill);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(w * 0.16, h * 0.38, w * 0.84, h * 0.43),
        const Radius.circular(1.0),
      ),
      fill,
    );

    canvas.drawRect(Rect.fromLTRB(w * 0.23, h * 0.47, w * 0.32, h * 0.71), fill);
    canvas.drawRect(
        Rect.fromLTRB(w * 0.455, h * 0.47, w * 0.545, h * 0.71), fill);
    canvas.drawRect(Rect.fromLTRB(w * 0.68, h * 0.47, w * 0.77, h * 0.71), fill);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(w * 0.18, h * 0.75, w * 0.82, h * 0.80),
        const Radius.circular(1.0),
      ),
      fill,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(w * 0.13, h * 0.83, w * 0.87, h * 0.88),
        const Radius.circular(1.5),
      ),
      fill,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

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
              fontSize: 16.0,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3,
              height: 1.0,
            ),
            children: [
              TextSpan(text: 'S', style: TextStyle(color: Color(0xFF718752))),
              TextSpan(text: 'ii', style: TextStyle(color: Color(0xFFD9823B))),
              TextSpan(text: 'nqee', style: TextStyle(color: Color(0xFF718752))),
            ],
          ),
        ),
        const SizedBox(height: 1.5),
        RichText(
          text: const TextSpan(
            style: TextStyle(
              fontSize: 5.0,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.4,
              height: 1.0,
            ),
            children: [
              TextSpan(
                text: 'SIINQEE BANK ',
                style: TextStyle(color: Color(0xFF7A7A7A)),
              ),
              TextSpan(
                text: 'S.C',
                style: TextStyle(color: Color(0xFFD9823B)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MastercardVectorLogo extends StatelessWidget {
  const _MastercardVectorLogo();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 44,
      height: 28,
      child: CustomPaint(painter: _MastercardPainter()),
    );
  }
}

class _MastercardPainter extends CustomPainter {
  const _MastercardPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final r = size.height * 0.44;
    final cy = size.height / 2;
    final leftCx = size.width * 0.36;
    final rightCx = size.width * 0.64;

    canvas.drawCircle(
      Offset(leftCx, cy),
      r,
      Paint()..color = const Color(0xFFEB001B),
    );
    canvas.drawCircle(
      Offset(rightCx, cy),
      r,
      Paint()..color = const Color(0xFFF79E1B),
    );
    final leftPath = Path()
      ..addOval(Rect.fromCircle(center: Offset(leftCx, cy), radius: r));
    final rightPath = Path()
      ..addOval(Rect.fromCircle(center: Offset(rightCx, cy), radius: r));
    final overlap =
        Path.combine(PathOperation.intersect, leftPath, rightPath);
    canvas.drawPath(overlap, Paint()..color = const Color(0xFFFF5F00));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ZemenExpoBadge extends StatelessWidget {
  const _ZemenExpoBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46,
      height: 24,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0A3A28), Color(0xFF14593E)],
        ),
        borderRadius: BorderRadius.circular(4),
      ),
      alignment: Alignment.center,
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'ዘመን EXPO',
            style: TextStyle(
              color: Color(0xFFD6F372),
              fontSize: 6.5,
              fontWeight: FontWeight.w900,
              height: 1.0,
            ),
          ),
          Text(
            '2019',
            style: TextStyle(
              color: Colors.white,
              fontSize: 6.0,
              fontWeight: FontWeight.w700,
              height: 1.1,
            ),
          ),
        ],
      ),
    );
  }
}

class _PayMerchantVectorIcon extends StatelessWidget {
  const _PayMerchantVectorIcon();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 35,
      height: 35,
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
      ..color = _telebirrGreen
      ..style = PaintingStyle.fill;
    final fillWhite = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final awning = Path()
      ..moveTo(w * 0.20, h * 0.18)
      ..lineTo(w * 0.80, h * 0.18)
      ..lineTo(w * 0.88, h * 0.40)
      ..lineTo(w * 0.12, h * 0.40)
      ..close();
    canvas.drawPath(awning, fillGreen);

    final scallopRadius = w * 0.095;
    for (int i = 0; i < 4; i++) {
      final cx = w * (0.215 + i * 0.19);
      canvas.drawCircle(Offset(cx, h * 0.40), scallopRadius, fillGreen);
    }

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(w * 0.19, h * 0.46, w * 0.81, h * 0.84),
        const Radius.circular(2.5),
      ),
      fillGreen,
    );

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

class _MoreVectorIcon extends StatelessWidget {
  const _MoreVectorIcon();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 35,
      height: 35,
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
      ..color = _telebirrGreen
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.55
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
  GridLogoImage(
    assetPath: 'images/IS.png',
    fallbackIcon: Icons.account_balance_wallet_outlined,
    fallbackColor: _telebirrGreen,
    fallbackWidget: _SendMoneyVectorIcon(),
    width: 34,
    height: 34,
    applyFilter: false,
  ),
  _AirtimeGiftVectorIcon(),
  _CashInOutVectorIcon(),
  GridLogoImage(
    assetPath: 'images/zemen.jpg',
    fallbackIcon: Icons.shopping_bag,
    fallbackColor: Color(0xFF0A4D3C),
    width: 39,
    height: 39,
  ),
  GridLogoImage(
    assetPath: 'images/dashen.png',
    fallbackIcon: Icons.account_balance,
    fallbackColor: Color(0xFF1A3A7E),
    width: 35,
    height: 35,
  ),
  GridLogoImage(
    assetPath: 'images/cbe.png',
    fallbackIcon: Icons.account_balance,
    fallbackColor: Color(0xFF7B3F00),
    width: 39,
    height: 39,
  ),
  _SiinqeeVectorLogo(),
  _TransferToBankVectorIcon(),
];

List<Widget> bottomGridIcon = const [
  GridLogoImage(
    assetPath: 'images/awash.jpg',
    fallbackIcon: Icons.account_balance,
    fallbackColor: Color(0xFFD96B27),
    width: 40,
    height: 40,
    scale: 1.08,
  ),
  _PayMerchantVectorIcon(),
  GridLogoImage(
    assetPath: 'images/teleev.jpg',
    fallbackIcon: Icons.ev_station_outlined,
    fallbackColor: _telebirrGreen,
    width: 58,
    height: 38,
    scale: 1.50,
  ),
  _MastercardVectorLogo(),
  _ZemenExpoBadge(),
  GridLogoImage(
    assetPath: 'images/traffic.jpg',
    fallbackIcon: Icons.directions_car,
    fallbackColor: Color(0xFF0072BC),
    width: 40,
    height: 40,
    scale: 1.22,
  ),
  GridLogoImage(
    assetPath: 'images/parking.jpg',
    secondaryAssetPath: 'images/traffic.jpg',
    fallbackIcon: Icons.local_parking,
    fallbackColor: Color(0xFF0072BC),
    width: 40,
    height: 40,
    scale: 1.22,
  ),
  _MoreVectorIcon(),
];
