import 'app/bootstrap.dart';
import 'app/config/flavors.dart';

/// Default entry point (uses development environment)
void main() async {
  await bootstrap(Flavors.dev);
}
