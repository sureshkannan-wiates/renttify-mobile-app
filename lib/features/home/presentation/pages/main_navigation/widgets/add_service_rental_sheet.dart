import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/theme/app_theme.dart';

class AddServiceRentalSheet extends StatelessWidget {
  const AddServiceRentalSheet({
    super.key,
    this.onAddService,
    this.onAddRental,
  });

  final VoidCallback? onAddService;
  final VoidCallback? onAddRental;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
        ),
      ),
      padding: const EdgeInsets.only(
        left: AppSpacing.lg,
        right: AppSpacing.lg,
        top: AppSpacing.lg,
        bottom: AppSpacing.xxl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ── Drag Handle ───────────────────────────────────────────────────
          Center(
            child: Container(
              margin: const EdgeInsets.only(bottom: AppSpacing.lg),
              width: 90,
              height: 6,
              decoration: BoxDecoration(
                color: AppColors.borderLight,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),

          // ── Add New Service Card ──────────────────────────────────────────
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
              if (onAddService != null) {
                onAddService!();
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.md,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: const Color(0xFFE9E9E9),
                  width: 1.5,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: AppColors.addServiceAssistanceBgColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        AppIcons.addService,
                        width: 32,
                        height: 32,
                        colorFilter: const ColorFilter.mode(
                          AppColors.renttifyBlue,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  const Expanded(
                    child: Text(
                      'Add a New Service',
                      style: TextStyle(
                        fontFamily: 'Satoshi',
                        fontSize: 21,
                        fontVariations: [FontVariation('wght', 800)],
                        color: Colors.black,
                        letterSpacing: -1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.sm + AppSpacing.xs),

          // ── Add New Rental Card ───────────────────────────────────────────
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
              if (onAddRental != null) {
                onAddRental!();
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.md,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: const Color(0xFFE9E9E9),
                  width: 1.5,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: AppColors.addServiceRentalBgColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        AppIcons.addRental,
                        width: 32,
                        height: 32,
                        colorFilter: const ColorFilter.mode(
                          Color(0xFFE96F01),
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  const Expanded(
                    child: Text(
                      'Add a New Rental',
                      style: TextStyle(
                        fontFamily: 'Satoshi',
                        fontSize: 21,
                        fontVariations: [FontVariation('wght', 800)],
                        color: Colors.black,
                        letterSpacing: -1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
