import 'package:dialer/app/dialer_app.dart';
import 'package:dialer/features/setup/setup_screen.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('the first frame is the real screen once main() asked the role', (tester) async {
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(
      const MethodChannel('com.syedarhamraza.dialer/telecom'),
      (call) async => call.method == 'isDefaultDialer' ? false : null,
    );
    addTearDown(() => messenger.setMockMethodCallHandler(const MethodChannel('com.syedarhamraza.dialer/telecom'), null));
    await DialerApp.preloadSetup();
    await tester.pumpWidget(const DialerApp());
    expect(find.byType(SetupScreen), findsOneWidget); // no blank page first
  });
}
