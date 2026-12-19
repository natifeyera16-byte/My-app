import 'package:flutter/material.dart';
import 'package:telebirrbybr7/main.dart';

const Color _tbGreen = Color(0xFF8BC53F);
const Color _tbBlue = Color(0xFF0086D4);
const Color _tbBg = Color(0xFFF5F6F8);
const Color _tbDark = Color(0xFF222222);
const Color _tbMuted = Color(0xFF7A7E85);
const Color _zemenDark = Color(0xFF0B3B2B);

class _SessionFlags {
  static bool faydaPopupDismissedForever = false;
  static bool faydaPopupShownOnce = false;
  static bool zemenTermsAgreed = false;
  static String language = 'English';
  static bool accessOnWifi = true;
}

// ============================================================================
// 1. REAL TELEBIRR FAYDA POPUP ON HOME OPEN
// ============================================================================
void showFaydaHomePopup(BuildContext context) {
  if (_SessionFlags.faydaPopupDismissedForever ||
      _SessionFlags.faydaPopupShownOnce) {
    return;
  }
  _SessionFlags.faydaPopupShownOnce = true;

  bool doNotShowAgain = false;

  showDialog(
    context: context,
    barrierDismissible: true,
    barrierColor: Colors.black.withOpacity(0.55),
    builder: (ctx) {
      return StatefulBuilder(
        builder: (ctx, setModalState) {
          return Dialog(
            backgroundColor: Colors.transparent,
            elevation: 0,
            insetPadding: const EdgeInsets.symmetric(horizontal: 26),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(ctx);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const UpgradeLevelScreen(),
                      ),
                    );
                  },
                  child: Container(
                    width: double.infinity,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFF0D4C6A),
                          Color(0xFF1A6B82),
                          Color(0xFF8BC53F),
                        ],
                        stops: [0.0, 0.56, 1.0],
                      ),
                    ),
                    padding: const EdgeInsets.fromLTRB(14, 14, 14, 18),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Image.asset(
                              'images/ethio.png',
                              height: 18,
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => const Text(
                                'ethio telecom',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Image.asset(
                              'images/telebirr.png',
                              height: 18,
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => const Text(
                                'telebirr',
                                style: TextStyle(
                                  color: Color(0xFFB5EC67),
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const Text(
                              'National ID',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          "If you haven't linked your telebirr\naccount with your Fayda ID,",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15.5,
                            fontWeight: FontWeight.w700,
                            height: 1.28,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF194B5F),
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.42),
                            ),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.touch_app_rounded,
                                color: Color(0xFFD6F487),
                                size: 17,
                              ),
                              SizedBox(width: 6),
                              Text(
                                'click here to link it now!',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            'images/banner-1.jpg',
                            height: 126,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              height: 120,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: const Color(0xFF0A3248),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              alignment: Alignment.center,
                              child: const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.verified_user_outlined,
                                    color: Color(0xFFB5EC67),
                                    size: 38,
                                  ),
                                  SizedBox(height: 6),
                                  Text(
                                    'Link your telebirr with FAYDA',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 12.5,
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
                ),
                const SizedBox(height: 14),
                GestureDetector(
                  onTap: () {
                    _SessionFlags.faydaPopupDismissedForever = doNotShowAgain;
                    Navigator.pop(ctx);
                  },
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withOpacity(0.32),
                      border: Border.all(color: Colors.white, width: 1.6),
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 21,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                GestureDetector(
                  onTap: () =>
                      setModalState(() => doNotShowAgain = !doNotShowAgain),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: doNotShowAgain
                            ? const Icon(
                                Icons.check,
                                size: 16,
                                color: _tbGreen,
                              )
                            : null,
                      ),
                      const SizedBox(width: 9),
                      const Text(
                        'do not popup again',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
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

// ============================================================================
// 2. PAYMENT TAB (Exact Real telebirr Utility Accordion + 6 Categories)
// ============================================================================
class PaymentTab extends StatefulWidget {
  const PaymentTab({super.key});

  @override
  State<PaymentTab> createState() => _PaymentTabState();
}

class _PaymentTabState extends State<PaymentTab> {
  int _expandedIndex = 0;

  Widget _roundBadge(String text, Color bg, Color fg, {double fontSize = 9.5}) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: bg,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: fg,
          fontSize: fontSize,
          fontWeight: FontWeight.w800,
          height: 1.0,
        ),
      ),
    );
  }

  Widget _squareBadge(String text, Color bg, Color fg, {double fontSize = 10}) {
    return Container(
      width: 36,
      height: 28,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(5),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: fg,
          fontSize: fontSize,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<(String, List<(String, Widget)>)> categories = [
      (
        'Utility',
        [
          (
            'Pay Ethio telecom\nBill',
            Image.asset(
              'images/ethio.png',
              width: 34,
              height: 26,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) =>
                  _roundBadge('ET', _tbGreen, Colors.white),
            ),
          ),
          (
            'Electric Utility',
            _roundBadge('⚡', const Color(0xFFE9F5DA), const Color(0xFFDD7A19),
                fontSize: 17),
          ),
          (
            'Addis Ababa\nWater utility',
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: _tbBlue, width: 1.6),
                color: const Color(0xFFEAF5FD),
              ),
              child: const Icon(Icons.water_drop_outlined,
                  color: _tbBlue, size: 19),
            ),
          ),
          (
            'Water Utility by\nDerash',
            _squareBadge('Derash', const Color(0xFFDC2626), Colors.white,
                fontSize: 8),
          ),
          (
            'Water Utility by\nWeBirr',
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _roundBadge('We', const Color(0xFF1F2937), Colors.white,
                    fontSize: 8.5),
              ],
            ),
          ),
          (
            'W M GENERAL\nTRADING PLC',
            _squareBadge('WM', const Color(0xFF4D8B31), Colors.white,
                fontSize: 10),
          ),
          (
            'Water utility by\nUniCash',
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF6BA637), width: 4),
              ),
              alignment: Alignment.center,
              child: const Text(
                'U',
                style: TextStyle(
                  color: Color(0xFF6BA637),
                  fontWeight: FontWeight.w900,
                  fontSize: 12,
                ),
              ),
            ),
          ),
          (
            'Ethiopian Electric\nUtility',
            _roundBadge('EEU', const Color(0xFFF39C38), Colors.white,
                fontSize: 9.5),
          ),
          (
            'WebSprix',
            _squareBadge('WS', const Color(0xFF111111), const Color(0xFFF5B700),
                fontSize: 12),
          ),
          (
            'Water utility by\npalaba',
            _squareBadge('Pa', const Color(0xFF1E40AF), Colors.white,
                fontSize: 11),
          ),
        ],
      ),
      (
        'Tax and Goverment Service',
        [
          (
            'Ministry of\nRevenue',
            _roundBadge('TAX', _tbBlue, Colors.white, fontSize: 9),
          ),
          (
            'AA Traffic\nPenalty',
            Image.asset(
              'images/traffic.jpg',
              width: 34,
              height: 34,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) =>
                  _roundBadge('TP', _tbBlue, Colors.white),
            ),
          ),
          (
            'AATMA Parking',
            Image.asset(
              'images/parking.jpg',
              width: 34,
              height: 34,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) =>
                  _roundBadge('PK', _tbBlue, Colors.white),
            ),
          ),
        ],
      ),
      (
        'MESOB One-stop Service Center',
        [
          (
            'MESOB Services',
            _roundBadge('MSB', _tbGreen, Colors.white, fontSize: 8.5),
          ),
          (
            'Fayda NID',
            _roundBadge('ID', const Color(0xFF0E4761), Colors.white),
          ),
        ],
      ),
      (
        'Transport Service',
        [
          (
            'Ethiopian\nAirlines',
            _roundBadge('ET', const Color(0xFF147A4B), const Color(0xFFF2C94C)),
          ),
          (
            'RIDE',
            _squareBadge('RIDE', const Color(0xFFF7C91E), Colors.black,
                fontSize: 9.5),
          ),
          (
            'Public\nTransport',
            _roundBadge('BUS', _tbBlue, Colors.white, fontSize: 9),
          ),
        ],
      ),
      (
        'Entertainment Service',
        [
          (
            'MyDStv',
            _squareBadge('DStv', const Color(0xFF0066B3), Colors.white,
                fontSize: 9),
          ),
          (
            'Canal+',
            _squareBadge('C+', Colors.black, Colors.white, fontSize: 11),
          ),
        ],
      ),
      (
        'E-commerce',
        [
          (
            'Zemen GEBEYA',
            Image.asset(
              'images/zemen.jpg',
              width: 34,
              height: 34,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) =>
                  _roundBadge('ዘመን', _zemenDark, const Color(0xFFD6EE8A)),
            ),
          ),
          (
            'Zmall',
            _squareBadge('Z', const Color(0xFFD91E36), Colors.white,
                fontSize: 14),
          ),
          (
            'Ashewa',
            _roundBadge('AS', const Color(0xFF1B8A5A), Colors.white),
          ),
        ],
      ),
      (
        'Event and Ticketing',
        [
          (
            'Cinema Tickets',
            _roundBadge('MOV', const Color(0xFF6D28D9), Colors.white,
                fontSize: 8.5),
          ),
          (
            'Events',
            _roundBadge('EVT', _tbBlue, Colors.white, fontSize: 9),
          ),
        ],
      ),
    ];

    return Scaffold(
      backgroundColor: _tbBg,
      appBar: AppBar(
        backgroundColor: _tbGreen,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: const Text(
          'Payment',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18.5,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: Colors.white, size: 25),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(height: 11),
        itemBuilder: (context, index) {
          final isExpanded = _expandedIndex == index;
          final cat = categories[index];
          return Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(11),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                InkWell(
                  onTap: () => setState(
                    () => _expandedIndex = isExpanded ? -1 : index,
                  ),
                  child: Container(
                    color: isExpanded ? _tbBlue : Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 15,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            cat.$1,
                            style: TextStyle(
                              color: isExpanded ? Colors.white : _tbDark,
                              fontSize: 15,
                              fontWeight: isExpanded
                                  ? FontWeight.w500
                                  : FontWeight.w500,
                            ),
                          ),
                        ),
                        Icon(
                          isExpanded
                              ? Icons.keyboard_arrow_up_rounded
                              : Icons.keyboard_arrow_down_rounded,
                          color: isExpanded
                              ? Colors.white
                              : const Color(0xFFB0B4BA),
                          size: 22,
                        ),
                      ],
                    ),
                  ),
                ),
                if (isExpanded)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(10, 14, 10, 14),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: cat.$2.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 14,
                        mainAxisExtent: 86,
                      ),
                      itemBuilder: (context, i) {
                        final item = cat.$2[i];
                        return InkWell(
                          borderRadius: BorderRadius.circular(8),
                          onTap: () {
                            if (item.$1.contains('Zemen')) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const ZemenGebeyaScreen(),
                                ),
                              );
                            } else if (item.$1.contains('Fayda')) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const VeriFaydaScreen(),
                                ),
                              );
                            }
                          },
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: 36,
                                child: Center(child: item.$2),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                item.$1,
                                textAlign: TextAlign.center,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 10.6,
                                  color: Color(0xFF4A4E54),
                                  height: 1.18,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ============================================================================
