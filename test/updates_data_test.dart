import 'dart:convert';
import 'dart:io';

import 'package:abmengg_website/ui/features/updates/updates_data.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('updates data retains all 219 source entries', () {
    final decoded = jsonDecode(
      File('assets/updates/updates.json').readAsStringSync(),
    );
    expect(decoded, isA<List<dynamic>>());
    final updates = (decoded as List<dynamic>)
        .map(SiteUpdate.fromJson)
        .toList(growable: false);

    expect(updates, hasLength(219));
    expect(updates.first.date, '2026-12-18');
    expect(updates.last.date, '2021-12-23');
    expect(updates.where((update) => update.type == 'reel'), hasLength(4));
    expect(updates.map((update) => update.permalink).toSet(), hasLength(218));
  });
}
