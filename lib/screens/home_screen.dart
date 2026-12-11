import 'dart:math';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:telebirrbybr7/constants.dart';
import 'package:telebirrbybr7/widgets/grid_content.dart';
import 'package:telebirrbybr7/widgets/transaction%20detail.dart';
import 'package:telebirrbybr7/widgets/user_introduction.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  // Balance hidden by default until eye icon is tapped
  final Random _random = Random();
  double _mainBalance = 67657.00;
  bool _showMainBalance = false;
  bool _showEndekise = false;
  bool _showReward = false;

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
              backgroundColor: const Color(0xFF88C440),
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

  Widget _buildEyeIcon(bool isVisible, VoidCallback onTap, {double size = 16}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.only(left: 6, right: 4, top: 2, bottom: 2),
        child: isVisible
            ? Icon(
                Icons.visibility_outlined,
                color: Colors.white,
                size: size,
              )
            : Image.asset(
                'images/SB1.png',
                width: size + 1,
                height: size + 1,
                color: Colors.white,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => Icon(
                  Icons.visibility_off_outlined,
                  color: Colors.white,
                  size: size,
                ),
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
          statusBarColor: Color(0xFF88C440),
          statusBarIconBrightness: Brightness.light,
        ),
        backgroundColor: Colors.white,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(
              'images/s1.png',
              height: 28,
              fit: BoxFit.contain,
              filterQuality: FilterQuality.high,
              errorBuilder: (_, __, ___) => Image.asset(
                'images/ethio.png',
                height: 30,
                fit: BoxFit.contain,
              ),
            ),
            Image.asset(
              'images/dZ.png',
              height: 32,
              fit: BoxFit.contain,
              filterQuality: FilterQuality.high,
              errorBuilder: (_, __, ___) => Image.asset(
                'images/telebirr.png',
                height: 32,
                fit: BoxFit.contain,
              ),
            ),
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
                      height: 196,
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0xFF8EC745),
                            Color(0xFF80BC39),
                            Color(0xFF74B230),
                          ],
                        ),
                      ),
                      child: CustomPaint(
                        painter: _RealTelebirrBalanceWavePainter(),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(12, 6, 12, 24),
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
                                        size: 16,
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
                                                () => setState(() =>
                                                    _showEndekise =
                                                        !_showEndekise),
                                                size: 14.5,
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 4),
                                          SizedBox(
                                            height: 22,
                                            child: Align(
                                              alignment: Alignment.centerLeft,
                                              child: _showEndekise
                                                  ? const Text(
                                                      '0.00',
                                                      style: TextStyle(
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
                                                  () => setState(() =>
                                                      _showReward =
                                                          !_showReward),
                                                  size: 14.5,
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 4),
                                            SizedBox(
                                              height: 22,
                                              child: Align(
                                                alignment: Alignment.centerLeft,
                                                child: _showReward
                                                    ? const Text(
                                                        '0.00',
                                                        style: TextStyle(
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
                  // Clean Curved Orange Strip (No Scrolling Notification Text)
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 15,
                      decoration: const BoxDecoration(
                        color: Color(0xFFF3AA3C),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(18),
                          topRight: Radius.circular(18),
                        ),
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
                            viewportFraction: 0.94,
                            height: 122,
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
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'images/Wi.png',
                      width: 21,
                      height: 21,
                      color: Colors.white,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.qr_code_scanner_rounded,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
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

// Clean Top-Right Header Actions (Search + Original Bell + Eng)
class _CleanBalanceHeaderActions extends StatelessWidget {
  const _CleanBalanceHeaderActions();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(
          Icons.search,
          color: Colors.white,
          size: 23,
        ),
        const SizedBox(width: 14),
        Image.asset(
          'images/9w.png',
          width: 20,
          height: 20,
          color: Colors.white,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => const Icon(
            Icons.notifications_none_rounded,
            color: Colors.white,
            size: 22,
          ),
        ),
        const SizedBox(width: 12),
        const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Eng',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14.5,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(width: 2),
            Icon(
              Icons.arrow_drop_down,
              color: Colors.white,
              size: 20,
            ),
          ],
        ),
      ],
    );
  }
}

// Chunky Bold 6-Pointed Asterisks Matching Real Telebirr (******)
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

// Exact Real Telebirr Balance Card Flowing Concentric Green Waves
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
        activeColor: const Color(0xFF88C440),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.0),
          side: const BorderSide(
            color: Color(0xFF88C440),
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
