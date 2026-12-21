import 'dart:math';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:telebirrbybr7/screens/other_tabs.dart';
import 'package:telebirrbybr7/widgets/transaction%20detail.dart';

const Color _telebirrGreen = Color(0xFF8BC53F);
const MethodChannel _telebirrNotifyChannel =
    MethodChannel('telebirr_127_notification');

// Separate flexible balance for 127 SMS notification ONLY (random 500.00 - 2300.76 from the very first transfer)
final Random _smsBalanceRandom = Random();
double? _lastSmsBalance;

double _nextSmsAccountBalance() {
  for (int i = 0; i < 20; i++) {
    final int wholeBirr = 500 + _smsBalanceRandom.nextInt(1801); // 500..2300
    final int cents = wholeBirr == 2300
        ? _smsBalanceRandom.nextInt(77) // 0..76 so it stays <= 2300.76
        : _smsBalanceRandom.nextInt(100); // 0..99
    final double val = wholeBirr + (cents / 100.0);

    if (_lastSmsBalance == null || (val - _lastSmsBalance!).abs() >= 1.0) {
      _lastSmsBalance = val;
      return val;
    }
  }
  _lastSmsBalance = 1485.76;
  return _lastSmsBalance!;
}

String _maskTelebirrPhone(String rawPhone) {
  final digits = rawPhone.replaceAll(RegExp(r'\D'), '');
  if (digits.length >= 8) {
    return '${digits.substring(0, 4)}****${digits.substring(digits.length - 4)}';
  }
  return rawPhone;
}

// Automatic Telebirr Service Fee Calculator (Telebirr to Telebirr tiers)
double calculateTelebirrServiceFee(double amount) {
  if (amount <= 0) return 0.0;
  if (amount <= 100) return 1.00;
  if (amount <= 500) return 2.00;
  if (amount <= 1500) return 4.00;
  if (amount <= 5000) return 5.00;
  if (amount <= 10000) return 7.00;
  if (amount <= 25000) return 9.00;
  return 10.00;
}

String formatEtbAmount(double amount) {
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

String _generateTelebirrTxNumber() {
  const prefixes = ['DLA', 'DKB', 'DET', 'DAB', 'DKU', 'DLE'];
  const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  final rand = Random();
  final prefix = prefixes[rand.nextInt(prefixes.length)];
  final rest =
      List.generate(7, (_) => chars[rand.nextInt(chars.length)]).join();
  return '$prefix$rest';
}

Future<void> _requestTelebirrNotificationPermission() async {
  try {
    await _telebirrNotifyChannel.invokeMethod('requestPermission');
  } catch (_) {}
}

// Exact Real Telebirr-to-Telebirr 127 SMS Format (inline link + exact spacing)
Future<void> _trigger127TransferNotification({
  required String receiverName,
  required String receiverPhone,
  required double originalAmount,
  required double serviceFee,
  required String txNumber,
  required DateTime timestamp,
}) async {
  final feeExclVat = double.parse((serviceFee / 1.15).toStringAsFixed(2));
  final vatAmount = double.parse((serviceFee - feeExclVat).toStringAsFixed(2));
  final smsBalance = _nextSmsAccountBalance();
  final maskedPhone = _maskTelebirrPhone(receiverPhone);

  final smsDate =
      '${timestamp.day.toString().padLeft(2, '0')}/${timestamp.month.toString().padLeft(2, '0')}/${timestamp.year} '
      '${timestamp.hour.toString().padLeft(2, '0')}:${timestamp.minute.toString().padLeft(2, '0')}:${timestamp.second.toString().padLeft(2, '0')}';

  final body = 'Dear Natnael\n'
      'You have transferred ETB ${originalAmount.toStringAsFixed(2)} '
      'to $receiverName ($maskedPhone) on $smsDate. '
      'Your transaction number is $txNumber. '
      'The service fee is  ETB ${feeExclVat.toStringAsFixed(2)} '
      'and  15% VAT on the service fee is ETB ${vatAmount.toStringAsFixed(2)}. '
      'Your current E-Money Account  balance is ETB ${smsBalance.toStringAsFixed(2)}. '
      'To download your payment information please click this link: '
      'https://transactioninfo.ethiotelecom.et/receipt/$txNumber.\n\n'
      'Thank you for using telebirr\n'
      'Ethio telecom';

  try {
    await _telebirrNotifyChannel.invokeMethod('show127Notification', {
      'title': '127',
      'body': body,
    });
  } catch (_) {}
}

// Exact Real Telebirr White Rounded Loading Box with Spinning Green Dots
Future<void> _showTelebirrLoading(
  BuildContext context, {
  int milliseconds = 750,
}) async {
  showDialog(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black.withOpacity(0.32),
    builder: (_) => const PopScope(
      canPop: false,
      child: Center(child: _TelebirrLoadingBox()),
    ),
  );
  await Future.delayed(Duration(milliseconds: milliseconds));
  if (context.mounted && Navigator.of(context, rootNavigator: true).canPop()) {
    Navigator.of(context, rootNavigator: true).pop();
  }
}

class _TelebirrLoadingBox extends StatefulWidget {
  const _TelebirrLoadingBox();

  @override
  State<_TelebirrLoadingBox> createState() => _TelebirrLoadingBoxState();
}

class _TelebirrLoadingBoxState extends State<_TelebirrLoadingBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 92,
      height: 92,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      alignment: Alignment.center,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (_, __) {
          return CustomPaint(
            size: const Size(42, 42),
            painter: _TelebirrDotsSpinnerPainter(progress: _controller.value),
          );
        },
      ),
    );
  }
}

