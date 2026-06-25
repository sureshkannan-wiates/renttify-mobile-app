import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../common/widgets/app_back_nav_bar.dart';
import '../../../../../../common/widgets/dashed_add_button.dart';
import '../../../../../../common/widgets/renttify_button.dart';
import '../../../../../../common/widgets/renttify_text_field.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../core/router/app_router.dart';
import '../../../../data/model/provider_detail.dart';
import '../widgets/add_rental_bottom_sheets.dart';
import '../widgets/add_rental_step_indicator.dart';
import '../widgets/custom_dropdown_field.dart';
import '../widgets/dashed_border_painter.dart';
import '../widgets/pricing_item_card.dart';

class AddRentalPricingPage extends StatefulWidget {
  const AddRentalPricingPage({super.key});

  @override
  State<AddRentalPricingPage> createState() => _AddRentalPricingPageState();
}

class _AddRentalPricingPageState extends State<AddRentalPricingPage> {
  final _formKey = GlobalKey<FormState>();
  final _localityController = TextEditingController();

  String? _selectedState;
  String? _selectedDistrict;

  // Pricing entries state list.
  final List<RentalPriceInfo> _prices = [
    const RentalPriceInfo(duration: 'Month', price: '₹ 1,500'),
    const RentalPriceInfo(duration: 'Month', price: '₹ 1,500'),
  ];

  @override
  void dispose() {
    _localityController.dispose();
    super.dispose();
  }

  void _handleSaveAndContinue() {
    if (_formKey.currentState?.validate() ?? false) {
      if (_selectedState == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select a state')),
        );
        return;
      }
      if (_selectedDistrict == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select a district')),
        );
        return;
      }
      if (_prices.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Please add at least one pricing entry')),
        );
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Rental Listing Step 2 Saved Successfully!'),
          backgroundColor: AppColors.success,
        ),
      );
      context.pushNamed(AppRoutes.addRentalImages);
    }
  }

  void _showAddEditPriceBottomSheet({int? index}) {
    showAddPriceBottomSheet(
      context: context,
      initialPrice: index != null ? _prices[index] : null,
      onSave: (newPrice) {
        setState(() {
          if (index != null) {
            _prices[index] = newPrice;
          } else {
            _prices.add(newPrice);
          }
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.renttifyScaffold,
        resizeToAvoidBottomInset: true,
        body: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.xl,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () => context.pop(),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset(
                          AppIcons.back,
                          width: 24,
                          height: 24,
                          colorFilter: const ColorFilter.mode(
                            AppColors.textPrimaryLight,
                            BlendMode.srcIn,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xxs),
                        const Text(
                          'Back',
                          style: TextStyle(
                            fontFamily: 'Satoshi',
                            fontSize: 21,
                            fontVariations: [FontVariation('wght', 700)],
                            color: AppColors.textPrimaryLight,
                            letterSpacing: -0.8,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  const Text(
                    'Add New Rental Listing',
                    style: TextStyle(
                      fontFamily: 'Satoshi',
                      fontSize: 19,
                      fontVariations: [FontVariation('wght', 800)],
                      color: AppColors.textSecondaryLight,
                      letterSpacing: -1,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(
                    'These are the services you provide',
                    style: TextStyle(
                      fontFamily: 'Satoshi',
                      fontSize: 16,
                      fontVariations: const [FontVariation('wght', 500)],
                      color: AppColors.aboutTitle.withValues(alpha: 0.5),
                      letterSpacing: -0.8,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  const AddRentalStepIndicator(currentStep: 2),
                  const SizedBox(height: AppSpacing.lg),
                  const Text(
                    'Location Details',
                    style: TextStyle(
                      fontFamily: 'Satoshi',
                      fontSize: 22,
                      fontVariations: [FontVariation('wght', 800)],
                      color: AppColors.aboutTitle,
                      letterSpacing: -0.8,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      Expanded(
                        child: CustomDropdownField(
                          label: 'State',
                          labelStyle: const TextStyle(
                            fontFamily: 'Satoshi',
                            fontSize: 16,
                            fontVariations: [FontVariation('wght', 800)],
                            color: AppColors.aboutTitle,
                            letterSpacing: -0.8,
                          ),
                          spacing: AppSpacing.xs,
                          borderRadius: AppSpacing.sm,
                          hint: 'Select State',
                          value: _selectedState,
                          onTap: () => showStateBottomSheet(
                            context: context,
                            onSelected: (state) {
                              setState(() {
                                _selectedState = state;
                                _selectedDistrict = null;
                              });
                            },
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: CustomDropdownField(
                          label: 'District',
                          labelStyle: const TextStyle(
                            fontFamily: 'Satoshi',
                            fontSize: 16,
                            fontVariations: [FontVariation('wght', 800)],
                            color: AppColors.aboutTitle,
                            letterSpacing: -0.8,
                          ),
                          spacing: AppSpacing.xs,
                          borderRadius: AppSpacing.sm,
                          hint: 'Select district',
                          value: _selectedDistrict,
                          onTap: () {
                            if (_selectedState == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content:
                                        Text('Please select a state first')),
                              );
                              return;
                            }
                            showDistrictBottomSheet(
                              context: context,
                              districts: locationsData[_selectedState] ?? [],
                              onSelected: (dist) {
                                setState(() {
                                  _selectedDistrict = dist;
                                });
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  RenttifyTextField(
                    label: 'Area / Locality',
                    labelStyle: const TextStyle(
                      fontFamily: 'Satoshi',
                      fontSize: 16,
                      fontVariations: [FontVariation('wght', 800)],
                      color: AppColors.aboutTitle,
                      letterSpacing: -0.8,
                    ),
                    spacing: AppSpacing.xs,
                    borderRadius: AppSpacing.sm,
                    hint: 'Enter city',
                    controller: _localityController,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return 'Locality cannot be empty';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  const Text(
                    'Pricing Details',
                    style: TextStyle(
                      fontFamily: 'Satoshi',
                      fontSize: 22,
                      fontVariations: [FontVariation('wght', 800)],
                      color: AppColors.aboutTitle,
                      letterSpacing: -0.8,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  const Text(
                    'Amount',
                    style: TextStyle(
                      fontFamily: 'Satoshi',
                      fontSize: 17,
                      fontVariations: [FontVariation('wght', 800)],
                      color: AppColors.aboutTitle,
                      letterSpacing: -0.8,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  ..._prices.asMap().entries.map((entry) {
                    final index = entry.key;
                    final priceInfo = entry.value;
                    return PricingItemCard(
                      priceInfo: priceInfo,
                      onEdit: () => _showAddEditPriceBottomSheet(index: index),
                      onDelete: () {
                        setState(() {
                          _prices.removeAt(index);
                        });
                      },
                    );
                  }),
                  const SizedBox(height: AppSpacing.sm),
                  DashedAddButton(
                    label: 'Add another price',
                    onTap: _showAddEditPriceBottomSheet,
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  RenttifyButton(
                    label: 'Save & Continue',
                    onTap: _handleSaveAndContinue,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  RenttifyButton(
                    label: 'Cancel',
                    isOutlined: true,
                    onTap: () => context.pop(),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
