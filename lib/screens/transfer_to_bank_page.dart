import 'dart:math' as math;
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:telebirrbybr7/screens/other_tabs.dart';
import 'package:telebirrbybr7/send_money_page.dart';
import 'package:telebirrbybr7/widgets/transaction%20detail.dart';

const Color _bankGreen = Color(0xFF8CC63F);
const Color _bankBlue = Color(0xFF0084D6);
const Color _bankPurple = Color(0xFF9B47DF);
const Color _bankBg = Color(0xFFF5F6F7);
const Color _bankDark = Color(0xFF1A1D21);

const MethodChannel _bankNotifyChannel =
    MethodChannel('telebirr_127_notification');

final math.Random _bankSmsRand = math.Random();
double? _lastBankSmsBalance;

double _nextBankSmsBalance() {
  for (int i = 0; i < 20; i++) {
    final int wholeBirr = 500 + _bankSmsRand.nextInt(1801);
    final int cents = wholeBirr == 2300
        ? _bankSmsRand.nextInt(77)
        : _bankSmsRand.nextInt(100);
    final double val = wholeBirr + (cents / 100.0);
    if (_lastBankSmsBalance == null ||
        (val - _lastBankSmsBalance!).abs() >= 1.0) {
      _lastBankSmsBalance = val;
      return val;
    }
  }
  _lastBankSmsBalance = 1485.76;
  return _lastBankSmsBalance!;
}

// Transfer-to-Bank Service Fee (101-500 = 3.00 ETB exact; other tiers standard estimates)
double calculateBankTransferServiceFee(double amount) {
  if (amount <= 0) return 0.0;
  if (amount <= 100) return 1.00;
  if (amount <= 500) return 3.00;
  if (amount <= 1500) return 6.00;
  if (amount <= 5000) return 9.00;
  if (amount <= 10000) return 12.00;
  if (amount <= 25000) return 15.00;
  return 20.00;
}

String _generateTelebirrBankTxNumber() {
  const prefixes = ['DLA', 'DKB', 'DET', 'DAB', 'DKU', 'DLE'];
  const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  final rand = math.Random();
  final prefix = prefixes[rand.nextInt(prefixes.length)];
  final rest =
      List.generate(7, (_) => chars[rand.nextInt(chars.length)]).join();
  return '$prefix$rest';
}

String _generateBankFtReference(DateTime timestamp) {
  const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  final rand = math.Random();
  final yy = (timestamp.year % 100).toString().padLeft(2, '0');
  final dayOfYear = timestamp
      .difference(DateTime(timestamp.year, 1, 1))
      .inDays +
      1;
  final ddd = dayOfYear.toString().padLeft(3, '0');
  final tail =
      List.generate(5, (_) => chars[rand.nextInt(chars.length)]).join();
  return 'FT$yy$ddd$tail';
}

Future<void> _requestBankNotifPermission() async {
  try {
    await _bankNotifyChannel.invokeMethod('requestPermission');
  } catch (_) {}
}

// Exact Real Telebirr-to-Bank 127 SMS Format (Matches Screenshot)
Future<void> _trigger127BankTransferNotification({
  required String bankName,
  required String accountNumber,
  required double originalAmount,
  required double serviceFee,
  required String txNumber,
  required String bankTxNumber,
  required DateTime timestamp,
}) async {
  final feeExclVat = double.parse((serviceFee / 1.15).toStringAsFixed(2));
  final vatAmount = double.parse((serviceFee - feeExclVat).toStringAsFixed(2));
  final smsBalance = _nextBankSmsBalance();

  final smsDate =
      '${timestamp.day.toString().padLeft(2, '0')}/${timestamp.month.toString().padLeft(2, '0')}/${timestamp.year} '
      '${timestamp.hour.toString().padLeft(2, '0')}:${timestamp.minute.toString().padLeft(2, '0')}:${timestamp.second.toString().padLeft(2, '0')}';

  final body = 'Dear Natnael\n'
      'You have transferred ETB ${originalAmount.toStringAsFixed(2)} '
      'successfully from your telebirr account 251968202653 '
      'to $bankName account number $accountNumber on $smsDate. '
      'Your telebirr transaction number is $txNumber '
      'and your bank transaction number is $bankTxNumber. '
      'The service fee is  ETB ${feeExclVat.toStringAsFixed(2)} '
      'and  15% VAT on the service fee is ETB ${vatAmount.toStringAsFixed(2)}. '
      'Your current balance is ETB ${smsBalance.toStringAsFixed(2)}. '
      'To download your payment information please click this link: '
      'https://transactioninfo.ethiotelecom.et/receipt/$txNumber\n'
      'Thank you for using telebirr\n'
      'Ethio telecom';

  try {
    await _bankNotifyChannel.invokeMethod('show127Notification', {
      'title': '127',
      'body': body,
    });
  } catch (_) {}
}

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
  void initState() {
    super.initState();
    _requestBankNotifPermission();
  }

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
                      fit: BoxFit.cover,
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

