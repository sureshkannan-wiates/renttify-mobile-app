import 'package:flutter/material.dart';
import '../../../../../../core/theme/app_theme.dart';

/// Step progress indicator matching basic details, pricing, location and images.
class AddRentalStepIndicator extends StatelessWidget {
  final int currentStep;

  const AddRentalStepIndicator({
    super.key,
    this.currentStep = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildStep(
          number: '1',
          label: 'Basic Details',
          color:
              currentStep >= 1 ? const Color(0xFF067914) : AppColors.addButton,
        ),
        _buildStep(
          number: '2',
          label: 'Pricing & Location',
          color:
              currentStep >= 2 ? const Color(0xFF067914) : AppColors.addButton,
        ),
        _buildStep(
          number: '3',
          label: 'Images',
          color:
              currentStep >= 3 ? const Color(0xFF067914) : AppColors.addButton,
        ),
      ],
    );
  }

  Widget _buildStep({
    required String number,
    required String label,
    required Color color,
  }) {
    return Column(
      children: [
        Container(
          width: 25,
          height: 25,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              number,
              style: const TextStyle(
                fontFamily: 'Satoshi',
                fontSize: 11,
                fontVariations: [FontVariation('wght', 700)],
                color: Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Satoshi',
            fontSize: 16,
            fontVariations: [FontVariation('wght', 700)],
            color: AppColors.textSecondaryLight,
            letterSpacing: -0.8,
          ),
        ),
      ],
    );
  }
}
