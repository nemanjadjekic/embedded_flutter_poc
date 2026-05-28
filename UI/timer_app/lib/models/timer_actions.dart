abstract interface class TimerActions {
  void toggleTimer();

  void resetTimer();

  void selectPreviousField();

  void selectNextField();

  void increaseSelectedField();

  void decreaseSelectedField();

  void startIncreaseHold();

  void startDecreaseHold();

  void stopHoldAction();
}
