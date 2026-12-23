import 'dart:math';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:telebirrbybr7/colors.dart';
import 'package:telebirrbybr7/constants.dart';
import 'package:telebirrbybr7/screens/other_tabs.dart';
import 'package:telebirrbybr7/widgets/grid_content.dart';
import 'package:telebirrbybr7/widgets/transaction%20detail.dart';
import 'package:telebirrbybr7/widgets/user_introduction.dart';

const Color _telebirrGreen = telebirrGreen;
const Color _telebirrLabelTint = Color(0xFFF3FCE8);

const ColorFilter _crispHomeLogoFilter = ColorFilter.matrix(<double>[
  1.12, 0, 0, 0, -12,
  0, 1.12, 0, 0, -12,
  0, 0, 1.12, 0, -12,
  0, 0, 0, 1, 0,
]);

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final Random _random = Random();
  double _mainBalance = 67657.00;
  double _endekiseBalance = 567.00;
  double _rewardBalance = 342.50;

  bool _showMainBalance = false;
  bool _showEndekise = false;
  bool _showReward = false;
  bool _endekiseFirstOpen = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        showFaydaHomePopup(context);
      }
    });
  }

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
    double width = 15.5,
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

  Future<void> _onBannerTap(int idx) async {
    if (idx == 0) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ZemenGebeyaScreen()),
      );
    } else {
      await showTelebirrLoadingDialog(context, milliseconds: 750);
      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const UpgradeLevelScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final double screenW = MediaQuery.of(context).size.width;
    final bool isTablet = screenW >= 500;
    final double hPad = isTablet ? 18.0 : 10.0;
    final double headerHeight = isTablet ? 255.0 : 210.0;
    final double bannerWidth = (screenW - hPad) * 0.92 - 10.0;
    final double bannerHeight = isTablet
        ? (bannerWidth / 3.2).clamp(112.0, 165.0)
        : (bannerWidth / 2.82).clamp(112.0, 210.0);
    final double qrHorizontalPad = (screenW * 0.085).clamp(28.0, 56.0);

    return Scaffold(
      backgroundColor: telebirrBackground,
      appBar: AppBar(
        toolbarHeight: isTablet ? 48 : 46,
        centerTitle: false,
        titleSpacing: hPad,
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: telebirrGreen,
          statusBarIconBrightness: Brightness.light,
        ),
        backgroundColor: Colors.white,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ColorFiltered(
              colorFilter: _crispHomeLogoFilter,
              child: Image.asset(
                'images/ethio.png',
                height: isTablet ? 28 : 25,
                fit: BoxFit.contain,
                filterQuality: FilterQuality.high,
                isAntiAlias: true,
              ),
            ),
            ColorFiltered(
              colorFilter: _crispHomeLogoFilter,
              child: Image.asset(
                'images/telebirr.png',
                height: isTablet ? 30 : 27,
                fit: BoxFit.contain,
                filterQuality: FilterQuality.high,
                isAntiAlias: true,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Stack(
            children: [
              ClipRect(
                child: Container(
                  height: headerHeight,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      // Keep the existing wave, but stay close to the
                      // flat #8DC73F header in the screenshots instead
                      // of darkening noticeably at the bottom-right.
                      colors: [
                        Color(0xFF92CC42),
                        Color(0xFF8DC73F),
                        Color(0xFF87C23B),
                      ],
                    ),
                  ),
                  child: CustomPaint(
                    painter: _RealTelebirrBalanceWavePainter(),
                    child: Padding(
                      // Measured from the Home screenshot: greeting near
                      // the top, a large green gap below the small
                      // balances, then the orange strip.
                      padding: EdgeInsets.fromLTRB(
                        isTablet ? 13 : 12,
                        isTablet ? 10 : 8,
                        isTablet ? 13 : 12,
                        isTablet ? 56 : 36,
                      ),
                      child: Column(
                        children: [
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              UserIntroduction(),
                              _CleanBalanceHeaderActions(),
                            ],
                          ),
                          SizedBox(height: isTablet ? 30 : 14),
                          Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  // Balances the eye icon on the right so
                                  // the label is truly centred.
                                  const SizedBox(width: 26.5),
                                  Text(
                                    'Balance (ETB)',
                                    style: TextStyle(
                                      fontFamily: 'sans-serif-medium',
                                      color: _telebirrLabelTint,
                                      fontSize: isTablet ? 18.5 : 17.5,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 0.25,
                                    ),
                                  ),
                                  _buildEyeIcon(
                                    _showMainBalance,
                                    _toggleMainEye,
                                    width: 15.5,
                                    height: 10.5,
                                  ),
                                ],
                              ),
                              SizedBox(height: isTablet ? 11 : 8),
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
                                            style: TextStyle(
                                              fontFamily: 'sans-serif-medium',
                                              color: Colors.white,
                                              fontSize: isTablet ? 26 : 24,
                                              fontWeight: FontWeight.w700,
                                              letterSpacing: 0.3,
                                            ),
                                          )
                                        : _BoldTelebirrAsterisks(
                                            count: 6,
                                            size: isTablet ? 17.0 : 16.0,
                                            strokeWidth: 4.0,
                                            spacing: 4.8,
                                          ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: isTablet ? 22 : 12),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            'Endekise (ETB)',
                                            style: TextStyle(
                                              fontFamily: 'sans-serif-medium',
                                              color: _telebirrLabelTint,
                                              fontSize: isTablet ? 16.5 : 15.5,
                                              fontWeight: FontWeight.w600,
                                              letterSpacing: 0.2,
                                            ),
                                          ),
                                          _buildEyeIcon(
                                            _showEndekise,
                                            _toggleEndekiseEye,
                                            width: 14.0,
                                            height: 9.5,
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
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
                                                    style: TextStyle(
                                                      fontFamily:
                                                          'sans-serif-medium',
                                                      color: Colors.white,
                                                      fontSize:
                                                          isTablet ? 18.0 : 17.0,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                    ),
                                                  )
                                                : const _BoldTelebirrAsterisks(
                                                    count: 6,
                                                    size: 9.6,
                                                    strokeWidth: 2.9,
                                                    spacing: 2.4,
                                                  ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 10),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              'Reward (ETB)',
                                              style: TextStyle(
                                                fontFamily: 'sans-serif-medium',
                                                color: _telebirrLabelTint,
                                                fontSize:
                                                    isTablet ? 16.5 : 15.5,
                                                fontWeight: FontWeight.w600,
                                                letterSpacing: 0.2,
                                              ),
                                            ),
                                            _buildEyeIcon(
                                              _showReward,
                                              _toggleRewardEye,
                                              width: 14.0,
                                              height: 9.5,
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 6),
                                        GestureDetector(
                                          onTap: _switchRewardBalance,
                                          behavior: HitTestBehavior.opaque,
                                          child: SizedBox(
                                            height: 22,
                                            child: Align(
                                              alignment: Alignment.centerLeft,
                                              child: _showReward
                                                  ? Text(
                                                      _formatAmount(
                                                          _rewardBalance),
                                                      style: TextStyle(
                                                        fontFamily:
                                                            'sans-serif-medium',
                                                        color: Colors.white,
                                                        fontSize: isTablet
                                                            ? 18.0
                                                            : 17.0,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                      ),
                                                    )
                                                  : const _BoldTelebirrAsterisks(
                                                      count: 6,
                                                      size: 9.6,
                                                      strokeWidth: 2.9,
                                                      spacing: 2.4,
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
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: isTablet ? 19 : 22,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFFFEB944),
                        Color(0xFFFDBA3A),
                      ],
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(14),
                      topRight: Radius.circular(14),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: const _SinglePassMarqueeText(
                    text: 'ONE APP FOR ALL YOUR NEEDS!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12.0,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.3,
                    ),
                    // Slow, smooth real Telebirr marquee speed
                    duration: Duration(seconds: 20),
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(top: isTablet ? 18 : 6, bottom: 18),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: hPad),
                    child: GridContent(
                      gridIcon: topGridIcon,
                      gridLabel: topGridLabel,
                    ),
                  ),
                  SizedBox(height: isTablet ? 18 : 14),
                  Padding(
                    padding: EdgeInsets.only(left: hPad),
                    child: CarouselSlider(
                      options: CarouselOptions(
                        autoPlay: true,
                        viewportFraction: 0.92,
                        padEnds: false,
                        height: bannerHeight,
                        onPageChanged: (index, reason) {
                          setState(() {
                            _currentIndex = index;
                          });
                        },
                      ),
                      items: carouselImages.asMap().entries.map<Widget>((entry) {
                        final idx = entry.key;
                        final image = entry.value;
                        return GestureDetector(
                          onTap: () => _onBannerTap(idx),
                          child: Container(
                            width: double.infinity,
                            margin: const EdgeInsets.only(right: 10.0),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.06),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: FittedBox(
                                fit: BoxFit.fill,
                                clipBehavior: Clip.hardEdge,
                                child: image,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 8),
                  ImageSliderIndicator(
                    carouselImages: carouselImages,
                    currentIndex: _currentIndex,
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(hPad, 22.0, hPad, 10.0),
                    child: const TransactionDetails(),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: hPad),
                    child: GridContent(
                      gridIcon: bottomGridIcon,
                      gridLabel: bottomGridLabel,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            width: double.infinity,
            color: Colors.white,
            padding: EdgeInsets.fromLTRB(
                qrHorizontalPad, 10, qrHorizontalPad, 12),
            child: SizedBox(
              height: isTablet ? 48 : 46,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0187D0),
                  foregroundColor: Colors.white,
                  elevation: 0,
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
                        fontSize: 16.5,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.2,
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

class _SinglePassMarqueeText extends StatefulWidget {
  final String text;
  final TextStyle style;
  final Duration duration;

  const _SinglePassMarqueeText({
    required this.text,
    required this.style,
    this.duration = const Duration(seconds: 20),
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
      duration: const Duration(milliseconds: 4200),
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

class _CleanBalanceHeaderActions extends StatelessWidget {
  const _CleanBalanceHeaderActions();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _TelebirrSearchIcon(),
        SizedBox(width: 14),
        Icon(
          Icons.notifications_none_rounded,
          color: Colors.white,
          size: 20,
        ),
        SizedBox(width: 11),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 34,
              child: _TelebirrLangMarquee(
                text: 'English',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            SizedBox(width: 1),
            Icon(
              Icons.arrow_drop_down,
              color: Colors.white,
              size: 18,
            ),
          ],
        ),
      ],
    );
  }
}

// Compact sleek search icon matching real Telebirr header
class _TelebirrSearchIcon extends StatelessWidget {
  const _TelebirrSearchIcon();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 15.5,
      height: 15.5,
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
      ..strokeWidth = 1.45
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    final center = Offset(w * 0.43, h * 0.43);
    final radius = w * 0.34;
    canvas.drawCircle(center, radius, paint);
    canvas.drawLine(
      Offset(center.dx + radius * 0.72, center.dy + radius * 0.72),
      Offset(w * 0.90, h * 0.90),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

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

    final fillPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final clearPaint = Paint()
      ..blendMode = BlendMode.clear
      ..isAntiAlias = true;

    canvas.saveLayer(Rect.fromLTWH(-1, -1, w + 2, h + 2), Paint());

    final eyePath = Path()
      ..moveTo(w * 0.02, h * 0.50)
      ..cubicTo(w * 0.22, h * 0.02, w * 0.78, h * 0.02, w * 0.98, h * 0.50)
      ..cubicTo(w * 0.78, h * 0.98, w * 0.22, h * 0.98, w * 0.02, h * 0.50)
      ..close();
    canvas.drawPath(eyePath, fillPaint);

    final center = Offset(w * 0.50, h * 0.50);
    canvas.drawCircle(center, h * 0.31, clearPaint);
    canvas.drawCircle(center, h * 0.145, fillPaint);

    if (!isVisible) {
      final clearSlash = Paint()
        ..blendMode = BlendMode.clear
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.65
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true;

      final whiteSlash = Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.1
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true;

      final p1 = Offset(w * 0.24, h * 0.90);
      final p2 = Offset(w * 0.76, h * 0.10);
      canvas.drawLine(p1, p2, clearSlash);
      canvas.drawLine(p1, p2, whiteSlash);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _TelebirrEyePainter oldDelegate) =>
      oldDelegate.isVisible != isVisible;
}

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

// Planetary Orbital Concentric Wave Reaching Selam Name & Search Icon
class _RealTelebirrBalanceWavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Left planetary orbit: arcs sweep all the way up behind "Selam, Natnael" & "Balance (ETB)"
    canvas.save();
    canvas.translate(w * 0.14, h * 1.06);
    canvas.rotate(0.16);
    const int leftRings = 34;
    for (int i = 0; i < leftRings; i++) {
      final t = i / (leftRings - 1);
      final fade = pow(sin(t * pi), 0.72).toDouble();
      final paint = Paint()
        ..color = Colors.white.withOpacity(0.03 + 0.115 * fade)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.05
        ..isAntiAlias = true;

      final rx = w * (0.08 + t * 0.58);
      final ry = h * (0.18 + t * 0.98);
      canvas.drawOval(
        Rect.fromCenter(center: Offset.zero, width: rx * 2, height: ry * 2),
        paint,
      );
    }
    canvas.restore();

    // Right planetary orbit: arcs sweep up behind Search icon, Bell, English & Reward
    canvas.save();
    canvas.translate(w * 0.90, h * 0.88);
    canvas.rotate(-0.18);
    const int rightRings = 34;
    for (int i = 0; i < rightRings; i++) {
      final t = i / (rightRings - 1);
      final fade = pow(sin(t * pi), 0.72).toDouble();
      final paint = Paint()
        ..color = Colors.white.withOpacity(0.03 + 0.115 * fade)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.05
        ..isAntiAlias = true;

      final rx = w * (0.08 + t * 0.56);
      final ry = h * (0.16 + t * 0.96);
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
        size: const Size.square(7.5),
        activeSize: const Size.square(7.5),
        color: Colors.white,
        activeColor: _telebirrGreen,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.0),
          side: const BorderSide(
            color: _telebirrGreen,
            width: 1.3,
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
