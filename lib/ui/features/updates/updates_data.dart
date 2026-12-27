import 'dart:convert';

import 'package:flutter/services.dart';

class SiteUpdate {
  const SiteUpdate({
    required this.date,
    required this.type,
    required this.title,
    required this.permalink,
  });

  final String date;
  final String type;
  final String title;
  final String permalink;

  factory SiteUpdate.fromJson(Object? value) {
    if (value is! Map<String, dynamic>) {
      throw const FormatException('Update must be an object.');
    }
    final date = value['date'];
    final type = value['type'];
    final title = value['title'];
    final permalink = value['permalink'];
    if (date is! String ||
        type is! String ||
        title is! String ||
        permalink is! String) {
      throw const FormatException('Update fields are invalid.');
    }
    DateTime.parse(date);
    final uri = Uri.tryParse(permalink);
    if (uri == null ||
        uri.scheme != 'https' ||
        uri.host != 'www.instagram.com') {
      throw const FormatException('Update permalink is invalid.');
    }
    return SiteUpdate(
      date: date,
      type: type,
      title: title,
      permalink: permalink,
    );
  }
}

Future<List<SiteUpdate>> loadSiteUpdates() async {
  final content = await rootBundle.loadString('assets/updates/updates.json');
  final decoded = jsonDecode(content);
  if (decoded is! List<dynamic>) {
    throw const FormatException('Updates data must be a list.');
  }
  return decoded.map(SiteUpdate.fromJson).toList(growable: false);
}
