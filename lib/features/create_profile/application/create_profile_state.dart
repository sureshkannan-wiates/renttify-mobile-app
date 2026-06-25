import 'dart:io';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/failures/profile_failure.dart';

part 'create_profile_state.freezed.dart';
part 'create_profile_state.g.dart';

// ─────────────────────────────────────────────────────────────────────────────
// State model
// ─────────────────────────────────────────────────────────────────────────────

@freezed
class CreateProfileState with _$CreateProfileState {
  const factory CreateProfileState({
    @Default('') String fullName,
    @Default('') String phoneNumber,
    @Default('') String email,

    /// The locally-picked profile image file. Null when using placeholder.
    File? profileImage,

    @Default(false) bool isLoading,
    @Default(false) bool isSuccess,
    ProfileFailure? failure,
  }) = _CreateProfileState;

  const CreateProfileState._();

  bool get isFormValid => fullName.trim().length >= 2;
}

// ─────────────────────────────────────────────────────────────────────────────
// Notifier
// ─────────────────────────────────────────────────────────────────────────────

@riverpod
class CreateProfileNotifier extends _$CreateProfileNotifier {
  @override
  CreateProfileState build() => const CreateProfileState();

  /// Pre-fill the phone number received from the OTP step.
  void setPhoneNumber(String phone) {
    state = state.copyWith(phoneNumber: phone);
  }

  void onNameChanged(String value) {
    state = state.copyWith(fullName: value, failure: null);
  }

  void onEmailChanged(String value) {
    state = state.copyWith(email: value, failure: null);
  }

  void onImagePicked(File? file) {
    state = state.copyWith(profileImage: file);
  }

  /// Validates and submits the profile.
  /// Uses a 1-second delay as a stub for the real API call.
  Future<void> createProfile() async {
    // Basic validation
    if (state.fullName.trim().length < 2) {
      state = state.copyWith(failure: const InvalidNameFailure());
      return;
    }

    final email = state.email.trim();
    if (email.isNotEmpty && !_isValidEmail(email)) {
      state = state.copyWith(failure: const InvalidEmailFailure());
      return;
    }

    state = state.copyWith(isLoading: true, failure: null);
    await Future<void>.delayed(const Duration(seconds: 1));
    state = state.copyWith(isLoading: false, isSuccess: true);
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w\.-]+@[\w\.-]+\.\w{2,}$').hasMatch(email);
  }
}
