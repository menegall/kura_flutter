import 'package:flutter_test/flutter_test.dart';
import 'package:kura_flutter/core/stats_period.dart';

void main() {
  test('intervallo: estremi inclusi, ora ignorata', () {
    final p = StatsPeriod.range(DateTime(2026, 3, 15, 18), DateTime(2026, 4, 20, 9));
    expect(p.contains(DateTime(2026, 3, 14)), isFalse);
    expect(p.contains(DateTime(2026, 3, 15)), isTrue);
    expect(p.contains(DateTime(2026, 4, 20, 23, 59)), isTrue);
    expect(p.contains(DateTime(2026, 4, 21)), isFalse);
    expect(p.fileLabel, '2026-03-15_2026-04-20');
    expect(p.toPdfRequest(), {
      'period_type': 'Periodo',
      'date_from': '2026-03-15',
      'date_to': '2026-04-20',
    });
  });

  test('intervallo a cavallo d\'anno', () {
    final p = StatsPeriod.range(DateTime(2026, 12, 20), DateTime(2027, 1, 10));
    expect(p.contains(DateTime(2027, 1, 1)), isTrue);
    expect(p.contains(DateTime(2026, 1, 5)), isFalse);
  });

  test('giorno: il PDF riceve mese e anno del giorno scelto', () {
    final p = StatsPeriod.day(DateTime(2025, 3, 15));
    expect(p.toPdfRequest(), {'period_type': 'Giorno', 'year': 2025, 'month': 3, 'day': 15});
    expect(p.fileLabel, '2025-03-15');
    expect(p.contains(DateTime(2025, 3, 16)), isFalse);
  });

  test('mese e anno', () {
    final feb = StatsPeriod.month(2028, 2);
    expect(feb.contains(DateTime(2028, 2, 29)), isTrue);
    expect(feb.contains(DateTime(2028, 3, 1)), isFalse);
    expect(feb.fileLabel, '2028-02');
    final dic = StatsPeriod.month(2026, 12);
    expect(dic.contains(DateTime(2026, 12, 31)), isTrue);
    expect(dic.contains(DateTime(2027, 1, 1)), isFalse);
    final anno = StatsPeriod.year(2026);
    expect(anno.contains(DateTime(2026, 12, 31)), isTrue);
    expect(anno.contains(DateTime(2025, 12, 31)), isFalse);
    expect(anno.fileLabel, '2026');
  });
}
