import 'dart:collection';

/// Session-scoped analytics queue with an explicit capacity limit.
class AppAnalytics {
  AppAnalytics._();
  static final AppAnalytics instance = AppAnalytics._();

  static const int maxEvents = 100;
  final Queue<String> _events = Queue<String>();

  void track(String eventName) {
    if (_events.length >= maxEvents) {
      _events.removeFirst();
    }
    _events.addLast(eventName);
  }

  List<String> snapshot() => List<String>.unmodifiable(_events);
}
