// Test simple : sans connexion, l'application s'ouvre sur l'écran de connexion
import 'package:flutter_test/flutter_test.dart';

import 'package:ma_boutique/main.dart';

void main() {
  testWidgets('Affiche l’écran de connexion', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp(connecte: false));
    expect(find.text('Ma Boutique'), findsOneWidget);
    expect(find.text('Se connecter'), findsOneWidget);
  });
}