// 3. APPS TAB (Exact Real telebirr 21 Mini-Apps 3-Column Grid)
// ============================================================================
class AppsTab extends StatelessWidget {
  const AppsTab({super.key});

  Widget _placeholderImg() {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: const Color(0xFFE7EAEF),
        borderRadius: BorderRadius.circular(6),
      ),
      child: const Icon(
        Icons.image_outlined,
        color: Color(0xFFC5CBD4),
        size: 20,
      ),
    );
  }

  Widget _chipLogo(String text, Color bg, Color fg,
      {double fontSize = 10, bool circle = false}) {
    return Container(
      width: circle ? 34 : 42,
      height: 34,
      decoration: BoxDecoration(
        color: bg,
        shape: circle ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: circle ? null : BorderRadius.circular(7),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: fg,
          fontSize: fontSize,
          fontWeight: FontWeight.w900,
          height: 1.0,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<(String, Widget)> apps = [
      (
        'My Ethiotel',
        Image.asset(
          'images/ethio.png',
          width: 38,
          height: 28,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) =>
              _chipLogo('ET', _tbGreen, Colors.white, circle: true),
        ),
      ),
      ('telebirrRemit', _placeholderImg()),
      ('tele-Online Fixed Service', _placeholderImg()),
      (
        'Ethiopian Airlines',
        _chipLogo('Ethiopian', const Color(0xFF127C49), const Color(0xFFF6D04D),
            fontSize: 7.5),
      ),
      (
        'NID (Fayda) Digital ID',
        _chipLogo('ፋይዳ', const Color(0xFF145471), Colors.white,
            fontSize: 9, circle: true),
      ),
      (
        'Ethiopian Shipping and\nLogistics',
        _chipLogo('ESL', const Color(0xFF0E6B5C), Colors.white,
            fontSize: 10, circle: true),
      ),
      (
        'Teninete',
        const Icon(Icons.location_on, color: _tbBlue, size: 32),
      ),
      (
        'NID (Fayda) printing',
        _chipLogo('ID', const Color(0xFF145471), Colors.white,
            fontSize: 11, circle: true),
      ),
      (
        'MyDStv',
        _chipLogo('DStv', const Color(0xFF005DA8), Colors.white, fontSize: 10),
      ),
      (
        'HOWLOW',
        _chipLogo('HOWLOW', const Color(0xFFEFF7E3), _tbGreen, fontSize: 8),
      ),
      (
        'SITOTA',
        _chipLogo('S', const Color(0xFF10B981), Colors.white,
            fontSize: 15, circle: true),
      ),
      (
        'E-Services',
        _chipLogo('★', const Color(0xFF1D4ED8), const Color(0xFFFACC15),
            fontSize: 17, circle: true),
      ),
      (
        'Medhin Link',
        _chipLogo('Medhin', const Color(0xFFE0F2FE), const Color(0xFF0369A1),
            fontSize: 8.5),
      ),
      (
        'RIDE',
        _chipLogo('RIDE', const Color(0xFFFACC15), Colors.black, fontSize: 10),
      ),
      (
        'Public Transport',
        _chipLogo('BUS', const Color(0xFFEFF6FF), _tbBlue,
            fontSize: 9.5, circle: true),
      ),
      (
        'Hulu beje',
        _chipLogo('HB', const Color(0xFF3E2723), Colors.white, fontSize: 13),
      ),
      (
        'WebSprix',
        _chipLogo('WS', const Color(0xFF111111), const Color(0xFFF5B700),
            fontSize: 13),
      ),
      (
        'Zmall',
        _chipLogo('Z', const Color(0xFFD91E36), Colors.white, fontSize: 15),
      ),
      (
        'Digital Equb',
        _chipLogo('Equb', const Color(0xFF15803D), Colors.white,
            fontSize: 9.5, circle: true),
      ),
      (
        'Ashewa',
        _chipLogo('Ashewa', const Color(0xFFE8F5E9), const Color(0xFF1B8A5A),
            fontSize: 8.5),
      ),
      (
        'ACT American',
        _chipLogo('ACT', const Color(0xFF2B7BB9), Colors.white,
            fontSize: 10, circle: true),
      ),
    ];

    return Scaffold(
      backgroundColor: _tbBg,
      appBar: AppBar(
        backgroundColor: _tbGreen,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: const Text(
          'Apps',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18.5,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: Colors.white, size: 25),
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.fromLTRB(12, 14, 12, 16),
        itemCount: apps.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          mainAxisExtent: 98,
        ),
        itemBuilder: (context, i) {
          final app = apps[i];
          return Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(11),
            elevation: 0.3,
            child: InkWell(
              borderRadius: BorderRadius.circular(11),
              onTap: () {
                if (app.$1.contains('Fayda')) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const VeriFaydaScreen()),
                  );
                }
              },
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 36, child: Center(child: app.$2)),
                    const SizedBox(height: 7),
                    Text(
                      app.$1,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11.2,
                        color: Color(0xFF4A4E54),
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
    );
  }
}

