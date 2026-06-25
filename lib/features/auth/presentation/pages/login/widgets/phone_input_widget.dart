import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../application/phone_auth_state.dart';
import '../../../../domain/failures/auth_failure.dart';
import '../../../../../../core/theme/app_theme.dart';

/// Phone number input field with an integrated country code picker button.
/// Uses the [PhoneAuthNotifier] for state management.
class PhoneInputWidget extends ConsumerWidget {
  const PhoneInputWidget({
    super.key,
    required this.controller,
  });

  final TextEditingController controller;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(phoneAuthNotifierProvider);
    final hasError = state.failure != null;

    final borderColor = hasError ? AppColors.error : AppColors.borderLight;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Mobile Number',
          style: TextStyle(
            fontFamily: 'Satoshi',
            fontSize: 19,
            fontVariations: const [FontVariation('wght', 600)],
            color: AppColors.textSecondaryLight,
            letterSpacing: -1,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Container(
          height: 60,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius:
                BorderRadius.circular(15), // Softer, more modern curves
            border: Border.all(
              color: borderColor,
              width: hasError ? 1.5 : 1.2,
            ),
          ),
          child: Row(
            children: [
              _CountryCodeButton(selectedCountry: state.selectedCountry),
              Container(
                width: 1,
                height: 60, // Custom height to keep it proportional and clean
                color: borderColor, // Soft color matching your input borders
              ),
              Expanded(
                child: TextFormField(
                  controller: controller,
                  keyboardType: TextInputType.phone,
                  maxLength: state.selectedCountry.digitCount,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  style: TextStyle(
                    fontFamily: 'Satoshi',
                    fontSize: 18,
                    fontVariations: const [FontVariation('wght', 400)],
                    color:
                        hasError ? AppColors.error : AppColors.textPrimaryLight,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Enter mobile number',
                    hintStyle: TextStyle(
                      fontFamily: 'Satoshi',
                      fontSize: 18,
                      fontVariations: const [FontVariation('wght', 500)],
                      color:
                          AppColors.textSecondaryLight.withValues(alpha: 0.6),
                      letterSpacing: -0.2,
                    ),
                    counterText: '',
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: const EdgeInsets.only(
                      left: AppSpacing.xs,
                      right: AppSpacing.md,
                    ),
                  ),
                  onChanged: (value) {
                    ref
                        .read(phoneAuthNotifierProvider.notifier)
                        .onPhoneChanged(value);
                  },
                ),
              ),
            ],
          ),
        ),
        if (hasError) ...[
          const SizedBox(height: AppSpacing.xxs),
          _ErrorMessage(message: _getErrorMessage(state.failure)),
        ],
      ],
    );
  }

  String _getErrorMessage(AuthFailure? failure) {
    return switch (failure) {
      InvalidPhoneFailure() => failure.message,
      ServerFailure() => failure.message,
      _ => 'Something went wrong.',
    };
  }
}

// ─── Country code selector button ─────────────────────────────────────────────

class _CountryCodeButton extends ConsumerWidget {
  const _CountryCodeButton({required this.selectedCountry});

  final CountryInfo selectedCountry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return InkWell(
      onTap: () => _showCountryPicker(context, ref),
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(20),
        bottomLeft: Radius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.only(
          left: 20,
          right: AppSpacing.xs,
          top: 18,
          bottom: 18,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Optional: Hidden or kept flag out based on your design choice.
            // If you want purely text like the image, remove this Text block entirely.
            Text(
              selectedCountry.flag,
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(width: AppSpacing.xxs),
            Text(
              selectedCountry.dialCode,
              style: TextStyle(
                fontFamily: 'Satoshi',
                fontSize: 18,
                fontVariations: const [FontVariation('wght', 500)],
                color: AppColors.textPrimaryLight,
              ),
            ),
            const SizedBox(width: 6),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 20,
              color: AppColors.textPrimaryLight,
            ),
          ],
        ),
      ),
    );
  }

  void _showCountryPicker(BuildContext context, WidgetRef ref) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      builder: (_) => _CountryPickerSheet(
        selected: selectedCountry,
        onSelected: (country) {
          ref
              .read(phoneAuthNotifierProvider.notifier)
              .onCountryChanged(country);
          Navigator.pop(context);
        },
      ),
    );
  }
}

// ─── Country picker bottom sheet ──────────────────────────────────────────────

class _CountryPickerSheet extends StatelessWidget {
  const _CountryPickerSheet({
    required this.selected,
    required this.onSelected,
  });

  final CountryInfo selected;
  final ValueChanged<CountryInfo> onSelected;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: AppSpacing.sm),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.borderLight,
              borderRadius: BorderRadius.circular(AppRadius.round),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Text(
              'Select Country',
              style: TextStyle(
                fontFamily: 'Satoshi',
                fontSize: 17,
                fontVariations: const [FontVariation('wght', 700)],
                color: AppColors.textPrimaryLight,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          const Divider(height: 1),
          ...CountryInfo.all.map(
            (country) => _CountryTile(
              country: country,
              isSelected: country.dialCode == selected.dialCode &&
                  country.name == selected.name,
              onTap: () => onSelected(country),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
        ],
      ),
    );
  }
}

class _CountryTile extends StatelessWidget {
  const _CountryTile({
    required this.country,
    required this.isSelected,
    required this.onTap,
  });

  final CountryInfo country;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Text(country.flag, style: const TextStyle(fontSize: 22)),
      title: Text(
        country.name,
        style: TextStyle(
          fontFamily: 'Satoshi',
          fontSize: 15,
          fontVariations: const [FontVariation('wght', 400)],
          color: AppColors.textPrimaryLight,
        ),
      ),
      trailing: Text(
        country.dialCode,
        style: TextStyle(
          fontFamily: 'Satoshi',
          fontSize: 15,
          fontVariations: const [FontVariation('wght', 500)],
          color: isSelected
              ? AppColors.renttifyBlue
              : AppColors.textSecondaryLight,
        ),
      ),
      selected: isSelected,
      selectedTileColor: AppColors.renttifyBlue.withValues(alpha: 0.05),
    );
  }
}

// ─── Error message ────────────────────────────────────────────────────────────

class _ErrorMessage extends StatelessWidget {
  const _ErrorMessage({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          message,
          style: TextStyle(
            fontFamily: 'Satoshi',
            fontSize: 16,
            fontVariations: const [FontVariation('wght', 500)],
            color: AppColors.error,
          ),
        ),
      ],
    );
  }
}
