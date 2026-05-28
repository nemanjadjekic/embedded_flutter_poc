import 'package:flutter_test/flutter_test.dart';
import 'package:timer_app/models/selected_field.dart';
import 'package:timer_app/models/timer_value.dart';

void main() {
  group('TimerValue unit tests', () {
    test('default value is 00:10:00', () {
      final value = TimerValue.defaultValue();

      expect(value.hours, 0);
      expect(value.minutes, 10);
      expect(value.seconds, 0);
    });

    test('total seconds are calculated correctly', () {
      const value = TimerValue(hours: 1, minutes: 2, seconds: 3);

      expect(value.totalSeconds, 3723);
    });

    test('tickDown decreases time by one second', () {
      const value = TimerValue(hours: 0, minutes: 10, seconds: 0);

      final result = value.tickDown();

      expect(result.hours, 0);
      expect(result.minutes, 9);
      expect(result.seconds, 59);
    });

    test('tickDown keeps zero value at zero', () {
      final value = TimerValue.zero();

      final result = value.tickDown();

      expect(result.hours, 0);
      expect(result.minutes, 0);
      expect(result.seconds, 0);
    });

    test('minutes increase cyclically from 59 to 00', () {
      const value = TimerValue(hours: 0, minutes: 59, seconds: 0);

      final result = value.increase(SelectedField.minutes);

      expect(result.minutes, 0);
    });

    test('minutes decrease cyclically from 00 to 59', () {
      const value = TimerValue(hours: 0, minutes: 0, seconds: 0);

      final result = value.decrease(SelectedField.minutes);

      expect(result.minutes, 59);
    });

    test('seconds increase cyclically from 59 to 00', () {
      const value = TimerValue(hours: 0, minutes: 0, seconds: 59);

      final result = value.increase(SelectedField.seconds);

      expect(result.seconds, 0);
    });

    test('seconds decrease cyclically from 00 to 59', () {
      const value = TimerValue(hours: 0, minutes: 0, seconds: 0);

      final result = value.decrease(SelectedField.seconds);

      expect(result.seconds, 59);
    });

    test('hours increase cyclically from 23 to 00', () {
      const value = TimerValue(hours: 23, minutes: 0, seconds: 0);

      final result = value.increase(SelectedField.hours);

      expect(result.hours, 0);
    });

    test('hours decrease cyclically from 00 to 23', () {
      const value = TimerValue(hours: 0, minutes: 0, seconds: 0);

      final result = value.decrease(SelectedField.hours);

      expect(result.hours, 23);
    });
  });
}
