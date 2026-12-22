import 'dart:math' as math;
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:telebirrbybr7/screens/other_tabs.dart';
import 'package:telebirrbybr7/send_money_page.dart';
import 'package:telebirrbybr7/widgets/transaction%20detail.dart';

const Color _bankGreen = Color(0xFF8CC63F);
const Color _bankBlue = Color(0xFF0084D6);
const Color _bankBg = Color(0xFFF5F6F7);
const Color _bankDark = Color(0xFF1A1D21);

class _BankEntry {
  final String name;
  final String logoKey;
  const _BankEntry(this.name, this.logoKey);
}

const List<_BankEntry> _allEthiopianBanks = [
  _BankEntry('Abay Bank', 'card'),
  _BankEntry('Addis Bank S.C.', 'card'),
  _BankEntry('Ahadu Bank', 'ahadu'),
  _BankEntry('Amhara Bank', 'amhara'),
  _BankEntry('Awash Bank', 'card'),
  _BankEntry('Bank of Abyssinia', 'card'),
  _BankEntry('Berhan Bank', 'berhan'),
  _BankEntry('Bunna Bank', 'bunna'),
  _BankEntry('Commercial Bank of Ethiopia', 'cbe'),
  _BankEntry('Cooperative Bank of Oromia', 'card'),
  _BankEntry('Dashen Bank', 'card'),
  _BankEntry('Global Bank Ethiopia', 'card'),
  _BankEntry('Enat Bank', 'card'),
  _BankEntry('Gadaa Bank', 'gadaa'),
  _BankEntry('Goh Betoch Bank', 'card'),
  _BankEntry('Hibret Bank', 'card'),
  _BankEntry('Hijira Bank', 'hijira'),
  _BankEntry('Lion International Bank', 'lion'),
  _BankEntry('Nib International Bank', 'card'),
  _BankEntry('Oromia Bank', 'oromia'),
  _BankEntry('Rammis Bank', 'card'),
  _BankEntry('Sidama Bank', 'sidama'),
  _BankEntry('Siinqee Bank', 'siinqee'),
  _BankEntry('Siket Bank', 'siket'),
  _BankEntry('Tsedey Bank', 'card'),
  _BankEntry('Tsehay Bank', 'card'),
  _BankEntry('Wegagen Bank', 'card'),
  _BankEntry('ZamZam Bank', 'zamzam'),
  _BankEntry('Zemen Bank', 'zemen'),
  _BankEntry('VisionFund Microfinance', 'visionfund'),
  _BankEntry('Omo Bank', 'card'),
  _BankEntry('Shabelle Bank', 'card'),
  _BankEntry('Nisir Microfinance', 'card'),
  _BankEntry('Africa Village Micro Finance sc', 'card'),
  _BankEntry('Kebronhill Microfinance S.C', 'kebronhill'),
  _BankEntry('ADMAS SAVING AND CREDIT COOPERATIVE SOCITY LTD.', 'admas'),
  _BankEntry('Fana youth Saving and credit cooperative', 'fana'),
  _BankEntry('LATTUU SAVING AND CREDIT COOPERATIVE SOCITY', 'lattuu'),
  _BankEntry('MILKI SAVING AND CREDIT COOPERATIVE SOCIETY', 'milki'),
  _BankEntry('TEMERACH SAVING AND CREDIT COOPERATIVES SOCIETY', 'temerach'),
  _BankEntry('Gihon Saving and Credit Cooperative Society', 'gihon'),
  _BankEntry('Ambassador Saving and Credit Cooperative Society Limited',
      'ambassador'),
  _BankEntry('Meyla Saving and Credit Cooperate LTD', 'meyla'),
  _BankEntry('Neo Microfinance Institution S.co', 'neo'),
];

class TransferToBankPage extends StatefulWidget {
  const TransferToBankPage({super.key});

  @override
  State<TransferToBankPage> createState() => _TransferToBankPageState();
}

class _TransferToBankPageState extends State<TransferToBankPage> {
  final TextEditingController _accountCtrl = TextEditingController();
  _BankEntry? _selectedBank;
  int _bannerIndex = 0;