// ============================================================================
// 4. ENGAGE TAB (Realistic telebirr Transaction & Promo Notifications)
// ============================================================================
class EngageTab extends StatelessWidget {
  const EngageTab({super.key});

  @override
  Widget build(BuildContext context) {
    const items = [
      (
        'telebirr',
        'Dear Natnael, welcome to telebirr SuperApp. Enjoy fast money transfers, airtime packages with up to 35% bonus, and merchant payments.',
        'Today',
      ),
      (
        'ethio telecom',
        'Link your telebirr account with Fayda National ID (FAN/FCN) via VeriFayda 2.0 for seamless verification and upgraded account limits.',
        'Yesterday',
      ),
      (
        'Zemen GEBEYA',
        'Shop groceries, electronics, and home appliances digitally on Zemen GEBEYA directly inside telebirr SuperApp.',
        '17 Dec',
      ),
    ];

    return Scaffold(
      backgroundColor: _tbBg,
      appBar: AppBar(
        backgroundColor: _tbGreen,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: const Text(
          'Engage',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18.5,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: Colors.white, size: 25),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, i) {
          final msg = items[i];
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 21,
                  backgroundColor: _tbGreen.withOpacity(0.16),
                  child: const Icon(
                    Icons.notifications_none_rounded,
                    color: _tbGreen,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            msg.$1,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 14.5,
                              color: _tbDark,
                            ),
                          ),
                          Text(
                            msg.$3,
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: _tbMuted,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Text(
                        msg.$2,
                        style: const TextStyle(
                          fontSize: 12.8,
                          color: Color(0xFF4B5563),
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ============================================================================
// 5. ACCOUNT TAB (Exact Profile Card + 13 Settings + Blue Logout Button)
// ============================================================================
class AccountTab extends StatefulWidget {
  const AccountTab({super.key});

  @override
  State<AccountTab> createState() => _AccountTabState();
}

class _AccountTabState extends State<AccountTab> {
  @override
  Widget build(BuildContext context) {
    final rows = [
      (
        Icons.badge_outlined,
        'Verify/Upgrade with Fayda (NID)',
        null as String?,
        () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const UpgradeLevelScreen()),
            ),
      ),
      (
        Icons.lock_outline_rounded,
        'Change PIN',
        null as String?,
        () {},
      ),
      (
        Icons.translate_rounded,
        'Change Language',
        _SessionFlags.language,
        () {
          setState(() {
            _SessionFlags.language =
                _SessionFlags.language == 'English' ? 'አማርኛ' : 'English';
          });
        },
      ),
      (Icons.help_center_outlined, 'Security Question', null as String?, () {}),
      (Icons.quiz_outlined, 'FAQ', null as String?, () {}),
      (Icons.feedback_outlined, 'Feedback', null as String?, () {}),
      (Icons.headset_mic_outlined, 'Contact Us', null as String?, () {}),
      (Icons.info_outline_rounded, 'About', null as String?, () {}),
      (Icons.share_outlined, 'Share', null as String?, () {}),
      (Icons.confirmation_number_outlined, 'My Coupon', null as String?, () {}),
      (Icons.receipt_long_outlined, 'Bill Share History', null as String?, () {}),
      (Icons.verified_user_outlined, 'Verify Payment', null as String?, () {}),
      (
        Icons.wifi_rounded,
        'Access on WI-FI',
        null as String?,
        () {
          setState(() => _SessionFlags.accessOnWifi = !_SessionFlags.accessOnWifi);
        },
      ),
    ];

    return Scaffold(
      backgroundColor: _tbBg,
      appBar: AppBar(
        backgroundColor: _tbGreen,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: const Text(
          'Account',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18.5,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: Colors.white, size: 25),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 18),
        children: [
          // Profile Card: Natnael | Level 3 | +251968202653
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(13),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 26,
                  backgroundColor: _tbGreen,
                  child: Icon(Icons.person, color: Colors.white, size: 35),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Natnael',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: _tbDark,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 2.5,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF3B71B),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text(
                              'Level 3',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            '+251968202653',
                            style: TextStyle(
                              color: Color(0xFF555960),
                              fontSize: 13.5,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.qr_code_2_rounded,
                    color: _tbGreen, size: 30),
                const SizedBox(width: 4),
                const Icon(Icons.chevron_right,
                    color: Color(0xFF9EA2A8), size: 22),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // 13 Settings Rows
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Column(
              children: List.generate(rows.length, (i) {
                final r = rows[i];
                return Column(
                  children: [
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 1,
                      ),
                      leading: Icon(r.$1, color: _tbGreen, size: 24),
                      title: Text(
                        r.$2,
                        style: const TextStyle(
                          fontSize: 14.5,
                          color: _tbDark,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (r.$3 != null)
                            Padding(
                              padding: const EdgeInsets.only(right: 4),
                              child: Text(
                                r.$3!,
                                style: const TextStyle(
                                  color: _tbMuted,
                                  fontSize: 13.5,
                                ),
                              ),
                            ),
                          const Icon(
                            Icons.chevron_right,
                            color: Color(0xFFC0C4CA),
                            size: 20,
                          ),
                        ],
                      ),
                      onTap: r.$4,
                    ),
                    if (i < rows.length - 1)
                      const Divider(
                        height: 1,
                        indent: 16,
                        endIndent: 16,
                        color: Color(0xFFF0F1F3),
                      ),
                  ],
                );
              }),
            ),
          ),
          const SizedBox(height: 16),
          // Full-Width Blue Logout Button
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: _tbBlue,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (_) => const TelebirrLoginPage(),
                  ),
                  (_) => false,
                );
              },
              child: const Text(
                'Logout',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// 6. UPGRADE LEVEL & VERIFAYDA 2.0 SCREENS
// ============================================================================
class UpgradeLevelScreen extends StatelessWidget {
  const UpgradeLevelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _tbBg,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: _tbDark,
        elevation: 0,
        title: const Text(
          'Upgrade Level',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const VeriFaydaScreen()),
            ),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: _tbGreen,
                    child: Text(
                      'ID',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'National ID Upgrade',
                          style: TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w500,
                            color: _tbDark,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Prompt message for selecting National ID for information upgrade',
                          style: TextStyle(
                            fontSize: 11.8,
                            color: _tbMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right, color: Color(0xFFB5B8BE)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class VeriFaydaScreen extends StatefulWidget {
  const VeriFaydaScreen({super.key});

  @override
  State<VeriFaydaScreen> createState() => _VeriFaydaScreenState();
}

class _VeriFaydaScreenState extends State<VeriFaydaScreen> {
  final TextEditingController _fanController = TextEditingController();
  bool _darkMode = false;

  @override
  void dispose() {
    _fanController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: _tbDark,
        elevation: 0,
        title: const Text(
          'VeriFayda 2.0',
          style: TextStyle(fontSize: 17.5, fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close),
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: _darkMode
                ? const [Color(0xFF071A26), Color(0xFF102F42)]
                : const [Color(0xFF0B425E), Color(0xFF2882A0)],
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.14),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.white.withOpacity(0.28)),
                ),
                child: const Text(
                  'ENG  ▾',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 12.5,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 28),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _iconTile('telebirr'),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: Icon(Icons.swap_horiz,
                      color: Colors.white70, size: 28),
                ),
                _iconTile('Fayda'),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Service Authentication Request',
              style: TextStyle(
                color: Color(0xFFB5DF6F),
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'ETHIO TELECOM S C',
              style: TextStyle(
                color: Colors.white,
                fontSize: 21,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.4,
              ),
            ),
            const SizedBox(height: 26),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.76),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.white),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Enter Identification Number',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: _tbDark,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: const Text(
                          'Code (OTP)',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'FAN/FCN',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: _tbDark,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _fanController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            hintText: '1234 1234 1234 1234',
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 13,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        height: 48,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.85),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.qr_code_scanner,
                                size: 18, color: _tbBlue),
                            SizedBox(width: 4),
                            Text(
                              'Scan QR',
                              style: TextStyle(
                                color: _tbBlue,
                                fontWeight: FontWeight.w600,
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 46,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFD0C38A),
                        foregroundColor: _tbDark,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content:
                                Text('One-Time Code (OTP) request submitted.'),
                          ),
                        );
                      },
                      child: const Text(
                        'Get One-Time Code (OTP) →',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(width: 72),
                const Text(
                  'Powered by VeriFayda 2.0',
                  style: TextStyle(color: Colors.white70, fontSize: 12.5),
                ),
                GestureDetector(
                  onTap: () => setState(() => _darkMode = !_darkMode),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _darkMode ? 'Light mode' : 'Dark mode',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _iconTile(String text) {
    return Container(
      width: 68,
      height: 68,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.16),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.32)),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFFB5DF6F),
          fontWeight: FontWeight.w800,
          fontSize: 12.5,
        ),
      ),
    );
  }
}

