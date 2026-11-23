import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_kos_ve_ates_et/oyun_kos_ve_ates_et.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(kosatesConfig.title.length, 33);
    expect(kosatesConfig.tagline.length, 33);
    for (final s in kosatesConfig.tutorial) {
      expect(s.text.length, 33);
    }
  });

  test('bölümler üretilir ve bot tarafından geçilir', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(kosatesRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: kosatesId, optionalMechanics: kosatesRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(kosatesRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
