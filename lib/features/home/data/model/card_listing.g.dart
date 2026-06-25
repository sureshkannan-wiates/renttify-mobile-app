// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_listing.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CardListingImpl _$$CardListingImplFromJson(Map<String, dynamic> json) =>
    _$CardListingImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      imagePath: json['imagePath'] as String,
      views: json['views'] as String,
      saves: json['saves'] as String,
      contacts: json['contacts'] as String,
      rating: json['rating'] as String,
      price: json['price'] as String?,
      location: json['location'] as String?,
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
      isFeatured: json['isFeatured'] as bool? ?? false,
      isVerified: json['isVerified'] as bool? ?? false,
      isFavorite: json['isFavorite'] as bool? ?? false,
      type: json['type'] as String,
      categories: (json['categories'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$$CardListingImplToJson(_$CardListingImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'imagePath': instance.imagePath,
      'views': instance.views,
      'saves': instance.saves,
      'contacts': instance.contacts,
      'rating': instance.rating,
      'price': instance.price,
      'location': instance.location,
      'tags': instance.tags,
      'isFeatured': instance.isFeatured,
      'isVerified': instance.isVerified,
      'isFavorite': instance.isFavorite,
      'type': instance.type,
      'categories': instance.categories,
    };
