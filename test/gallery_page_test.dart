import 'package:abmengg_website/app.dart';
import 'package:abmengg_website/ui/features/gallery/gallery_data.dart';
import 'package:abmengg_website/ui/widgets/site_footer.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('gallery loads more photos and opens full-resolution images', (
    tester,
  ) async {
    final categories = await loadGalleryCategories();
    expect(categories, hasLength(4));
    expect(
      categories.fold<int>(
        0,
        (count, category) => count + category.images.length,
      ),
      81,
    );
    final firstCategory = categories.first;
    expect(firstCategory.images.length, greaterThan(4));

    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;

    await tester.pumpWidget(AbmApp(initialLocation: '/gallery'));
    await tester.pumpAndSettle();
    expect(find.text('Project Gallery'), findsOneWidget);
    final fifthPhoto = find.byKey(
      ValueKey('gallery-photo-${firstCategory.images[4].originalPath}'),
    );
    expect(fifthPhoto, findsNothing);

    final scrollable = find.byType(Scrollable).first;
    final loadMore = find.byKey(ValueKey('load-more-${firstCategory.name}'));
    await tester.scrollUntilVisible(loadMore, 400, scrollable: scrollable);
    await tester.tap(loadMore);
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(fifthPhoto, 300, scrollable: scrollable);
    expect(fifthPhoto, findsOneWidget);

    final firstOriginal =
        'assets/gallery/originals/Photos ABMC/Picsart_25-05-23_11-38-44-216.jpg';
    await tester.scrollUntilVisible(
      find.byKey(ValueKey('gallery-photo-$firstOriginal')),
      -400,
      scrollable: scrollable,
    );
    await tester.tap(find.byKey(ValueKey('gallery-photo-$firstOriginal')));
    await tester.pumpAndSettle();
    expect(find.byKey(ValueKey(firstOriginal)), findsOneWidget);
    expect(
      find.textContaining('Could not load the original image'),
      findsNothing,
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    const secondOriginal =
        'assets/gallery/originals/Photos ABMC/Picsart_25-05-23_11-34-46-396.jpg';
    expect(find.byKey(const ValueKey(secondOriginal)), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(find.byKey(ValueKey(firstOriginal)), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byKey(ValueKey(firstOriginal)), findsNothing);

    await tester.scrollUntilVisible(
      find.byType(SiteFooter),
      500,
      scrollable: scrollable,
    );
    expect(find.byType(SiteFooter), findsOneWidget);

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}
