import 'package:flutter_fight_club/main.dart';
import 'package:flutter_fight_club/pages/fight_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  for (final result in ['Won', 'Lost', 'Draw']) {
    testWidgets('A completed fight updates the menu and statistics: $result', (
      tester,
    ) async {
      final key = 'stats_${result.toLowerCase()}';
      SharedPreferences.setMockInitialValues({key: 2});
      await tester.pumpWidget(MyApp());
      Future<void> tap(String text) async {
        await tester.tap(find.text(text));
        await tester.pumpAndSettle();
      }

      await tap('START');
      final state = tester.state<FightPageState>(find.byType(FightPage));
      await tap('GO');
      expect(state.yourLives, 5);
      expect(state.enemysLives, 5);
      for (var round = 0; round < 5; round++) {
        state.whatEnemyAttacks = result == 'Won'
            ? BodyPart.head
            : BodyPart.legs;
        state.whatEnemyDefends = result == 'Lost'
            ? BodyPart.head
            : BodyPart.legs;
        await tester.tap(find.text('HEAD').first);
        await tester.tap(find.text('HEAD').last);
        await tap('GO');
      }
      await tap('BACK');
      expect(find.text(result.toLowerCase()), findsOneWidget);
      await tap('STATISTICS');
      expect(find.text('$result: 3'), findsOneWidget);
    });
  }
}
