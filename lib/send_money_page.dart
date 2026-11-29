import 'dart:math';
import 'package:flutter/material.dart';

class _RecentContact {
  final String name;
  final String phone;
  const _RecentContact({required this.name, required this.phone});
}

// Step 1: Send Money to Individual (Exact Telebirr Layout with Banner, +251, Recent)
class SendMoneyPage extends StatefulWidget {
  const SendMoneyPage({super.key});

  @override
  State<SendMoneyPage> createState() => _SendMoneyPageState();
}

class _SendMoneyPageState extends State<SendMoneyPage> {
  final TextEditingController _phoneController =
      TextEditingController(text: '+251');

  static final List<_RecentContact> _recentContacts = [
    const _RecentContact(name: 'Tekalgn', phone: '251911234567'),
    const _RecentContact(name: 'Dejene', phone: '251912345678'),
    const _RecentContact(name: 'DANEAL', phone: '251913456789'),
    const _RecentContact(name: 'Melikamu', phone: '251914567890'),
    const _RecentContact(name: 'LEYLA', phone: '251915678901'),
  ];

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  bool get _canProceed {
    final text = _phoneController.text.trim();
    if (text.isEmpty || text == '+251' || text == '+') return false;
    return true;
  }

  void _goToAmountPage({String? presetName, String? presetPhone}) {
    final rawPhone = (presetPhone ?? _phoneController.text).trim();
    if (rawPhone.isEmpty) return;

    // Format +2519... cleanly as 2519... on the next screen like real Telebirr
    final displayPhone =
        rawPhone.startsWith('+') ? rawPhone.substring(1).replaceAll(' ', '') : rawPhone;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => _SendMoneyAmountPage(
          receiverPhone: displayPhone,
          initialName: presetName ?? '',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top Ad Banner
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                'images/banner-1.jpg',
                width: double.infinity,
                height: 118,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 118,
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
            ),
            const SizedBox(height: 8),

            // 2 Carousel Indicator Dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border:
                        Border.all(color: const Color(0xFF8CC63F), width: 1.2),
                    color: Colors.transparent,
                  ),
                ),
                const SizedBox(width: 6),
                Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF8CC63F),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // White Input Card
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
                        borderSide: const BorderSide(
                            color: Color(0xFF8CC63F), width: 1.5),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                            color: Color(0xFF8CC63F), width: 1.8),
                      ),
                      suffixIcon: const Padding(
                        padding: EdgeInsets.only(right: 8),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.qr_code_scanner,
                                color: Color(0xFF8CC63F), size: 22),
                            SizedBox(width: 12),
                            Icon(Icons.contact_phone_outlined,
                                color: Color(0xFF8CC63F), size: 22),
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
            const SizedBox(height: 22),

            // Recent Header + Trash Icon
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

            // Recent Contacts List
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
                      leading: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF7C91E),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.person,
                          color: Colors.white,
                          size: 28,
                        ),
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

// Step 2: Amount Screen with Invisible Editable Name Above Phone Number
class _SendMoneyAmountPage extends StatefulWidget {
  final String receiverPhone;
  final String initialName;

  const _SendMoneyAmountPage({
    required this.receiverPhone,
    this.initialName = '',
  });

  @override
  State<_SendMoneyAmountPage> createState() => _SendMoneyAmountPageState();
}

class _SendMoneyAmountPageState extends State<_SendMoneyAmountPage> {
  late final TextEditingController _nameController;
  final TextEditingController _noteController = TextEditingController();
  final FocusNode _nameFocusNode = FocusNode();
  final FocusNode _noteFocusNode = FocusNode();

