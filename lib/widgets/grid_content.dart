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

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 0.88,
      ),
      itemCount: gridLabel.length,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            if (gridLabel[index].toLowerCase().contains('send money')) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SendMoneyPage(),
                ),
              );
            }
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                gridIcon[index],
                const SizedBox(height: 6),
                Text(
                  gridLabel[index],
                  maxLines: 3,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.black87,
                    overflow: TextOverflow.ellipsis,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class GridIcons extends StatelessWidget {
  final IconData icon;
  const GridIcons({
    super.key,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: icon == Icons.ad_units_outlined
          ? Badge(
              label: const Text(
                'Up to 35%',
                style: TextStyle(fontSize: 9, color: Colors.white),
              ),
              backgroundColor: const Color(0xFFE5A93C),
              child: Icon(
                icon,
                color: const Color(0xFF88C440),
                size: 30,
              ),
            )
          : Icon(
              icon,
              color: const Color(0xFF88C440),
              size: 30,
            ),
    );
  }
}

List<Widget> topGridIcon = const [
  GridIcons(icon: Icons.account_balance_wallet_outlined),
  GridIcons(icon: Icons.payments_outlined),
  GridIcons(icon: Icons.ad_units_outlined),
  GridIcons(icon: Icons.shopping_bag_outlined),
  GridIcons(icon: Icons.account_balance_outlined),
  GridIcons(icon: Icons.account_balance),
  GridIcons(icon: Icons.savings_outlined),
  GridIcons(icon: Icons.compare_arrows),
];

List<Widget> bottomGridIcon = const [
  GridIcons(icon: Icons.account_balance_outlined),
  GridIcons(icon: Icons.storefront_outlined),
  GridIcons(icon: Icons.ev_station_outlined),
  GridIcons(icon: Icons.payment_outlined),
  GridIcons(icon: Icons.directions_car_outlined),
  GridIcons(icon: Icons.local_parking_outlined),
  GridIcons(icon: Icons.phone_android_outlined),
  GridIcons(icon: Icons.add_circle_outline),
];
