import 'package:dialer/core/crash_reporting.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('links and phone numbers are masked, the rest of the message stays', () {
    expect(scrubText('url:geo:0,0?q=12%20Main%20Street%20Springfield'), 'url:…');
    expect(
      scrubText('No Activity found to handle Intent { act=android.intent.action.SENDTO dat=smsto:03001234567 }'),
      'No Activity found to handle Intent { act=android.intent.action.SENDTO dat=smsto:… }',
    );
    expect(scrubText('Calling 0300 1234567 failed'), 'Calling # failed');
    expect(scrubText('mailto:someone@example.com'), 'mailto:…');
    expect(scrubText('Unknown call id'), 'Unknown call id');
    expect(scrubText(null), isNull);
  });

  test('a platform error keeps its code and loses the personal parts', () {
    final scrubbed = scrubForReport(
      PlatformException(code: 'NO_ACTIVITY', message: 'url:https://example.com/u/0300 1234567', details: 7),
    ) as PlatformException;
    expect(scrubbed.code, 'NO_ACTIVITY');
    expect(scrubbed.message, 'url:… #');
    expect(scrubbed.details, isNull);
    final other = StateError('x');
    expect(scrubForReport(other), same(other));
  });
}
