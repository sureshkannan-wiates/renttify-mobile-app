import 'package:flutter/material.dart';
import 'renttify_button.dart';

class AsyncButton extends StatefulWidget {
  final String text;
  final Future<void> Function()? onPressed;
  final IconData? icon;

  const AsyncButton({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
  });

  @override
  State<AsyncButton> createState() => _AsyncButtonState();
}

class _AsyncButtonState extends State<AsyncButton> {
  bool _isLoading = false;

  Future<void> _handlePress() async {
    if (widget.onPressed == null) return;
    setState(() => _isLoading = true);
    try {
      await widget.onPressed!();
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return RenttifyButton(
      label: widget.text,
      onTap: widget.onPressed == null ? () {} : _handlePress,
      isLoading: _isLoading,
      isEnabled: widget.onPressed != null,
    );
  }
}

