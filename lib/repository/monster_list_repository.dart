import 'dart:convert';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:word_quiz/logic/date_utils.dart';
import 'package:word_quiz/model/monster.dart';
import 'package:word_quiz/model/quiz_range.dart';

part 'monster_list_repository.g.dart';

/// [Monster]データに関するRepositoryです。
@Riverpod(keepAlive: true)
class MonsterListRepository extends _$MonsterListRepository {
  @override
  Future<List<Monster>> build() async {
    final rawJson = await rootBundle.loadString('assets/monsters.json');
    final monsterJson = jsonDecode(rawJson) as List;
    return monsterJson
        .map((dynamic json) => Monster.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  int? _lastRandomId;

  /// 連鎖中は直前の答えを除外し、同じあいことばでの再挑戦は同じ問題から始めます。
  Future<Monster> pick({QuizRange? range, int? seed, int? previousId}) async {
    final candidates = await _candidates(range);
    final exclude = previousId ?? (seed == null ? _lastRandomId : null);
    final monster = _draw(candidates, seed, {?exclude});
    if (seed == null) {
      _lastRandomId = monster.id;
    }
    return monster;
  }

  /// プレイ履歴によらず同じ日に同じ問題を出し、前後の日との重複を防ぎます。
  Future<Monster> pickDaily({
    required QuizRange range,
    required DateTime date,
  }) async {
    final candidates = await _candidates(range);
    // 現地の日付をUTCの零時に揃え、夏時間の影響を受けない通算日数を使う。
    final day = DateTime.utc(date.year, date.month, date.day);
    final dayNumber = day.millisecondsSinceEpoch ~/ Duration.millisecondsPerDay;
    if (candidates.length == 2) {
      return candidates[dayNumber % 2];
    }

    // 偶数日は従来の抽選を固定し、奇数日だけ両隣の答えを除外する。
    final excluded = <int>{};
    if (dayNumber.isOdd) {
      for (final offset in [-1, 1]) {
        final seed = generateDate(day.add(Duration(days: offset)));
        excluded.add(_draw(candidates, seed, const {}).id);
      }
    }
    return _draw(candidates, generateDate(day), excluded);
  }

  Future<List<Monster>> _candidates(QuizRange? range) async {
    final monsters = await future;
    if (range == null) {
      return monsters;
    }
    return monsters
        .where(
          (monster) => monster.name.length == 5 && monster.id <= range.maxNo,
        )
        .toList();
  }

  Monster _draw(List<Monster> candidates, int? seed, Set<int> excluded) {
    if (candidates.isEmpty) {
      throw StateError('出題範囲内に候補がありません');
    }
    final random = Random(seed);
    final picked = candidates[random.nextInt(candidates.length)];
    if (!excluded.contains(picked.id)) {
      return picked;
    }
    final remaining = candidates
        .where((m) => !excluded.contains(m.id))
        .toList();
    return remaining.isEmpty
        ? picked
        : remaining[random.nextInt(remaining.length)];
  }
}
