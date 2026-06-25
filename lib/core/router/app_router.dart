import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/auth/presentation/pages/login/page/login_page.dart';
import '../../features/auth/presentation/pages/otp/page/otp_page.dart';
import '../../features/create_profile/presentation/page/create_profile_page.dart';
import '../../features/create_profile/presentation/page/profile_success_page.dart';
import '../../features/location/presentation/pages/allow_location/page/allow_location_page.dart';
import '../../features/location/presentation/pages/choose_location/page/choose_location_page.dart';
import '../../features/onboarding/presentation/page/onboarding_page.dart';
import '../../features/splash/presentation/page/splash_page.dart';
import '../../features/update/presentation/pages/update_page.dart';
import '../../features/home/presentation/pages/main_navigation/page/main_navigation_page.dart';
import '../../features/home/presentation/pages/view_all/page/view_all_page.dart';
import '../../features/home/presentation/pages/view_details/page/view_details_page.dart';
import '../../features/home/presentation/pages/add_rental/page/add_rental_page.dart';
import '../../features/home/presentation/pages/add_rental/page/add_rental_pricing_page.dart';
import '../../features/home/presentation/pages/add_rental/page/add_rental_images_page.dart';
import '../../features/add_service/presentation/pages/add_service_profile_page.dart';
import '../../features/add_service/presentation/pages/add_service_basic_info_page.dart';
import '../../features/add_service/presentation/pages/add_service_areas_page.dart';
import '../../features/add_service/presentation/pages/add_service_availability_page.dart';
import '../../features/add_service/presentation/pages/add_service_gallery_page.dart';
import '../../features/home/presentation/pages/profile/page/profile_page.dart';
import '../../features/home/presentation/pages/profile/page/my_rentals_page.dart';
import '../../features/home/presentation/pages/profile/page/manage_rental_page.dart';
import '../../features/home/presentation/pages/profile/page/boost_listings_page.dart';
import '../../features/home/presentation/pages/profile/page/manage_boost_page.dart';
import '../../features/home/presentation/pages/profile/page/boost_summary_page.dart';
import '../../features/home/presentation/pages/profile/page/boost_success_page.dart';
import '../../features/home/presentation/pages/profile/page/settings_page.dart';
import '../../features/maintenance/presentation/page/maintenance_page.dart';
import '../../features/no_connection/presentation/page/no_connection_page.dart';

part 'app_router.g.dart';

/// Centralised route name and path constants.
/// Always use these constants instead of hardcoding strings in UI components.
abstract final class AppRoutes {
  static const String splash = 'splash';
  static const String onboarding = 'onboarding';
  static const String login = 'login';
  static const String otp = 'otp';
  static const String createProfile = 'createProfile';
  static const String profileSuccess = 'profileSuccess';
  static const String allowLocation = 'allowLocation';
  static const String chooseLocation = 'chooseLocation';
  static const String home = 'home';
  static const String viewAll = 'viewAll';
  static const String viewDetails = 'viewDetails';
  static const String addRental = 'addRental';
  static const String addRentalPricing = 'addRentalPricing';
  static const String addRentalImages = 'addRentalImages';
  static const String profile = 'profile';
  static const String settings = 'settings';
  static const String editProfile = 'editProfile';
  static const String myRentals = 'myRentals';
  static const String manageRental = 'manageRental';
  static const String boostListings = 'boostListings';
  static const String manageBoost = 'manageBoost';
  static const String boostSummary = 'boostSummary';
  static const String boostSuccess = 'boostSuccess';
  static const String addServiceProfile = 'addServiceProfile';
  static const String addServiceBasicInfo = 'addServiceBasicInfo';
  static const String addServiceAreas = 'addServiceAreas';
  static const String addServiceAvailability = 'addServiceAvailability';
  static const String addServiceGallery = 'addServiceGallery';
  static const String noConnection = 'noConnection';
  static const String update = 'update';
  static const String maintenance = 'maintenance';

