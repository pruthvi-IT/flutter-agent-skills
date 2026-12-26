import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memory_audit_fixture/audit_fixture.dart';

void main() {
  test('bounded cache evicts entries', () {
    final cache = BoundedCache(capacity: 2);
    cache.put('a', '1');
    cache.put('b', '2');
    cache.put('c', '3');
    expect(cache.size, 2);
  });
  testWidgets('borrowed controller remains usable after screen removal', (tester) async {
    final controller = TextEditingController();
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: SearchField(controller: controller))));
    await tester.pumpWidget(const SizedBox.shrink());
    controller.text = 'still alive';
    expect(controller.text, 'still alive');
    controller.dispose();
  });
  testWidgets('consumer exit does not terminate shared sync', (tester) async {
    final sync = SessionSync();
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: SyncStatus(sync: sync))));
    await tester.pumpWidget(const SizedBox.shrink());
    final delivered = sync.events.first;
    sync.publish(42);
    await tester.pump();
    expect(await delivered, 42);
    await sync.close();
  });
  testWidgets('guarded late reply avoids post-dispose setState', (tester) async {
    final completer = Completer<int>();
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: LoadOnce(load: () => completer.future))));
    await tester.pumpWidget(const SizedBox.shrink());
    completer.complete(11);
    await tester.pump();
    expect(tester.takeException(), isNull);
  });
}
