import 'dart:math';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:telebirrbybr7/constants.dart';
import 'package:telebirrbybr7/widgets/grid_content.dart';
import 'package:telebirrbybr7/widgets/transaction%20detail.dart';
import 'package:telebirrbybr7/widgets/user_introduction.dart';

const Color _telebirrGreen = Color(0xFF8BC53F);

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  // Balances hidden by default until eye icon is tapped
  final Random _random = Random();
  double _mainBalance = 67657.00;
  double _endekiseBalance = 567.00;
  double _rewardBalance = 342.50;

  bool _showMainBalance = false;
  bool _showEndekise = false;
  bool _showReward = false;
  bool _endekiseFirstOpen = true;

  String _formatAmount(double amount) {
    final fixed = amount.toStringAsFixed(2);
    final parts = fixed.split('.');
    final intPart = parts[0];
    final decPart = parts[1];
    final buffer = StringBuffer();
    for (int i = 0; i < intPart.length; i++) {
      final posFromRight = intPart.length - i;
      buffer.write(intPart[i]);
      if (posFromRight > 1 && posFromRight % 3 == 1) {
        buffer.write(',');
      }
    }
    return '$buffer.$decPart';
  }

  double _nextFlexibleAmount() {
    final int wholeBirr = 50000 + _random.nextInt(17658);
    const List<double> centsOptions = [0.00, 0.00, 0.25, 0.50, 0.75];
    double nextVal =
        wholeBirr + centsOptions[_random.nextInt(centsOptions.length)];
    if (nextVal > 67657.00) nextVal = 67657.00;
    if (nextVal < 50000.00) nextVal = 50000.00;
    return nextVal;
  }

  // Flexible 200.00 - 567.00 guaranteed NEVER equal to the other balance
  double _nextSmallFlexibleAmount({
    required double avoidValue,
    double? currentValue,
  }) {
    const List<double> centsOptions = [0.00, 0.00, 0.25, 0.50, 0.75];
    for (int i = 0; i < 25; i++) {
      final int wholeBirr = 200 + _random.nextInt(368); // 200..567
      double nextVal =
          wholeBirr + centsOptions[_random.nextInt(centsOptions.length)];
      if (nextVal > 567.00) nextVal = 567.00;
      if (nextVal < 200.00) nextVal = 200.00;

      final diffOther = (nextVal - avoidValue).abs();
      final diffCurrent =
          currentValue == null ? 1.0 : (nextVal - currentValue).abs();
      if (diffOther >= 0.01 && diffCurrent >= 0.01) {
        return nextVal;
      }
    }
    return (avoidValue - 567.00).abs() >= 0.01 ? 567.00 : 415.00;
  }

  void _switchFlexibleBalance() {
    if (!_showMainBalance) return;
    setState(() {
      _mainBalance = _nextFlexibleAmount();
    });
  }

  void _toggleMainEye() {
    setState(() {
      if (_showMainBalance) {
        _showMainBalance = false;
      } else {
        _mainBalance = _nextFlexibleAmount();
        _showMainBalance = true;
      }
    });
  }

  void _toggleEndekiseEye() {
    setState(() {
      if (_showEndekise) {
        _showEndekise = false;
      } else {
        if (_endekiseFirstOpen && (_rewardBalance - 567.00).abs() >= 0.01) {
          _endekiseBalance = 567.00;
          _endekiseFirstOpen = false;
        } else {
          _endekiseBalance = _nextSmallFlexibleAmount(
            avoidValue: _rewardBalance,
            currentValue: _endekiseBalance,
          );
          _endekiseFirstOpen = false;
        }
        _showEndekise = true;
      }
    });
  }

  void _switchEndekiseBalance() {
    if (!_showEndekise) return;
    setState(() {
      _endekiseBalance = _nextSmallFlexibleAmount(
        avoidValue: _rewardBalance,
        currentValue: _endekiseBalance,
      );
    });
  }

  void _toggleRewardEye() {
    setState(() {
      if (_showReward) {
        _showReward = false;
      } else {
        _rewardBalance = _nextSmallFlexibleAmount(
          avoidValue: _endekiseBalance,
          currentValue: _rewardBalance,
        );
        _showReward = true;
      }
    });
  }

  void _switchRewardBalance() {
    if (!_showReward) return;
    setState(() {
      _rewardBalance = _nextSmallFlexibleAmount(
        avoidValue: _endekiseBalance,
        currentValue: _rewardBalance,
      );
    });
  }

  void _openManualBalanceDialog() {
    final controller =
        TextEditingController(text: _mainBalance.toStringAsFixed(2));
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Balance (ETB)', style: TextStyle(fontSize: 16)),
        content: TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            hintText: '50000.00 - 67657.00',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: _telebirrGreen,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              final parsed =
                  double.tryParse(controller.text.replaceAll(',', '').trim());
              if (parsed != null) {
                setState(() {
                  _mainBalance = parsed < 50000.00 ? 50000.00 : parsed;
                });
              }
              Navigator.pop(ctx);
            },
            child: const Text('Set'),
          ),
        ],
      ),
    );
  }

  Widget _buildEyeIcon(bool isVisible, VoidCallback onTap, {double size = 15}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.only(left: 6, right: 4, top: 2, bottom: 2),
        child: _TelebirrEyeIcon(
          isVisible: isVisible,
          size: size,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(245, 246, 248, 1),
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Color(0xFF8BC53F),
          statusBarIconBrightness: Brightness.light,
        ),
        backgroundColor: Colors.white,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset('images/ethio.png', height: 30, fit: BoxFit.contain),
            Image.asset('images/telebirr.png', height: 32, fit: BoxFit.contain),
          ],
        ),
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Stack(
                children: [
                  ClipRect(
                    child: Container(
                      height: 204,
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0xFF90C942),
                            Color(0xFF82BE39),
                            Color(0xFF74B230),
                          ],
                        ),
                      ),
                      child: CustomPaint(
                        painter: _RealTelebirrBalanceWavePainter(),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(12, 8, 12, 28),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  UserIntroduction(),
                                  _CleanBalanceHeaderActions(),
                                ],
                              ),
                              Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Text(
                                        'Balance (ETB)',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 16.5,
                                          fontWeight: FontWeight.w600,
                                          letterSpacing: 0.15,
                                        ),
                                      ),
                                      _buildEyeIcon(
                                        _showMainBalance,
                                        _toggleMainEye,
                                        size: 15.0,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  GestureDetector(
                                    onTap: _switchFlexibleBalance,
                                    onLongPress: _openManualBalanceDialog,
                                    behavior: HitTestBehavior.opaque,
                                    child: SizedBox(
                                      height: 30,
                                      child: Center(
                                        child: _showMainBalance
                                            ? Text(
                                                _formatAmount(_mainBalance),
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 25,
                                                  fontWeight: FontWeight.w700,
                                                  letterSpacing: 0.3,
                                                ),
                                              )
                                            : const _BoldTelebirrAsterisks(
                                                count: 6,
                                                size: 15.5,
                                                strokeWidth: 3.3,
                                                spacing: 5.0,
                                              ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 4),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              const Text(
                                                'Endekise (ETB)',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 15.0,
                                                  fontWeight: FontWeight.w500,
                                                  letterSpacing: 0.1,
                                                ),
                                              ),
                                              _buildEyeIcon(
                                                _showEndekise,
                                                _toggleEndekiseEye,
                                                size: 13.5,
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 4),
                                          GestureDetector(
                                            onTap: _switchEndekiseBalance,
                                            behavior: HitTestBehavior.opaque,
                                            child: SizedBox(
                                              height: 22,
                                              child: Align(
                                                alignment: Alignment.centerLeft,
                                                child: _showEndekise
                                                    ? Text(
                                                        _formatAmount(
                                                            _endekiseBalance),
                                                        style: const TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 17.5,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                        ),
                                                      )
                                                    : const _BoldTelebirrAsterisks(
                                                        count: 6,
                                                        size: 9.0,
                                                        strokeWidth: 2.1,
                                                        spacing: 3.0,
                                                      ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Padding(
                                        padding:
                                            const EdgeInsets.only(left: 10),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                const Text(
                                                  'Reward (ETB)',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 15.0,
                                                    fontWeight: FontWeight.w500,
                                                    letterSpacing: 0.1,
                                                  ),
                                                ),
                                                _buildEyeIcon(
                                                  _showReward,
                                                  _toggleRewardEye,
                                                  size: 13.5,
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 4),
                                            GestureDetector(
                                              onTap: _switchRewardBalance,
                                              behavior: HitTestBehavior.opaque,
                                              child: SizedBox(
                                                height: 22,
                                                child: Align(
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  child: _showReward
                                                      ? Text(
                                                          _formatAmount(
                                                              _rewardBalance),
                                                          style:
                                                              const TextStyle(
                                                            color: Colors.white,
                                                            fontSize: 17.5,
                                                            fontWeight:
                                                                FontWeight.w700,
                                                          ),
                                                        )
                                                      : const _BoldTelebirrAsterisks(
                                                          count: 6,
                                                          size: 9.0,
                                                          strokeWidth: 2.1,
                                                          spacing: 3.0,
                                                        ),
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
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Real Telebirr Curved Orange Strip with Scrolling "ONE APP FOR ALL YOUR NEEDS!"
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 22,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: const BoxDecoration(
                        color: Color(0xFFF3AA3C),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(18),
                          topRight: Radius.circular(18),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: const _TelebirrMarqueeText(
                        text: 'ONE APP FOR ALL YOUR NEEDS!',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.25,
                        ),
                        gap: 90,
                        pixelsPerSecond: 42,
                      ),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      left: 10.0,
                      right: 10.0,
                      top: 6,
                      bottom: 85,
                    ),
                    child: Column(
                      children: [
                        GridContent(
                          gridIcon: topGridIcon,
                          gridLabel: topGridLabel,
                        ),
                        const SizedBox(height: 14),
                        CarouselSlider(
                          options: CarouselOptions(
                            autoPlay: true,
                            viewportFraction: 0.93,
                            height: 146,
                            onPageChanged: (index, reason) {
                              setState(() {
                                _currentIndex = index;
                              });
                            },
                          ),
                          items: carouselImages.map<Widget>((image) {
                            return Container(
                              width: MediaQuery.of(context).size.width,
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 5.0),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: FittedBox(
                                  fit: BoxFit.cover,
                                  clipBehavior: Clip.hardEdge,
                                  child: image,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 6),
                        ImageSliderIndicator(
                          carouselImages: carouselImages,
                          currentIndex: _currentIndex,
                        ),
                        const Padding(
                          padding: EdgeInsets.only(top: 4.0, bottom: 10.0),
                          child: TransactionDetails(),
                        ),
                        GridContent(
                          gridIcon: bottomGridIcon,
                          gridLabel: bottomGridLabel,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            left: 34,
            right: 34,
            bottom: 14,
            child: SizedBox(
              height: 46,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0086D4),
                  foregroundColor: Colors.white,
                  elevation: 3,
                  shadowColor: Colors.black26,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
                onPressed: () {},
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _TelebirrScanQrIcon(),
                    SizedBox(width: 9),
                    Text(
                      'Scan QR',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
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

// Smooth Crash-Proof Infinite Scrolling Text (for Orange Strip & "English")
class _TelebirrMarqueeText extends StatefulWidget {
  final String text;
  final TextStyle style;
  final double gap;
  final double pixelsPerSecond;

  const _TelebirrMarqueeText({
    required this.text,
    required this.style,
    this.gap = 60.0,
    this.pixelsPerSecond = 38.0,
  });

  @override
  State<_TelebirrMarqueeText> createState() => _TelebirrMarqueeTextState();
}

class _TelebirrMarqueeTextState extends State<_TelebirrMarqueeText>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  double _cycleWidth = 100.0;
  double _textHeight = 16.0;

  @override
  void initState() {
    super.initState();
    _measureText();
    final ms = ((_cycleWidth / widget.pixelsPerSecond) * 1000)
        .round()
        .clamp(1400, 30000);
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: ms),
    )..repeat();
  }

  void _measureText() {
    final painter = TextPainter(
      text: TextSpan(text: widget.text, style: widget.style),
      maxLines: 1,
      textDirection: TextDirection.ltr,
    )..layout();
    _cycleWidth = painter.width + widget.gap;
    _textHeight = painter.height;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: SizedBox(
        height: _textHeight + 2,
        width: double.infinity,
        child: OverflowBox(
          alignment: Alignment.centerLeft,
          maxWidth: double.infinity,
          minWidth: 0,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (_, child) {
              final dx = -_controller.value * _cycleWidth;
              return Transform.translate(
                offset: Offset(dx, 0),
                child: child,
              );
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(widget.text, style: widget.style, maxLines: 1),
                SizedBox(width: widget.gap),
                Text(widget.text, style: widget.style, maxLines: 1),
                SizedBox(width: widget.gap),
                Text(widget.text, style: widget.style, maxLines: 1),
                SizedBox(width: widget.gap),
                Text(widget.text, style: widget.style, maxLines: 1),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Exact Real Telebirr Top-Right Header Actions (Small Sleek Search + Bell + Scrolling "English")
class _CleanBalanceHeaderActions extends StatelessWidget {
  const _CleanBalanceHeaderActions();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _TelebirrSearchIcon(),
        SizedBox(width: 15),
        Icon(
          Icons.notifications_none_rounded,
          color: Colors.white,
          size: 21,
        ),
        SizedBox(width: 12),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 34,
              child: _TelebirrMarqueeText(
                text: 'English',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14.0,
                  fontWeight: FontWeight.w400,
                ),
                gap: 22,
                pixelsPerSecond: 20,
              ),
            ),
            SizedBox(width: 1),
            Icon(
              Icons.arrow_drop_down,
              color: Colors.white,
              size: 19,
            ),
          ],
        ),
      ],
    );
  }
}

// Small Sleek Thin Search Icon Matching Real Telebirr
class _TelebirrSearchIcon extends StatelessWidget {
  const _TelebirrSearchIcon();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 18.5,
      height: 18.5,
      child: CustomPaint(painter: _TelebirrSearchPainter()),
    );
  }
}

class _TelebirrSearchPainter extends CustomPainter {
  const _TelebirrSearchPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    final center = Offset(w * 0.43, h * 0.43);
    final radius = w * 0.34;
    canvas.drawCircle(center, radius, paint);
    canvas.drawLine(
      Offset(center.dx + radius * 0.72, center.dy + radius * 0.72),
      Offset(w * 0.89, h * 0.89),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Exact Real Telebirr Small Eye Icon (Slash from Bottom-Left to Top-Right "/")
class _TelebirrEyeIcon extends StatelessWidget {
  final bool isVisible;
  final double size;

  const _TelebirrEyeIcon({
    required this.isVisible,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size + 2.5,
      height: size,
      child: CustomPaint(
        painter: _TelebirrEyePainter(isVisible: isVisible),
      ),
    );
  }
}

class _TelebirrEyePainter extends CustomPainter {
  final bool isVisible;
  const _TelebirrEyePainter({required this.isVisible});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final stroke = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.45
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final fill = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Compact almond eye outline
    final eyePath = Path()
      ..moveTo(w * 0.08, h * 0.50)
      ..quadraticBezierTo(w * 0.50, h * 0.04, w * 0.92, h * 0.50)
      ..quadraticBezierTo(w * 0.50, h * 0.96, w * 0.08, h * 0.50)
      ..close();
    canvas.drawPath(eyePath, stroke);

    // Center pupil dot
    canvas.drawCircle(Offset(w * 0.50, h * 0.50), h * 0.17, fill);

    // Bottom-left to top-right diagonal slash ("/") when hidden
    if (!isVisible) {
      canvas.drawLine(
        Offset(w * 0.22, h * 0.88),
        Offset(w * 0.78, h * 0.12),
        stroke,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _TelebirrEyePainter oldDelegate) =>
      oldDelegate.isVisible != isVisible;
}

// Exact Real Telebirr Scan QR Button Icon (4 Corners + Horizontal Scan Bar)
class _TelebirrScanQrIcon extends StatelessWidget {
  const _TelebirrScanQrIcon();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 21,
      height: 21,
      child: CustomPaint(painter: _TelebirrScanQrPainter()),
    );
  }
}

class _TelebirrScanQrPainter extends CustomPainter {
  const _TelebirrScanQrPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.85
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final r = w * 0.14;
    final arm = w * 0.24;

    // Top-left corner
    final tl = Path()
      ..moveTo(w * 0.08, h * 0.08 + arm)
      ..lineTo(w * 0.08, h * 0.08 + r)
      ..quadraticBezierTo(w * 0.08, h * 0.08, w * 0.08 + r, h * 0.08)
      ..lineTo(w * 0.08 + arm, h * 0.08);
    canvas.drawPath(tl, paint);

    // Top-right corner
    final tr = Path()
      ..moveTo(w * 0.92 - arm, h * 0.08)
      ..lineTo(w * 0.92 - r, h * 0.08)
      ..quadraticBezierTo(w * 0.92, h * 0.08, w * 0.92, h * 0.08 + r)
      ..lineTo(w * 0.92, h * 0.08 + arm);
    canvas.drawPath(tr, paint);

    // Bottom-left corner
    final bl = Path()
      ..moveTo(w * 0.08, h * 0.92 - arm)
      ..lineTo(w * 0.08, h * 0.92 - r)
      ..quadraticBezierTo(w * 0.08, h * 0.92, w * 0.08 + r, h * 0.92)
      ..lineTo(w * 0.08 + arm, h * 0.92);
    canvas.drawPath(bl, paint);

    // Bottom-right corner
    final br = Path()
      ..moveTo(w * 0.92 - arm, h * 0.92)
      ..lineTo(w * 0.92 - r, h * 0.92)
      ..quadraticBezierTo(w * 0.92, h * 0.92, w * 0.92, h * 0.92 - r)
      ..lineTo(w * 0.92, h * 0.92 - arm);
    canvas.drawPath(br, paint);

    // Inner small scan rectangle / top & bottom bars + center horizontal line
    canvas.drawLine(
      Offset(w * 0.14, h * 0.50),
      Offset(w * 0.86, h * 0.50),
      paint,
    );
    final innerBox = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.28, h * 0.27, w * 0.72, h * 0.73),
      const Radius.circular(1.8),
    );
    canvas.drawRRect(
      innerBox,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.35,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _BoldTelebirrAsterisks extends StatelessWidget {
  final int count;
  final double size;
  final double strokeWidth;
  final double spacing;

  const _BoldTelebirrAsterisks({
    this.count = 6,
    required this.size,
    required this.strokeWidth,
    required this.spacing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(count, (i) {
        return Padding(
          padding: EdgeInsets.only(right: i == count - 1 ? 0 : spacing),
          child: SizedBox(
            width: size,
            height: size,
            child: CustomPaint(
              painter: _BoldAsteriskPainter(strokeWidth: strokeWidth),
            ),
          ),
        );
      }),
    );
  }
}

class _BoldAsteriskPainter extends CustomPainter {
  final double strokeWidth;
  const _BoldAsteriskPainter({required this.strokeWidth});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    const angles = [pi / 2, pi / 6, 5 * pi / 6];
    for (final angle in angles) {
      final dx = radius * cos(angle);
      final dy = radius * sin(angle);
      canvas.drawLine(
        Offset(center.dx - dx, center.dy - dy),
        Offset(center.dx + dx, center.dy + dy),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _BoldAsteriskPainter oldDelegate) =>
      oldDelegate.strokeWidth != strokeWidth;
}

class _RealTelebirrBalanceWavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    const int leftRings = 24;
    final leftCenter = Offset(w * 0.17, h * 1.16);
    for (int i = 0; i < leftRings; i++) {
      final t = i / (leftRings - 1);
      final fade = sin(t * pi);
      final paint = Paint()
        ..color = Colors.white.withOpacity(0.035 + 0.085 * fade)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.1;

      final rx = w * (0.14 + t * 0.72);
      final ry = h * (0.28 + t * 1.18);
      canvas.drawOval(
        Rect.fromCenter(center: leftCenter, width: rx * 2, height: ry * 2),
        paint,
      );
    }

    canvas.save();
    canvas.translate(w * 0.96, h * 0.34);
    canvas.rotate(-0.20);
    const int rightRings = 24;
    for (int i = 0; i < rightRings; i++) {
      final t = i / (rightRings - 1);
      final fade = sin(t * pi);
      final paint = Paint()
        ..color = Colors.white.withOpacity(0.03 + 0.08 * fade)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.1;

      final rx = w * (0.12 + t * 0.64);
      final ry = h * (0.22 + t * 1.05);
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

class ImageSliderIndicator extends StatelessWidget {
  const ImageSliderIndicator({
    super.key,
    required this.carouselImages,
    required int currentIndex,
  }) : _currentIndex = currentIndex;

  final List<Image> carouselImages;
  final int _currentIndex;

  @override
  Widget build(BuildContext context) {
    return DotsIndicator(
      dotsCount: carouselImages.length,
      position: _currentIndex,
      decorator: DotsDecorator(
        size: const Size.square(7.0),
        activeSize: const Size.square(7.0),
        color: Colors.white,
        activeColor: _telebirrGreen,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.0),
          side: const BorderSide(
            color: _telebirrGreen,
            width: 1.2,
          ),
        ),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.0),
        ),
      ),
    );
  }
}

class DropDownLang extends StatelessWidget {
  const DropDownLang({super.key});

  @override
  Widget build(BuildContext context) {
    return DropdownButton(
      hint: const Text(
        'Eng..',
        style: TextStyle(color: Colors.white, fontSize: 13),
      ),
      icon: const Icon(
        Icons.arrow_drop_down,
        color: Colors.white,
        size: 20,
      ),
      items: const [],
      onChanged: (value) {},
    );
  }
}