  static const List<String> _bannerPaths = [
    'images/banner-2.jpg',
    'images/banner-1.jpg',
  ];

  @override
  void dispose() {
    _accountCtrl.dispose();
    super.dispose();
  }

  bool get _canProceed =>
      _selectedBank != null && _accountCtrl.text.trim().length >= 5;

  void _openChooseBankSheet() {
    FocusScope.of(context).unfocus();
    final searchCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            final query = searchCtrl.text.trim().toLowerCase();
            final filtered = _allEthiopianBanks.where((b) {
              if (query.isEmpty) return true;
              return b.name.toLowerCase().contains(query);
            }).toList();

            final sheetHeight = MediaQuery.of(context).size.height * 0.87;
            final isTablet = MediaQuery.of(context).size.width >= 500;

            return Container(
              height: sheetHeight,
              decoration: const BoxDecoration(
                color: _bankBg,
                borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  Container(
                    width: 44,
                    height: 4.5,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD5D7DB),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Choose Bank',
                    style: TextStyle(
                      fontSize: 16.5,
                      fontWeight: FontWeight.w500,
                      color: _bankDark,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Container(
                      height: 46,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        children: [
                          const Icon(Icons.search,
                              color: Color(0xFF1A1D21), size: 22),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              controller: searchCtrl,
                              onChanged: (_) => setSheetState(() {}),
                              style: const TextStyle(
                                fontSize: 15,
                                color: _bankDark,
                              ),
                              decoration: const InputDecoration(
                                hintText: 'Search',
                                hintStyle: TextStyle(
                                  color: Color(0xFF8C9097),
                                  fontSize: 15,
                                ),
                                border: InputBorder.none,
                                isDense: true,
                              ),
                            ),
                          ),
                          if (searchCtrl.text.isNotEmpty)
                            GestureDetector(
                              onTap: () {
                                searchCtrl.clear();
                                setSheetState(() {});
                              },
                              child: const Icon(Icons.close,
                                  size: 18, color: Color(0xFF8C9097)),
                            ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Expanded(
                    child: GridView.builder(
                      padding: const EdgeInsets.fromLTRB(14, 2, 14, 22),
                      itemCount: filtered.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 11,
                        mainAxisSpacing: 11,
                        mainAxisExtent: isTablet ? 132 : 114,
                      ),
                      itemBuilder: (_, i) {
                        final bank = filtered[i];
                        final isSelected = _selectedBank?.name == bank.name;
                        return Material(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(11),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(11),
                            onTap: () {
                              setState(() => _selectedBank = bank);
                              Navigator.pop(ctx);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(11),
                                border: isSelected
                                    ? Border.all(
                                        color: _bankGreen, width: 1.4)
                                    : null,
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 10,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    height: 36,
                                    child: Center(
                                      child: _BankLogoWidget(
                                        logoKey: bank.logoKey,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    bank.name,
                                    textAlign: TextAlign.center,
                                    maxLines: 3,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: isTablet ? 12.2 : 11.2,
                                      color: _bankDark,
                                      fontWeight: FontWeight.w400,
                                      height: 1.18,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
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

  Future<void> _onNext() async {
    if (!_canProceed) return;
    FocusScope.of(context).unfocus();
    await showTelebirrLoadingDialog(context, milliseconds: 700);
    if (!mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => _TransferToBankAmountPage(
          bank: _selectedBank!,
          accountNumber: _accountCtrl.text.trim(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double screenW = MediaQuery.of(context).size.width;
    final double bannerHeight = ((screenW - 28) / 2.85).clamp(114.0, 200.0);

    return Scaffold(
      backgroundColor: _bankBg,
      appBar: AppBar(
        backgroundColor: _bankBg,
        foregroundColor: _bankDark,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: _bankDark),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Transfer to Bank',
          style: TextStyle(
            color: _bankDark,
            fontSize: 18.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(14, 8, 14, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: CarouselSlider(
                options: CarouselOptions(
                  autoPlay: true,
                  autoPlayInterval: const Duration(seconds: 4),
                  viewportFraction: 1.0,
                  height: bannerHeight,
                  onPageChanged: (index, _) =>
                      setState(() => _bannerIndex = index),
                ),
                items: _bannerPaths.asMap().entries.map((entry) {
                  final idx = entry.key;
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
                      entry.value,
                      width: double.infinity,
                      height: bannerHeight,
                      fit: BoxFit.fill,
                      filterQuality: FilterQuality.high,
                      isAntiAlias: true,
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_bannerPaths.length, (i) {
                final active = i == _bannerIndex;
                return Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  padding: active ? const EdgeInsets.all(1.3) : EdgeInsets.zero,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: _bankGreen, width: 1.1),
                  ),
                  child: active
                      ? const DecoratedBox(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _bankGreen,
                          ),
                        )
                      : null,
                );
              }),
            ),
            const SizedBox(height: 12),
            // Form Card (Select Bank + Account No + Next)
            Container(
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Select Bank',
                    style: TextStyle(
                      fontSize: 13.5,
                      color: Color(0xFF555960),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 9),
                  InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: _openChooseBankSheet,
                    child: Container(
                      height: 48,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: _selectedBank != null
                              ? _bankGreen
                              : const Color(0xFFD5D7DB),
                          width: 1.2,
                        ),
                      ),
                      child: Row(
                        children: [
                          if (_selectedBank != null) ...[
                            SizedBox(
                              width: 24,
                              height: 24,
                              child: FittedBox(
                                fit: BoxFit.contain,
                                child: _BankLogoWidget(
                                  logoKey: _selectedBank!.logoKey,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                          ],
                          Expanded(
                            child: Text(
                              _selectedBank?.name ?? 'Please Choose',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 15,
                                color: _selectedBank != null
                                    ? _bankDark
                                    : const Color(0xFF7D8187),
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: Color(0xFF9EA2A8),
                            size: 22,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Account No',
                    style: TextStyle(
                      fontSize: 13.5,
                      color: Color(0xFF555960),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 9),
                  TextField(
                    controller: _accountCtrl,
                    keyboardType: TextInputType.number,
                    onChanged: (_) => setState(() {}),
                    style: const TextStyle(fontSize: 15.5, color: _bankDark),
                    decoration: InputDecoration(
                      hintText: 'Enter Account Number',
                      hintStyle: const TextStyle(
                        color: Color(0xFF7D8187),
                        fontSize: 15,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 13,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                          color: Color(0xFFD5D7DB),
                          width: 1.2,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                          color: _bankGreen,
                          width: 1.6,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _canProceed
                            ? _bankBlue
                            : const Color(0xFFDFDFDF),
                        disabledBackgroundColor: const Color(0xFFDFDFDF),
                        foregroundColor: Colors.white,
                        disabledForegroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: _canProceed ? _onNext : null,
                      child: const Text(
                        'Next',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Recent',
              style: TextStyle(
                fontSize: 15.5,
                color: _bankDark,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 54),
            const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _NoRecordIllustration(),
                  SizedBox(height: 12),
                  Text(
                    'No Record',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF757980),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Step 2: Transfer to Bank Amount + PIN + Receipt
class _TransferToBankAmountPage extends StatefulWidget {
  final _BankEntry bank;
  final String accountNumber;

  const _TransferToBankAmountPage({
    required this.bank,
    required this.accountNumber,
  });

  @override
  State<_TransferToBankAmountPage> createState() =>
      _TransferToBankAmountPageState();
}

class _TransferToBankAmountPageState extends State<_TransferToBankAmountPage> {
  final TextEditingController _amountCtrl = TextEditingController();
  final TextEditingController _nameCtrl = TextEditingController();

  @override
  void dispose() {
    _amountCtrl.dispose();
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final parsed =
        double.tryParse(_amountCtrl.text.replaceAll(',', '').trim()) ?? 0;
    if (parsed <= 0) return;

    FocusScope.of(context).unfocus();
    await showTelebirrLoadingDialog(context, milliseconds: 850);
    if (!mounted) return;

    final fee = calculateTelebirrServiceFee(parsed);
    final total = parsed + fee;
    final now = DateTime.now();
    final txNumber =
        'DBK${(1000000 + math.Random().nextInt(8999999)).toString()}';
    final holder = _nameCtrl.text.trim().isEmpty
        ? '${widget.bank.name} (${widget.accountNumber})'
        : '${_nameCtrl.text.trim()} - ${widget.bank.name}';

    TelebirrTxStore.instance.addTransaction(
      TelebirrTxRecord(
        txNumber: txNumber,
        txType: 'Transfer to Bank',
        partyName: holder,
        partyPhone: widget.accountNumber,
        amount: total,
        serviceFee: fee,
        isCredit: false,
        timestamp: now,
      ),
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ReceiptPage(
          receiverName: holder,
          amount: formatEtbAmount(total),
          serviceFee: formatEtbAmount(fee),
          txNumber: txNumber,
          timestamp: now,
          txType: 'Transfer to Bank',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final canSend =
        (double.tryParse(_amountCtrl.text.replaceAll(',', '').trim()) ?? 0) > 0;

    return Scaffold(
      backgroundColor: _bankBg,
      appBar: AppBar(
        backgroundColor: _bankBg,
        foregroundColor: _bankDark,
        elevation: 0,
        title: const Text(
          'Transfer to Bank',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SizedBox(
                    width: 40,
                    height: 40,
                    child: Center(
                      child: _BankLogoWidget(logoKey: widget.bank.logoKey),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.bank.name,
                          style: const TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w600,
                            color: _bankDark,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          widget.accountNumber,
                          style: const TextStyle(
                            fontSize: 13.5,
                            color: Color(0xFF7D8187),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              TextField(
                controller: _nameCtrl,
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(
                  labelText: 'Account Holder Name (Optional)',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _amountCtrl,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  labelText: 'Amount (ETB)',
                  hintText: '0.00',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        canSend ? _bankGreen : const Color(0xFFD5E6C5),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: canSend ? _submit : null,
                  child: const Text(
                    'Transfer',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// NO RECORD ILLUSTRATION (Exact Green Check Document + Yellow x_x Badge)
// ============================================================================
class _NoRecordIllustration extends StatelessWidget {
  const _NoRecordIllustration();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 96,
      height: 92,
      child: CustomPaint(painter: _NoRecordPainter()),
    );
  }
}

class _NoRecordPainter extends CustomPainter {
  const _NoRecordPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Back darker green stacked layer
    final backCard = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.14, h * 0.04, w * 0.84, h * 0.84),
      const Radius.circular(8),
    );
    canvas.drawRRect(backCard, Paint()..color = const Color(0xFF70AC2E));

    // Front vibrant telebirr green card
    final frontCard = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.07, h * 0.04, w * 0.76, h * 0.84),
      const Radius.circular(8),
    );
    canvas.drawRRect(frontCard, Paint()..color = _bankGreen);

    // Bold white checkmark
    final check = Path()
      ..moveTo(w * 0.25, h * 0.44)
      ..lineTo(w * 0.37, h * 0.56)
      ..lineTo(w * 0.57, h * 0.34);
    canvas.drawPath(
      check,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5.2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    // Yellow circular face badge at bottom-right
    final badgeC = Offset(w * 0.73, h * 0.71);
    final badgeR = w * 0.22;
    canvas.drawCircle(badgeC, badgeR, Paint()..color = const Color(0xFFF9CA24));

    final facePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round;

    // Left 'x' eye
    canvas.drawLine(Offset(badgeC.dx - 10, badgeC.dy - 6),
        Offset(badgeC.dx - 4, badgeC.dy), facePaint);
    canvas.drawLine(Offset(badgeC.dx - 4, badgeC.dy - 6),
        Offset(badgeC.dx - 10, badgeC.dy), facePaint);

    // Right 'x' eye
    canvas.drawLine(Offset(badgeC.dx + 4, badgeC.dy - 6),
        Offset(badgeC.dx + 10, badgeC.dy), facePaint);
    canvas.drawLine(Offset(badgeC.dx + 10, badgeC.dy - 6),
        Offset(badgeC.dx + 4, badgeC.dy), facePaint);

    // Flat mouth line
    canvas.drawLine(Offset(badgeC.dx - 6, badgeC.dy + 6),
        Offset(badgeC.dx + 6, badgeC.dy + 6), facePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ============================================================================
// BANK & MICROFINANCE LOGOS (Including Real CBE Logo + All 44 Grid Icons)
// ============================================================================
class _BankLogoWidget extends StatelessWidget {
  final String logoKey;
  const _BankLogoWidget({required this.logoKey});

  @override
  Widget build(BuildContext context) {
    switch (logoKey) {
      case 'cbe':
        return Image.asset(
          'images/cbe.png',
          width: 36,
          height: 36,
          fit: BoxFit.contain,
          filterQuality: FilterQuality.high,
          errorBuilder: (_, __, ___) => const _CbeVectorFallback(),
        );
      case 'ahadu':
        return const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 9,
              backgroundColor: Color(0xFF8E163B),
              child: Text('A',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight: FontWeight.w900)),
            ),
            SizedBox(height: 1.5),
            Text('አሐዱ ባንክ',
                style: TextStyle(
                    color: Color(0xFF8E163B),
                    fontSize: 6.5,
                    fontWeight: FontWeight.w800)),
          ],
        );
      case 'amhara':
        return const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.account_balance, color: Color(0xFF0B62A4), size: 15),
            SizedBox(width: 2),
            Text('አማራ ባንክ',
                style: TextStyle(
                    color: Color(0xFF0B62A4),
                    fontSize: 7.5,
                    fontWeight: FontWeight.w900)),
          ],
        );
      case 'berhan':
        return Container(
          width: 34,
          height: 20,
          decoration: BoxDecoration(
            color: const Color(0xFFF5B81A),
            borderRadius: BorderRadius.circular(3),
          ),
          alignment: Alignment.center,
          child: const Text(
            'ብርሃን',
            style: TextStyle(
              color: Color(0xFF005596),
              fontSize: 8.5,
              fontWeight: FontWeight.w900,
            ),
          ),
        );
      case 'bunna':
        return const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 9,
              backgroundColor: Color(0xFF4A1811),
              child: Icon(Icons.coffee, color: Colors.white, size: 11),
            ),
            SizedBox(height: 1.5),
            Text('BUNNA BANK',
                style: TextStyle(
                    color: Color(0xFF4A1811),
                    fontSize: 5.5,
                    fontWeight: FontWeight.w900)),
          ],
        );
      case 'gadaa':
        return const SizedBox(
          width: 30,
          height: 30,
          child: CustomPaint(painter: _GadaaBankPainter()),
        );
      case 'hijira':
        return const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.mosque_outlined, color: Color(0xFF1D4ED8), size: 15),
            SizedBox(width: 2),
            Text('Hijra',
                style: TextStyle(
                    color: Color(0xFFDC2626),
                    fontSize: 8.5,
                    fontWeight: FontWeight.w900)),
          ],
        );
      case 'lion':
        return Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: const Color(0xFF136F8A),
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFD97706), width: 2),
          ),
          child: const Icon(Icons.shield_rounded,
              color: Color(0xFFFCD34D), size: 15),
        );
      case 'oromia':
        return const SizedBox(
          width: 32,
          height: 32,
          child: CustomPaint(painter: _OromiaGlobePainter()),
        );
      case 'sidama':
        return const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 10,
              backgroundColor: Color(0xFF00A859),
              child: Icon(Icons.waves, color: Color(0xFF005DAA), size: 13),
            ),
            Text('Sidama',
                style: TextStyle(
                    color: Color(0xFF005DAA),
                    fontSize: 6.2,
                    fontWeight: FontWeight.w800)),
          ],
        );
      case 'siinqee':
        return RichText(
          text: const TextSpan(
            style: TextStyle(
                fontSize: 13, fontWeight: FontWeight.w700, letterSpacing: -0.3),
            children: [
              TextSpan(text: 'S', style: TextStyle(color: Color(0xFF718752))),
              TextSpan(text: 'ii', style: TextStyle(color: Color(0xFFD9823B))),
              TextSpan(text: 'nqee', style: TextStyle(color: Color(0xFF718752))),
            ],
          ),
        );
      case 'siket':
        return const SizedBox(
          width: 30,
          height: 30,
          child: CustomPaint(painter: _SiketFlowerPainter()),
        );
      case 'zamzam':
        return const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.water_drop, color: Color(0xFF0D9488), size: 14),
            Text('ZamZam',
                style: TextStyle(
                    color: Color(0xFF0F766E),
                    fontSize: 8.5,
                    fontWeight: FontWeight.w900)),
          ],
        );
      case 'zemen':
        return const Text(
          'Zemen',
          style: TextStyle(
            color: Color(0xFFDC2626),
            fontSize: 12.5,
            fontWeight: FontWeight.w900,
            fontStyle: FontStyle.italic,
          ),
        );
      case 'visionfund':
        return Container(
          width: 30,
          height: 30,
          decoration: const BoxDecoration(
            color: Color(0xFF1F2937),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const Text(
            'V',
            style: TextStyle(
              color: Color(0xFFF97316),
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
        );
      case 'kebronhill':
        return Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFF6B21A8), width: 1.8),
          ),
          child: const Icon(Icons.trending_up,
              color: Color(0xFFD97706), size: 17),
        );
      case 'admas':
        return Container(
          width: 32,
          height: 26,
          decoration: const BoxDecoration(
            color: Color(0xFF1D4ED8),
            borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
          ),
          child: const Icon(Icons.wb_sunny_outlined,
              color: Colors.white, size: 16),
        );
      case 'fana':
        return Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFEAB308), width: 2.5),
          ),
          child: const Icon(Icons.auto_awesome,
              color: Color(0xFF881337), size: 16),
        );
      case 'lattuu':
        return Transform.rotate(
          angle: math.pi / 4,
          child: Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: const Color(0xFF2563EB), width: 3.5),
            ),
            child: Container(
              margin: const EdgeInsets.all(2),
              color: const Color(0xFF16A34A),
            ),
          ),
        );
      case 'milki':
        return Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFF0369A1), width: 2),
          ),
          alignment: Alignment.center,
          child: const Text(
            'MSC',
            style: TextStyle(
              color: Color(0xFF0369A1),
              fontSize: 8.5,
              fontWeight: FontWeight.w900,
            ),
          ),
        );
      case 'temerach':
        return Container(
          width: 26,
          height: 26,
          decoration: BoxDecoration(
            color: const Color(0xFF1E3A8A),
            borderRadius: BorderRadius.circular(5),
          ),
          alignment: Alignment.center,
          child: const Text(
            'TS',
            style: TextStyle(
              color: Color(0xFF86EFAC),
              fontSize: 12,
              fontWeight: FontWeight.w900,
            ),
          ),
        );
      case 'gihon':
        return Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: const Color(0xFF111111),
            borderRadius: BorderRadius.circular(4),
          ),
          alignment: Alignment.center,
          child: Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFD97706), width: 1.8),
            ),
            alignment: Alignment.center,
            child: const Text(
              'G',
              style: TextStyle(
                color: Color(0xFFF59E0B),
                fontSize: 12,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        );
      case 'ambassador':
        return const Text(
          'A',
          style: TextStyle(
            color: Color(0xFF1E3A8A),
            fontSize: 26,
            fontWeight: FontWeight.w900,
            shadows: [Shadow(color: Color(0xFFF59E0B), offset: Offset(1.5, 0))],
          ),
        );
      case 'meyla':
        return Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: const Color(0xFF0E7490), width: 1.5),
          ),
          child: const Icon(Icons.account_balance,
              color: Color(0xFF0E7490), size: 17),
        );
      case 'neo':
        return const SizedBox(
          width: 28,
          height: 26,
          child: CustomPaint(painter: _NeoBlocksPainter()),
        );
      default:
        return const _DefaultGreenBankCardIcon();
    }
  }
}

