import 'package:flutter/material.dart';

import 'vi_fire_back_button.dart';

class ViHeaderWidget extends StatelessWidget {
  const ViHeaderWidget({
    super.key,
    required this.title,
    this.subtitle,
    this.onBackPressed,
    this.backTooltip = 'Back',
    this.trailing,
    this.spacing = 12,
  });

  final String title;
  final String? subtitle;
  final VoidCallback? onBackPressed;
  final String backTooltip;
  final Widget? trailing;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (onBackPressed != null) ...[
          ViFireBackButton(onPressed: onBackPressed, tooltip: backTooltip),
          SizedBox(height: spacing),
        ],
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      subtitle!,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ],
              ),
            ),
            if (trailing != null) ...[const SizedBox(width: 12), trailing!],
          ],
        ),
      ],
    );
  }
}
