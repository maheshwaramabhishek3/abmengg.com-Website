import 'package:abmengg_website/data/google_translate.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Google Translate URL includes the full current route and language', () {
    final pageUri = Uri.parse(
      'https://abmengg.com/about?source=menu#our-story',
    );
    final translationUri = googleTranslateUri('te', pageUri);

    expect(translationUri.origin, 'https://translate.google.com');
    expect(translationUri.path, '/translate');
    expect(translationUri.queryParameters, {
      'hl': 'te',
      'sl': 'auto',
      'tl': 'te',
      'u': pageUri.toString(),
    });
  });
}
