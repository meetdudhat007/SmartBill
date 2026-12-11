import 'package:flutter/material.dart';
import 'package:smartbill_app/core/constants/app_constants.dart';
import 'package:smartbill_app/core/theme/app_tokens.dart';

class SmartBillLogo extends StatelessWidget {
  const SmartBillLogo({
    super.key,
    this.compact = false,
    this.iconSize = 32,
  });

  final bool compact;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: iconSize + 10,
          height: iconSize + 10,
          decoration: BoxDecoration(
            color: colorScheme.primary,
            borderRadius: BorderRadius.circular(AppRadii.sm),
          ),
          alignment: Alignment.center,
          child: Icon(
            Icons.receipt_long_rounded,
            size: iconSize * 0.65,
            color: colorScheme.onPrimary,
          ),
        ),
        if (!compact) ...[
          const SizedBox(width: AppSpacing.sm),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppConstants.appName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: AppTypography.bold,
                    letterSpacing: -0.3,
                  ),
                ),
                Text(
                  'Billing Shell',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
