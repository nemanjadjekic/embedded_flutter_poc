import 'selected_field.dart';

class TimerValue {
  const TimerValue({
    required this.hours,
    required this.minutes,
    required this.seconds,
  });

  factory TimerValue.defaultValue() {
    return const TimerValue(hours: 0, minutes: 10, seconds: 0);
  }

  factory TimerValue.zero() {
    return const TimerValue(hours: 0, minutes: 0, seconds: 0);
  }

  factory TimerValue.fromTotalSeconds(int totalSeconds) {
    return TimerValue(
      hours: totalSeconds ~/ 3600,
      minutes: (totalSeconds % 3600) ~/ 60,
      seconds: totalSeconds % 60,
    );
  }

  final int hours;
  final int minutes;
  final int seconds;

  int get totalSeconds {
    return (hours * 3600) + (minutes * 60) + seconds;
  }

  bool get isZero {
    return totalSeconds == 0;
  }

  TimerValue tickDown() {
    if (isZero) {
      return TimerValue.zero();
    }

    return TimerValue.fromTotalSeconds(totalSeconds - 1);
  }

  TimerValue increase(SelectedField field) {
    return switch (field) {
      SelectedField.hours => TimerValue(
        hours: (hours + 1) % 24,
        minutes: minutes,
        seconds: seconds,
      ),
      SelectedField.minutes => TimerValue(
        hours: hours,
        minutes: (minutes + 1) % 60,
        seconds: seconds,
      ),
      SelectedField.seconds => TimerValue(
        hours: hours,
        minutes: minutes,
        seconds: (seconds + 1) % 60,
      ),
    };
  }

  TimerValue decrease(SelectedField field) {
    return switch (field) {
      SelectedField.hours => TimerValue(
        hours: hours == 0 ? 23 : hours - 1,
        minutes: minutes,
        seconds: seconds,
      ),
      SelectedField.minutes => TimerValue(
        hours: hours,
        minutes: minutes == 0 ? 59 : minutes - 1,
        seconds: seconds,
      ),
      SelectedField.seconds => TimerValue(
        hours: hours,
        minutes: minutes,
        seconds: seconds == 0 ? 59 : seconds - 1,
      ),
    };
  }
}
