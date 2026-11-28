import 'dart:async';
import 'package:flutter/material.dart';
import 'package:telebirrbybr7/colors.dart';
import 'package:telebirrbybr7/screens/main_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'telebirr SuperApp',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: mainColor,
          primary: mainColor,
        ),
        useMaterial3: true,
      ),
      home: const TelebirrSplashScreen(),
    );
  }
}

// 1. Splash Screen (መክፈቻ ገጽ)
class TelebirrSplashScreen extends StatefulWidget {
  const TelebirrSplashScreen({super.key});

  @override
  State<TelebirrSplashScreen> createState() => _TelebirrSplashScreenState();
}

class _TelebirrSplashScreenState extends State<TelebirrSplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const TelebirrLoginPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF88C440),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  )
                ],
              ),
              child: const Icon(Icons.account_balance_wallet_outlined,
                  size: 80, color: Color(0xFF0084D6)),
            ),
            const SizedBox(height: 20),
            const Text(
              'telebirr',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const Text(
              'SuperApp',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w500,
                color: Color(0xFFFFC107),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 2. Login Page
class TelebirrLoginPage extends StatefulWidget {
  const TelebirrLoginPage({super.key});

  @override
  State<TelebirrLoginPage> createState() => _TelebirrLoginPageState();
}

class _TelebirrLoginPageState extends State<TelebirrLoginPage> {
  // ስልክ ቁጥሩን ቋሚ አድርገነዋል
  final TextEditingController _phoneController =
      TextEditingController(text: '+251968202653');

  static const Color telebirrGreen = Color(0xFF88C440);
  static const Color telebirrBlue = Color(0xFF0084D6);

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _goToPinPage() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const TelebirrPinPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7FAF5),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.public, color: telebirrGreen, size: 28),
                      SizedBox(width: 6),
                      Text(
                        'ethio telecom',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: const [
                      Icon(Icons.account_balance_wallet_outlined,
                          color: telebirrBlue, size: 24),
                      SizedBox(width: 4),
                      Text(
                        'telebirr',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: telebirrGreen,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Align(
                alignment: Alignment.centerRight,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Text(
                      'English',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(Icons.arrow_drop_down, color: Colors.black87),
                  ],
                ),
              ),
              const SizedBox(height: 60),
              const Text(
                'Welcome to telebirr SuperApp!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: telebirrBlue,
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'All-in-One',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: telebirrBlue,
                ),
              ),
              const SizedBox(height: 22),
              Column(
                children: [
                  const Text(
                    'Login',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    width: 64,
                    height: 3,
                    color: telebirrGreen,
                  ),
                ],
              ),
              const SizedBox(height: 34),
              const Text(
                'Mobile Number',
                style: TextStyle(
                  fontSize: 14.5,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                readOnly: true, // ስልክ ቁጥሩ እንዳይቀየር ቋሚ አድርገነዋል
                style: const TextStyle(fontSize: 15.5, color: Colors.black87),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFFF0F2F0),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 14,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide:
                        const BorderSide(color: telebirrGreen, width: 1.5),
                  ),
                ),
              ),
              const SizedBox(height: 34),
              SizedBox(
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: telebirrBlue,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: _goToPinPage,
                  child: const Text(
                    'Next',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    "Don't have an account?  ",
                    style: TextStyle(fontSize: 13.5, color: Colors.black87),
                  ),
                  Text(
                    'Create New Account',
                    style: TextStyle(
                      fontSize: 13.5,
                      color: telebirrGreen,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 26),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  Text(
                    'teleHub',
                    style: TextStyle(
                      fontSize: 15,
                      color: telebirrGreen,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    'Help',
                    style: TextStyle(
                      fontSize: 15,
                      color: telebirrGreen,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              const Text(
                'Terms and Conditions',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: telebirrGreen,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                '@2026 Ethio telecom. All rights reserved 1.3.3\nversion',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12.5,
                  color: Colors.black38,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}

// 3. Enter PIN Page (ሙሉ ስክሪን የPIN ገጽ)
class TelebirrPinPage extends StatefulWidget {
  const TelebirrPinPage({super.key});

  @override
  State<TelebirrPinPage> createState() => _TelebirrPinPageState();
}

class _TelebirrPinPageState extends State<TelebirrPinPage> {
  String _pin = '';

  void _onKeyTap(String value) {
    if (_pin.length < 6) {
      setState(() {
        _pin += value;
      });
    }

    // ባለ 6 አሃዝ ሲሞላ በቀጥታ ወደ ዋናው ገጽ (MainScreen) ይወስደዋል
    if (_pin.length == 6) {
      Timer(const Duration(milliseconds: 300), () {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const MainScreen()),
          (route) => false,
        );
      });
    }
  }

  void _onBackspace() {
    if (_pin.isNotEmpty) {
      setState(() {
        _pin = _pin.substring(0, _pin.length - 1);
      });
    }
  }

  Widget _buildKey(String value) {
    return Expanded(
      child: InkWell(
        onTap: () => _onKeyTap(value),
        child: Container(
          height: 80,
          alignment: Alignment.center,
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.normal,
              color: Colors.black87,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7FAF5),
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: IconButton(
                  icon: const Icon(Icons.close, color: Colors.black54, size: 28),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'Enter PIN',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w400,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(6, (index) {
                final isFilled = index < _pin.length;
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isFilled ? const Color(0xFF88C440) : Colors.transparent,
                    border: Border.all(
                      color: isFilled ? const Color(0xFF88C440) : Colors.black26,
                      width: 1.5,
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 16),
            const Text(
              'Forgot PIN',
              style: TextStyle(
                color: Colors.black54,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const Spacer(),
            // የቁጥር መጫኛ ሰሌዳ
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                children: [
                  Row(
                    children: [_buildKey('1'), _buildKey('2'), _buildKey('3')],
                  ),
                  Row(
                    children: [_buildKey('4'), _buildKey('5'), _buildKey('6')],
                  ),
                  Row(
                    children: [_buildKey('7'), _buildKey('8'), _buildKey('9')],
                  ),
                  Row(
                    children: [
                      const Expanded(child: SizedBox()),
                      _buildKey('0'),
                      Expanded(
                        child: InkWell(
                          onTap: _onBackspace,
                          child: Container(
                            height: 80,
                            alignment: Alignment.center,
                            child: const Icon(Icons.backspace_outlined,
                                size: 24, color: Colors.black87),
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
      ),
    );
  }
}
