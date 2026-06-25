import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/constants/app_icons.dart';
import '../../core/theme/app_theme.dart';

/// A reusable search and filter bar widget shared between Home, Explore, and View All screens.
class SearchFilterBar extends StatefulWidget {
  const SearchFilterBar({
    super.key,
    required this.hintText,
    this.controller,
    this.onChanged,
    this.onClear,
    this.onSearchTap,
    this.onFilterTap,
    this.readOnly = true,
    this.padding = const EdgeInsets.symmetric(horizontal: AppSpacing.md),
  });

  final String hintText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onClear;
  final VoidCallback? onSearchTap;
  final VoidCallback? onFilterTap;
  final bool readOnly;
  final EdgeInsetsGeometry padding;

  @override
  State<SearchFilterBar> createState() => _SearchFilterBarState();
}

class _SearchFilterBarState extends State<SearchFilterBar> {
  late TextEditingController _effectiveController;
  late FocusNode _focusNode;
  bool _showClearButton = false;

  @override
  void initState() {
    super.initState();
    _effectiveController = widget.controller ?? TextEditingController();
    _focusNode = FocusNode();
    _showClearButton = _effectiveController.text.isNotEmpty;
    _effectiveController.addListener(_handleTextChange);
  }

  @override
  void didUpdateWidget(covariant SearchFilterBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      oldWidget.controller?.removeListener(_handleTextChange);
      if (widget.controller == null) {
        _effectiveController = TextEditingController();
      } else {
        _effectiveController = widget.controller!;
      }
      _effectiveController.addListener(_handleTextChange);
      _showClearButton = _effectiveController.text.isNotEmpty;
    }
  }

  @override
  void dispose() {
    _effectiveController.removeListener(_handleTextChange);
    if (widget.controller == null) {
      _effectiveController.dispose();
    }
    _focusNode.dispose();
    super.dispose();
  }

  void _handleTextChange() {
    final hasText = _effectiveController.text.isNotEmpty;
    if (hasText != _showClearButton) {
      setState(() {
        _showClearButton = hasText;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: widget.padding,
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: widget.readOnly
                  ? widget.onSearchTap
                  : () {
                      _focusNode.requestFocus();
                    },
              behavior: HitTestBehavior.opaque,
              child: Container(
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  border: Border.all(
                    color: AppColors.borderLight,
                    width: 1.0,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const SizedBox(width: AppSpacing.md),
                    SvgPicture.asset(
                      AppIcons.searchIcon,
                      width: 20,
                      height: 20,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: widget.readOnly
                          ? Text(
                              widget.hintText,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontFamily: 'Satoshi',
                                fontSize: 17,
                                fontVariations: [FontVariation('wght', 500)],
                                color: AppColors.textSecondaryLight,
                                letterSpacing: -0.8,
                              ),
                            )
                          : TextField(
                              controller: _effectiveController,
                              focusNode: _focusNode,
                              onChanged: widget.onChanged,
                              style: const TextStyle(
                                fontFamily: 'Satoshi',
                                fontSize: 17,
                                fontVariations: [FontVariation('wght', 500)],
                                color: AppColors.textSecondaryLight,
                                letterSpacing: -0.8,
                              ),
                              decoration: InputDecoration(
                                hintText: widget.hintText,
                                hintStyle: const TextStyle(
                                  fontFamily: 'Satoshi',
                                  fontSize: 17,
                                  fontVariations: [FontVariation('wght', 500)],
                                  color: AppColors.textSecondaryLight,
                                  letterSpacing: -0.8,
                                ),
                                border: InputBorder.none,
                                isDense: true,
                                contentPadding: EdgeInsets.zero,
                                suffixIcon: _showClearButton
                                    ? IconButton(
                                        padding: EdgeInsets.zero,
                                        constraints: const BoxConstraints(),
                                        icon: const Icon(
                                          Icons.clear,
                                          color: AppColors.textTertiaryLight,
                                          size: 20,
                                        ),
                                        onPressed: () {
                                          _effectiveController.clear();
                                          widget.onClear?.call();
                                        },
                                      )
                                    : null,
                              ),
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          GestureDetector(
            onTap: widget.onFilterTap,
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(
                  color: AppColors.borderLight,
                  width: 1.0,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: SvgPicture.asset(
                  AppIcons.filterIcon,
                  width: 25,
                  height: 25,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