// ============================================================================
// 7. ZEMEN GEBEYA MINI-APP (With Welcome Terms Bottom Sheet)
// ============================================================================
class ZemenGebeyaScreen extends StatefulWidget {
  const ZemenGebeyaScreen({super.key});

  @override
  State<ZemenGebeyaScreen> createState() => _ZemenGebeyaScreenState();
}

class _ZemenGebeyaScreenState extends State<ZemenGebeyaScreen> {
  int _tab = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_SessionFlags.zemenTermsAgreed) {
        _showTermsSheet();
      }
    });
  }

  void _showTermsSheet() {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Welcome to Zemen Gebeya',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: _tbDark,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  "I agree to Zemen Gebeya's Terms and Conditions",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: _tbMuted),
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 46,
                        child: TextButton(
                          style: TextButton.styleFrom(
                            backgroundColor: const Color(0xFFF3F4F6),
                            foregroundColor: _tbDark,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                          ),
                          onPressed: () {
                            Navigator.pop(ctx);
                            Navigator.pop(context);
                          },
                          child: const Text(
                            'Quit',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SizedBox(
                        height: 46,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _zemenDark,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                          ),
                          onPressed: () {
                            _SessionFlags.zemenTermsAgreed = true;
                            Navigator.pop(ctx);
                          },
                          child: const Text(
                            'Agree',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    const stores = [
      ('LAVOCA\nCosmetics', Color(0xFF14532D)),
      ('Sunset\nCosmetics', Color(0xFF7C2D12)),
      ('Bephon', Color(0xFF1E293B)),
    ];

    return Scaffold(
      backgroundColor: _tbBg,
      body: Column(
        children: [
          Container(
            color: _zemenDark,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 8,
              left: 16,
              right: 12,
              bottom: 12,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ዘመን',
                      style: TextStyle(
                        color: Color(0xFFBCE664),
                        fontWeight: FontWeight.w900,
                        fontSize: 13,
                      ),
                    ),
                    Text(
                      'Zemen GEBEYA',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 18,
                      ),
                    ),
                    Text(
                      'Where Ethiopia Shops Digitally',
                      style: TextStyle(
                        color: Color(0xFFA7F3D0),
                        fontSize: 9.5,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.28),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: Colors.white.withOpacity(0.32)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.more_horiz,
                          color: Colors.white, size: 18),
                      const SizedBox(width: 8),
                      Container(width: 1, height: 14, color: Colors.white38),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(
                          Icons.radio_button_checked,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(14),
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 42,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'POTATO FOR CHIPS 1KG',
                              style: TextStyle(
                                color: _tbMuted,
                                fontSize: 12.5,
                              ),
                            ),
                            Icon(Icons.search, color: _zemenDark),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Icon(Icons.notifications,
                        color: Color(0xFFF4A825), size: 28),
                  ],
                ),
                const SizedBox(height: 14),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'All',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: _zemenDark,
                      ),
                    ),
                    Text('Groceries', style: TextStyle(color: _tbMuted)),
                    Text('Home Appliance', style: TextStyle(color: _tbMuted)),
                    Text('Electronics', style: TextStyle(color: _tbMuted)),
                  ],
                ),
                const SizedBox(height: 14),
                Container(
                  height: 118,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1D4ED8), Color(0xFF0F172A)],
                    ),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'GLORIOUS • Our Global Partners',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'SONY | Hisense | HITACHI | PHILIPS | TCL',
                        style: TextStyle(
                          color: Color(0xFFBFDBFE),
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Store Highlight',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text('View All >', style: TextStyle(color: _tbMuted)),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 148,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: stores.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 10),
                    itemBuilder: (_, i) {
                      return Container(
                        width: 122,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          children: [
                            Expanded(
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: stores[i].$2,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  Icons.storefront,
                                  color: Colors.white70,
                                  size: 32,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              stores[i].$1,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tab,
        onTap: (i) => setState(() => _tab = i),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: _zemenDark,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Store'),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'My',
          ),
        ],
      ),
    );
  }
}
