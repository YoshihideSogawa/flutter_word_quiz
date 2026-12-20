import 'package:clock/clock.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:word_quiz/ui/quiz/component/clock_text.dart';

void main() {
  testWidgets('10秒経過すると残り時間が10秒減る', (tester) async {
    final start = tester.binding.clock.now();
    final initialTime = DateTime(2026, 2, 3, 23, 59, 45);
    final testClock = Clock(
      () => initialTime.add(tester.binding.clock.now().difference(start)),
    );
    await withClock(testClock, () async {
      await tester.pumpWidget(const MaterialApp(home: ClockText()));
      expect(find.text('00:00:15'), findsOneWidget);

      await tester.pump(const Duration(seconds: 10));
      expect(find.text('00:00:05'), findsOneWidget);
    });
  });
}
