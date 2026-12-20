import 'package:flutter/foundation.dart';
import 'package:word_quiz/model/monster.dart';
import 'package:word_quiz/model/quiz_range.dart';
import 'package:word_quiz/repository/monster_list_repository.dart';

import 'monster_test_list.dart';

class FakeMonsterListRepository extends MonsterListRepository {
  FakeMonsterListRepository() : monsterList = null;

  FakeMonsterListRepository.withMonsterList(this.monsterList);

  @visibleForTesting
  final List<Monster>? monsterList;

  @override
  Future<List<Monster>> build() async {
    return monsterList ?? monsterTestList;
  }

  @override
  Future<Monster> pick({QuizRange? range, int? seed, int? previousId}) async {
    if (range != null || seed != null) {
      return super.pick(range: range, seed: seed, previousId: previousId);
    }
    return monsterList?.first ?? monsterTestList.first;
  }
}
