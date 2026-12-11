import 'package:flutter/material.dart';

class TransactionDetails extends StatelessWidget {
  const TransactionDetails({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          'Transaction Details',
          textAlign: TextAlign.end,
          style: TextStyle(
            color: Color(0xFF0086D4),
            fontSize: 14.5,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(width: 2),
        Icon(
          Icons.keyboard_arrow_right_rounded,
          color: Color(0xFF0086D4),
          size: 20,
        ),
      ],
    );
  }
}
