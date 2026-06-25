// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'provider_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProviderDetailImpl _$$ProviderDetailImplFromJson(Map<String, dynamic> json) =>
    _$ProviderDetailImpl(
      providerName: json['providerName'] as String,
      type: json['type'] as String,
      subtitle: json['subtitle'] as String,
      rating: json['rating'] as String,
      location: json['location'] as String,
      views: json['views'] as String,
      saves: json['saves'] as String,
      contacts: json['contacts'] as String,
      experience: json['experience'] as String,
      description: json['description'] as String,
      serviceAreas: json['serviceAreas'] as String,
      about: Map<String, String>.from(json['about'] as Map),
      shifts: (json['shifts'] as List<dynamic>)
          .map((e) => ShiftInfo.fromJson(e as Map<String, dynamic>))
          .toList(),
      services: (json['services'] as List<dynamic>)
          .map((e) => ServiceInfo.fromJson(e as Map<String, dynamic>))
          .toList(),
      reviews: (json['reviews'] as List<dynamic>)
          .map((e) => ReviewInfo.fromJson(e as Map<String, dynamic>))
          .toList(),
      gallery:
          (json['gallery'] as List<dynamic>).map((e) => e as String).toList(),
      rentalPrices: (json['rentalPrices'] as List<dynamic>?)
          ?.map((e) => RentalPriceInfo.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$ProviderDetailImplToJson(
        _$ProviderDetailImpl instance) =>
    <String, dynamic>{
      'providerName': instance.providerName,
      'type': instance.type,
      'subtitle': instance.subtitle,
      'rating': instance.rating,
      'location': instance.location,
      'views': instance.views,
      'saves': instance.saves,
      'contacts': instance.contacts,
      'experience': instance.experience,
      'description': instance.description,
      'serviceAreas': instance.serviceAreas,
      'about': instance.about,
      'shifts': instance.shifts,
      'services': instance.services,
      'reviews': instance.reviews,
      'gallery': instance.gallery,
      'rentalPrices': instance.rentalPrices,
    };

_$ShiftInfoImpl _$$ShiftInfoImplFromJson(Map<String, dynamic> json) =>
    _$ShiftInfoImpl(
      name: json['name'] as String,
      time: json['time'] as String,
    );

Map<String, dynamic> _$$ShiftInfoImplToJson(_$ShiftInfoImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'time': instance.time,
    };

_$ServiceInfoImpl _$$ServiceInfoImplFromJson(Map<String, dynamic> json) =>
    _$ServiceInfoImpl(
      title: json['title'] as String,
      desc: json['desc'] as String,
      price: json['price'] as String,
    );

Map<String, dynamic> _$$ServiceInfoImplToJson(_$ServiceInfoImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'desc': instance.desc,
      'price': instance.price,
    };

_$ReviewInfoImpl _$$ReviewInfoImplFromJson(Map<String, dynamic> json) =>
    _$ReviewInfoImpl(
      name: json['name'] as String,
      date: json['date'] as String,
      location: json['location'] as String,
      rating: (json['rating'] as num).toInt(),
      comment: json['comment'] as String,
    );

Map<String, dynamic> _$$ReviewInfoImplToJson(_$ReviewInfoImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'date': instance.date,
      'location': instance.location,
      'rating': instance.rating,
      'comment': instance.comment,
    };

_$RentalPriceInfoImpl _$$RentalPriceInfoImplFromJson(
        Map<String, dynamic> json) =>
    _$RentalPriceInfoImpl(
      duration: json['duration'] as String,
      price: json['price'] as String,
    );

Map<String, dynamic> _$$RentalPriceInfoImplToJson(
        _$RentalPriceInfoImpl instance) =>
    <String, dynamic>{
      'duration': instance.duration,
      'price': instance.price,
    };