  static const String splashPath = '/';
  static const String updatePath = '/update';
  static const String onboardingPath = '/onboarding';
  static const String loginPath = '/login';
  static const String otpPath = '/otp';
  static const String createProfilePath = '/create-profile';
  static const String profileSuccessPath = '/profile-success';
  static const String allowLocationPath = '/allow-location';
  static const String chooseLocationPath = '/choose-location';
  static const String homePath = '/home';
  static const String viewAllPath = '/view-all';
  static const String viewDetailsPath = '/view-details';
  static const String addRentalPath = '/add-rental';
  static const String addRentalPricingPath = '/add-rental-pricing';
  static const String addRentalImagesPath = '/add-rental-images';
  static const String profilePath = '/profile';
  static const String settingsPath = '/settings';
  static const String editProfilePath = '/edit-profile';
  static const String myRentalsPath = '/my-rentals';
  static const String manageRentalPath = '/manage-rental';
  static const String boostListingsPath = '/boost-listings';
  static const String manageBoostPath = '/manage-boost';
  static const String boostSummaryPath = '/boost-summary';
  static const String boostSuccessPath = '/boost-success';
  static const String addServiceProfilePath = '/add-service-profile';
  static const String addServiceBasicInfoPath = '/add-service-basic-info';
  static const String addServiceAreasPath = '/add-service-areas';
  static const String addServiceAvailabilityPath = '/add-service-availability';
  static const String addServiceGalleryPath = '/add-service-gallery';
  static const String noConnectionPath = '/no-connection';
  static const String maintenancePath = '/maintenance';
}

