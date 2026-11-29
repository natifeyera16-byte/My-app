import 'package:flutter/material.dart';
import '../send_money_page.dart';

class GridContent extends StatelessWidget {
  const GridContent({
    super.key,
    required this.gridIcon,
    required this.gridLabel,
  });

  final List<Widget> gridIcon;
  final List<String> gridLabel;

  void _showSendMoneyMenu(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black45,
      builder: (ctx) => Align(
        alignment: Alignment.centerLeft,
        child: Padding(
          padding: const EdgeInsets.only(left: 16, bottom: 40),
          child: Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            elevation: 6,
            child: SizedBox(
              width: 210,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    leading: const Icon(Icons.person_outline,
                        color: Color(0xFF88C440), size: 26),
                    title: const Text(
                      'To Individual',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    onTap: () {
                      Navigator.pop(ctx);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SendMoneyPage(),
                        ),
                      );
                    },
                  ),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  ListTile(
                    leading: const Icon(Icons.groups_outlined,
                        color: Color(0xFF88C440), size: 26),
                    title: const Text(
                      'To Group',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    onTap: () {
                      Navigator.pop(ctx);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SendMoneyPage(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          mainAxisSpacing: 10,
          crossAxisSpacing: 8,
          mainAxisExtent: 104,
        ),
        itemCount: gridLabel.length,
        itemBuilder: (context, index) {
          final label = gridLabel[index];
          final isAirtime = label.toLowerCase().contains('airtime');

          return GestureDetector(
            onTap: () {
              if (label.toLowerCase().contains('send money')) {
                _showSendMoneyMenu(context);
              }
            },
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: double.infinity,
                  height: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.03),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      gridIcon[index],
                      const SizedBox(height: 6),
                      Text(
                        label,
                        maxLines: 3,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.black87,
                          overflow: TextOverflow.ellipsis,
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
                if (isAirtime)
                  Positioned(
                    top: -7,
                    left: 4,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE5A93C),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'Up to 35%',
                        style: TextStyle(
                          fontSize: 9,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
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

class GridIcons extends StatelessWidget {
  final IconData icon;
  final Color? color;
  const GridIcons({
    super.key,
    required this.icon,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(2.0),
      child: Icon(
        icon,
        color: color ?? const Color(0xFF88C440),
        size: 28,
      ),
    );
  }
}

class GridLogoImage extends StatelessWidget {
  final String assetPath;
  final String? secondaryAssetPath;
  final IconData fallbackIcon;
  final Color fallbackColor;
  final double width;
  final double height;
  final double scale;

  const GridLogoImage({
    super.key,
    required this.assetPath,
    this.secondaryAssetPath,
    required this.fallbackIcon,
    required this.fallbackColor,
    this.width = 38,
    this.height = 38,
    this.scale = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ClipRect(
        child: Transform.scale(
          scale: scale,
          child: Image.asset(
            assetPath,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) {
              if (secondaryAssetPath != null) {
                return Image.asset(
                  secondaryAssetPath!,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => Icon(
                    fallbackIcon,
                    color: fallbackColor,
                    size: 28,
                  ),
                );
              }
              return Icon(
                fallbackIcon,
                color: fallbackColor,
                size: 28,
              );
            },
          ),
        ),
      ),
    );
  }
}

List<Widget> topGridIcon = const [
  GridLogoImage(
    assetPath: 'images/send_money.jpg',
    fallbackIcon: Icons.account_balance_wallet_outlined,
    fallbackColor: Color(0xFF88C440),
    scale: 1.15,
  ),
  GridLogoImage(
    assetPath: 'images/cash_in.jpg',
    fallbackIcon: Icons.payments_outlined,
    fallbackColor: Color(0xFF88C440),
    scale: 1.15,
  ),
  GridLogoImage(
    assetPath: 'images/airtime.jpg',
    fallbackIcon: Icons.card_giftcard_outlined,
    fallbackColor: Color(0xFF88C440),
    width: 44,
    height: 38,
    scale: 1.85,
  ),
  GridLogoImage(
    assetPath: 'images/zemen.jpg',
    fallbackIcon: Icons.shopping_bag,
    fallbackColor: Color(0xFF0A4D3C),
  ),
  GridLogoImage(
    assetPath: 'images/dashen.png',
    fallbackIcon: Icons.account_balance,
    fallbackColor: Color(0xFF1A3A7E),
  ),
  GridLogoImage(
    assetPath: 'images/cbe.png',
    fallbackIcon: Icons.account_balance,
    fallbackColor: Color(0xFF7B3F00),
  ),
  GridLogoImage(
    assetPath: 'images/siinqee.jpg',
    fallbackIcon: Icons.savings_outlined,
    fallbackColor: Color(0xFF8B5A2B),
    width: 68,
    height: 38,
    scale: 2.8,
  ),
  GridLogoImage(
    assetPath: 'images/bank.jpg',
    fallbackIcon: Icons.account_balance_outlined,
    fallbackColor: Color(0xFF88C440),
  ),
];

List<Widget> bottomGridIcon = const [
  GridLogoImage(
    assetPath: 'images/awash.jpg',
    fallbackIcon: Icons.account_balance,
    fallbackColor: Color(0xFFD96B27),
  ),
  GridLogoImage(
    assetPath: 'images/merchant.jpg',
    fallbackIcon: Icons.storefront_outlined,
    fallbackColor: Color(0xFF88C440),
  ),
  GridLogoImage(
    assetPath: 'images/teleev.jpg',
    fallbackIcon: Icons.ev_station_outlined,
    fallbackColor: Color(0xFF88C440),
  ),
  GridLogoImage(
    assetPath: 'images/tolo.jpg',
    fallbackIcon: Icons.payment_outlined,
    fallbackColor: Color(0xFF0055A4),
  ),
  GridLogoImage(
    assetPath: 'images/traffic.jpg',
    fallbackIcon: Icons.directions_car,
    fallbackColor: Color(0xFF0072BC),
  ),
  GridLogoImage(
    assetPath: 'images/parking.jpg',
    secondaryAssetPath: 'images/traffic.jpg',
    fallbackIcon: Icons.local_parking,
    fallbackColor: Color(0xFF0072BC),
  ),
  GridLogoImage(
    assetPath: 'images/device.jpg',
    fallbackIcon: Icons.phone_android_outlined,
    fallbackColor: Color(0xFF88C440),
  ),
  GridLogoImage(
    assetPath: 'images/more.jpg',
    fallbackIcon: Icons.add_circle_outline,
    fallbackColor: Color(0xFF88C440),
  ),
];
