import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/datasource/card_listing_data_source_impl.dart';
import '../data/model/card_listing.dart';

part 'card_listing_state.g.dart';

@Riverpod(keepAlive: true)
class CardListingState extends _$CardListingState {
  @override
  FutureOr<List<CardListing>> build() async {
    final response = await ref.read(cardListingDataSourceProvider).getCardListings();
    if (response.isSuccess) {
      return response.content ?? [];
    } else {
      throw Exception(response.message ?? 'Unknown error loading listings');
    }
  }

  /// Refetches the listings from the data source.
  Future<void> refreshListings() async {
    state = const AsyncValue.loading();
    final response = await ref.read(cardListingDataSourceProvider).getCardListings();
    if (response.isSuccess) {
      state = AsyncValue.data(response.content ?? []);
    } else {
      state = AsyncValue.error(
        response.message ?? 'Unknown error loading listings',
        StackTrace.current,
      );
    }
  }

  /// Toggles the favorite status of a specific listing.
  void toggleFavorite(String id) {
    final currentList = state.value;
    if (currentList == null) return;
    
    state = AsyncValue.data(
      currentList.map((item) {
        if (item.id == id) {
          return item.copyWith(isFavorite: !item.isFavorite);
        }
        return item;
      }).toList(),
    );
  }

  /// Explicitly sets the favorite status to false.
  void removeFavorite(String id) {
    final currentList = state.value;
    if (currentList == null) return;

    state = AsyncValue.data(
      currentList.map((item) {
        if (item.id == id) {
          return item.copyWith(isFavorite: false);
        }
        return item;
      }).toList(),
    );
  }
}
