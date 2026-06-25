import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/widgets/status_page_widget.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../core/constants/text_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../application/no_connection_state.dart';

/// Page shown when internet connection is lost.
/// Prevents popping manually and provides a retry mechanism.
class NoConnectionPage extends ConsumerStatefulWidget {
  const NoConnectionPage({super.key});

  @override
  ConsumerState<NoConnectionPage> createState() => _NoConnectionPageState();
}

class _NoConnectionPageState extends ConsumerState<NoConnectionPage> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return StatusPageWidget(
      imagePath: AppImages.connectionLost,
      title: TextConstants.connectionLostTitle,
      subtitle: TextConstants.connectionLostSubtitle,
      subtitleColor: AppColors.subtext,
      buttonLabel: TextConstants.tryAgain,
      buttonKey: const Key('no_connection_retry_button'),
      isButtonLoading: _isLoading,
      onButtonTap: () async {
        setState(() {
          _isLoading = true;
        });
        try {
          final connected = await ref
              .read(noConnectionStateProvider.notifier)
              .checkInternetConnection();
          if (context.mounted) {
            if (!connected) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(TextConstants.noInternetSubtitle),
                  duration: Duration(seconds: 2),
                ),
              );
              return;
            }

            // Network is back, invoke original failed action & pop
            final retryAction = ref.read(noConnectionStateProvider);
            retryAction?.call();
            context.pop();
          }
        } finally {
          if (mounted) {
            setState(() {
              _isLoading = false;
            });
          }
        }
      },
    );
  }
}
