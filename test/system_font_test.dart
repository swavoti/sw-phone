import 'package:flutter_test/flutter_test.dart';
import 'package:dialer/theme/one_ui_theme.dart';

void main() {
  String pick(String? name) {
    OneUITheme.followSystemFont(name);
    return OneUITheme.fontFamily;
  }

  test('OPPO Sans, or no name, uses ColorOS\'s own family', () {
    expect(pick('OPPO Sans'), 'sys-sans-en');
    expect(pick(null), 'sys-sans-en');
    expect(pick(''), 'sys-sans-en');
  });

  test('OPPO Serif uses sys-serif', () {
    expect(pick('OPPO Serif'), 'sys-serif');
  });

  test('a font applied from Themes uses whichever family Roboto is not drawing', () {
    OneUITheme.followSystemFont('Fake Handwriting', sansSerifIsRoboto: () => false);
    expect(OneUITheme.fontFamily, 'sans-serif'); // OPPO with zFont: the theme reached sans-serif
    OneUITheme.followSystemFont('Fake Handwriting', sansSerifIsRoboto: () => true);
    expect(OneUITheme.fontFamily, 'sys-sans-en'); // realme UI: sans-serif is still Roboto
  });
}
