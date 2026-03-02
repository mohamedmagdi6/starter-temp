import 'app/bootstrap.dart';
import 'app/config/flavors.dart';

/// Staging environment entry point
void main() async {
  await bootstrap(Flavors.staging);
}