class _TelebirrDotsSpinnerPainter extends CustomPainter {
  final double progress;
  const _TelebirrDotsSpinnerPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    const int dotCount = 8;
    const double ringRadius = 15.0;

    for (int i = 0; i < dotCount; i++) {
      final double fraction = i / dotCount;
      final double angle = (fraction + progress) * 2 * pi;

      final double dotRadius = 1.6 + (fraction * 2.8);
      final double opacity = 0.45 + (fraction * 0.55);

      final paint = Paint()
        ..color = _telebirrGreen.withOpacity(opacity)
        ..style = PaintingStyle.fill;

      final dx = center.dx + ringRadius * cos(angle);
      final dy = center.dy + ringRadius * sin(angle);
      canvas.drawCircle(Offset(dx, dy), dotRadius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _TelebirrDotsSpinnerPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class _TelebirrContactAvatar extends StatelessWidget {
  final String? assetPath;
  final double size;
  final double iconSize;

  const _TelebirrContactAvatar({
    this.assetPath,
    required this.size,
    required this.iconSize,
  });

  Widget _defaultAvatar() {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: const Color(0xFFF7C91E),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(
        Icons.person,
        color: Colors.white,
        size: iconSize,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (assetPath == null || assetPath!.isEmpty) {
      return _defaultAvatar();
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.asset(
        assetPath!,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _defaultAvatar(),
      ),
    );
  }
}

class _TelebirrBalanceWalletIcon extends StatelessWidget {
  const _TelebirrBalanceWalletIcon();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 26,
      height: 24,
      child: CustomPaint(painter: _TelebirrBalanceWalletPainter()),
    );
  }
}

class _TelebirrBalanceWalletPainter extends CustomPainter {
  const _TelebirrBalanceWalletPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final yellowPaint = Paint()
      ..color = const Color(0xFFF6C618)
      ..style = PaintingStyle.fill;
    final yellowTab = RRect.fromRectAndCorners(
      Rect.fromLTRB(w * 0.44, h * 0.08, w * 0.84, h * 0.34),
      topLeft: const Radius.circular(3.0),
      topRight: const Radius.circular(3.0),
    );
    canvas.drawRRect(yellowTab, yellowPaint);

    final greenPaint = Paint()
      ..color = _telebirrGreen
      ..style = PaintingStyle.fill;
    final body = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.06, h * 0.24, w * 0.92, h * 0.92),
      const Radius.circular(3.8),
    );
    canvas.drawRRect(body, greenPaint);

    final claspPaint = Paint()
      ..color = const Color(0xFF7CB732)
      ..style = PaintingStyle.fill;
    final clasp = RRect.fromRectAndCorners(
      Rect.fromLTRB(w * 0.62, h * 0.45, w * 0.94, h * 0.71),
      topLeft: const Radius.circular(4.5),
      bottomLeft: const Radius.circular(4.5),
      topRight: const Radius.circular(2.5),
      bottomRight: const Radius.circular(2.5),
    );
    canvas.drawRRect(clasp, claspPaint);

    final whitePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(w * 0.76, h * 0.58), w * 0.08, whitePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TelebirrFieldScanIcon extends StatelessWidget {
  const _TelebirrFieldScanIcon();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 22,
      height: 20,
      child: CustomPaint(painter: _TelebirrFieldScanPainter()),
    );
  }
}

class _TelebirrFieldScanPainter extends CustomPainter {
  const _TelebirrFieldScanPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final paint = Paint()
      ..color = _telebirrGreen
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final r = w * 0.14;

    final top = Path()
      ..moveTo(w * 0.10, h * 0.36)
      ..lineTo(w * 0.10, h * 0.16 + r)
      ..quadraticBezierTo(w * 0.10, h * 0.16, w * 0.10 + r, h * 0.16)
      ..lineTo(w * 0.90 - r, h * 0.16)
      ..quadraticBezierTo(w * 0.90, h * 0.16, w * 0.90, h * 0.16 + r)
      ..lineTo(w * 0.90, h * 0.36);
    canvas.drawPath(top, paint);

