import 'dart:math';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:marquee/marquee.dart';
import 'package:telebirrbybr7/constants.dart';
import 'package:telebirrbybr7/widgets/grid_content.dart';
import 'package:telebirrbybr7/widgets/notification_area.dart';
import 'package:telebirrbybr7/widgets/transaction%20detail.dart';
import 'package:telebirrbybr7/widgets/user_introduction.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  // Balance state: Hidden by default until the eye icon is tapped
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

  void _switchFlexibleBalance() {
    // Only switches when already revealed via the eye icon
    if (!_showMainBalance) return;
    final int wholeBirr = 50000 + _random.nextInt(17658);
    final List<double> centsOptions = [0.00, 0.00, 0.25, 0.50, 0.75];
    double nextVal =
        wholeBirr + centsOptions[_random.nextInt(centsOptions.length)];
    if (nextVal > 67657.00) nextVal = 67657.00;
    if (nextVal < 50000.00) nextVal = 50000.00;
    setState(() {
      _mainBalance = nextVal;
    });
  }

  void _toggleMainEye() {
    setState(() {
      if (_showMainBalance) {
        _showMainBalance = false;
      } else {
        final int wholeBirr = 50000 + _random.nextInt(17658);
        final List<double> centsOptions = [0.00, 0.00, 0.50, 0.75];
        double nextVal =
            wholeBirr + centsOptions[_random.nextInt(centsOptions.length)];
        if (nextVal > 67657.00) nextVal = 67657.00;
        if (nextVal < 50000.00) nextVal = 50000.00;
        _mainBalance = nextVal;
        _showMainBalance = true;
      }
    });
  }

  void _openManualBalanceDialog() {
    final controller = TextEditingController(
      text: _mainBalance.toStringAsFixed(2),
    );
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

  Widget _buildEyeIcon(bool isVisible, VoidCallback onTap, {double size = 17}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.only(left: 6, right: 4, top: 2, bottom: 2),
        child: Icon(
          isVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined,
          color: Colors.white,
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
          statusBarColor: Color(0xFF88C440),
          statusBarIconBrightness: Brightness.light,
        ),
        backgroundColor: Colors.white,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(
              'images/ethio.png',
              height: 30,
              fit: BoxFit.contain,
            ),
            Image.asset(
              'images/telebirr.png',
              height: 32,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Column(
            children: [
              // Top Green Header with Subtle Real Telebirr Swirl Texture
              Stack(
                children: [
                  Container(
                    height: 192,
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFF93CA4E),
                          Color(0xFF83BE3D),
                          Color(0xFF75B432),
                        ],
                      ),
                    ),
                    child: CustomPaint(
                      painter: _SubtleTelebirrSwirlPainter(),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(12, 4, 12, 24),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                UserIntroduction(),
                                NotificationArea(),
                              ],
                            ),

                            // Main Balance
                            Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Text(
                                      'Balance (ETB)',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 15.5,
                                        fontWeight: FontWeight.w500,
                                        letterSpacing: 0.2,
                                      ),
                                    ),
                                    _buildEyeIcon(
                                      _showMainBalance,
                                      _toggleMainEye,
                                      size: 17,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                GestureDetector(
                                  onTap: _switchFlexibleBalance,
                                  onLongPress: _openManualBalanceDialog,
                                  child: Text(
                                    _showMainBalance
                                        ? _formatAmount(_mainBalance)
                                        : '******',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 25,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.4,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            // Endekise & Reward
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
                                                fontSize: 13.5,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            _buildEyeIcon(
                                              _showEndekise,
                                              () => setState(() =>
                                                  _showEndekise =
                                                      !_showEndekise),
                                              size: 15,
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          _showEndekise ? '0.00' : '******',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 17.5,
                                            fontWeight: FontWeight.w700,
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
                                              const Text(
                                                'Reward (ETB)',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 13.5,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                              _buildEyeIcon(
                                                _showReward,
                                                () => setState(() =>
                                                    _showReward = !_showReward),
                                                size: 15,
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            _showReward ? '0.00' : '******',
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 17.5,
                                              fontWeight: FontWeight.w700,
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

                  // Bottom Curved Orange Marquee Strip
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 19,
                      padding: const EdgeInsets.only(bottom: 1.5),
                      decoration: const BoxDecoration(
                        color: Color(0xFFF3AA3C),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20),
                        ),
                      ),
                      child: Marquee(
                        text: 'ONE APP FOR ALL YOUR NEEDS!',
                        crossAxisAlignment: CrossAxisAlignment.center,
                        blankSpace: 320,
                        velocity: 38.0,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11.5,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.3,
                          height: 1.0,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // Main Scrollable Body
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
                          items: carouselImages.map((image) {
                            return Builder(
                              builder: (BuildContext context) {
                                return Container(
                                  width: MediaQuery.of(context).size.width,
                                  margin: const EdgeInsets.
