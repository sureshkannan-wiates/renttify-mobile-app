// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'phone_auth_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$PhoneAuthEntity {
  String get phoneNumber => throw _privateConstructorUsedError;
  String get countryCode => throw _privateConstructorUsedError;
  String get countryFlag => throw _privateConstructorUsedError;
  String get countryName => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $PhoneAuthEntityCopyWith<PhoneAuthEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PhoneAuthEntityCopyWith<$Res> {
  factory $PhoneAuthEntityCopyWith(
          PhoneAuthEntity value, $Res Function(PhoneAuthEntity) then) =
      _$PhoneAuthEntityCopyWithImpl<$Res, PhoneAuthEntity>;
  @useResult
  $Res call(
      {String phoneNumber,
      String countryCode,
      String countryFlag,
      String countryName});
}

/// @nodoc
class _$PhoneAuthEntityCopyWithImpl<$Res, $Val extends PhoneAuthEntity>
    implements $PhoneAuthEntityCopyWith<$Res> {
  _$PhoneAuthEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phoneNumber = null,
    Object? countryCode = null,
    Object? countryFlag = null,
    Object? countryName = null,
  }) {
    return _then(_value.copyWith(
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      countryCode: null == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String,
      countryFlag: null == countryFlag
          ? _value.countryFlag
          : countryFlag // ignore: cast_nullable_to_non_nullable
              as String,
      countryName: null == countryName
          ? _value.countryName
          : countryName // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PhoneAuthEntityImplCopyWith<$Res>
    implements $PhoneAuthEntityCopyWith<$Res> {
  factory _$$PhoneAuthEntityImplCopyWith(_$PhoneAuthEntityImpl value,
          $Res Function(_$PhoneAuthEntityImpl) then) =
      __$$PhoneAuthEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String phoneNumber,
      String countryCode,
      String countryFlag,
      String countryName});
}

/// @nodoc
class __$$PhoneAuthEntityImplCopyWithImpl<$Res>
    extends _$PhoneAuthEntityCopyWithImpl<$Res, _$PhoneAuthEntityImpl>
    implements _$$PhoneAuthEntityImplCopyWith<$Res> {
  __$$PhoneAuthEntityImplCopyWithImpl(
      _$PhoneAuthEntityImpl _value, $Res Function(_$PhoneAuthEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phoneNumber = null,
    Object? countryCode = null,
    Object? countryFlag = null,
    Object? countryName = null,
  }) {
    return _then(_$PhoneAuthEntityImpl(
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      countryCode: null == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String,
      countryFlag: null == countryFlag
          ? _value.countryFlag
          : countryFlag // ignore: cast_nullable_to_non_nullable
              as String,
      countryName: null == countryName
          ? _value.countryName
          : countryName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$PhoneAuthEntityImpl implements _PhoneAuthEntity {
  const _$PhoneAuthEntityImpl(
      {required this.phoneNumber,
      required this.countryCode,
      required this.countryFlag,
      required this.countryName});

  @override
  final String phoneNumber;
  @override
  final String countryCode;
  @override
  final String countryFlag;
  @override
  final String countryName;

  @override
  String toString() {
    return 'PhoneAuthEntity(phoneNumber: $phoneNumber, countryCode: $countryCode, countryFlag: $countryFlag, countryName: $countryName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PhoneAuthEntityImpl &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.countryCode, countryCode) ||
                other.countryCode == countryCode) &&
            (identical(other.countryFlag, countryFlag) ||
                other.countryFlag == countryFlag) &&
            (identical(other.countryName, countryName) ||
                other.countryName == countryName));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, phoneNumber, countryCode, countryFlag, countryName);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PhoneAuthEntityImplCopyWith<_$PhoneAuthEntityImpl> get copyWith =>
      __$$PhoneAuthEntityImplCopyWithImpl<_$PhoneAuthEntityImpl>(
          this, _$identity);
}

abstract class _PhoneAuthEntity implements PhoneAuthEntity {
  const factory _PhoneAuthEntity(
      {required final String phoneNumber,
      required final String countryCode,
      required final String countryFlag,
      required final String countryName}) = _$PhoneAuthEntityImpl;

  @override
  String get phoneNumber;
  @override
  String get countryCode;
  @override
  String get countryFlag;
  @override
  String get countryName;
  @override
  @JsonKey(ignore: true)
  _$$PhoneAuthEntityImplCopyWith<_$PhoneAuthEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
