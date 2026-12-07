import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class EmptyContactsWidget extends StatelessWidget {
  const EmptyContactsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.gold.withValues(alpha: 0.4), width: 2),
            ),
            child: const Icon(
              Icons.contact_page_outlined,
              size: 90,
              color: AppColors.gold,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'There is No Contacts Added Here',
            style: TextStyle(
              color: AppColors.gold,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
