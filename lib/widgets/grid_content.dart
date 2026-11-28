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
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 10,
        crossAxisSpacing: 8,
        childAspectRatio: 0.78,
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
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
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
                        fontSize: 11.2,
                        fontWeight: FontWeight.w500,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
              if (isAirtime)
                Positioned(
                  top: -8,
                  left: 2,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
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
      padding: const EdgeInsets.all(4.0),
      child: Icon(
        icon,
        color: color ?? const Color(0xFF88C440),
        size: 30,
      ),
    );
  }
}

List<Widget> topGridIcon = const [
  GridIcons(icon: Icons.account_balance_wallet_outlined),
  GridIcons(icon: Icons.payments_outlined),
  GridIcons(icon: Icons.card_giftcard_outlined),
  GridIcons(icon: Icons.shopping_bag, color: Color(0xFF0A4D3C)),
  GridIcons(icon: Icons.account_balance, color: Color(0xFF1A3A7E)),
  GridIcons(icon: Icons.account_balance, color: Color(0xFF7B3F00)),
  GridIcons(icon: Icons.savings_outlined, color: Color(0xFF8B5A2B)),
  GridIcons(icon: Icons.account_balance_outlined),
];

List<Widget> bottomGridIcon = const [
  GridIcons(icon: Icons.account_balance, color: Color(0xFFD96B27)),
  GridIcons(icon: Icons.storefront_outlined),
  GridIcons(icon: Icons.ev_station_outlined),
  GridIcons(icon: Icons.payment_outlined, color: Color(0xFF0055A4)),
  GridIcons(icon: Icons.directions_car, color: Color(0xFF0072BC)),
  GridIcons(icon: Icons.local_parking, color: Color(0xFF0072BC)),
  GridIcons(icon: Icons.phone_android_outlined),
  GridIcons(icon: Icons.add_circle_outline),
];
