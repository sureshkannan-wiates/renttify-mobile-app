// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_profile_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$CreateProfileState {
  String get fullName => throw _privateConstructorUsedError;
  String get phoneNumber => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;

  /// The locally-picked profile image file. Null when using placeholder.
  File? get profileImage => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isSuccess => throw _privateConstructorUsedError;
  ProfileFailure? get failure => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $CreateProfileStateCopyWith<CreateProfileState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateProfileStateCopyWith<$Res> {
  factory $CreateProfileStateCopyWith(
          CreateProfileState value, $Res Function(CreateProfileState) then) =
      _$CreateProfileStateCopyWithImpl<$Res, CreateProfileState>;
  @useResult
  $Res call(
      {String fullName,
      String phoneNumber,
      String email,
      File? profileImage,
      bool isLoading,
      bool isSuccess,
      ProfileFailure? failure});
}

/// @nodoc
class _$CreateProfileStateCopyWithImpl<$Res, $Val extends CreateProfileState>
    implements $CreateProfileStateCopyWith<$Res> {
  _$CreateProfileStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fullName = null,
    Object? phoneNumber = null,
    Object? email = null,
    Object? profileImage = freezed,
    Object? isLoading = null,
    Object? isSuccess = null,
    Object? failure = freezed,
  }) {
    return _then(_value.copyWith(
      fullName: null == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      profileImage: freezed == profileImage
          ? _value.profileImage
          : profileImage // ignore: cast_nullable_to_non_nullable
              as File?,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      failure: freezed == failure
          ? _value.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as ProfileFailure?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreateProfileStateImplCopyWith<$Res>
    implements $CreateProfileStateCopyWith<$Res> {
  factory _$$CreateProfileStateImplCopyWith(_$CreateProfileStateImpl value,
          $Res Function(_$CreateProfileStateImpl) then) =
      __$$CreateProfileStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String fullName,
      String phoneNumber,
      String email,
      File? profileImage,
      bool isLoading,
      bool isSuccess,
      ProfileFailure? failure});
}

/// @nodoc
class __$$CreateProfileStateImplCopyWithImpl<$Res>
    extends _$CreateProfileStateCopyWithImpl<$Res, _$CreateProfileStateImpl>
    implements _$$CreateProfileStateImplCopyWith<$Res> {
  __$$CreateProfileStateImplCopyWithImpl(_$CreateProfileStateImpl _value,
      $Res Function(_$CreateProfileStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fullName = null,
    Object? phoneNumber = null,
    Object? email = null,
    Object? profileImage = freezed,
    Object? isLoading = null,
    Object? isSuccess = null,
    Object? failure = freezed,
  }) {
    return _then(_$CreateProfileStateImpl(
      fullName: null == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      profileImage: freezed == profileImage
          ? _value.profileImage
          : profileImage // ignore: cast_nullable_to_non_nullable
              as File?,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      failure: freezed == failure
          ? _value.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as ProfileFailure?,
    ));
  }
}

/// @nodoc

class _$CreateProfileStateImpl extends _CreateProfileState {
  const _$CreateProfileStateImpl(
      {this.fullName = '',
      this.phoneNumber = '',
      this.email = '',
      this.profileImage,
      this.isLoading = false,
      this.isSuccess = false,
      this.failure})
      : super._();

  @override
  @JsonKey()
  final String fullName;
  @override
  @JsonKey()
  final String phoneNumber;
  @override
  @JsonKey()
  final String email;

  /// The locally-picked profile image file. Null when using placeholder.
  @override
  final File? profileImage;
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isSuccess;
  @override
  final ProfileFailure? failure;

  @override
  String toString() {
    return 'CreateProfileState(fullName: $fullName, phoneNumber: $phoneNumber, email: $email, profileImage: $profileImage, isLoading: $isLoading, isSuccess: $isSuccess, failure: $failure)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateProfileStateImpl &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.profileImage, profileImage) ||
                other.profileImage == profileImage) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, fullName, phoneNumber, email,
      profileImage, isLoading, isSuccess, failure);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateProfileStateImplCopyWith<_$CreateProfileStateImpl> get copyWith =>
      __$$CreateProfileStateImplCopyWithImpl<_$CreateProfileStateImpl>(
          this, _$identity);
}

abstract class _CreateProfileState extends CreateProfileState {
  const factory _CreateProfileState(
      {final String fullName,
      final String phoneNumber,
      final String email,
      final File? profileImage,
      final bool isLoading,
      final bool isSuccess,
      final ProfileFailure? failure}) = _$CreateProfileStateImpl;
  const _CreateProfileState._() : super._();

  @override
  String get fullName;
  @override
  String get phoneNumber;
  @override
  String get email;
  @override

  /// The locally-picked profile image file. Null when using placeholder.
  File? get profileImage;
  @override
  bool get isLoading;
  @override
  bool get isSuccess;
  @override
  ProfileFailure? get failure;
  @override
  @JsonKey(ignore: true)
  _$$CreateProfileStateImplCopyWith<_$CreateProfileStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
