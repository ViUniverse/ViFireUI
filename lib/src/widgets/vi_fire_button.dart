import 'package:flutter/material.dart';

import '../theme/vi_fire_theme.dart';

enum ViFireButtonSize { compact, regular, prominent }

class ViFireButtonSpec {
  const ViFireButtonSpec({
    required this.minHeight,
    required this.padding,
    required this.borderRadius,
  });

  final double minHeight;
  final EdgeInsetsGeometry padding;
  final BorderRadius borderRadius;
}

class ViFireButtonStyles {
  const ViFireButtonStyles._();

  static ViFireButtonSpec spec(ViFireButtonSize size) {
    return switch (size) {
      ViFireButtonSize.compact => const ViFireButtonSpec(
        minHeight: 44,
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        borderRadius: BorderRadius.all(Radius.circular(24)),
      ),
      ViFireButtonSize.regular => const ViFireButtonSpec(
        minHeight: 52,
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        borderRadius: BorderRadius.all(Radius.circular(24)),
      ),
      ViFireButtonSize.prominent => const ViFireButtonSpec(
        minHeight: 58,
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        borderRadius: BorderRadius.all(Radius.circular(28)),
      ),
    };
  }

  static ButtonStyle outlined(
    BuildContext context, {
    ViFireButtonSize size = ViFireButtonSize.prominent,
  }) {
    final specData = spec(size);
    return OutlinedButton.styleFrom(
      minimumSize: Size(0, specData.minHeight),
      padding: specData.padding,
      shape: RoundedRectangleBorder(borderRadius: specData.borderRadius),
      textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }

  static ButtonStyle filled(
    BuildContext context, {
    ViFireButtonSize size = ViFireButtonSize.prominent,
    Color? backgroundColor,
  }) {
    final specData = spec(size);
    return FilledButton.styleFrom(
      minimumSize: Size(0, specData.minHeight),
      padding: specData.padding,
      shape: RoundedRectangleBorder(borderRadius: specData.borderRadius),
      backgroundColor: backgroundColor,
      textStyle: Theme.of(context).textTheme.labelLarge,
    );
  }
}

class ViFireButton extends StatelessWidget {
  const ViFireButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.leading,
    this.trailing,
    this.isLoading = false,
    this.expand = true,
    this.size = ViFireButtonSize.prominent,
    this.padding,
  });

  final String label;
  final VoidCallback? onPressed;
  final Widget? leading;
  final Widget? trailing;
  final bool isLoading;
  final bool expand;
  final ViFireButtonSize size;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).extension<ViFireThemeTokens>()!;
    final spec = ViFireButtonStyles.spec(size);

    final effectiveOnPressed = isLoading ? null : onPressed;

    return Opacity(
      opacity: effectiveOnPressed == null ? 0.45 : 1,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: tokens.primaryGradient,
          borderRadius: spec.borderRadius,
          boxShadow: [
            BoxShadow(
              color: tokens.shadow,
              blurRadius: 18,
              spreadRadius: -4,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: effectiveOnPressed,
            borderRadius: spec.borderRadius,
            splashColor: Colors.white.withValues(alpha: 0.12),
            highlightColor: Colors.white.withValues(alpha: 0.06),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: spec.minHeight),
              child: Padding(
                padding: padding ?? spec.padding,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 180),
                  switchInCurve: Curves.easeOut,
                  switchOutCurve: Curves.easeIn,
                  child: isLoading
                      ? const SizedBox(
                          key: ValueKey('loading'),
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        )
                      : KeyedSubtree(
                          key: const ValueKey('content'),
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              final canUseFlexLabel =
                                  expand && constraints.hasBoundedWidth;
                              final labelWidget = Text(
                                label,
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.labelLarge,
                              );

                              return Row(
                                mainAxisSize: canUseFlexLabel
                                    ? MainAxisSize.max
                                    : MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  if (leading != null) ...[
                                    leading!,
                                    const SizedBox(width: 10),
                                  ],
                                  if (canUseFlexLabel)
                                    Expanded(child: labelWidget)
                                  else
                                    labelWidget,
                                  if (trailing != null) ...[
                                    const SizedBox(width: 10),
                                    trailing!,
                                  ],
                                ],
                              );
                            },
                          ),
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
