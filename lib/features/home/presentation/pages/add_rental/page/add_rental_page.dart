import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../common/widgets/renttify_button.dart';
import '../../../../../../common/widgets/renttify_text_field.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../core/router/app_router.dart';
import '../widgets/add_rental_bottom_sheets.dart';
import '../widgets/add_rental_step_indicator.dart';
import '../widgets/custom_dropdown_field.dart';

/// Screen to add a new rental listing, focusing on step 1: Basic Details.
class AddRentalPage extends StatefulWidget {
  const AddRentalPage({super.key});

  @override
  State<AddRentalPage> createState() => _AddRentalPageState();
}

class _AddRentalPageState extends State<AddRentalPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  int _titleLength = 0;
  int _descriptionLength = 0;

  String? _selectedCategory;
  String? _selectedSubCategory;

  @override
  void initState() {
    super.initState();
    _titleController.addListener(() {
      setState(() {
        _titleLength = _titleController.text.length;
      });
    });
    _descriptionController.addListener(() {
      setState(() {
        _descriptionLength = _descriptionController.text.length;
      });
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _handleSaveAndContinue() {
    if (_formKey.currentState?.validate() ?? false) {
      if (_selectedCategory == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select a category')),
        );
        return;
      }
      if (_selectedSubCategory == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select a sub-category')),
        );
        return;
      }

      context.pushNamed(AppRoutes.addRentalPricing);
    }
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
                    key: const Key('add_rental_back_button'),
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
                            letterSpacing: -1,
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
                  const AddRentalStepIndicator(currentStep: 1),
                  const SizedBox(height: AppSpacing.lg),
                  const Text(
                    'Basic Details',
                    style: TextStyle(
                      fontFamily: 'Satoshi',
                      fontSize: 22,
                      fontVariations: [FontVariation('wght', 800)],
                      color: AppColors.aboutTitle,
                      letterSpacing: -0.8,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  RenttifyTextField(
                    label: 'Listing Title',
                    labelStyle: const TextStyle(
                      fontFamily: 'Satoshi',
                      fontSize: 16,
                      fontVariations: [FontVariation('wght', 800)],
                      color: AppColors.aboutTitle,
                      letterSpacing: -0.8,
                    ),
                    spacing: AppSpacing.xs,
                    hint: 'Enter listing title',
                    borderRadius: AppSpacing.sm,
                    controller: _titleController,
                    maxLength: 100,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return 'Listing title cannot be empty';
                      }
                      return null;
                    },
                    trailingLabel: Text(
                      '$_titleLength/100',
                      style: TextStyle(
                        fontFamily: 'Satoshi',
                        fontSize: 16,
                        fontVariations: const [FontVariation('wght', 500)],
                        color: AppColors.subtext.withValues(alpha: 0.5),
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  CustomDropdownField(
                    label: 'Category',
                    labelStyle: const TextStyle(
                      fontFamily: 'Satoshi',
                      fontSize: 16,
                      fontVariations: [FontVariation('wght', 800)],
                      color: AppColors.aboutTitle,
                      letterSpacing: -0.8,
                    ),
                    spacing: AppSpacing.xs,
                    hint: 'Select category',
                    value: _selectedCategory,
                    borderRadius: AppSpacing.sm,
                    onTap: () => showCategoryBottomSheet(
                      context: context,
                      categories: rentalCategories,
                      onSelected: (cat) {
                        setState(() {
                          _selectedCategory = cat;
                          _selectedSubCategory = null;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  CustomDropdownField(
                    label: 'Sub-category',
                    labelStyle: const TextStyle(
                      fontFamily: 'Satoshi',
                      fontSize: 16,
                      fontVariations: [FontVariation('wght', 800)],
                      color: AppColors.aboutTitle,
                      letterSpacing: -0.8,
                    ),
                    hint: 'Select sub-category',
                    spacing: AppSpacing.xs,
                    borderRadius: AppSpacing.sm,
                    value: _selectedSubCategory,
                    onTap: () {
                      if (_selectedCategory == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Please select a category first')),
                        );
                        return;
                      }
                      showSubCategoryBottomSheet(
                        context: context,
                        subCategories:
                            rentalCategories[_selectedCategory] ?? [],
                        onSelected: (sub) {
                          setState(() {
                            _selectedSubCategory = sub;
                          });
                        },
                      );
                    },
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  RenttifyTextField(
                    label: 'Description',
                    labelStyle: const TextStyle(
                      fontFamily: 'Satoshi',
                      fontSize: 16,
                      fontVariations: [FontVariation('wght', 800)],
                      color: AppColors.aboutTitle,
                      letterSpacing: -0.8,
                    ),
                    borderRadius: AppSpacing.sm,
                    spacing: AppSpacing.xs,
                    hint: 'Enter description',
                    controller: _descriptionController,
                    maxLength: 500,
                    maxLines: 1,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return 'Description cannot be empty';
                      }
                      return null;
                    },
                    trailingLabel: Text(
                      '$_descriptionLength/500',
                      style: TextStyle(
                        fontFamily: 'Satoshi',
                        fontSize: 14,
                        fontVariations: const [FontVariation('wght', 500)],
                        color:
                            AppColors.textSecondaryLight.withValues(alpha: 0.5),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Add key details to help users to understand your offerings',
                    style: TextStyle(
                      fontFamily: 'Satoshi',
                      fontSize: 13,
                      fontVariations: const [FontVariation('wght', 500)],
                      color:
                          AppColors.textSecondaryLight.withValues(alpha: 0.4),
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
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
