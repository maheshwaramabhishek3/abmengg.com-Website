import 'dart:convert';

import 'package:flutter/services.dart';

class GalleryPhoto {
  const GalleryPhoto({
    required this.alt,
    required this.originalPath,
    required this.thumbnailPath,
  });

  final String alt;
  final String originalPath;
  final String thumbnailPath;

  factory GalleryPhoto.fromJson(Object? value) {
    if (value is! Map<String, dynamic>) {
      throw const FormatException('Gallery photo must be an object.');
    }
    final alt = value['alt'];
    final originalPath = value['originalPath'];
    final thumbnailPath = value['thumbnailPath'];
    if (alt is! String || originalPath is! String || thumbnailPath is! String) {
      throw const FormatException('Gallery photo fields are invalid.');
    }
    return GalleryPhoto(
      alt: alt,
      originalPath: originalPath,
      thumbnailPath: thumbnailPath,
    );
  }
}

class GalleryCategory {
  const GalleryCategory({
    required this.name,
    required this.instagramUrl,
    required this.images,
  });

  final String name;
  final String instagramUrl;
  final List<GalleryPhoto> images;

  factory GalleryCategory.fromJson(Object? value) {
    if (value is! Map<String, dynamic>) {
      throw const FormatException('Gallery category must be an object.');
    }
    final name = value['name'];
    final instagramUrl = value['instagramUrl'];
    final images = value['images'];
    if (name is! String ||
        instagramUrl is! String ||
        images is! List<dynamic>) {
      throw const FormatException('Gallery category fields are invalid.');
    }
    return GalleryCategory(
      name: name,
      instagramUrl: instagramUrl,
      images: images.map(GalleryPhoto.fromJson).toList(growable: false),
    );
  }
}

Future<List<GalleryCategory>> loadGalleryCategories() async {
  final content = await rootBundle.loadString('assets/gallery/gallery.json');
  final decoded = jsonDecode(content);
  if (decoded is! List<dynamic>) {
    throw const FormatException('Gallery data must be a list.');
  }
  return decoded.map(GalleryCategory.fromJson).toList(growable: false);
}
