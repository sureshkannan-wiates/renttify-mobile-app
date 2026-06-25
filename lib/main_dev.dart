import 'flavors.dart';
import 'main.dart' as entry;

void main() {
  F.appFlavor = Flavor.dev;
  entry.main();
}
