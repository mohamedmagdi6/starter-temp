import 'app/bootstrap.dart';
import 'app/config/flavors.dart';

/// Production environment entry point
void main() async {
  await bootstrap(Flavors.prod);
}
