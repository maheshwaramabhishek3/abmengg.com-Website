import 'package:web/web.dart' as web;

void updatePageMetadata({
  required String title,
  required String description,
  required String routePath,
  required String imageUrl,
}) {
  final head = web.document.head;
  if (head == null) {
    throw StateError('The document head is not available.');
  }

  final canonicalUrl = Uri.https('abmengg.com', routePath).toString();
  web.document.title = title;
  _setMeta(head, 'name', 'description', description);
  _setMeta(head, 'name', 'robots', 'index, follow');
  _setMeta(head, 'property', 'og:title', title);
  _setMeta(head, 'property', 'og:description', description);
  _setMeta(head, 'property', 'og:type', 'website');
  _setMeta(head, 'property', 'og:url', canonicalUrl);
  _setMeta(head, 'property', 'og:image', imageUrl);
  _setMeta(
    head,
    'property',
    'og:site_name',
    'Vishwakarma ABM Engineering Group',
  );
  _setMeta(head, 'name', 'twitter:card', 'summary_large_image');
  _setMeta(head, 'name', 'twitter:title', title);
  _setMeta(head, 'name', 'twitter:description', description);
  _setMeta(head, 'name', 'twitter:image', imageUrl);

  final canonicalLink = head.querySelector('link[rel="canonical"]');
  if (canonicalLink == null) {
    head.appendChild(
      web.HTMLLinkElement()
        ..rel = 'canonical'
        ..href = canonicalUrl,
    );
  } else {
    canonicalLink.setAttribute('href', canonicalUrl);
  }
}

void _setMeta(
  web.HTMLHeadElement head,
  String keyAttribute,
  String key,
  String content,
) {
  final existing = head.querySelector('meta[$keyAttribute="$key"]');
  if (existing != null) {
    existing.setAttribute('content', content);
    return;
  }

  final meta = web.HTMLMetaElement()
    ..setAttribute(keyAttribute, key)
    ..setAttribute('content', content);
  head.appendChild(meta);
}
