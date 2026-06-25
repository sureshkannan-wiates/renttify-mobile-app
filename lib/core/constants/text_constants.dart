/// Centralized text constants for all string literals used in the app.
///
/// Never hard-code string literals in widgets or pages.
/// Always reference strings from this class.
class TextConstants {
  TextConstants._();

  // ── App Brand ──────────────────────────────────────────────────────────────
  static const String appName = 'Renttify';
  static const String appVersion = 'v2.2';

  // ── Onboarding ─────────────────────────────────────────────────────────────
  static const String onboardingSkip = 'Skip';
  static const String onboardingNext = 'Next';
  static const String onboardingGetStarted = 'Get Started';

  // Onboarding slides
  static const String onboardingTitle1 = 'Find Trusted Services\nNear You';
  static const String onboardingSubtitle1 =
      'From electricians to tutors — discover and book verified local professionals in minutes.';

  static const String onboardingTitle2 = 'List Your Skill,\nEarn More';
  static const String onboardingSubtitle2 =
      'Turn your expertise into income. Set your availability, showcase your work, and get hired.';

  static const String onboardingTitle3 = 'Safe, Simple,\nand Transparent';
  static const String onboardingSubtitle3 =
      'Every transaction is tracked, every provider is reviewed. Your safety is our priority.';

  // ── Create Profile ─────────────────────────────────────────────────────────
  static const String createProfileTitle = 'Let\'s setup your profile';
  static const String createProfileSubtitle =
      'Add a few details to personalize your experience and get better recommendations.';
  static const String createProfileFullNameLabel = 'Full Name*';
  static const String createProfileFullNameHint = 'Enter your full name';
  static const String createProfileMobileLabel = 'Mobile Number';
  static const String createProfileEmailLabel = 'Email Address';
  static const String createProfileEmailHint = 'Enter email address';
  static const String createProfileButton = 'Create Profile';
  static const String createProfileSecureBanner = 'Your data is secure and private.';
  static const String profileCompletedTitle = 'Profile Completed\nSuccessfully!';
  static const String profileCompletedSubtitle =
      'Your profile is ready. Start exploring rentals and services around you.';
  static const String startExploring = 'Start Exploring';

  // ── Location Access Screen ──────────────────────────────────────────────────
  static const String locationTitle = 'Allow Location Access';
  static const String locationSubtitle =
      'Enable location access to find nearby products, services, and personalized recommendations.';
  static const String locationAllowButton = 'Allow Access';
  static const String locationNotNowButton = 'Not Now';

  // ── Choose Location Screen ──────────────────────────────────────────────────
  static const String chooseLocationTitle = 'Choose Your Location';
  static const String chooseLocationSubtitle =
      'Search your area or enable location access to discover nearby rentals and services.';
  static const String searchLocationHint = 'Search city, area, or pincode';
  static const String useCurrentLocation = 'Use Current Location';
  static const String useCurrentLocationSubtitle = 'Automatically detect your location';
  static const String popularCities = 'Popular Cities';
  static const String searchResults = 'Search Results';
  static const String continueText = 'Continue';

  // ── Auth — Login Page ──────────────────────────────────────────────────────
  static const String loginTitle = 'Welcome Back';
  static const String loginSubtitle = 'Sign in to continue';
  static const String loginHeroTitle = 'Discover Human\nAssistance & Services';
  static const String loginHeroSubtitle =
      'Explore products, services, and verified providers\nacross your city.';
  static const String sendOtp = 'Send OTP';
  static const String exploreNow = 'Explore Now';
  static const String continueAsGuest = 'Continue as Guest';
  static const String orContinueWith = 'or continue with';
  static const String byContiuingAgreement = 'By continuing, you agree to our ';
  static const String termsOfService = 'Terms of Service';
  static const String and = ' & ';
  static const String privacyPolicy = 'Privacy Policy';

  // ── Auth — OTP Page ────────────────────────────────────────────────────────
  static const String otpTitle = 'Verify Your Number';
  static const String otpSubtitlePrefix = 'Enter the 6-digit code sent to your mobile';
  static const String otpVerify = 'Verify';
  static const String otpResend = 'Resend OTP';
  static const String otpResendIn = 'Resend in ';
  static const String otpResendSeconds = 's';

  // ── Navigation & Actions ───────────────────────────────────────────────────
  static const String back = 'Back';
  static const String retry = 'Retry';
  static const String loading = 'Loading...';

  // ── Empty / Error States ───────────────────────────────────────────────────
  static const String errorGenericTitle = 'Something went wrong';
  static const String errorGenericSubtitle =
      'An unexpected error occurred. Please try again.';
  static const String emptyStateTitle = 'Nothing here yet';
  static const String emptyStateSubtitle =
      'Check back later or try a different search.';

  // ── Network ────────────────────────────────────────────────────────────────
  static const String noInternetTitle = 'No Internet Connection';
  static const String noInternetSubtitle =
      'Please check your connection and try again.';
  static const String connectionLostTitle = 'Connection Lost';
  static const String connectionLostSubtitle =
      'Check your internet connection and try again.';
  static const String tryAgain = 'Try Again';
}
