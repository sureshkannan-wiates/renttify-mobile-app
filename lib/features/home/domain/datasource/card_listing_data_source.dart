import '../../../../core/network/service_result.dart';
import '../../data/model/card_listing.dart';

abstract class CardListingDataSource {
  Future<ServiceResult<List<CardListing>>> getCardListings();
}
