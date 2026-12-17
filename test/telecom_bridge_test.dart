import 'dart:async';

import 'package:dialer/core/telecom/telecom_bridge.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('co.za.swavoti.phone/telecom');
  final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  final calls = <MethodCall>[];
  var error = 'NO_CALL';

  setUp(() {
    calls.clear();
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      throw PlatformException(code: error);
    });
  });
  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('acting on a call that already ended is not an error', () async {
    error = 'NO_CALL';
    final bridge = TelecomBridge.instance;
    await bridge.hangUp('call-1');
    await bridge.answer('call-1');
    await bridge.reject('call-1');
    await bridge.playDtmf('call-1', '5');
    expect(calls.map((c) => c.method), ['hangUp', 'answer', 'reject', 'playDtmf']);
    expect(calls[2].arguments, {'id': 'call-1'});
    expect(calls[3].arguments, {'id': 'call-1', 'digit': '5'});
  });

  test('a SIM choice names the waiting call and the SIM', () async {
    error = 'NO_CALL';
    await TelecomBridge.instance.selectSim('call-1', 'component|1');
    expect(calls.single.method, 'selectSim');
    expect(calls.single.arguments, {'id': 'call-1', 'simId': 'component|1'});
  });

  test('other failures still reach the caller', () async {
    error = 'NO_PERMISSION';
    expect(() => TelecomBridge.instance.hangUp('call-1'), throwsA(isA<PlatformException>()));
  });

  test('the SIM menu reads the last SIM list at once, refreshed behind it, keeping it on a failed refresh', () async {
    final bridge = TelecomBridge.instance;
    var answer = Completer<Object?>()
      ..complete([
        {'id': 'a', 'label': 'One'},
        {'id': 'b', 'label': 'Two'},
      ]);
    messenger.setMockMethodCallHandler(channel, (call) {
      calls.add(call);
      return answer.future;
    });
    expect(await bridge.quickSims(), hasLength(2)); // nothing kept yet: waits for Android
    answer = Completer(); // Android slow to answer now
    expect(await bridge.quickSims(), hasLength(2)); // no wait
    expect(calls.where((c) => c.method == 'getSims'), hasLength(2)); // but it asked again
    answer.completeError(PlatformException(code: 'X'));
    await Future<void>.delayed(Duration.zero);
    answer = Completer()..complete(const <Object?>[]);
    expect(await bridge.quickSims(), hasLength(2));
  });
}