// ============================================================================
// STEP 2: EXACT REAL TELEBIRR TRANSFER TO BANK AMOUNT PAGE (Images 1 & 2)
// ============================================================================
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
  late final TextEditingController _holderNameCtrl;
  final TextEditingController _noteCtrl = TextEditingController();
  final FocusNode _nameFocusNode = FocusNode();
  final FocusNode _noteFocusNode = FocusNode();

  late final double _availableBalance;
  String _amount = '';
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    final acc = widget.accountNumber.trim();
    final defaultName =
        acc == '1000405072762' ? 'Mr Natnael Feyera Ararso' : 'Account Holder';
    _holderNameCtrl = TextEditingController(text: defaultName);
    _nameFocusNode.addListener(_onFocusChange);
    _noteFocusNode.addListener(_onFocusChange);

    final rand = math.Random();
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
    _holderNameCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  bool get _isSystemKeyboardActive =>
      _nameFocusNode.hasFocus || _noteFocusNode.hasFocus;

  void _onKeyTap(String val) {
    setState(() {
      if (val == '.' && _amount.contains('.')) return;
      if (_amount.length >= 10) return;
      _amount += val;
    });
  }

  void _onBackspace() {
    if (_amount.isNotEmpty) {
      setState(() => _amount = _amount.substring(0, _amount.length - 1));
    }
  }

  Future<void> _onTransferPressed() async {
    if (_isProcessing) return;
    final parsed = double.tryParse(_amount);
    if (parsed == null || parsed <= 0) return;

    _isProcessing = true;
    FocusScope.of(context).unfocus();

    await showTelebirrLoadingDialog(context, milliseconds: 750);
    _isProcessing = false;
    if (!mounted) return;
    _showBankConfirmSheet(parsed);
  }

  // Exact Real Telebirr "Transfer To Bank" Confirmation Bottom Sheet (Image 2)
  void _showBankConfirmSheet(double originalAmount) {
    final serviceFee = calculateBankTransferServiceFee(originalAmount);
    final totalAmount = originalAmount + serviceFee;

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
                const Text(
                  'Transfer To Bank',
                  style: TextStyle(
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
                            '${formatEtbAmount(originalAmount)}ETB',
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
                          const _BankConfirmWalletIcon(),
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
                            color: _bankGreen,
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
                      backgroundColor: _bankGreen,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(ctx);
                      _showBankPinOverlay(
                        originalAmount: originalAmount,
                        serviceFee: serviceFee,
                        totalAmount: totalAmount,
                      );
                    },
                    child: const Text(
                      'Transfer',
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
        );
      },
    );
  }

  void _showBankPinOverlay({
    required double originalAmount,
    required double serviceFee,
    required double totalAmount,
  }) {
    String pin = '';
    bool submitted = false;
    final formattedTotal = formatEtbAmount(totalAmount);
    final formattedFee = formatEtbAmount(serviceFee);
    final holderName = _holderNameCtrl.text.trim().isEmpty
        ? widget.bank.name
        : _holderNameCtrl.text.trim();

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
                  await showTelebirrLoadingDialog(this.context,
                      milliseconds: 850);
                  if (!mounted) return;

                  final txNow = DateTime.now();
                  final txNumber = _generateTelebirrBankTxNumber();
                  final bankTxNumber = _generateBankFtReference(txNow);

                  TelebirrTxStore.instance.addTransaction(
                    TelebirrTxRecord(
                      txNumber: txNumber,
                      txType: 'Transfer to Bank',
                      partyName: holderName,
                      partyPhone: widget.accountNumber,
                      amount: totalAmount,
                      serviceFee: serviceFee,
                      isCredit: false,
                      timestamp: txNow,
                    ),
                  );

                  Future.delayed(const Duration(milliseconds: 450), () {
                    _trigger127BankTransferNotification(
                      bankName: widget.bank.name,
                      accountNumber: widget.accountNumber,
                      originalAmount: originalAmount,
                      serviceFee: serviceFee,
                      txNumber: txNumber,
                      bankTxNumber: bankTxNumber,
                      timestamp: txNow,
                    );
                  });

                  Navigator.pushReplacement(
                    this.context,
                    MaterialPageRoute(
                      builder: (_) => ReceiptPage(
                        receiverName: holderName,
                        amount: formattedTotal,
                        serviceFee: formattedFee,
                        txNumber: txNumber,
                        timestamp: txNow,
                        txType: 'Transfer to Bank',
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
    final bool isCbe = widget.bank.logoKey == 'cbe';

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
      body: Column(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              behavior: HitTestBehavior.translucent,
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Unified Bank Card: Purple Header + White Amount Body
                    Container(
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Purple Header Banner with CBE Logo / Bank Icon
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 18,
                            ),
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Color(0xFF9F4AE2), _bankPurple],
                              ),
                            ),
                            child: Row(
                              children: [
                                if (isCbe)
                                  Container(
                                    width: 42,
                                    height: 42,
                                    padding: const EdgeInsets.all(2),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.95),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Image.asset(
                                      'images/cbe.png',
                                      fit: BoxFit.contain,
                                      filterQuality: FilterQuality.high,
                                      errorBuilder: (_, __, ___) =>
                                          const _CbeVectorFallback(),
                                    ),
                                  )
                                else
                                  Container(
                                    width: 42,
                                    height: 42,
                                    decoration: const BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                    ),
                                    alignment: Alignment.center,
                                    child: SizedBox(
                                      width: 28,
                                      height: 28,
                                      child: FittedBox(
                                        fit: BoxFit.contain,
                                        child: _BankLogoWidget(
                                          logoKey: widget.bank.logoKey,
                                        ),
                                      ),
                                    ),
                                  ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      TextField(
                                        controller: _holderNameCtrl,
                                        focusNode: _nameFocusNode,
                                        textCapitalization:
                                            TextCapitalization.words,
                                        textInputAction: TextInputAction.done,
                                        onSubmitted: (_) =>
                                            FocusScope.of(context).unfocus(),
                                        cursorColor: Colors.white,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 16.5,
                                          fontWeight: FontWeight.w700,
                                        ),
                                        decoration: const InputDecoration(
                                          isDense: true,
                                          contentPadding: EdgeInsets.zero,
                                          border: InputBorder.none,
                                          hintText: 'Account Holder Name',
                                          hintStyle: TextStyle(
                                            color: Colors.white70,
                                            fontSize: 15.5,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        '${widget.bank.name} (${widget.accountNumber})',
                                        style: TextStyle(
                                          color: Colors.white.withOpacity(0.88),
                                          fontSize: 13.0,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Amount Input Area
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Amount',
                                  style: TextStyle(
                                    fontSize: 14.5,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 18),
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
                                        color: _bankGreen,
                                      ),
                                    const Spacer(),
                                    Container(
                                      padding: const EdgeInsets.only(left: 12),
                                      decoration: BoxDecoration(
                                        border: Border(
                                          left: BorderSide(
                                              color: Colors.grey.shade200),
                                        ),
                                      ),
                                      child: const Text(
                                        '(ETB)',
                                        style: TextStyle(
                                          fontSize: 13.5,
                                          color: Colors.black38,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const Divider(
                                  height: 26,
                                  color: Color(0xFFEEEEEE),
                                ),
                                Text(
                                  'Balance: ${formatEtbAmount(_availableBalance)}(ETB)',
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    color: Color(0xFF4B5563),
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: TextField(
                        controller: _noteCtrl,
                        focusNode: _noteFocusNode,
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => FocusScope.of(context).unfocus(),
                        style: const TextStyle(
                          fontSize: 14,
                          color: _bankDark,
                        ),
                        decoration: const InputDecoration(
                          hintText: 'Add notes(optional)',
                          hintStyle: TextStyle(
                            color: _bankGreen,
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Custom Telebirr Numeric Keypad with "Transfer" Button
          if (!_isSystemKeyboardActive)
            Container(
              color: const Color(0xFFF5F6F5),
              padding: const EdgeInsets.fromLTRB(6, 4, 6, 8),
              child: SafeArea(
                top: false,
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
                            onTap: canSubmit ? _onTransferPressed : null,
                            child: Container(
                              height: 180,
                              margin: const EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                color: canSubmit
                                    ? _bankGreen
                                    : const Color(0xFFDCEAD0),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              alignment: Alignment.center,
                              child: const Text(
                                'Transfer',
                                style: TextStyle(
                                  fontSize: 16.5,
                                  fontWeight: FontWeight.w600,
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
            ),
        ],
      ),
    );
  }
}

class _BankConfirmWalletIcon extends StatelessWidget {
  const _BankConfirmWalletIcon();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 26,
      height: 24,
      child: CustomPaint(painter: _BankConfirmWalletPainter()),
    );
  }
}

class _BankConfirmWalletPainter extends CustomPainter {
  const _BankConfirmWalletPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTRB(w * 0.44, h * 0.08, w * 0.84, h * 0.34),
        topLeft: const Radius.circular(3.0),
        topRight: const Radius.circular(3.0),
      ),
      Paint()..color = const Color(0xFFF6C618),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(w * 0.06, h * 0.24, w * 0.92, h * 0.92),
        const Radius.circular(3.8),
      ),
      Paint()..color = _bankGreen,
    );
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTRB(w * 0.62, h * 0.45, w * 0.94, h * 0.71),
        topLeft: const Radius.circular(4.5),
        bottomLeft: const Radius.circular(4.5),
        topRight: const Radius.circular(2.5),
        bottomRight: const Radius.circular(2.5),
      ),
      Paint()..color = const Color(0xFF7CB732),
    );
    canvas.drawCircle(
      Offset(w * 0.76, h * 0.58),
      w * 0.08,
      Paint()..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ============================================================================
// NO RECORD ILLUSTRATION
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

    final backCard = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.14, h * 0.04, w * 0.84, h * 0.84),
      const Radius.circular(8),
    );
    canvas.drawRRect(backCard, Paint()..color = const Color(0xFF70AC2E));

    final frontCard = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.07, h * 0.04, w * 0.76, h * 0.84),
      const Radius.circular(8),
    );
    canvas.drawRRect(frontCard, Paint()..color = _bankGreen);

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

    final badgeC = Offset(w * 0.73, h * 0.71);
    final badgeR = w * 0.22;
    canvas.drawCircle(badgeC, badgeR, Paint()..color = const Color(0xFFF9CA24));

    final facePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(Offset(badgeC.dx - 10, badgeC.dy - 6),
        Offset(badgeC.dx - 4, badgeC.dy), facePaint);
    canvas.drawLine(Offset(badgeC.dx - 4, badgeC.dy - 6),
        Offset(badgeC.dx - 10, badgeC.dy), facePaint);

    canvas.drawLine(Offset(badgeC.dx + 4, badgeC.dy - 6),
        Offset(badgeC.dx + 10, badgeC.dy), facePaint);
    canvas.drawLine(Offset(badgeC.dx + 10, badgeC.dy - 6),
        Offset(badgeC.dx + 4, badgeC.dy), facePaint);

    canvas.drawLine(Offset(badgeC.dx - 6, badgeC.dy + 6),
        Offset(badgeC.dx + 6, badgeC.dy + 6), facePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ============================================================================
// BANK & MICROFINANCE LOGOS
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
      RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(2.5)),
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