@riverpod
GoRouter appRouterWithState(Ref ref) {
  return GoRouter(
    initialLocation: AppRoutes.splashPath,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: AppRoutes.splashPath,
        name: AppRoutes.splash,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: AppRoutes.onboardingPath,
        name: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: AppRoutes.loginPath,
        name: AppRoutes.login,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: AppRoutes.otpPath,
        name: AppRoutes.otp,
        builder: (context, state) {
          final phone = state.uri.queryParameters['phone'] ?? '';
          final dialCode = state.uri.queryParameters['dialCode'] ?? '+91';
          final flag = state.uri.queryParameters['flag'] ?? '🇮🇳';
          return OtpPage(phone: phone, dialCode: dialCode, flag: flag);
        },
      ),
      GoRoute(
        path: AppRoutes.createProfilePath,
        name: AppRoutes.createProfile,
        builder: (context, state) {
          final phone = state.uri.queryParameters['phone'] ?? '';
          final dialCode = state.uri.queryParameters['dialCode'] ?? '+91';
          return CreateProfilePage(phone: phone, dialCode: dialCode);
        },
      ),
      GoRoute(
        path: AppRoutes.profileSuccessPath,
        name: AppRoutes.profileSuccess,
        builder: (context, state) => const ProfileSuccessPage(),
      ),
      GoRoute(
        path: AppRoutes.allowLocationPath,
        name: AppRoutes.allowLocation,
        builder: (context, state) => const AllowLocationPage(),
      ),
      GoRoute(
        path: AppRoutes.chooseLocationPath,
        name: AppRoutes.chooseLocation,
        builder: (context, state) => const ChooseLocationPage(),
      ),
      GoRoute(
        path: AppRoutes.homePath,
        name: AppRoutes.home,
        builder: (context, state) => const MainNavigationPage(),
      ),
      GoRoute(
        path: AppRoutes.viewAllPath,
        name: AppRoutes.viewAll,
        builder: (context, state) {
          final type = state.uri.queryParameters['type'] ?? 'rentals';
          return ViewAllPage(type: type);
        },
      ),
      GoRoute(
        path: AppRoutes.viewDetailsPath,
        name: AppRoutes.viewDetails,
        builder: (context, state) {
          final providerName = state.uri.queryParameters['providerName'] ?? 'Lakshmi R';
          final type = state.uri.queryParameters['type'] ?? 'assistance';
          return ViewDetailsPage(providerName: providerName, type: type);
        },
      ),
      GoRoute(
        path: AppRoutes.addRentalPath,
        name: AppRoutes.addRental,
        builder: (context, state) => const AddRentalPage(),
      ),
      GoRoute(
        path: AppRoutes.addRentalPricingPath,
        name: AppRoutes.addRentalPricing,
        builder: (context, state) => const AddRentalPricingPage(),
      ),
      GoRoute(
        path: AppRoutes.addRentalImagesPath,
        name: AppRoutes.addRentalImages,
        builder: (context, state) => const AddRentalImagesPage(),
      ),
      GoRoute(
        path: AppRoutes.profilePath,
        name: AppRoutes.profile,
        builder: (context, state) => const ProfilePage(),
      ),
      GoRoute(
        path: AppRoutes.settingsPath,
        name: AppRoutes.settings,
        builder: (context, state) => const SettingsPage(),
      ),
      GoRoute(
        path: AppRoutes.editProfilePath,
        name: AppRoutes.editProfile,
        builder: (context, state) => const CreateProfilePage(
          phone: '',
          dialCode: '',
          isEditMode: true,
        ),
      ),
      GoRoute(
        path: AppRoutes.myRentalsPath,
        name: AppRoutes.myRentals,
        builder: (context, state) => const MyRentalsPage(),
      ),
      GoRoute(
        path: AppRoutes.manageRentalPath,
        name: AppRoutes.manageRental,
        builder: (context, state) => const ManageRentalPage(),
      ),
      GoRoute(
        path: AppRoutes.boostListingsPath,
        name: AppRoutes.boostListings,
        builder: (context, state) => const BoostListingsPage(),
      ),
      GoRoute(
        path: AppRoutes.manageBoostPath,
        name: AppRoutes.manageBoost,
        builder: (context, state) => const ManageBoostPage(),
      ),
      GoRoute(
        path: AppRoutes.boostSummaryPath,
        name: AppRoutes.boostSummary,
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const BoostSummaryPage(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          barrierColor: Colors.black.withValues(alpha: 0.5),
          opaque: false,
        ),
      ),
      GoRoute(
        path: AppRoutes.boostSuccessPath,
        name: AppRoutes.boostSuccess,
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const BoostSuccessPage(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          barrierColor: Colors.black.withValues(alpha: 0.5),
          opaque: false,
        ),
      ),
      GoRoute(
        path: AppRoutes.addServiceProfilePath,
        name: AppRoutes.addServiceProfile,
        builder: (context, state) => const AddServiceProfilePage(),
      ),
      GoRoute(
        path: AppRoutes.addServiceBasicInfoPath,
        name: AppRoutes.addServiceBasicInfo,
        builder: (context, state) => const AddServiceBasicInfoPage(),
      ),
      GoRoute(
        path: AppRoutes.addServiceAreasPath,
        name: AppRoutes.addServiceAreas,
        builder: (context, state) => const AddServiceAreasPage(),
      ),
      GoRoute(
        path: AppRoutes.addServiceAvailabilityPath,
        name: AppRoutes.addServiceAvailability,
        builder: (context, state) => const AddServiceAvailabilityPage(),
      ),
      GoRoute(
        path: AppRoutes.addServiceGalleryPath,
        name: AppRoutes.addServiceGallery,
        builder: (context, state) => const AddServiceGalleryPage(),
      ),
      GoRoute(
        path: AppRoutes.noConnectionPath,
        name: AppRoutes.noConnection,
        builder: (context, state) => const NoConnectionPage(),
      ),
      GoRoute(
        path: AppRoutes.updatePath,
        name: AppRoutes.update,
        builder: (context, state) {
          final nextPath = state.uri.queryParameters['next'] ?? AppRoutes.loginPath;
          return UpdatePage(nextPath: nextPath);
        },
      ),
      GoRoute(
        path: AppRoutes.maintenancePath,
        name: AppRoutes.maintenance,
        builder: (context, state) => const MaintenancePage(),
      ),
    ],
  );
}

// ─── Temporary placeholder until the home feature is built ───────────────────

class _PlaceholderHomePage extends StatelessWidget {
  const _PlaceholderHomePage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Renttify')),
      body: const Center(
        child: Text('Home — coming soon!'),
      ),
    );
  }
}
