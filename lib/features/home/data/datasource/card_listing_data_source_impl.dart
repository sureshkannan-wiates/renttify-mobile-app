import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/rest_client.dart';
import '../../../../core/network/service_result.dart';
import '../../domain/datasource/card_listing_data_source.dart';
import '../model/card_listing.dart';

part 'card_listing_data_source_impl.g.dart';

@riverpod
CardListingDataSource cardListingDataSource(Ref ref) {
  return CardListingDataSourceImpl(
    restClient: ref.read(restClientProvider),
  );
}

class CardListingDataSourceImpl implements CardListingDataSource {
  CardListingDataSourceImpl({
    required RestClient restClient,
  }) : _restClient = restClient;

  // ignore: unused_field
  final RestClient _restClient;

  @override
  Future<ServiceResult<List<CardListing>>> getCardListings() async {
    // Note: When the actual API is ready, you can replace the implementation below with:
    // return _restClient.get<List<CardListing>>(
    //   endpoint: '/listings',
    //   decoder: (json) {
    //     final listings = json['listings'] as List<dynamic>;
    //     return listings.map((e) => CardListing.fromJson(e as Map<String, dynamic>)).toList();
    //   },
    // );

    try {
      // Simulate network latency (500ms)
      await Future<void>.delayed(const Duration(milliseconds: 500));

      final jsonString = await rootBundle.loadString('assets/json/listings.json');
      final Map<String, dynamic> data = json.decode(jsonString) as Map<String, dynamic>;
      
      final listingsJson = data['listings'] as List<dynamic>;
      final listings = listingsJson
          .map((item) => CardListing.fromJson(item as Map<String, dynamic>))
          .toList();

      return ServiceResult(
        statusCode: ServiceStatusCode.OK,
        message: 'Successfully loaded listings',
        content: listings,
      );
    } catch (e) {
      return ServiceResult(
        statusCode: ServiceStatusCode.SystemException,
        message: e.toString(),
        content: null,
      );
    }
  }
}
