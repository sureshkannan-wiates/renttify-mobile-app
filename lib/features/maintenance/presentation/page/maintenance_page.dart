import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/widgets/status_page_widget.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../core/router/app_router.dart';

/// Page shown when the app is under maintenance.
class MaintenancePage extends StatelessWidget {
  const MaintenancePage({super.key});

  @override
  Widget build(BuildContext context) {
    return StatusPageWidget(
      imagePath: AppImages.maintenanceScreen,
      title: "We're Making Things Better",
      subtitle:
          "Rentitify is getting a quick upgrade. We'll be back shortly with a smoother renting experience.",
      canPop: false,
    );
  }
}
