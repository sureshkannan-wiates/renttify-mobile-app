import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/datasource/provider_detail_data_source_impl.dart';
import '../data/model/provider_detail.dart';

part 'provider_detail_state.g.dart';

/// Provider for loading a provider's details by name.
@riverpod
Future<ProviderDetail?> providerDetailState(ProviderDetailStateRef ref, String providerName) async {
  final dataSource = ref.read(providerDetailDataSourceProvider);
  final result = await dataSource.getProviderDetails(providerName);
  if (result.isSuccess) {
    return result.content;
  } else {
    throw Exception(result.message ?? 'Failed to load details');
  }
}
