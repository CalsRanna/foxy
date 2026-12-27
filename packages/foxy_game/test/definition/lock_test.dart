import 'package:foxy_game/definition.dart';
import 'package:test/test.dart';

void main() {
  test('only lock types resolved by SkillByLockType use a skill threshold', () {
    expect(LockConstants.keyTypes.keys, [0, 1, 2, 3]);
    expect(LockConstants.lockTypes.keys, List.generate(21, (i) => i + 1));
    expect(LockConstants.skillLockTypes, {1, 2, 3, 19, 20});
  });
}
