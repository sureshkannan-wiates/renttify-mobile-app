import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_version_state.g.dart';

@riverpod
FutureOr<String> appVersionState(Ref ref) async {
  final version = (await PackageInfo.fromPlatform()).version;
  return version;
}
