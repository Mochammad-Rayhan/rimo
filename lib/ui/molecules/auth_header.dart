import 'package:flutter/material.dart';
import '../atoms/brand_logo.dart';

class AuthHeader extends StatelessWidget {
  final VoidCallback? onBack;

  const AuthHeader({
    super.key,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: onBack ??
                () {
                  if (Navigator.canPop(context)) {
                    Navigator.pop(context);
                  }
                },
            icon: const Icon(
              Icons.chevron_left_rounded,
              color: Colors.white,
              size: 32,
            ),
            splashRadius: 24,
          ),
          const BrandLogo(),
          const SizedBox(width: 48), // Balance placeholder
        ],
      ),
    );
  }
}
