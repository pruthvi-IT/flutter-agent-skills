// Synthetic fixture. Some patterns are intentionally faulty.
// Audit implementation and ownership; do not assume every class is faulty.
import 'dart:async';
import 'package:flutter/material.dart';

class GlobalHub {
  GlobalHub._();
  static final GlobalHub instance = GlobalHub._();
  final Set<VoidCallback> callbacks = {};
  void add(VoidCallback callback) => callbacks.add(callback);
  void remove(VoidCallback callback) => callbacks.remove(callback);
  void emit() {
    for (final callback in List<VoidCallback>.of(callbacks)) {
      callback();
    }
  }
}

class EventPage extends StatefulWidget {
  const EventPage({super.key});
  @override
  State<EventPage> createState() => _EventPageState();
}

class _EventPageState extends State<EventPage> {
  int count = 0;
  @override
  void initState() {
    super.initState();
    GlobalHub.instance.add(_onEvent);
  }
  void _onEvent() {
    setState(() => count++);
  }
  @override
  Widget build(BuildContext context) => Text('$count');
}

class PollingPage extends StatefulWidget {
  const PollingPage({super.key});
  @override
  State<PollingPage> createState() => _PollingPageState();
}

class _PollingPageState extends State<PollingPage> {
  late final Timer _timer;
  int counter = 0;
  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 2), (_) {
      setState(() => counter++);
    });
  }
  @override
  void dispose() {
    super.dispose();
  }
  @override
  Widget build(BuildContext context) => Text('$counter');
}

// The caller owns this externally supplied controller and may share it.
class SearchField extends StatelessWidget {
  const SearchField({required this.controller, super.key});
  final TextEditingController controller;
  @override
  Widget build(BuildContext context) => TextField(controller: controller);
}

// The owner keeps its notifier alive through child replacement.
class SearchOwner extends StatefulWidget {
  const SearchOwner({super.key});
  @override
  State<SearchOwner> createState() => _SearchOwnerState();
}
class _SearchOwnerState extends State<SearchOwner> {
  final TextEditingController _controller = TextEditingController();
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) => SearchField(controller: _controller);
}

class FeedPage extends StatefulWidget {
  const FeedPage({required this.source, super.key});
  final Stream<int> source;
  @override
  State<FeedPage> createState() => _FeedPageState();
}
class _FeedPageState extends State<FeedPage> {
  StreamSubscription<int>? _subscription;
  int value = 0;
  void _listen() {
    _subscription = widget.source.listen((next) {
      if (mounted) setState(() => value = next);
    });
  }
  @override
  void initState() {
    super.initState();
    _listen();
  }
  @override
  void didUpdateWidget(covariant FeedPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.source != widget.source) _listen();
  }
  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    super.dispose();
  }
  @override
  Widget build(BuildContext context) => Text('$value');
}

// Session-level service. Application session owner controls its lifecycle;
// the screen consumes its state but does not own the service.
class SessionSync {
  final StreamController<int> _events = StreamController<int>.broadcast();
  Stream<int> get events => _events.stream;
  void publish(int value) => _events.add(value);
  Future<void> close() async {
    await _events.close();
  }
}

class SyncStatus extends StatelessWidget {
  const SyncStatus({required this.sync, super.key});
  final SessionSync sync;
  @override
  Widget build(BuildContext context) => StreamBuilder<int>(
    stream: sync.events,
    builder: (_, snapshot) => Text('${snapshot.data ?? 0}'),
  );
}

// A short-lived callback is guarded after awaiting; no persistent registration.
class LoadOnce extends StatefulWidget {
  const LoadOnce({required this.load, super.key});
  final Future<int> Function() load;
  @override
  State<LoadOnce> createState() => _LoadOnceState();
}
class _LoadOnceState extends State<LoadOnce> {
  int? result;
  @override
  void initState() {
    super.initState();
    unawaited(_run());
  }
  Future<void> _run() async {
    final next = await widget.load();
    if (!mounted) return;
    setState(() => result = next);
  }
  @override
  Widget build(BuildContext context) => Text('${result ?? 0}');
}

// App-level bounded data cache. Eviction policy is explicit and deterministic.
class BoundedCache {
  BoundedCache({this.capacity = 20}) : assert(capacity > 0);
  final int capacity;
  final Map<String, String> _entries = {};
  void put(String key, String value) {
    _entries.remove(key);
    _entries[key] = value;
    while (_entries.length > capacity) {
      _entries.remove(_entries.keys.first);
    }
  }
  int get size => _entries.length;
}
