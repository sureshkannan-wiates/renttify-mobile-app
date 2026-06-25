// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'phone_auth_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$PhoneAuthState {
  String get phoneNumber => throw _privateConstructorUsedError;
  CountryInfo get selectedCountry => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  AuthFailure? get failure => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $PhoneAuthStateCopyWith<PhoneAuthState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PhoneAuthStateCopyWith<$Res> {
  factory $PhoneAuthStateCopyWith(
          PhoneAuthState value, $Res Function(PhoneAuthState) then) =
      _$PhoneAuthStateCopyWithImpl<$Res, PhoneAuthState>;
  @useResult
  $Res call(
      {String phoneNumber,
      CountryInfo selectedCountry,
      bool isLoading,
      AuthFailure? failure});

  $CountryInfoCopyWith<$Res> get selectedCountry;
}

/// @nodoc
class _$PhoneAuthStateCopyWithImpl<$Res, $Val extends PhoneAuthState>
    implements $PhoneAuthStateCopyWith<$Res> {
  _$PhoneAuthStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phoneNumber = null,
    Object? selectedCountry = null,
    Object? isLoading = null,
    Object? failure = freezed,
  }) {
    return _then(_value.copyWith(
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      selectedCountry: null == selectedCountry
          ? _value.selectedCountry
          : selectedCountry // ignore: cast_nullable_to_non_nullable
              as CountryInfo,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      failure: freezed == failure
          ? _value.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as AuthFailure?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $CountryInfoCopyWith<$Res> get selectedCountry {
    return $CountryInfoCopyWith<$Res>(_value.selectedCountry, (value) {
      return _then(_value.copyWith(selectedCountry: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PhoneAuthStateImplCopyWith<$Res>
    implements $PhoneAuthStateCopyWith<$Res> {
  factory _$$PhoneAuthStateImplCopyWith(_$PhoneAuthStateImpl value,
          $Res Function(_$PhoneAuthStateImpl) then) =
      __$$PhoneAuthStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String phoneNumber,
      CountryInfo selectedCountry,
      bool isLoading,
      AuthFailure? failure});

  @override
  $CountryInfoCopyWith<$Res> get selectedCountry;
}

/// @nodoc
class __$$PhoneAuthStateImplCopyWithImpl<$Res>
    extends _$PhoneAuthStateCopyWithImpl<$Res, _$PhoneAuthStateImpl>
    implements _$$PhoneAuthStateImplCopyWith<$Res> {
  __$$PhoneAuthStateImplCopyWithImpl(
      _$PhoneAuthStateImpl _value, $Res Function(_$PhoneAuthStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phoneNumber = null,
    Object? selectedCountry = null,
    Object? isLoading = null,
    Object? failure = freezed,
  }) {
    return _then(_$PhoneAuthStateImpl(
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      selectedCountry: null == selectedCountry
          ? _value.selectedCountry
          : selectedCountry // ignore: cast_nullable_to_non_nullable
              as CountryInfo,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      failure: freezed == failure
          ? _value.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as AuthFailure?,
    ));
  }
}

/// @nodoc

class _$PhoneAuthStateImpl extends _PhoneAuthState {
  const _$PhoneAuthStateImpl(
      {this.phoneNumber = '',
      this.selectedCountry = CountryInfo.india,
      this.isLoading = false,
      this.failure})
      : super._();

  @override
  @JsonKey()
  final String phoneNumber;
  @override
  @JsonKey()
  final CountryInfo selectedCountry;
  @override
  @JsonKey()
  final bool isLoading;
  @override
  final AuthFailure? failure;

  @override
  String toString() {
    return 'PhoneAuthState(phoneNumber: $phoneNumber, selectedCountry: $selectedCountry, isLoading: $isLoading, failure: $failure)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PhoneAuthStateImpl &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.selectedCountry, selectedCountry) ||
                other.selectedCountry == selectedCountry) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, phoneNumber, selectedCountry, isLoading, failure);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PhoneAuthStateImplCopyWith<_$PhoneAuthStateImpl> get copyWith =>
      __$$PhoneAuthStateImplCopyWithImpl<_$PhoneAuthStateImpl>(
          this, _$identity);
}

abstract class _PhoneAuthState extends PhoneAuthState {
  const factory _PhoneAuthState(
      {final String phoneNumber,
      final CountryInfo selectedCountry,
      final bool isLoading,
      final AuthFailure? failure}) = _$PhoneAuthStateImpl;
  const _PhoneAuthState._() : super._();

  @override
  String get phoneNumber;
  @override
  CountryInfo get selectedCountry;
  @override
  bool get isLoading;
  @override
  AuthFailure? get failure;
  @override
  @JsonKey(ignore: true)
  _$$PhoneAuthStateImplCopyWith<_$PhoneAuthStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$CountryInfo {
  String get name => throw _privateConstructorUsedError;
  String get dialCode => throw _privateConstructorUsedError;
  String get flag => throw _privateConstructorUsedError;
  int get digitCount => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $CountryInfoCopyWith<CountryInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CountryInfoCopyWith<$Res> {
  factory $CountryInfoCopyWith(
          CountryInfo value, $Res Function(CountryInfo) then) =
      _$CountryInfoCopyWithImpl<$Res, CountryInfo>;
  @useResult
  $Res call({String name, String dialCode, String flag, int digitCount});
}

/// @nodoc
class _$CountryInfoCopyWithImpl<$Res, $Val extends CountryInfo>
    implements $CountryInfoCopyWith<$Res> {
  _$CountryInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? dialCode = null,
    Object? flag = null,
    Object? digitCount = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      dialCode: null == dialCode
          ? _value.dialCode
          : dialCode // ignore: cast_nullable_to_non_nullable
              as String,
      flag: null == flag
          ? _value.flag
          : flag // ignore: cast_nullable_to_non_nullable
              as String,
      digitCount: null == digitCount
          ? _value.digitCount
          : digitCount // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CountryInfoImplCopyWith<$Res>
    implements $CountryInfoCopyWith<$Res> {
  factory _$$CountryInfoImplCopyWith(
          _$CountryInfoImpl value, $Res Function(_$CountryInfoImpl) then) =
      __$$CountryInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String dialCode, String flag, int digitCount});
}

/// @nodoc
class __$$CountryInfoImplCopyWithImpl<$Res>
    extends _$CountryInfoCopyWithImpl<$Res, _$CountryInfoImpl>
    implements _$$CountryInfoImplCopyWith<$Res> {
  __$$CountryInfoImplCopyWithImpl(
      _$CountryInfoImpl _value, $Res Function(_$CountryInfoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? dialCode = null,
    Object? flag = null,
    Object? digitCount = null,
  }) {
    return _then(_$CountryInfoImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      dialCode: null == dialCode
          ? _value.dialCode
          : dialCode // ignore: cast_nullable_to_non_nullable
              as String,
      flag: null == flag
          ? _value.flag
          : flag // ignore: cast_nullable_to_non_nullable
              as String,
      digitCount: null == digitCount
          ? _value.digitCount
          : digitCount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$CountryInfoImpl implements _CountryInfo {
  const _$CountryInfoImpl(
      {required this.name,
      required this.dialCode,
      required this.flag,
      required this.digitCount});

  @override
  final String name;
  @override
  final String dialCode;
  @override
  final String flag;
  @override
  final int digitCount;

  @override
  String toString() {
    return 'CountryInfo(name: $name, dialCode: $dialCode, flag: $flag, digitCount: $digitCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CountryInfoImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.dialCode, dialCode) ||
                other.dialCode == dialCode) &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.digitCount, digitCount) ||
                other.digitCount == digitCount));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, name, dialCode, flag, digitCount);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CountryInfoImplCopyWith<_$CountryInfoImpl> get copyWith =>
      __$$CountryInfoImplCopyWithImpl<_$CountryInfoImpl>(this, _$identity);
}

abstract class _CountryInfo implements CountryInfo {
  const factory _CountryInfo(
      {required final String name,
      required final String dialCode,
      required final String flag,
      required final int digitCount}) = _$CountryInfoImpl;

  @override
  String get name;
  @override
  String get dialCode;
  @override
  String get flag;
  @override
  int get digitCount;
  @override
  @JsonKey(ignore: true)
  _$$CountryInfoImplCopyWith<_$CountryInfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
