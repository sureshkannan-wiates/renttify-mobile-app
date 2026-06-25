import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/service_result.dart';
import '../../domain/datasource/provider_detail_data_source.dart';
import '../model/provider_detail.dart';

part 'provider_detail_data_source_impl.g.dart';

@riverpod
ProviderDetailDataSource providerDetailDataSource(Ref ref) {
  return ProviderDetailDataSourceImpl();
}

class ProviderDetailDataSourceImpl implements ProviderDetailDataSource {
  @override
  Future<ServiceResult<ProviderDetail?>> getProviderDetails(String providerName) async {
    try {
      // Simulate network latency (200ms)
      await Future<void>.delayed(const Duration(milliseconds: 200));

      final jsonString = await rootBundle.loadString('assets/json/provider_details.json');
      final Map<String, dynamic> data = json.decode(jsonString) as Map<String, dynamic>;
      
      final detailsJson = data['provider_details'] as List<dynamic>;
      final details = detailsJson
          .map((item) => ProviderDetail.fromJson(item as Map<String, dynamic>))
          .toList();

      // Find detail by name (case-insensitive)
      final providerDetail = details.firstWhere(
        (element) => element.providerName.toLowerCase() == providerName.toLowerCase(),
        orElse: () => throw Exception('Details for provider "$providerName" not found in local database.'),
      );

      return ServiceResult(
        statusCode: ServiceStatusCode.OK,
        message: 'Successfully loaded provider details',
        content: providerDetail,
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
