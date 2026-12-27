Uri googleTranslateUri(String language, Uri pageUri) {
  return Uri.https('translate.google.com', '/translate', {
    'hl': language,
    'sl': 'auto',
    'tl': language,
    'u': pageUri.toString(),
  });
}
