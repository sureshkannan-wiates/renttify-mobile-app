import 'package:freezed_annotation/freezed_annotation.dart';

part 'card_listing.freezed.dart';
part 'card_listing.g.dart';

@freezed
class CardListing with _$CardListing {
  const factory CardListing({
    required String id,
    required String title,
    required String imagePath,
    required String views,
    required String saves,
    required String contacts,
    required String rating,
    String? price,
    String? location,
    List<String>? tags,
    @Default(false) bool isFeatured,
    @Default(false) bool isVerified,
    @Default(false) bool isFavorite,
    required String type, // "rentals" or "assistance"
    required List<String> categories,
  }) = _CardListing;

  factory CardListing.fromJson(Map<String, dynamic> json) =>
      _$CardListingFromJson(json);
}
