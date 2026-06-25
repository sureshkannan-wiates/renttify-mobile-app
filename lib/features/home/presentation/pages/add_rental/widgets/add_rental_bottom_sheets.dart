import 'package:flutter/material.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../common/widgets/renttify_button.dart';
import '../../../../../../common/widgets/renttify_text_field.dart';
import '../../../../data/model/provider_detail.dart';
import 'custom_dropdown_field.dart';

/// Categories and their respective subcategories for rentals.
const Map<String, List<String>> rentalCategories = {
  'Furnitures': ['Sofa & Living Room', 'Beds & Bedroom', 'Dining Tables', 'Office Chairs'],
  'Electronics': ['Laptops', 'Smartphones', 'Televisions', 'Audio Systems'],
  'Home Appliances': ['Refrigerators', 'Washing Machines', 'Air Conditioners', 'Microwaves'],
  'Vehicles': ['Bicycles', 'Scooters & Bikes', 'Cars'],
};

/// Bottom sheet picker for categories.
void showCategoryBottomSheet({
  required BuildContext context,
  required Map<String, List<String>> categories,
  required ValueChanged<String> onSelected,
}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Select Category',
                style: TextStyle(
                  fontFamily: 'Satoshi',
                  fontSize: 20,
                  fontVariations: [FontVariation('wght', 800)],
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              ...categories.keys.map((cat) => ListTile(
                    title: Text(
                      cat,
                      style: const TextStyle(
                        fontFamily: 'Satoshi',
                        fontSize: 17,
                        fontVariations: [FontVariation('wght', 500)],
                      ),
                    ),
                    onTap: () {
                      onSelected(cat);
                      Navigator.pop(context);
                    },
                  )),
            ],
          ),
        ),
      );
    },
  );
}

/// Bottom sheet picker for sub-categories.
void showSubCategoryBottomSheet({
  required BuildContext context,
  required List<String> subCategories,
  required ValueChanged<String> onSelected,
}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Select Sub-category',
                style: TextStyle(
                  fontFamily: 'Satoshi',
                  fontSize: 20,
                  fontVariations: [FontVariation('wght', 800)],
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              ...subCategories.map((sub) => ListTile(
                    title: Text(
                      sub,
                      style: const TextStyle(
                        fontFamily: 'Satoshi',
                        fontSize: 17,
                        fontVariations: [FontVariation('wght', 500)],
                      ),
                    ),
                    onTap: () {
                      onSelected(sub);
                      Navigator.pop(context);
                    },
                  )),
            ],
          ),
        ),
      );
    },
  );
}

/// Geographic mock data for state and district selection.
const Map<String, List<String>> locationsData = {
  'Tamil Nadu': ['Chennai', 'Coimbatore', 'Madurai', 'Trichy', 'Kanchipuram', 'Chengalpattu'],
  'Karnataka': ['Bengaluru', 'Mysuru', 'Hubli', 'Mangaluru', 'Belagavi'],
  'Kerala': ['Kochi', 'Thiruvananthapuram', 'Kozhikode', 'Thrissur'],
  'Maharashtra': ['Mumbai', 'Pune', 'Nagpur', 'Thane', 'Nashik'],
  'Delhi': ['New Delhi', 'North Delhi', 'South Delhi', 'East Delhi'],
};

