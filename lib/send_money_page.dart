import 'dart:math';
import 'package:flutter/material.dart';

class SendMoneyPage extends StatefulWidget {
  final double currentBalance;

  const SendMoneyPage({
    Key? key,
    this.currentBalance = 65846.00,
  }) : super(key: key);

  @override
  State<SendMoneyPage> createState() => _SendMoneyPageState();
}

class _SendMoneyPageState extends State<SendMoneyPage> {
  final TextEditingController _phoneController = TextEditingController();

  static const Color telebirrGreen = Color(0xFF88C440);
  static const Color telebirrBlue = Color(0xFF0084D6);

  final List> _recentContacts = [
    {'name': 'Tekalgn', 'phone': '+251913834355'},
    {'name': 'Dejene', 'phone': '+251911223344'},
    {'name': 'DANEAL', 'phone': '+251922334455'},
    {'name': 'Melikamu', 'phone': '+251933445566'},
    {'name': 'LEYLA', 'phone': '+251944556677'},
  ];

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _goToAmountPage(String name, String phone) async {
    final sentAmount = await Navigator.push<double>(
      context,
      MaterialPageRoute(
        builder: (_) => SendMoneyAmountPage(
          recipientName: name,
          phoneNumber: phone,
          currentBalance: widget.currentBalance,
        ),
      ),
    );

    if (sentAmount != null && mounted) {
      Navigator.pop(context, sentAmount);
    }
  }