class _DefaultGreenBankCardIcon extends StatelessWidget {
  const _DefaultGreenBankCardIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      decoration: const BoxDecoration(
        color: Color(0xFFF2F9E8),
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: const SizedBox(
        width: 18,
        height: 14,
        child: CustomPaint(painter: _MiniCardPainter()),
      ),
    );
  }
}

class _MiniCardPainter extends CustomPainter {
  const _MiniCardPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(
          Offset.zero & size, const Radius.circular(2.5)),
      Paint()..color = _bankGreen,
    );
    canvas.drawRect(
      Rect.fromLTWH(0, size.height * 0.28, size.width, size.height * 0.16),
      Paint()..color = const Color(0xFF72AD2E),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.16, size.height * 0.58,
            size.width * 0.28, size.height * 0.22),
        const Radius.circular(1),
      ),
      Paint()..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _CbeVectorFallback extends StatelessWidget {
  const _CbeVectorFallback();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFF7B2D7E),
        border: Border.all(color: const Color(0xFFF3C644), width: 2.2),
      ),
      alignment: Alignment.center,
      child: const Text(
        'CBE',
        style: TextStyle(
          color: Color(0xFFF3C644),
          fontSize: 9.5,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _GadaaBankPainter extends CustomPainter {
  const _GadaaBankPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.width * 0.46;
    canvas.save();
    canvas.clipPath(Path()..addOval(Rect.fromCircle(center: c, radius: r)));
    canvas.drawRect(Offset.zero & size, Paint()..color = const Color(0xFFB91C1C));
    canvas.drawPath(
      Path()
        ..moveTo(size.width * 0.4, size.height)
        ..lineTo(size.width, size.height * 0.45)
        ..lineTo(size.width, size.height)
        ..close(),
      Paint()..color = const Color(0xFF111111),
    );
    final white = Paint()
      ..color = Colors.white
      ..strokeWidth = 2.0;
    canvas.drawLine(
        Offset(size.width * 0.1, size.height * 0.7),
        Offset(size.width * 0.55, size.height * 0.1),
        white);
    canvas.drawLine(
        Offset(size.width * 0.28, size.height * 0.85),
        Offset(size.width * 0.78, size.height * 0.18),
        white);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _OromiaGlobePainter extends CustomPainter {
  const _OromiaGlobePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.width * 0.44;
    canvas.save();
    canvas.clipPath(Path()..addOval(Rect.fromCircle(center: c, radius: r)));
    for (int i = 0; i < 6; i++) {
      final y = size.height * (0.12 + i * 0.15);
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y - 3),
        Paint()
          ..color = i.isEven
              ? const Color(0xFF8CC63F)
              : const Color(0xFF1D4ED8)
          ..strokeWidth = 2.6,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SiketFlowerPainter extends CustomPainter {
  const _SiketFlowerPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final p = Paint()..color = _bankGreen;
    for (int i = 0; i < 5; i++) {
      final a = -math.pi / 2 + i * 2 * math.pi / 5;
      canvas.drawCircle(
        Offset(c.dx + 7.5 * math.cos(a), c.dy + 7.5 * math.sin(a)),
        5.4,
        p,
      );
    }
    canvas.drawCircle(c, 3.5, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _NeoBlocksPainter extends CustomPainter {
  const _NeoBlocksPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width * 0.28;
    const g = 2.0;
    canvas.drawRect(Rect.fromLTWH(0, size.height - s, s, s),
        Paint()..color = const Color(0xFF4F46E5));
    canvas.drawRect(Rect.fromLTWH(s + g, size.height - s, s, s),
        Paint()..color = const Color(0xFF4F46E5));
    canvas.drawRect(Rect.fromLTWH((s + g) * 2, size.height - s, s, s),
        Paint()..color = const Color(0xFF6B7280));
    canvas.drawRect(Rect.fromLTWH(s + g, size.height - 2 * s - g, s, s),
        Paint()..color = const Color(0xFF4F46E5));
    canvas.drawRect(
        Rect.fromLTWH((s + g) * 2, size.height - 2 * s - g, s, s),
        Paint()..color = const Color(0xFFFACC15));
    canvas.drawRect(
        Rect.fromLTWH((s + g) * 2, size.height - 3 * s - 2 * g, s, s),
        Paint()..color = const Color(0xFF4F46E5));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