/// Bottom sheet picker for states.
void showStateBottomSheet({
  required BuildContext context,
  required ValueChanged<String> onSelected,
}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Select State',
                style: TextStyle(
                  fontFamily: 'Satoshi',
                  fontSize: 20,
                  fontVariations: [FontVariation('wght', 800)],
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Expanded(
                child: ListView(
                  shrinkWrap: true,
                  children: locationsData.keys.map((state) => ListTile(
                        title: Text(
                          state,
                          style: const TextStyle(
                            fontFamily: 'Satoshi',
                            fontSize: 17,
                            fontVariations: [FontVariation('wght', 500)],
                          ),
                        ),
                        onTap: () {
                          onSelected(state);
                          Navigator.pop(context);
                        },
                      )).toList(),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

/// Bottom sheet picker for districts.
void showDistrictBottomSheet({
  required BuildContext context,
  required List<String> districts,
  required ValueChanged<String> onSelected,
}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Select District',
                style: TextStyle(
                  fontFamily: 'Satoshi',
                  fontSize: 20,
                  fontVariations: [FontVariation('wght', 800)],
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Expanded(
                child: ListView(
                  shrinkWrap: true,
                  children: districts.map((district) => ListTile(
                        title: Text(
                          district,
                          style: const TextStyle(
                            fontFamily: 'Satoshi',
                            fontSize: 17,
                            fontVariations: [FontVariation('wght', 500)],
                          ),
                        ),
                        onTap: () {
                          onSelected(district);
                          Navigator.pop(context);
                        },
                      )).toList(),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

/// Bottom sheet picker to Add or Edit pricing variant.
void showAddPriceBottomSheet({
  required BuildContext context,
  RentalPriceInfo? initialPrice,
  required void Function(RentalPriceInfo) onSave,
}) {
  final isEdit = initialPrice != null;

  String? selectedCount;
  String? selectedType;
  String initialAmountText = '';

  if (isEdit) {
    final durationParts = initialPrice.duration.split(' ');
    if (durationParts.length >= 2) {
      selectedCount = durationParts[0];
      selectedType = durationParts.sublist(1).join(' ');
    } else {
      selectedCount = '1';
      selectedType = initialPrice.duration;
    }
    initialAmountText = initialPrice.price.replaceAll('₹', '').replaceAll(',', '').trim();
  }

  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.white,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      final formKey = GlobalKey<FormState>();
      final amountController = TextEditingController(text: initialAmountText);

      return StatefulBuilder(
        builder: (context, setSheetState) {
          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 48,
                          height: 4,
                          decoration: BoxDecoration(
                            color: Colors.grey.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Row(
                        children: [
                          Expanded(
                            child: CustomDropdownField(
                              label: 'Pricing Type & Details',
                              hint: 'Select count',
                              value: selectedCount,
                              onTap: () {
                                showModalBottomSheet(
                                  context: context,
                                  backgroundColor: Colors.white,
                                  shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                                  ),
                                  builder: (context) {
                                    return SafeArea(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Padding(
                                            padding: EdgeInsets.all(AppSpacing.md),
                                            child: Text(
                                              'Select Count',
                                              style: TextStyle(
                                                fontFamily: 'Satoshi',
                                                fontSize: 20,
                                                fontVariations: [FontVariation('wght', 800)],
                                                color: Colors.black,
                                              ),
                                            ),
                                          ),
                                          ...['1', '2', '3', '4', '5', '6', '12'].map((count) => ListTile(
                                                title: Text(
                                                  count,
                                                  style: const TextStyle(
                                                    fontFamily: 'Satoshi',
                                                    fontSize: 17,
                                                    fontVariations: [FontVariation('wght', 500)],
                                                  ),
                                                ),
                                                onTap: () {
                                                  setSheetState(() {
                                                    selectedCount = count;
                                                  });
                                                  Navigator.pop(context);
                                                },
                                              )),
                                        ],
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: CustomDropdownField(
                              label: 'Pricing Type',
                              hint: 'Select pricing type',
                              value: selectedType,
                              onTap: () {
                                showModalBottomSheet(
                                  context: context,
                                  backgroundColor: Colors.white,
                                  shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                                  ),
                                  builder: (context) {
                                    return SafeArea(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Padding(
                                            padding: EdgeInsets.all(AppSpacing.md),
                                            child: Text(
                                              'Select Pricing Type',
                                              style: TextStyle(
                                                fontFamily: 'Satoshi',
                                                fontSize: 20,
                                                fontVariations: [FontVariation('wght', 800)],
                                                color: Colors.black,
                                              ),
                                            ),
                                          ),
                                          ...['Day', 'Days', 'Week', 'Weeks', 'Month', 'Months', 'Year', 'Years'].map((type) => ListTile(
                                                title: Text(
                                                  type,
                                                  style: const TextStyle(
                                                    fontFamily: 'Satoshi',
                                                    fontSize: 17,
                                                    fontVariations: [FontVariation('wght', 500)],
                                                  ),
                                                ),
                                                onTap: () {
                                                  setSheetState(() {
                                                    selectedType = type;
                                                  });
                                                  Navigator.pop(context);
                                                },
                                              )),
                                        ],
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      RenttifyTextField(
                        label: 'Amount',
                        controller: amountController,
                        hint: 'Enter listing price',
                        keyboardType: TextInputType.number,
                        trailingLabel: Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: Text(
                            '₹',
                            style: TextStyle(
                              fontFamily: 'Satoshi',
                              fontSize: 18,
                              fontVariations: const [FontVariation('wght', 700)],
                              color: AppColors.textSecondaryLight.withValues(alpha: 0.4),
                            ),
                          ),
                        ),
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Please enter amount';
                          }
                          if (double.tryParse(v.trim()) == null) {
                            return 'Please enter a valid number';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Row(
                        children: [
                          Expanded(
                            child: RenttifyButton(
                              label: 'Save',
                              onTap: () {
                                if (formKey.currentState?.validate() ?? false) {
                                  if (selectedCount == null) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Please select count')),
                                    );
                                    return;
                                  }
                                  if (selectedType == null) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Please select pricing type')),
                                    );
                                    return;
                                  }

                                  final duration = '$selectedCount $selectedType';
                                  final rawAmount = amountController.text.trim();
                                  final numValue = double.tryParse(rawAmount);
                                  String formattedAmount = rawAmount;
                                  if (numValue != null) {
                                    final intVal = numValue.toInt();
                                    if (intVal >= 1000) {
                                      final str = intVal.toString();
                                      formattedAmount = '${str.substring(0, str.length - 3)},${str.substring(str.length - 3)}';
                                    }
                                  }

                                  final price = '₹ $formattedAmount';
                                  onSave(RentalPriceInfo(duration: duration, price: price));
                                  Navigator.pop(context);
                                }
                              },
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: RenttifyButton(
                              label: 'Cancel',
                              isOutlined: true,
                              onTap: () => Navigator.pop(context),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      );
    },
  );
}