  void _onNextPressed() {
    final rawPhone = _phoneController.text.trim();
    if (rawPhone.length < 9) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid mobile number')),
      );
      return;
    }

    final formattedPhone = rawPhone.startsWith('+251')
        ? rawPhone
        : rawPhone.startsWith('0')
            ? '+251${rawPhone.substring(1)}'
            : '+251$rawPhone';

    final nameController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: const Text(
            'Recipient Name',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
          ),
          content: TextField(
            controller: nameController,
            autofocus: true,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(
              hintText: 'Enter recipient name',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogCtx),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: telebirrBlue,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                final name = nameController.text.trim().isEmpty
                    ? 'telebirr User'
                    : nameController.text.trim();
                Navigator.pop(dialogCtx);
                _goToAmountPage(name, formattedPhone);
              },
              child: const Text('Continue'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F6F8),
        foregroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          'Send Money to Individual',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // FAYDA Promotional Banner
            Container(
              height: 112,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF0A4B5C),
                    Color(0xFF1E7B6D),
                    Color(0xFF88C440),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text(
                          'ethio telecom  |  telebirr',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Link your telebirr\nwith FAYDA',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.badge_outlined,
                      color: Colors.white,
                      size: 36,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Banner indicator dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(
                    color: telebirrGreen,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: telebirrGreen, width: 1.2),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Mobile Number Input Card
            Container(
              padding: const EdgeInsets.all(16),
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
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: telebirrGreen, width: 1.5),
                    ),
                    child: Row(
                      children: [
                        const Text(
                          '+251',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: _phoneController,
                            keyboardType: TextInputType.phone,
                            style: const TextStyle(fontSize: 15),
                            decoration: const InputDecoration(
                              hintText: '0913834355',
                              hintStyle: TextStyle(color: Colors.black38),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                        const Icon(
                          Icons.crop_free,
                          color: telebirrGreen,
                          size: 22,
                        ),
                        const SizedBox(width: 12),
                        const Icon(
                          Icons.contact_phone_outlined,
                          color: telebirrGreen,
                          size: 22,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    height: 46,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: telebirrBlue,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: _onNextPressed,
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

            // Recent Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Recent',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() => _recentContacts.clear());
                  },
                  child: const Icon(
                    Icons.delete_outline,
                    color: Colors.grey,
                    size: 21,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Recent List Card
            if (_recentContacts.isNotEmpty)
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _recentContacts.length,
                  separatorBuilder: (_, __) => Divider(
                    height: 1,
                    indent: 64,
                    color: Colors.grey.shade200,
                  ),
                  itemBuilder: (context, index) {
                    final contact = _recentContacts[index];
                    return ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 4,
                      ),
                      leading: Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFC107),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Icon(
                          Icons.person,
                          color: Colors.white,
                          size: 26,
                        ),
                      ),
                      title: Text(
                        contact['name']!,
                        style: const TextStyle(
                          fontSize: 15,
                          color: Colors.black87,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.chevron_right,
                        color: Colors.black26,
                      ),
                      onTap: () => _goToAmountPage(
                        contact['name']!,
                        contact['phone']!,
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class SendMoneyAmountPage extends StatefulWidget {
  final String recipientName;
  final String phoneNumber;
  final double currentBalance;

  const SendMoneyAmountPage({
    Key? key,
    required this.recipientName,
    required this.phoneNumber,
    required this.currentBalance,
  }) : super(key: key);

  @override
  State<SendMoneyAmountPage> createState() => _SendMoneyAmountPageState();
}

class _SendMoneyAmountPageState extends State<SendMoneyAmountPage> {
  String _amount = '';
  final TextEditingController _noteController = TextEditingController();
  static const Color telebirrGreen = Color(0xFF88C440);

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  void _onKeyTap(String val) {
    setState(() {
      if (val == 'del') {
        if (_amount.isNotEmpty) {
          _amount = _amount.substring(0, _amount.length - 1);
        }
      } else if (val == '.') {
        if (!_amount.contains('.')) {
          _amount = _amount.isEmpty ? '0.' : '$_amount.';
        }
      } else {
        if (_amount.length < 10) _amount += val;
      }
    });
  }

  String _generateTransactionId() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final rand = Random();
    return 'C${List.generate(9, (_) => chars[rand.nextInt(chars.length)]).join()}';
  }

  String _formatNow() {
    final now = DateTime.now();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${now.year}/${two(now.month)}/${two(now.day)} ${two(now.hour)}:${two(now.minute)}:${two(now.second)}';
  }

  void _openPinDialog() {
    final parsed = double.tryParse(_amount);
    if (parsed == null || parsed <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid amount')),
      );
      return;
    }

    final TextEditingController pinController = TextEditingController();
    String errorText = '';

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogCtx) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            void submitPin() {
              if (pinController.text.length == 6) {
                Navigator.pop(dialogCtx);
                _finishTransaction(parsed);
              } else {
                setDialogState(() {
                  errorText = 'Please enter 6-digit PIN';
                });
              }
            }

            return AlertDialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              title: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(dialogCtx),
                    child: const Icon(Icons.close, size: 22),
                  ),
                  const Expanded(
                    child: Text(
                      'Enter PIN',
                      textAlign: TextAlign.center,
                      style:
                          TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                    ),
                  ),
                  const SizedBox(width: 22),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: pinController,
                    autofocus: true,
                    obscureText: true,
                    maxLength: 6,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 24,
                      letterSpacing: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    decoration: InputDecoration(
                      counterText: '',
                      hintText: '••••••',
                      hintStyle: const TextStyle(color: Colors.black26),
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                    onChanged: (val) {
                      if (errorText.isNotEmpty) {
                        setDialogState(() => errorText = '');
                      }
                    },
                  ),
                  if (errorText.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      errorText,
                      style: const TextStyle(color: Colors.red, fontSize: 12),
                    ),
                  ],
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: telebirrGreen,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: submitPin,
                      child: const Text(
                        'OK',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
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

  Future<void> _finishTransaction(double amount) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TelebirrReceiptPage(
          recipientName: widget.recipientName,
          phoneNumber: widget.phoneNumber,
          amount: amount,
          transactionId: _generateTransactionId(),
          transactionTime: _formatNow(),
          note: _noteController.text.trim(),
        ),
      ),
    );
    if (mounted) Navigator.pop(context, amount);
  }

  Widget _numBtn(String text) {
    return Expanded(
      child: InkWell(
        onTap: () => _onKeyTap(text),
        child: Container(
          height: 58,
          alignment: Alignment.center,
          child: Text(
            text,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.5,
        title: const Text(
          'Send Money',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: const Color(0xFFB57C00),
                      child: Text(
                        widget.recipientName.isNotEmpty
                            ? widget.recipientName[0].toUpperCase()
                            : 'U',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.recipientName,
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          widget.phoneNumber,
                          style:
                              const TextStyle(fontSize: 13, color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 26),
                const Text('Amount',
                    style: TextStyle(color: Colors.black87, fontSize: 14)),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _amount.isEmpty ? '0' : _amount,
                      style: const TextStyle(
                          fontSize: 28, fontWeight: FontWeight.bold),
                    ),
                    const Text('(ETB)',
                        style: TextStyle(fontSize: 15, color: Colors.grey)),
                  ],
                ),
                const Divider(height: 24),
                TextField(
                  controller: _noteController,
                  decoration: const InputDecoration(
                    hintText: 'Add notes (optional)',
                    border: InputBorder.none,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          Container(
            color: const Color(0xFFF7F7F7),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Column(
                    children: [
                      Row(children: [_numBtn('1'), _numBtn('2'), _numBtn('3')]),
                      Row(children: [_numBtn('4'), _numBtn('5'), _numBtn('6')]),
                      Row(children: [_numBtn('7'), _numBtn('8'), _numBtn('9')]),
                      Row(children: [
                        _numBtn('0'),
                        _numBtn('.'),
                        const Expanded(child: SizedBox())
                      ]),
                    ],
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      InkWell(
                        onTap: () => _onKeyTap('del'),
                        child: const SizedBox(
                          height: 58,
                          child: Center(
                              child: Icon(Icons.backspace_outlined, size: 24)),
                        ),
                      ),
                      const SizedBox(height: 8),
                      InkWell(
                        onTap: _openPinDialog,
                        child: Container(
                          height: 155,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: telebirrGreen,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'O\nK',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TelebirrReceiptPage extends StatelessWidget {
  final String recipientName;
  final String phoneNumber;
  final double amount;
  final String transactionId;
  final String transactionTime;
  final String note;

  const TelebirrReceiptPage({
    Key? key,
    required this.recipientName,
    required this.phoneNumber,
    required this.amount,
    required this.transactionId,
    required this.transactionTime,
    this.note = '',
  }) : super(key: key);

  static const Color telebirrGreen = Color(0xFF88C440);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.download_outlined,
                          color: telebirrGreen, size: 22),
                      SizedBox(width: 4),
                      Text('Download',
                          style: TextStyle(
                              color: telebirrGreen,
                              fontWeight: FontWeight.w500)),
                    ],
                  ),
                  Row(
                    children: const [
                      Icon(Icons.share_outlined,
                          color: telebirrGreen, size: 20),
                      SizedBox(width: 4),
                      Text('Share',
                          style: TextStyle(
                              color: telebirrGreen,
                              fontWeight: FontWeight.w500)),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 10),
                    const CircleAvatar(
                      radius: 28,
                      backgroundColor: telebirrGreen,
                      child: Icon(Icons.check, color: Colors.white, size: 36),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Successful',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: telebirrGreen,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: const TextStyle(color: Colors.black),
                        children: [
                          TextSpan(
                            text: '-${amount.toStringAsFixed(2)} ',
                            style: const TextStyle(
                                fontSize: 32, fontWeight: FontWeight.bold),
                          ),
                          const TextSpan(
                            text: '(ETB)',
                            style:
                                TextStyle(fontSize: 14, color: Colors.black54),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),
                    const Divider(thickness: 1),
                    const SizedBox(height: 12),
                    _row('Transaction Time:', transactionTime),
                    _row('Transaction Type:', 'Transfer Money'),
                    _row('Transaction To:', recipientName),
                    _row('Account Number:', phoneNumber),
                    _row('Transaction Number:', transactionId),
                    if (note.isNotEmpty) _row('Note:', note),
                    const SizedBox(height: 20),
                    Center(
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: CustomPaint(
                          size: const Size(125, 125),
                          painter: _SimpleQrPainter(transactionId),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'QR Code',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 8, 22, 20),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: telebirrGreen,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'Finished',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(color: Colors.black54, fontSize: 13.5)),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                  color: Colors.black87,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}

class _SimpleQrPainter extends CustomPainter {
  final String seed;
  _SimpleQrPainter(this.seed);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.black;
    const grid = 21;
    final cell = size.width / grid;
    final rand = Random(seed.hashCode);

    void drawFinder(int gx, int gy) {
      for (int y = 0; y < 7; y++) {
        for (int x = 0; x < 7; x++) {
          final isBorder = x == 0 || x == 6 || y == 0 || y == 6;
          final isCenter = x >= 2 && x <= 4 && y >= 2 && y <= 4;
          if (isBorder || isCenter) {
            canvas.drawRect(
              Rect.fromLTWH((gx + x) * cell, (gy + y) * cell, cell, cell),
              paint,
            );
          }
        }
      }
    }

    drawFinder(0, 0);
    drawFinder(grid - 7, 0);
    drawFinder(0, grid - 7);

    for (int y = 0; y < grid; y++) {
      for (int x = 0; x < grid; x++) {
        final inTopLeft = x < 8 && y < 8;
        final inTopRight = x >= grid - 8 && y < 8;
        final inBottomLeft = x < 8 && y >= grid - 8;
        if (!inTopLeft && !inTopRight && !inBottomLeft) {
          if (rand.nextBool()) {
            canvas.drawRect(
                Rect.fromLTWH(x * cell, y * cell, cell, cell), paint);
          }
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
