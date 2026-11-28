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
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController =
      TextEditingController(text: '+2519');

  static const Color telebirrGreen = Color(0xFF88C440);

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _goToAmountPage() async {
    final name = _nameController.text.trim();
    final phone = _phoneController.text.trim();

    if (name.isEmpty || phone.length < 9) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter valid name and phone number')),
      );
      return;
    }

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
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Enter Recipient Details',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _nameController,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: 'Name',
                hintText: 'e.g. Abebe Kebede',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 18),
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: 'Mobile Number',
                suffixIcon: const Icon(Icons.check_circle, color: telebirrGreen),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: telebirrGreen,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: _goToAmountPage,
              child: const Text(
                'Next',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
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
