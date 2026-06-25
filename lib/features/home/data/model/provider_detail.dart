import 'package:freezed_annotation/freezed_annotation.dart';

part 'provider_detail.freezed.dart';
part 'provider_detail.g.dart';

@freezed
class ProviderDetail with _$ProviderDetail {
  const factory ProviderDetail({
    required String providerName,
    required String type,
    required String subtitle,
    required String rating,
    required String location,
    required String views,
    required String saves,
    required String contacts,
    required String experience,
    required String description,
    required String serviceAreas,
    required Map<String, String> about,
    required List<ShiftInfo> shifts,
    required List<ServiceInfo> services,
    required List<ReviewInfo> reviews,
    required List<String> gallery,
    List<RentalPriceInfo>? rentalPrices,
  }) = _ProviderDetail;

  factory ProviderDetail.fromJson(Map<String, dynamic> json) =>
      _$ProviderDetailFromJson(json);
}

@freezed
class ShiftInfo with _$ShiftInfo {
  const factory ShiftInfo({
    required String name,
    required String time,
  }) = _ShiftInfo;

  factory ShiftInfo.fromJson(Map<String, dynamic> json) =>
      _$ShiftInfoFromJson(json);
}

@freezed
class ServiceInfo with _$ServiceInfo {
  const factory ServiceInfo({
    required String title,
    required String desc,
    required String price,
  }) = _ServiceInfo;

  factory ServiceInfo.fromJson(Map<String, dynamic> json) =>
      _$ServiceInfoFromJson(json);
}

@freezed
class ReviewInfo with _$ReviewInfo {
  const factory ReviewInfo({
    required String name,
    required String date,
    required String location,
    required int rating,
    required String comment,
  }) = _ReviewInfo;

  factory ReviewInfo.fromJson(Map<String, dynamic> json) =>
      _$ReviewInfoFromJson(json);
}

@freezed
class RentalPriceInfo with _$RentalPriceInfo {
  const factory RentalPriceInfo({
    required String duration,
    required String price,
  }) = _RentalPriceInfo;

  factory RentalPriceInfo.fromJson(Map<String, dynamic> json) =>
      _$RentalPriceInfoFromJson(json);
}
