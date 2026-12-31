import 'package:integration_test/integration_test.dart';
import '../test/meal_test.dart' as meal;

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.testTextInput.register();
  meal.main();
}
