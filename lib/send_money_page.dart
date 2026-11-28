import 'dart:math';
import 'package:flutter/material.dart';

class SendMoneyPage extends StatefulWidget {
  const SendMoneyPage({super.key});

  @override
  State<SendMoneyPage> createState() => _SendMoneyPageState();
}

class _SendMoneyPageState extends State<SendMoneyPage> {
  final TextEditingController _nameController =
      TextEditingController(text: 'Feyera');
  final TextEditingController _phoneController =
      TextEditingController(text: '251911986565');
  final TextEditingController _noteController = TextEditingController();

  String _amount = '';

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _noteController.dispose();
    super.dispose();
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

  void _showPinDialog() {
    if (_amount.isEmpty || double.tryParse(_amount) == null) return;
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
                  Navigator.pushReplacement(
                    this.context,
                    MaterialPageRoute(
                      builder: (_) => ReceiptPage(
                        receiverName: _nameController.text.trim().isEmpty
                            ? 'Feyera'
                            : _nameController.text.trim(),
                        receiverPhone: _phoneController.text.trim(),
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
                      border: Border.all(color: Colors.grey.shade200, width: 0.5),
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
                // Center White PIN Card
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
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            const TextSpan(
                              text: '  ETB',
                              style: TextStyle(
                                fontSize: 13,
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
                // Bottom Numeric Keypad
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
              fontWeight: FontWeight.w500,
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
          // Editable Receiver Header (Name + Phone)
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
                  child: const Icon(Icons.person, color: Colors.white, size: 32),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextField(
                        controller: _nameController,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                        decoration: const InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                          border: InputBorder.none,
                          hintText: 'Receiver Name',
                        ),
                      ),
                      const SizedBox(height: 2),
                      TextField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        style: const TextStyle(
                          fontSize: 13.5,
                          color: Colors.black45,
                        ),
                        decoration: const InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                          border: InputBorder.none,
                          hintText: '2519...',
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.edit, size: 16, color: Colors.black26),
              ],
            ),
          ),

          // Amount White Card
          Expanded(
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.only(top: 6),
              padding: const EdgeInsets.all(18),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Amount',
                    style: TextStyle(fontSize: 15, color: Colors.black87),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          _amount.isEmpty ? '' : _amount,
                          style: const TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.only(left: 12),
                        decoration: BoxDecoration(
                          border: Border(
                            left: BorderSide(color: Colors.grey.shade200),
                          ),
                        ),
                        child: const Text(
                          '(ETB)',
                          style: TextStyle(fontSize: 14, color: Colors.black38),
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  TextField(
                    controller: _noteController,
                    style: const TextStyle(fontSize: 14),
                    decoration: const InputDecoration(
                      hintText: 'Add notes(optional)',
                      hintStyle: TextStyle(color: Colors.black45, fontSize: 14),
                      border: InputBorder.none,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Custom Telebirr Keypad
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
                                      fontWeight: FontWeight.w500,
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
                                ? const Color(0xFF88C440)
                                : const Color(0xFFD5E6C5),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'OK',
                            style: TextStyle(
                              fontSize: 18,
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
        ],
      ),
    );
  }
}

class ReceiptPage extends StatelessWidget {
  final String receiverName;
  final String receiverPhone;
  final String amount;

  const ReceiptPage({
    super.key,
    required this.receiverName,
    required this.receiverPhone,
    required this.amount,
  });

  String _generateTransactionNumber() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final rand = Random();
    final rest =
        List.generate(9, (_) => chars[rand.nextInt(chars.length)]).join();
    return 'D$rest';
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
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const SizedBox(height: 24),
              const Icon(Icons.check_circle,
                  color: Color(0xFF88C440), size: 64),
              const SizedBox(height: 10),
              const Text(
                'Successful',
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFF88C440),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                '-$amount (ETB)',
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 30),
              const Divider(),
              _row('Transaction Time:', timeStr),
              _row('Transaction Type:', 'Transfer Money'),
              _row('Transaction To:', receiverName),
              _row('Transaction Number:', txNumber),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF88C440),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Finished', style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.black54)),
          Text(value,
              style: const TextStyle(
                  color: Colors.black87, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
