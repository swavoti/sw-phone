import 'package:dialer/core/diagnostics/lag_diagnostics.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('launch steps reach native before diagnostics start, first frame included', (tester) async {
    final steps = <String>[];
    const channel = MethodChannel('com.syedarhamraza.dialer/diagnostics');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'startup') {
        final args = call.arguments as Map;
        expect(args['at'], isA<int>());
        steps.add(args['step'] as String);
      }
      return null;
    });
    addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null));
    LagDiagnostics.startup('main_start');
    LagDiagnostics.traceFirstFrame();
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
    expect(steps, containsAllInOrder(['main_start', 'first_frame_built']));
  });
}
