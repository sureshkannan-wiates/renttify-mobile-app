import 'flavors.dart';
import 'main.dart' as entry;

void main() {
  F.appFlavor = Flavor.staging;
  entry.main();
}