  String _amount = '';

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName);
    _nameFocusNode.addListener(_onFocusChange);
    _noteFocusNode.addListener(_onFocusChange);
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

  void _showPinDialog() {
    if (_amount.isEmpty || double.tryParse(_amount) == null) return;
    FocusScope.of(context).unfocus();
    final formattedAmount = double.parse(_amount).toStringAsFixed(2);
    String pin = '';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            void tapPin(String v) {
              if (pin.length < 6) {
                setModalState(() => pin += v);
              }
              if (pin.length == 6) {
                Future.delayed(const Duration(milliseconds: 200), () {
                  if (!mounted) return;
                  Navigator.pop(ctx);
                  final typedName = _nameController.text.trim();
                  Navigator.pushReplacement(
                    this.context,
                    MaterialPageRoute(
                      builder: (_) => ReceiptPage(
                        receiverName: typedName.isEmpty
                            ? widget.receiverPhone
                            : typedName,
                        amount: formattedAmount,
                      ),
                    ),
                  );
                });
              }
            }

            void backPin() {
              if (pin.isNotEmpty) {
                setModalState(() => pin = pin.substring(0, pin.length - 1));
              }
            }

            Widget pinKey(String v) {
              return Expanded(
                child: InkWell(
                  onTap: () => tapPin(v),
                  child: Container(
                    height: 58,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border:
                          Border.all(color: Colors.grey.shade200, width: 0.5),
                    ),
                    child: Text(
                      v,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ),
              );
            }

            return Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 22),
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 26),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Align(
                        alignment: Alignment.topLeft,
                        child: GestureDetector(
                          onTap: () => Navigator.pop(ctx),
                          child: const Icon(Icons.close,
                              color: Colors.black45, size: 22),
                        ),
                      ),
                      const Text(
                        'Enter PIN',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 12),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: formattedAmount,
                              style: const TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.w500,
                                color: Colors.black87,
                              ),
                            ),
                            const TextSpan(
                              text: '  ETB',
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w400,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 22),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: List.generate(6, (i) {
                          final filled = i < pin.length;
                          return Container(
                            width: 40,
                            height: 40,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF0F2F0),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: filled
                                ? Container(
                                    width: 10,
                                    height: 10,
                                    decoration: const BoxDecoration(
                                      color: Colors.black87,
                                      shape: BoxShape.circle,
                                    ),
                                  )
                                : null,
                          );
                        }),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 50),
                Container(
                  color: Colors.white,
                  child: Column(
                    children: [
                      Row(children: [pinKey('1'), pinKey('2'), pinKey('3')]),
                      Row(children: [pinKey('4'), pinKey('5'), pinKey('6')]),
                      Row(children: [pinKey('7'), pinKey('8'), pinKey('9')]),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 58,
                              color: const Color(0xFFF5F5F5),
                            ),
                          ),
                          pinKey('0'),
                          Expanded(
                            child: InkWell(
                              onTap: backPin,
                              child: Container(
                                height: 58,
                                color: const Color(0xFFF5F5F5),
                                alignment: Alignment.center,
                                child: const Icon(Icons.backspace_outlined,
                                    color: Colors.black54, size: 22),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _keypadButton(String text) {
    return Expanded(
      child: InkWell(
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
              fontSize: 22,
              fontWeight: FontWeight.w400,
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
          // Yellow/White Avatar + Completely Invisible Editable Name + Entered Phone
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF7C91E),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child:
                      const Icon(Icons.person, color: Colors.white, size: 32),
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
                        onSubmitted: (_) => FocusScope.of(context).unfocus(),
                        cursorColor: const Color(0xFF8CC63F),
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

          // Amount White Card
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
                              fontSize: 30,
                              fontWeight: FontWeight.w400,
                              color: Colors.black87,
                            ),
                          ),
                        if (!_isSystemKeyboardActive)
                          Container(
                            width: 2,
                            height: 32,
                            margin: const EdgeInsets.only(left: 1),
                            color: const Color(0xFF8CC63F),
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
                            style:
                                TextStyle(fontSize: 13.5, color: Colors.black38),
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

          // Custom Telebirr Numeric Keypad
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
                        child: InkWell(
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
                                child: InkWell(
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
                                        fontSize: 22,
                                        fontWeight: FontWeight.w400,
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
                        child: InkWell(
                          onTap: canSubmit ? _showPinDialog : null,
                          child: Container(
                            height: 180,
                            margin: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              color: canSubmit
                                  ? const Color(0xFF8CC63F)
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

// Step 3: Exact Telebirr Receipt Page
class ReceiptPage extends StatelessWidget {
  final String receiverName;
  final String amount;

  const ReceiptPage({
    super.key,
    required this.receiverName,
    required this.amount,
  });

  // 10-character Transaction Number starting with DKB, DET, or DAB
  String _generateTransactionNumber() {
    const prefixes = ['DKB', 'DET', 'DAB'];
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final rand = Random();
    final prefix = prefixes[rand.nextInt(prefixes.length)];
    final rest =
        List.generate(7, (_) => chars[rand.nextInt(chars.length)]).join();
    return '$prefix$rest';
  }

  void _showQrDialog(BuildContext context, String txNumber) {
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
              txNumber,
              style: const TextStyle(fontSize: 13, color: Colors.black54),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Close',
              style: TextStyle(color: Color(0xFF8CC63F)),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final timeStr =
        '${now.year}/${now.month.toString().padLeft(2, '0')}/${now.day.toString().padLeft(2, '0')} '
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}';
    final txNumber = _generateTransactionNumber();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          child: Column(
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.save_alt,
                          color: Color(0xFF8CC63F), size: 20),
                      SizedBox(width: 6),
                      Text(
                        'Download',
                        style: TextStyle(
                          fontSize: 14.5,
                          color: Color(0xFF8CC63F),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(Icons.share_outlined,
                          color: Color(0xFF8CC63F), size: 20),
                      SizedBox(width: 6),
                      Text(
                        'Share',
                        style: TextStyle(
                          fontSize: 14.5,
                          color: Color(0xFF8CC63F),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Container(
                width: 54,
                height: 54,
                decoration: const BoxDecoration(
                  color: Color(0xFF8CC63F),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, color: Colors.white, size: 32),
              ),
              const SizedBox(height: 10),
              const Text(
                'Successful',
                style: TextStyle(
                  fontSize: 15.5,
                  color: Color(0xFF8CC63F),
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 52),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    '-$amount',
                    style: const TextStyle(
                      fontSize: 35,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF1A1A1A),
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Text(
                    '(ETB)',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF4A4A4A),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 36),
              const Divider(color: Color(0xFFECECEC), height: 1, thickness: 1),
              const SizedBox(height: 8),
              _row('Transaction Time:', timeStr),
              _row('Transaction Type:', 'Transfer Money'),
              _row('Transaction To:', receiverName),
              _row('Transaction Number:', txNumber),
              const SizedBox(height: 6),
              Align(
                alignment: Alignment.centerRight,
                child: InkWell(
                  onTap: () => _showQrDialog(context, txNumber),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.qr_code_2,
                            color: Color(0xFF8CC63F), size: 22),
                        SizedBox(width: 5),
                        Text(
                          'QR Code',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF8CC63F),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'images/banner-1.jpg',
                  width: double.infinity,
                  height: 118,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const SizedBox(height: 118),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: const Color(0xFF8CC63F), width: 1.5),
                      color: const Color(0xFF8CC63F),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: const Color(0xFF8CC63F), width: 1.2),
                      color: Colors.transparent,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 44),
              SizedBox(
                width: 195,
                height: 44,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF8CC63F),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  },
                  child: const Text(
                    'Finished',
                    style: TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),
            ],
          ),
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 13.5,
              color: Color(0xFF757575),
              fontWeight: FontWeight.w400,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13.5,
              color: Color(0xFF222222),
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
