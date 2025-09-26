import 'package:amazon_clone_app/features/account/widgets/account_buttons.dart';
import 'package:flutter/material.dart';

class TopAccountButtons extends StatefulWidget {
  const TopAccountButtons({super.key});

  @override
  State<StatefulWidget> createState() {
    return _TopAccountButtons();
  }
}

class _TopAccountButtons extends State<TopAccountButtons> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            AccountButtons(text: 'Your Orders', onTap: () {}),
            AccountButtons(text: 'Turn Seller', onTap: () {}),
          ],
        ),
        const SizedBox(height: 15),
        Row(
          children: [
            AccountButtons(text: 'Log Out', onTap: () {}),
            AccountButtons(text: 'Your Wishlist', onTap: () {}),
          ],
        ),
      ],
    );
  }
}
