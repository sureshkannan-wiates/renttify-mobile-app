import '../../../../core/network/service_result.dart';
import '../../data/model/provider_detail.dart';

/// Domain interface for fetching provider details.
abstract class ProviderDetailDataSource {
  Future<ServiceResult<ProviderDetail?>> getProviderDetails(String providerName);
}
