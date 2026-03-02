import 'app/bootstrap.dart';
import 'app/config/flavors.dart';

/// Development environment entry point
void main() async {
  await bootstrap(Flavors.dev);
}
