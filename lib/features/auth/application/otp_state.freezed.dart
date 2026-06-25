// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'otp_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$OtpState {
  String get otpValue => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isVerified => throw _privateConstructorUsedError;
  int get resendCountdown => throw _privateConstructorUsedError;
  bool get canResend => throw _privateConstructorUsedError;
  AuthFailure? get failure => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $OtpStateCopyWith<OtpState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OtpStateCopyWith<$Res> {
  factory $OtpStateCopyWith(OtpState value, $Res Function(OtpState) then) =
      _$OtpStateCopyWithImpl<$Res, OtpState>;
  @useResult
  $Res call(
      {String otpValue,
      bool isLoading,
      bool isVerified,
      int resendCountdown,
      bool canResend,
      AuthFailure? failure});
}

/// @nodoc
class _$OtpStateCopyWithImpl<$Res, $Val extends OtpState>
    implements $OtpStateCopyWith<$Res> {
  _$OtpStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? otpValue = null,
    Object? isLoading = null,
    Object? isVerified = null,
    Object? resendCountdown = null,
    Object? canResend = null,
    Object? failure = freezed,
  }) {
    return _then(_value.copyWith(
      otpValue: null == otpValue
          ? _value.otpValue
          : otpValue // ignore: cast_nullable_to_non_nullable
              as String,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isVerified: null == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      resendCountdown: null == resendCountdown
          ? _value.resendCountdown
          : resendCountdown // ignore: cast_nullable_to_non_nullable
              as int,
      canResend: null == canResend
          ? _value.canResend
          : canResend // ignore: cast_nullable_to_non_nullable
              as bool,
      failure: freezed == failure
          ? _value.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as AuthFailure?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OtpStateImplCopyWith<$Res>
    implements $OtpStateCopyWith<$Res> {
  factory _$$OtpStateImplCopyWith(
          _$OtpStateImpl value, $Res Function(_$OtpStateImpl) then) =
      __$$OtpStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String otpValue,
      bool isLoading,
      bool isVerified,
      int resendCountdown,
      bool canResend,
      AuthFailure? failure});
}

/// @nodoc
class __$$OtpStateImplCopyWithImpl<$Res>
    extends _$OtpStateCopyWithImpl<$Res, _$OtpStateImpl>
    implements _$$OtpStateImplCopyWith<$Res> {
  __$$OtpStateImplCopyWithImpl(
      _$OtpStateImpl _value, $Res Function(_$OtpStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? otpValue = null,
    Object? isLoading = null,
    Object? isVerified = null,
    Object? resendCountdown = null,
    Object? canResend = null,
    Object? failure = freezed,
  }) {
    return _then(_$OtpStateImpl(
      otpValue: null == otpValue
          ? _value.otpValue
          : otpValue // ignore: cast_nullable_to_non_nullable
              as String,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isVerified: null == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      resendCountdown: null == resendCountdown
          ? _value.resendCountdown
          : resendCountdown // ignore: cast_nullable_to_non_nullable
              as int,
      canResend: null == canResend
          ? _value.canResend
          : canResend // ignore: cast_nullable_to_non_nullable
              as bool,
      failure: freezed == failure
          ? _value.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as AuthFailure?,
    ));
  }
}

/// @nodoc

class _$OtpStateImpl extends _OtpState {
  const _$OtpStateImpl(
      {this.otpValue = '',
      this.isLoading = false,
      this.isVerified = false,
      this.resendCountdown = 30,
      this.canResend = false,
      this.failure})
      : super._();

  @override
  @JsonKey()
  final String otpValue;
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isVerified;
  @override
  @JsonKey()
  final int resendCountdown;
  @override
  @JsonKey()
  final bool canResend;
  @override
  final AuthFailure? failure;

  @override
  String toString() {
    return 'OtpState(otpValue: $otpValue, isLoading: $isLoading, isVerified: $isVerified, resendCountdown: $resendCountdown, canResend: $canResend, failure: $failure)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OtpStateImpl &&
            (identical(other.otpValue, otpValue) ||
                other.otpValue == otpValue) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            (identical(other.resendCountdown, resendCountdown) ||
                other.resendCountdown == resendCountdown) &&
            (identical(other.canResend, canResend) ||
                other.canResend == canResend) &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, otpValue, isLoading, isVerified,
      resendCountdown, canResend, failure);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OtpStateImplCopyWith<_$OtpStateImpl> get copyWith =>
      __$$OtpStateImplCopyWithImpl<_$OtpStateImpl>(this, _$identity);
}

abstract class _OtpState extends OtpState {
  const factory _OtpState(
      {final String otpValue,
      final bool isLoading,
      final bool isVerified,
      final int resendCountdown,
      final bool canResend,
      final AuthFailure? failure}) = _$OtpStateImpl;
  const _OtpState._() : super._();

  @override
  String get otpValue;
  @override
  bool get isLoading;
  @override
  bool get isVerified;
  @override
  int get resendCountdown;
  @override
  bool get canResend;
  @override
  AuthFailure? get failure;
  @override
  @JsonKey(ignore: true)
  _$$OtpStateImplCopyWith<_$OtpStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
