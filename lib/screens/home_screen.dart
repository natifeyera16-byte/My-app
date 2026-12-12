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
const Color _telebirrLabelTint = Color(0xFFE3F4CB);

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
      final int wholeBirr = 200 + _random.nextInt(368);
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

  Widget _buildEyeIcon(
    bool isVisible,
    VoidCallback onTap, {
    double width = 16.0,
    double height = 10.5,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.only(left: 7, right: 4, top: 2, bottom: 2),
        child: _TelebirrEyeIcon(
          isVisible: isVisible,
          width: width,
          height: height,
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
                      height: 222,
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0xFF93CE44),
                            Color(0xFF8BC73E),
                            Color(0xFF80BC36),
                          ],
                        ),
                      ),
                      child: CustomPaint(
                        painter: _RealTelebirrBalanceWavePainter(),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(12, 10, 12, 32),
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
                                          color: _telebirrLabelTint,
                                          fontSize: 17.5,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 0.15,
                                        ),
                                      ),
                                      _buildEyeIcon(
                                        _showMainBalance,
                                        _toggleMainEye,
                                        width: 16.0,
                                        height: 10.5,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 14),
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
                                    const EdgeInsets.symmetric(horizontal: 2),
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
                                                  color: _telebirrLabelTint,
                                                  fontSize: 15.5,
                                                  fontWeight: FontWeight.w700,
                                                  letterSpacing: 0.1,
                                                ),
                                              ),
                                              _buildEyeIcon(
                                                _showEndekise,
                                                _toggleEndekiseEye,
                                                width: 14.5,
                                                height: 9.5,
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 8),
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
                                                    color: _telebirrLabelTint,
                                                    fontSize: 15.5,
                                                    fontWeight: FontWeight.w700,
                                                    letterSpacing: 0.1,
                                                  ),
                                                ),
                                                _buildEyeIcon(
                                                  _showReward,
                                                  _toggleRewardEye,
                                                  width: 14.5,
                                                  height: 9.5,
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 8),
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
                  // Real Telebirr Curved Orange Strip: ONLY ONE single scrolling text at a time
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 22,
                      decoration: const BoxDecoration(
                        color: Color(0xFFF3AA3C),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(18),
                          topRight: Radius.circular(18),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: const _SinglePassMarqueeText(
                        text: 'ONE APP FOR ALL YOUR NEEDS!',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.25,
                        ),
                        duration: Duration(seconds: 10),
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
                            viewportFraction: 0.91,
                            padEnds: false,
                            height: 116,
                            onPageChanged: (index, reason) {
                              setState(() {
                                _currentIndex = index;
                              });
                            },
                          ),
                          items: carouselImages.map<Widget>((image) {
                            return Container(
                              width: double.infinity,
                              margin: const EdgeInsets.only(right: 10.0),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: FittedBox(
                                  fit: BoxFit.fill,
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

// Single-Instance Scrolling Text (Only ONE copy crosses from right to left at a time)
class _SinglePassMarqueeText extends StatefulWidget {
  final String text;
  final TextStyle style;
  final Duration duration;

  const _SinglePassMarqueeText({
    required this.text,
    required this.style,
    this.duration = const Duration(seconds: 10),
  });

  @override
  State<_SinglePassMarqueeText> createState() => _SinglePassMarqueeTextState();
}

class _SinglePassMarqueeTextState extends State<_SinglePassMarqueeText>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  double _textWidth = 180.0;
  double _textHeight = 16.0;

  @override
  void initState() {
    super.initState();
    _measureText();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    )..repeat();
  }

  void _measureText() {
    final painter = TextPainter(
      text: TextSpan(text: widget.text, style: widget.style),
      maxLines: 1,
      textDirection: TextDirection.ltr,
    )..layout();
    _textWidth = painter.width;
    _textHeight = painter.height;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final boxWidth = constraints.maxWidth;
        final totalDistance = boxWidth + _textWidth;

        return ClipRect(
          child: SizedBox(
            width: boxWidth,
            height: _textHeight + 2,
            child: OverflowBox(
              alignment: Alignment.centerLeft,
              minWidth: 0,
              maxWidth: double.infinity,
              child: AnimatedBuilder(
                animation: _controller,
                builder: (_, child) {
                  final dx = boxWidth - (_controller.value * totalDistance);
                  return Transform.translate(
                    offset: Offset(dx, 0),
                    child: child,
                  );
                },
                child: Text(
                  widget.text,
                  style: widget.style,
                  maxLines: 1,
                  softWrap: false,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// Smooth Looping Marquee for compact "English" language label
class _TelebirrLangMarquee extends StatefulWidget {
  final String text;
  final TextStyle style;

  const _TelebirrLangMarquee({
    required this.text,
    required this.style,
  });

  @override
  State<_TelebirrLangMarquee> createState() => _TelebirrLangMarqueeState();
}

class _TelebirrLangMarqueeState extends State<_TelebirrLangMarquee>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  double _cycleWidth = 70.0;
  double _textHeight = 16.0;
  static const double _gap = 26.0;

  @override
  void initState() {
    super.initState();
    final painter = TextPainter(
      text: TextSpan(text: widget.text, style: widget.style),
      maxLines: 1,
      textDirection: TextDirection.ltr,
    )..layout();
    _cycleWidth = painter.width + _gap;
    _textHeight = painter.height;

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3400),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (rect) {
        return const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Colors.transparent,
            Colors.white,
            Colors.white,
            Colors.transparent,
          ],
          stops: [0.0, 0.16, 0.90, 1.0],
        ).createShader(rect);
      },
      blendMode: BlendMode.dstIn,
      child: ClipRect(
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
                  const SizedBox(width: _gap),
                  Text(widget.text, style: widget.style, maxLines: 1),
                ],
              ),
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
              width: 36,
              child: _TelebirrLangMarquee(
                text: 'English',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14.0,
                  fontWeight: FontWeight.w400,
                ),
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

// Exact Real Telebirr Compact Eye Icon (Intact Smooth Shape + Subtle Thin Slash)
class _TelebirrEyeIcon extends StatelessWidget {
  final bool isVisible;
  final double width;
  final double height;

  const _TelebirrEyeIcon({
    required this.isVisible,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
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

    final outlinePaint = Paint()
      ..color = const Color(0xFFF3FAEC)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.7
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final fillPaint = Paint()
      ..color = const Color(0xFFF3FAEC)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.saveLayer(Rect.fromLTWH(-2, -2, w + 4, h + 4), Paint());

    // Rounded, continuous almond eye contour (stays intact like real Telebirr)
    final eyePath = Path()
      ..moveTo(w * 0.06, h * 0.50)
      ..cubicTo(w * 0.24, h * 0.06, w * 0.76, h * 0.06, w * 0.94, h * 0.50)
      ..cubicTo(w * 0.76, h * 0.94, w * 0.24, h * 0.94, w * 0.06, h * 0.50)
      ..close();
    canvas.drawPath(eyePath, outlinePaint);

    // Center white pupil dot
    canvas.drawCircle(Offset(w * 0.50, h * 0.50), h * 0.22, fillPaint);

    // Subtle thin diagonal slash (bottom-left to top-right) without breaking the eye apart
    if (!isVisible) {
      final subtleClear = Paint()
        ..blendMode = BlendMode.clear
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.55
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true;

      final thinSlash = Paint()
        ..color = const Color(0xFFF3FAEC)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.05
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true;

      final p1 = Offset(w * 0.20, h * 0.92);
      final p2 = Offset(w * 0.80, h * 0.08);
      canvas.drawLine(p1, p2, subtleClear);
      canvas.drawLine(p1, p2, thinSlash);
    }

    canvas.restore();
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

    final tl = Path()
      ..moveTo(w * 0.08, h * 0.08 + arm)
      ..lineTo(w * 0.08, h * 0.08 + r)
      ..quadraticBezierTo(w * 0.08, h * 0.08, w * 0.08 + r, h * 0.08)
      ..lineTo(w * 0.08 + arm, h * 0.08);
    canvas.drawPath(tl, paint);

    final tr = Path()
      ..moveTo(w * 0.92 - arm, h * 0.08)
      ..lineTo(w * 0.92 - r, h * 0.08)
      ..quadraticBezierTo(w * 0.92, h * 0.08, w * 0.92, h * 0.08 + r)
      ..lineTo(w * 0.92, h * 0.08 + arm);
    canvas.drawPath(tr, paint);

    final bl = Path()
      ..moveTo(w * 0.08, h * 0.92 - arm)
      ..lineTo(w * 0.08, h * 0.92 - r)
      ..quadraticBezierTo(w * 0.08, h * 0.92, w * 0.08 + r, h * 0.92)
      ..lineTo(w * 0.08 + arm, h * 0.92);
    canvas.drawPath(bl, paint);

    final br = Path()
      ..moveTo(w * 0.92 - arm, h * 0.92)
      ..lineTo(w * 0.92 - r, h * 0.92)
      ..quadraticBezierTo(w * 0.92, h * 0.92, w * 0.92, h * 0.92 - r)
      ..lineTo(w * 0.92, h * 0.92 - arm);
    canvas.drawPath(br, paint);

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

// Exact Real Telebirr Dense Opposing Concentric Waves + Soft Smooth Top-Center Blend
class _RealTelebirrBalanceWavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // 1. Dense Left Concentric Ribbon (arching from bottom-left smoothly toward mid-left/center)
    const int leftRings = 38;
    final leftCenter = Offset(w * 0.08, h * 1.24);
    for (int i = 0; i < leftRings; i++) {
      final t = i / (leftRings - 1);
      final fade = pow(sin(t * pi), 0.85).toDouble();
      final paint = Paint()
        ..color = Colors.white.withOpacity(0.015 + 0.082 * fade)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.95
        ..isAntiAlias = true;

      final rx = w * (0.12 + t * 0.56);
      final ry = h * (0.28 + t * 0.96);
      canvas.drawOval(
        Rect.fromCenter(center: leftCenter, width: rx * 2, height: ry * 2),
        paint,
      );
    }

    // 2. Dense Right Concentric Ribbon (facing the left waves from right side around Reward)
    canvas.save();
    canvas.translate(w * 1.06, h * 0.42);
    canvas.rotate(-0.14);
    const int rightRings = 38;
    for (int i = 0; i < rightRings; i++) {
      final t = i / (rightRings - 1);
      final fade = pow(sin(t * pi), 0.85).toDouble();
      final paint = Paint()
        ..color = Colors.white.withOpacity(0.015 + 0.082 * fade)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.95
        ..isAntiAlias = true;

      final rx = w * (0.14 + t * 0.54);
      final ry = h * (0.26 + t * 0.94);
      canvas.drawOval(
        Rect.fromCenter(center: Offset.zero, width: rx * 2, height: ry * 2),
        paint,
      );
    }
    canvas.restore();

    // 3. Subtle Smooth Top-Center Veil (keeps upper-middle soft & uncluttered like real Telebirr)
    final topVeilRect = Rect.fromLTWH(w * 0.22, -h * 0.15, w * 0.56, h * 0.65);
    final topVeil = Paint()
      ..shader = RadialGradient(
        center: Alignment.topCenter,
        radius: 0.95,
        colors: [
          const Color(0xFF93CE44).withOpacity(0.55),
          const Color(0xFF8BC73E).withOpacity(0.22),
          const Color(0xFF8BC73E).withOpacity(0.0),
        ],
        stops: const [0.0, 0.55, 1.0],
      ).createShader(topVeilRect);
    canvas.drawRect(topVeilRect, topVeil);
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