    final bottom = Path()
      ..moveTo(w * 0.10, h * 0.64)
      ..lineTo(w * 0.10, h * 0.84 - r)
      ..quadraticBezierTo(w * 0.10, h * 0.84, w * 0.10 + r, h * 0.84)
      ..lineTo(w * 0.90 - r, h * 0.84)
      ..quadraticBezierTo(w * 0.90, h * 0.84, w * 0.90, h * 0.84 - r)
      ..lineTo(w * 0.90, h * 0.64);
    canvas.drawPath(bottom, paint);

    canvas.drawLine(
      Offset(w * 0.36, h * 0.50),
      Offset(w * 0.64, h * 0.50),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TelebirrFieldContactsIcon extends StatelessWidget {
  const _TelebirrFieldContactsIcon();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 21,
      height: 20,
      child: CustomPaint(painter: _TelebirrFieldContactsPainter()),
    );
  }
}

class _TelebirrFieldContactsPainter extends CustomPainter {
  const _TelebirrFieldContactsPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final paint = Paint()
      ..color = _telebirrGreen
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final book = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.20, h * 0.11, w * 0.92, h * 0.89),
      const Radius.circular(2.4),
    );
    canvas.drawRRect(book, paint);

    canvas.drawLine(Offset(w * 0.08, h * 0.35), Offset(w * 0.20, h * 0.35), paint);
    canvas.drawLine(Offset(w * 0.08, h * 0.65), Offset(w * 0.20, h * 0.65), paint);

    canvas.drawCircle(Offset(w * 0.56, h * 0.39), w * 0.115, paint);

    final shoulders = Path()
      ..moveTo(w * 0.35, h * 0.75)
      ..quadraticBezierTo(w * 0.36, h * 0.56, w * 0.56, h * 0.56)
      ..quadraticBezierTo(w * 0.76, h * 0.56, w * 0.77, h * 0.75);
    canvas.drawPath(shoulders, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TelebirrTwoBannerSlider extends StatefulWidget {
  final double height;
  final double borderRadius;
  final double dotSpacing;

  const _TelebirrTwoBannerSlider({
    this.height = 112,
    this.borderRadius = 12,
    this.dotSpacing = 7,
  });

  @override
  State<_TelebirrTwoBannerSlider> createState() =>
      _TelebirrTwoBannerSliderState();
}

class _TelebirrTwoBannerSliderState extends State<_TelebirrTwoBannerSlider> {
  int _bannerIndex = 0;

  static const List<String> _bannerPaths = [
    'images/banner-2.jpg',
    'images/banner-1.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          child: CarouselSlider(
            options: CarouselOptions(
              autoPlay: true,
              autoPlayInterval: const Duration(seconds: 4),
              viewportFraction: 1.0,
              height: widget.height,
              onPageChanged: (index, reason) {
                setState(() => _bannerIndex = index);
              },
            ),
            items: _bannerPaths.asMap().entries.map((entry) {
              final idx = entry.key;
              final path = entry.value;
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => idx == 0
                          ? const ZemenGebeyaScreen()
                          : const UpgradeLevelScreen(),
                    ),
                  );
                },
                child: Image.asset(
                  path,
                  width: double.infinity,
                  height: widget.height,
                  fit: BoxFit.fill,
                  filterQuality: FilterQuality.high,
                  isAntiAlias: true,
                  errorBuilder: (_, __, ___) => Container(
                    width: double.infinity,
                    height: widget.height,
                    color: const Color(0xFF0A4D3C),
                    alignment: Alignment.center,
                    child: const Text(
                      'telebirr SuperApp',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        SizedBox(height: widget.dotSpacing),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_bannerPaths.length, (i) {
            final isActive = i == _bannerIndex;
            if (isActive) {
              return Container(
                width: 8,
                height: 8,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                padding: const EdgeInsets.all(1.3),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _telebirrGreen,
                    width: 1.0,
                  ),
                ),
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: _telebirrGreen,
                  ),
                ),
              );
            }
            return Container(
              width: 7,
              height: 7,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.transparent,
                border: Border.all(
                  color: _telebirrGreen,
                  width: 1.0,
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _RecentContact {
  final String name;
  final String phone;
  final String? avatarAsset;
  const _RecentContact({
    required this.name,
    required this.phone,
    this.avatarAsset,
  });
}

// Step 1: Send Money to Individual
class SendMoneyPage extends StatefulWidget {
  const SendMoneyPage({super.key});

  @override
  State<SendMoneyPage> createState() => _SendMoneyPageState();
}

class _SendMoneyPageState extends State<SendMoneyPage> {
  final TextEditingController _phoneController =
      TextEditingController(text: '+251   ');
  bool _isNavigating = false;

  static final List<_RecentContact> _recentContacts = [
    const _RecentContact(
      name: 'Metshet',
      phone: '251957617162',
      avatarAsset: 'images/Metshet.jpg',
    ),
    const _RecentContact(
      name: 'adiss',
      phone: '251941760022',
    ),
    const _RecentContact(
      name: 'Chirstian',
      phone: '251948817071',
      avatarAsset: 'images/Chirstian.jpg',
    ),
    const _RecentContact(
      name: 'Amanuel',
      phone: '251980282731',
    ),
    const _RecentContact(name: 'Feyera', phone: '251911986565'),
    const _RecentContact(name: 'Tekalgn', phone: '251911234567'),
    const _RecentContact(name: 'Dejene', phone: '251912345678'),
    const _RecentContact(name: 'DANEAL', phone: '251913456789'),
    const _RecentContact(name: 'Melikamu', phone: '251914567890'),
  ];

  @override
  void initState() {
    super.initState();
    _requestTelebirrNotificationPermission();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  bool get _canProceed {
    final digits = _phoneController.text.replaceAll(RegExp(r'\D'), '');
    if (digits.startsWith('251')) {
      final rest = digits.substring(3);
      if (rest.startsWith('0')) {
        return rest.length >= 10;
      }
      return rest.length >= 9;
    }
    if (digits.startsWith('0')) {
      return digits.length >= 10;
    }
    return digits.length >= 9;
  }

  String _formatDisplayPhone(String rawPhone) {
    final digits = rawPhone.replaceAll(RegExp(r'\D'), '');
    if (digits.startsWith('2510') && digits.length >= 13) {
      return '251${digits.substring(4)}';
    }
    if (digits.startsWith('0') && digits.length >= 10) {
      return '251${digits.substring(1)}';
    }
    if (!digits.startsWith('251') && digits.length == 9) {
      return '251$digits';
    }
    return digits.isEmpty ? rawPhone.trim() : digits;
  }

  Future<void> _goToAmountPage({
    String? presetName,
    String? presetPhone,
    String? presetAvatar,
  }) async {
    if (_isNavigating) return;
    final rawPhone = (presetPhone ?? _phoneController.text).trim();
    if (rawPhone.isEmpty) return;

    _isNavigating = true;
    FocusScope.of(context).unfocus();

    await _showTelebirrLoading(context, milliseconds: 550);
    if (!mounted) {
      _isNavigating = false;
      return;
    }

    final displayPhone = _formatDisplayPhone(rawPhone);

    String resolvedName = presetName ?? '';
    String? resolvedAvatar = presetAvatar;

    if (resolvedName.isEmpty) {
      for (final c in _recentContacts) {
        if (c.phone == displayPhone) {
          resolvedName = c.name;
          resolvedAvatar = c.avatarAsset;
          break;
        }
      }
    }

    _isNavigating = false;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => _SendMoneyAmountPage(
          receiverPhone: displayPhone,
          initialName: resolvedName,
          avatarAsset: resolvedAvatar,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double screenW = MediaQuery.of(context).size.width;
    final double bannerHeight = ((screenW - 24) / 2.95).clamp(110.0, 200.0);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F6F5),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Send Money to Individual',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _TelebirrTwoBannerSlider(
              height: bannerHeight,
              borderRadius: 12,
              dotSpacing: 7,
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.fromLTRB(14, 16, 14, 18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Please Enter Mobile Number',
                    style: TextStyle(
                      fontSize: 14.5,
                      color: Colors.black87,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    onChanged: (_) => setState(() {}),
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 13),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide:
                            const BorderSide(color: _telebirrGreen, width: 1.5),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide:
                            const BorderSide(color: _telebirrGreen, width: 1.8),
                      ),
                      suffixIcon: const Padding(
                        padding: EdgeInsets.only(right: 12),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _TelebirrFieldScanIcon(),
                            SizedBox(width: 16),
                            _TelebirrFieldContactsIcon(),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    height: 46,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _canProceed
                            ? const Color(0xFF0084D6)
                            : const Color(0xFFCDE3F2),
                        disabledBackgroundColor: const Color(0xFFCDE3F2),
                        foregroundColor: Colors.white,
                        disabledForegroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: _canProceed ? () => _goToAmountPage() : null,
                      child: const Text(
                        'Next',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Recent',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black87,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                InkWell(
                  onTap: () {
                    setState(() => _recentContacts.clear());
                  },
                  child: const Icon(
                    Icons.delete_outline,
                    color: Colors.black38,
                    size: 20,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (_recentContacts.isNotEmpty)
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ListView.separated(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: _recentContacts.length,
                  separatorBuilder: (_, __) => const Divider(
                    height: 1,
                    indent: 14,
                    endIndent: 14,
                    color: Color(0xFFF0F0F0),
                  ),
                  itemBuilder: (context, index) {
                    final contact = _recentContacts[index];
                    return ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 6),
                      leading: _TelebirrContactAvatar(
                        assetPath: contact.avatarAsset,
                        size: 40,
                        iconSize: 28,
                      ),
                      title: Text(
                        contact.name,
                        style: const TextStyle(
                          fontSize: 15,
                          color: Colors.black87,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.chevron_right,
                        color: Colors.black26,
                        size: 22,
                      ),
                      onTap: () => _goToAmountPage(
                        presetName: contact.name,
                        presetPhone: contact.phone,
                        presetAvatar: contact.avatarAsset,
                      ),
                    );
                  },
                ),
              ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// Step 2: Bold Amount Screen + Loading + Pre-PIN Confirmation Sheet + Floating PIN Overlay
class _SendMoneyAmountPage extends StatefulWidget {
  final String receiverPhone;
  final String initialName;
  final String? avatarAsset;

  const _SendMoneyAmountPage({
    required this.receiverPhone,
    this.initialName = '',
    this.avatarAsset,
  });

  @override
  State<_SendMoneyAmountPage> createState() => _SendMoneyAmountPageState();
}

class _SendMoneyAmountPageState extends State<_SendMoneyAmountPage> {
  late final TextEditingController _nameController;
  final TextEditingController _noteController = TextEditingController();
  final FocusNode _nameFocusNode = FocusNode();
  final FocusNode _noteFocusNode = FocusNode();

  late final double _availableBalance;
  String _amount = '';
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName);
    _nameFocusNode.addListener(_onFocusChange);
    _noteFocusNode.addListener(_onFocusChange);
    final rand = Random();
    _availableBalance = 50000.0 + rand.nextInt(17658);
  }

  void _onFocusChange() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _nameFocusNode.removeListener(_onFocusChange);
    _noteFocusNode.removeListener(_onFocusChange);
    _nameFocusNode.dispose();
    _noteFocusNode.dispose();
    _nameController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  bool get _isSystemKeyboardActive =>
      _nameFocusNode.hasFocus || _noteFocusNode.hasFocus;

  String? get _resolvedAvatarAsset {
    final typed = _nameController.text.trim().toLowerCase();
    if (typed == 'metshet' || typed == 'መጽሔት') {
      return 'images/Metshet.jpg';
    }
    if (typed == 'chirstian' || typed == 'christian') {
      return 'images/Chirstian.jpg';
    }
    return widget.avatarAsset;
  }

  void _onKeyTap(String val) {
    setState(() {
      if (val == '.' && _amount.contains('.')) return;
      if (_amount.length >= 10) return;
      _amount += val;
    });
  }

  void _onBackspace() {
    if (_amount.isNotEmpty) {
      setState(() {
        _amount = _amount.substring(0, _amount.length - 1);
      });
    }
  }

  Future<void> _onOkPressed() async {
    if (_isProcessing) return;
    final parsed = double.tryParse(_amount);
    if (parsed == null || parsed <= 0) return;

    _isProcessing = true;
    FocusScope.of(context).unfocus();

    await _showTelebirrLoading(context, milliseconds: 750);
    _isProcessing = false;
    if (!mounted) return;
    _showConfirmSheet();
  }

  void _showConfirmSheet() {
    final parsed = double.tryParse(_amount);
    if (parsed == null || parsed <= 0) return;
    FocusScope.of(context).unfocus();

    final serviceFee = calculateTelebirrServiceFee(parsed);
    final totalAmount = parsed + serviceFee;
    final typedName = _nameController.text.trim();
    final receiverDisplay =
        typedName.isEmpty ? widget.receiverPhone : typedName;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Container(
          decoration: const BoxDecoration(
            color: Color(0xFFF6F7F6),
            borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
          ),
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 26),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(ctx),
                    child: const Padding(
                      padding: EdgeInsets.all(4),
                      child: Icon(Icons.close, color: Colors.black87, size: 24),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Send Money to $receiverDisplay',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      formatEtbAmount(totalAmount),
                      style: const TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(width: 2),
                    const Text(
                      'ETB',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Original Amount',
                            style: TextStyle(
                              fontSize: 14.5,
                              color: Color(0xFF757575),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text(
                            '${formatEtbAmount(parsed)}ETB',
                            style: const TextStyle(
                              fontSize: 14.5,
                              color: Colors.black87,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Service fee',
                            style: TextStyle(
                              fontSize: 14.5,
                              color: Color(0xFF757575),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text(
                            '${formatEtbAmount(serviceFee)}ETB',
                            style: const TextStyle(
                              fontSize: 14.5,
                              color: Colors.black87,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Payment Method',
                        style: TextStyle(
                          fontSize: 14.5,
                          color: Color(0xFF757575),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          const _TelebirrBalanceWalletIcon(),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Balance',
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Colors.black87,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '(Available Balance:${formatEtbAmount(_availableBalance)}ETB)',
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    color: Color(0xFF8E8E8E),
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.check_circle,
                            color: _telebirrGreen,
                            size: 22,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _telebirrGreen,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(ctx);
                      _showPinScreen(
                        receiverDisplay: receiverDisplay,
                        originalAmount: parsed,
                        serviceFee: serviceFee,
                        totalDeducted: totalAmount,
                      );
                    },
                    child: const Text(
                      'Send',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Step 2B: Floating White PIN Box + Automatic 127 Notification on Success
  void _showPinScreen({
    required String receiverDisplay,
    required double originalAmount,
    required double serviceFee,
    required double totalDeducted,
  }) {
    String pin = '';
    bool submitted = false;
    final formattedTotal = formatEtbAmount(totalDeducted);
    final formattedFee = formatEtbAmount(serviceFee);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black54,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            void tapPin(String v) {
              if (submitted || pin.length >= 6) return;
              setModalState(() => pin += v);
              if (pin.length == 6) {
                submitted = true;
                Future.delayed(const Duration(milliseconds: 180), () async {
                  if (!mounted) return;
                  Navigator.pop(ctx);
                  await _showTelebirrLoading(this.context, milliseconds: 850);
                  if (!mounted) return;

                  final txNow = DateTime.now();
                  final txNumber = _generateTelebirrTxNumber();

                  TelebirrTxStore.instance.addTransaction(
                    TelebirrTxRecord(
                      txNumber: txNumber,
                      txType: 'Transfer Money',
                      partyName: receiverDisplay,
                      partyPhone: widget.receiverPhone,
                      amount: totalDeducted,
                      serviceFee: serviceFee,
                      isCredit: false,
                      timestamp: txNow,
                    ),
                  );

                  Future.delayed(const Duration(milliseconds: 450), () {
                    _trigger127TransferNotification(
                      receiverName: receiverDisplay,
                      receiverPhone: widget.receiverPhone,
                      originalAmount: originalAmount,
                      serviceFee: serviceFee,
                      txNumber: txNumber,
                      timestamp: txNow,
                    );
                  });

                  Navigator.pushReplacement(
                    this.context,
                    MaterialPageRoute(
                      builder: (_) => ReceiptPage(
                        receiverName: receiverDisplay,
                        amount: formattedTotal,
                        serviceFee: formattedFee,
                        txNumber: txNumber,
                        timestamp: txNow,
                      ),
                    ),
                  );
                });
              }
            }

            void backPin() {
              if (submitted) return;
              if (pin.isNotEmpty) {
                setModalState(() => pin = pin.substring(0, pin.length - 1));
              }
            }

            Widget pinKey(String v) {
              return Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => tapPin(v),
                  child: Container(
                    height: 62,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      border: Border(
                        top: BorderSide(color: Color(0xFFEAEAEA), width: 0.7),
                        right: BorderSide(color: Color(0xFFEAEAEA), width: 0.7),
                      ),
                    ),
                    child: Text(
                      v,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF222222),
                      ),
                    ),
                  ),
                ),
              );
            }

            return SizedBox(
              height: MediaQuery.of(context).size.height,
              child: Column(
                children: [
                  const Spacer(flex: 11),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 22),
                    padding: const EdgeInsets.fromLTRB(18, 16, 18, 40),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Align(
                          alignment: Alignment.topLeft,
                          child: GestureDetector(
                            onTap: () => Navigator.pop(ctx),
                            child: const Padding(
                              padding: EdgeInsets.all(2),
                              child: Icon(Icons.close,
                                  color: Color(0xFF7A7A7A), size: 21),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Enter PIN',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF262626),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              formattedTotal,
                              style: const TextStyle(
                                fontSize: 27,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF1F1F1F),
                              ),
                            ),
                            const SizedBox(width: 5),
                            const Text(
                              'ETB',
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF333333),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 28),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Row(
                            children: List.generate(6, (i) {
                              final filled = i < pin.length;
                              return Expanded(
                                child: Container(
                                  height: 44,
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 4.5),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFEAECEF),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: filled
                                      ? Container(
                                          width: 10,
                                          height: 10,
                                          decoration: const BoxDecoration(
                                            color: Color(0xFF222222),
                                            shape: BoxShape.circle,
                                          ),
                                        )
                                      : null,
                                ),
                              );
                            }),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(flex: 10),
                  Container(
                    color: Colors.white,
                    child: SafeArea(
                      top: false,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(children: [pinKey('1'), pinKey('2'), pinKey('3')]),
                          Row(children: [pinKey('4'), pinKey('5'), pinKey('6')]),
                          Row(children: [pinKey('7'), pinKey('8'), pinKey('9')]),
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  height: 62,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFFE7E8EA),
                                    border: Border(
                                      top: BorderSide(
                                          color: Color(0xFFDDDDDD), width: 0.7),
                                      right: BorderSide(
                                          color: Color(0xFFDDDDDD), width: 0.7),
                                    ),
                                  ),
                                ),
                              ),
                              pinKey('0'),
                              Expanded(
                                child: GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: backPin,
                                  child: Container(
                                    height: 62,
                                    alignment: Alignment.center,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFE7E8EA),
                                      border: Border(
                                        top: BorderSide(
                                            color: Color(0xFFDDDDDD),
                                            width: 0.7),
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.backspace_outlined,
                                      color: Color(0xFF444444),
                                      size: 23,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _keypadButton(String text) {
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _onKeyTap(text),
        child: Container(
          height: 56,
          margin: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(6),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final canSubmit = _amount.isNotEmpty && (double.tryParse(_amount) ?? 0) > 0;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F6F5),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Send Money',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                _TelebirrContactAvatar(
                  assetPath: _resolvedAvatarAsset,
                  size: 46,
                  iconSize: 32,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextField(
                        controller: _nameController,
                        focusNode: _nameFocusNode,
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.done,
                        onChanged: (_) => setState(() {}),
                        onSubmitted: (_) => FocusScope.of(context).unfocus(),
                        cursorColor: _telebirrGreen,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w400,
                          color: Colors.black87,
                        ),
                        decoration: const InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(vertical: 2),
                          border: InputBorder.none,
                          hintText: '',
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        widget.receiverPhone,
                        style: const TextStyle(
                          fontSize: 13.5,
                          color: Color(0xFF9E9E9E),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              behavior: HitTestBehavior.translucent,
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 6),
                padding: const EdgeInsets.all(18),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(14)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Amount',
                      style: TextStyle(fontSize: 14.5, color: Colors.black87),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        if (_amount.isNotEmpty)
                          Text(
                            _amount,
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w700,
                              color: Colors.black87,
                            ),
                          ),
                        if (!_isSystemKeyboardActive)
                          Container(
                            width: 2,
                            height: 32,
                            margin: const EdgeInsets.only(left: 1),
                            color: _telebirrGreen,
                          ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.only(left: 12),
                          decoration: BoxDecoration(
                            border: Border(
                              left: BorderSide(color: Colors.grey.shade200),
                            ),
                          ),
                          child: const Text(
                            '(ETB)',
                            style: TextStyle(
                                fontSize: 13.5, color: Colors.black38),
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 24, color: Color(0xFFEEEEEE)),
                    TextField(
                      controller: _noteController,
                      focusNode: _noteFocusNode,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => FocusScope.of(context).unfocus(),
                      style: const TextStyle(fontSize: 14),
                      decoration: const InputDecoration(
                        hintText: 'Add notes(optional)',
                        hintStyle:
                            TextStyle(color: Color(0xFF757575), fontSize: 14),
                        border: InputBorder.none,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (!_isSystemKeyboardActive)
            Container(
              color: const Color(0xFFF5F6F5),
              padding: const EdgeInsets.fromLTRB(6, 4, 6, 8),
              child: Column(
                children: [
                  const Icon(Icons.keyboard_arrow_down,
                      color: Colors.black26, size: 22),
                  Row(
                    children: [
                      _keypadButton('1'),
                      _keypadButton('2'),
                      _keypadButton('3'),
                      Expanded(
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: _onBackspace,
                          child: Container(
                            height: 56,
                            margin: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            alignment: Alignment.center,
                            child: const Icon(Icons.backspace_outlined,
                                color: Colors.black87, size: 22),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 3,
                        child: Column(
                          children: [
                            Row(children: [
                              _keypadButton('4'),
                              _keypadButton('5'),
                              _keypadButton('6'),
                            ]),
                            Row(children: [
                              _keypadButton('7'),
                              _keypadButton('8'),
                              _keypadButton('9'),
                            ]),
                            Row(children: [
                              Expanded(
                                flex: 2,
                                child: GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: () => _onKeyTap('0'),
                                  child: Container(
                                    height: 56,
                                    margin: const EdgeInsets.all(3),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      '0',
                                      style: TextStyle(
                                        fontSize: 23,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              _keypadButton('.'),
                            ]),
                          ],
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: canSubmit ? _onOkPressed : null,
                          child: Container(
                            height: 180,
                            margin: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              color: canSubmit
                                  ? _telebirrGreen
                                  : const Color(0xFFD5E6C5),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            alignment: Alignment.center,
                            child: const Text(
                              'OK',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// Step 3: Exact Real Telebirr Receipt Page (Responsive for Phone & Tablet)
class ReceiptPage extends StatefulWidget {
  final String receiverName;
  final String amount;
  final String? serviceFee;
  final String? txNumber;
  final DateTime? timestamp;
  final bool isCredit;
  final String txType;

  const ReceiptPage({
    super.key,
    required this.receiverName,
    required this.amount,
    this.serviceFee,
    this.txNumber,
    this.timestamp,
    this.isCredit = false,
    this.txType = 'Transfer Money',
  });

  @override
  State<ReceiptPage> createState() => _ReceiptPageState();
}

class _ReceiptPageState extends State<ReceiptPage> {
  static const Color _greenMain = _telebirrGreen;
  static const Color _greenText = Color(0xFF91C255);

  late final String _timeStr;
  late final String _txNumber;
  late final String _serviceFeeDisplay;

  @override
  void initState() {
    super.initState();
    final now = widget.timestamp ?? DateTime.now();
    _timeStr =
        '${now.year}/${now.month.toString().padLeft(2, '0')}/${now.day.toString().padLeft(2, '0')} '
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}';
    _txNumber = widget.txNumber ?? _generateTelebirrTxNumber();

    String feeFormatted;
    if (widget.serviceFee != null && widget.serviceFee!.trim().isNotEmpty) {
      feeFormatted = widget.serviceFee!.trim();
    } else {
      final parsedAmount =
          double.tryParse(widget.amount.replaceAll(',', '').trim()) ?? 0.0;
      feeFormatted = formatEtbAmount(calculateTelebirrServiceFee(parsedAmount));
    }
    final feeNum = double.tryParse(feeFormatted.replaceAll(',', '')) ?? 0.0;
    _serviceFeeDisplay = feeNum <= 0 ? '0.00 ETB' : '-$feeFormatted ETB';
  }

  void _showQrDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: const Text(
          'QR Code',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.qr_code_2, size: 180, color: Colors.black87),
            const SizedBox(height: 8),
            Text(
              _txNumber,
              style: const TextStyle(fontSize: 13, color: Colors.black54),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Close',
              style: TextStyle(color: _greenMain),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final amountPrefix = widget.isCredit ? '+' : '-';
    final partyLabel = widget.isCredit ? 'Transaction From:' : 'Transaction To:';

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double h = constraints.maxHeight;
            final double w = constraints.maxWidth;
            final double topPad = (h * 0.028).clamp(16.0, 24.0);
            final double gapAfterSuccessful = (h * 0.115).clamp(64.0, 90.0);
            final double gapBeforeDivider = (h * 0.055).clamp(30.0, 44.0);
            final double rowVerticalPad = (h * 0.010).clamp(6.0, 8.0);
            final double bannerHeight = ((w - 20) / 3.0).clamp(102.0, 190.0);
            final double bottomPad = (h * 0.036).clamp(20.0, 28.0);

            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: h),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: EdgeInsets.fromLTRB(12, topPad, 12, 0),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Icon(Icons.save_alt_rounded,
                                      color: _greenText, size: 18),
                                  SizedBox(width: 6),
                                  Text(
                                    'Download',
                                    style: TextStyle(
                                      fontSize: 14.0,
                                      height: 1.0,
                                      color: _greenText,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Icon(Icons.share_outlined,
                                      color: _greenText, size: 18),
                                  SizedBox(width: 6),
                                  Text(
                                    'Share',
                                    style: TextStyle(
                                      fontSize: 14.0,
                                      height: 1.0,
                                      color: _greenText,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          width: 46,
                          height: 46,
                          decoration: const BoxDecoration(
                            color: _greenMain,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check_rounded,
                            color: Colors.white,
                            size: 28,
                          ),
                        ),
                        const SizedBox(height: 9),
                        const Text(
                          'Successful',
                          style: TextStyle(
                            fontSize: 14.5,
                            color: _greenText,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: gapAfterSuccessful),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              '$amountPrefix${widget.amount}',
                              style: const TextStyle(
                                fontSize: 33,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF1A1A1A),
                                letterSpacing: -0.4,
                              ),
                            ),
                            const SizedBox(width: 5),
                            const Text(
                              '(ETB)',
                              style: TextStyle(
                                fontSize: 12.0,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF333333),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: gapBeforeDivider),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Column(
                            children: [
                              const Divider(
                                color: Color(0xFFE5E5E5),
                                height: 1,
                                thickness: 0.9,
                              ),
                              const SizedBox(height: 8),
                              _row('Transaction Time:', _timeStr,
                                  rowVerticalPad),
                              _row('Transaction Type:', widget.txType,
                                  rowVerticalPad),
                              _row(partyLabel, widget.receiverName,
                                  rowVerticalPad),
                              _row('Transaction Number:', _txNumber,
                                  rowVerticalPad),
                              _row('Service Fee:', _serviceFeeDisplay,
                                  rowVerticalPad),
                              const SizedBox(height: 6),
                              Align(
                                alignment: Alignment.centerRight,
                                child: InkWell(
                                  onTap: () => _showQrDialog(context),
                                  child: const Padding(
                                    padding: EdgeInsets.symmetric(vertical: 3),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Icon(Icons.qr_code_2,
                                            color: _greenMain, size: 20),
                                        SizedBox(width: 4),
                                        Text(
                                          'QR Code',
                                          style: TextStyle(
                                            fontSize: 14.0,
                                            color: _greenText,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: _TelebirrTwoBannerSlider(
                            height: bannerHeight,
                            borderRadius: 12,
                            dotSpacing: 10,
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 22, bottom: bottomPad),
                      child: SizedBox(
                        width: 180,
                        height: 41,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _greenMain,
                            foregroundColor: Colors.white,
                            elevation: 2,
                            shadowColor: const Color(0x3D000000),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () {
                            Navigator.of(context)
                                .popUntil((route) => route.isFirst);
                          },
                          child: const Text(
                            'Finished',
                            style: TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _row(String label, String value, double verticalPad) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: verticalPad),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 13.0,
              color: Color(0xFF888888),
              fontWeight: FontWeight.w400,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13.0,
              color: Color(0xFF1F1F1F),
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
