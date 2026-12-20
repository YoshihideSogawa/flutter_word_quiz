import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:word_quiz/model/quiz_range.dart';
import 'package:word_quiz/repository/monster_list_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late ProviderContainer container;
  late MonsterListRepository repository;
  setUp(() {
    container = ProviderContainer.test();
    repository = container.read(monsterListRepositoryProvider.notifier);
  });

  test('モンスター一覧読み込みテスト', () async {
    final monsterList = await container.read(
      monsterListRepositoryProvider.future,
    );

    expect(monsterList.first.id, 1);
    expect(monsterList.first.name, 'フシギダネ');

    expect(monsterList.last.id, 1025);
    expect(monsterList.last.name, 'モモワロウ');

    expect(monsterList.length, 1025);
  });

  test('pickMonster', () async {
    final monster = await repository.pick(
      range: const QuizRange(maxNo: 40),
      seed: 20220313,
    );
    expect(monster.id, 9);
  });

  test('同じ範囲とシードの抽選で重複した場合だけ別の候補に切り替える', () async {
    const range = QuizRange(maxNo: 5);
    final first = await repository.pick(range: range, seed: 7);
    final next = await repository.pick(
      range: range,
      seed: 7,
      previousId: first.id,
    );
    expect(next, isNot(first));
    expect(next.name.length, 5);
    expect(next.id, lessThanOrEqualTo(range.maxNo));
    expect(
      await repository.pick(range: range, seed: 7, previousId: first.id),
      next,
    );
    expect(
      await repository.pick(range: range, seed: 7, previousId: next.id),
      first,
    );
    expect(await repository.pick(range: range, seed: 7), first);
  });

  test('候補が1つなら同じ答えを許し、0件ならエラーを返す', () async {
    final only = await repository.pick(
      range: const QuizRange(maxNo: 1),
      seed: 7,
      previousId: 1,
    );
    expect(only.id, 1);
    await expectLater(
      repository.pick(range: const QuizRange(), seed: 7),
      throwsStateError,
    );
  });

  test('日替わり問題は年越し・うるう日をまたいでも連続せず、日付だけで再現できる', () async {
    for (final count in [2, 3, 493]) {
      final range = QuizRange(maxNo: count);
      int? previousId;
      for (var i = 0; i < 70; i++) {
        final day = DateTime(2023, 12, 30 + i);
        final picked = await repository.pickDaily(range: range, date: day);
        expect(picked.id, isNot(previousId), reason: '出題日 $day');
        expect(picked.name.length, 5);
        expect(picked.id, lessThanOrEqualTo(count));
        previousId = picked.id;
      }
      final first = await repository.pickDaily(
        range: range,
        date: DateTime(2024, 2, 29),
      );
      await repository.pickDaily(range: range, date: DateTime(2024, 3));
      expect(
        await repository.pickDaily(
          range: range,
          date: DateTime(2024, 2, 29, 23, 59),
        ),
        first,
      );
    }
  });

  test('ランダムなあいことばが連続して同じにならない', () async {
    final monster = await repository.pick();
    expect(await repository.pick(), isNot(monster));
  });
}
