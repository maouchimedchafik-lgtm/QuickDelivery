import 'package:flutter_test/flutter_test.dart';
import 'package:quick_delivery/main.dart';

void main() {
  testWidgets('QuickDelivery affiche la recherche sur l’accueil', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('QuickDelivery'), findsOneWidget);
    expect(find.text('Rechercher un restaurant'), findsOneWidget);
  });
}