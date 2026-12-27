import 'package:abmengg_website/app.dart';
import 'package:abmengg_website/ui/features/about/about_page.dart';
import 'package:abmengg_website/ui/features/home/home_page.dart';
import 'package:abmengg_website/ui/features/gallery/gallery_page.dart';
import 'package:abmengg_website/ui/features/updates/updates_page.dart';
import 'package:abmengg_website/ui/widgets/embedded_frame.dart';
import 'package:abmengg_website/ui/widgets/site_footer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pumpUntilUpdatePreviewsLoad(WidgetTester tester) async {
  for (var frame = 0; frame < 20; frame++) {
    if (find.byType(EmbeddedFrame).evaluate().isNotEmpty) return;
    await tester.pump(const Duration(milliseconds: 50));
  }
}

void main() {
  testWidgets('direct clean route displays the matching page', (tester) async {
    await tester.pumpWidget(AbmApp(initialLocation: '/about'));
    await tester.pumpAndSettle();

    expect(find.byType(AboutPage), findsOneWidget);
    expect(
      find.text('About Vishwakarma ABM Engineering Group'),
      findsOneWidget,
    );
    expect(find.text('Founder’s Note'), findsOneWidget);
    expect(find.text('Our Story'), findsOneWidget);
    expect(find.text('Our Mission'), findsOneWidget);
    expect(find.text('Our Vision'), findsOneWidget);
    expect(find.text('Why Choose Us'), findsOneWidget);
    expect(find.text('Experience & expertise'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Semantics &&
            widget.properties.label == 'Abhishek Maheshwaram, founder',
      ),
      findsOneWidget,
    );
    await tester.scrollUntilVisible(
      find.byType(SiteFooter),
      500,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.byType(SiteFooter), findsOneWidget);
  });

  testWidgets('app bar brand opens the home page', (tester) async {
    await tester.pumpWidget(AbmApp(initialLocation: '/career'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Go to Home'));
    await tester.pumpAndSettle();

    expect(
      find.text('Building dreams.\nEngineering excellence.'),
      findsOneWidget,
    );
    await tester.scrollUntilVisible(
      find.byType(SiteFooter),
      500,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.byType(SiteFooter), findsOneWidget);
  });

  testWidgets('founder portrait stays compact on narrow and wide layouts', (
    tester,
  ) async {
    final founderImage = find.byWidgetPredicate(
      (widget) =>
          widget is Semantics &&
          widget.properties.label == 'Abhishek Maheshwaram, founder',
    );

    for (final width in [390.0, 1280.0]) {
      tester.view.physicalSize = Size(width, 900);
      tester.view.devicePixelRatio = 1;

      await tester.pumpWidget(AbmApp(initialLocation: '/about'));
      await tester.pumpAndSettle();

      expect(tester.getSize(founderImage).width, lessThanOrEqualTo(220));
      expect(tester.takeException(), isNull);
    }

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });

  testWidgets('home page presents its message and contact action', (
    tester,
  ) async {
    await tester.pumpWidget(AbmApp());
    await tester.pumpAndSettle();

    expect(
      find.text('Building dreams.\nEngineering excellence.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Get in touch'));
    await tester.pumpAndSettle();

    expect(find.text('Get in Touch'), findsOneWidget);
    expect(find.textContaining('Sahabhavana Township'), findsOneWidget);
  });

  testWidgets('portfolio carousel advances to the next project', (
    tester,
  ) async {
    await tester.pumpWidget(AbmApp());
    await tester.pumpAndSettle();

    final nextProject = find.byTooltip('Next project');
    final homeListView = find.descendant(
      of: find.byType(HomePage),
      matching: find.byType(ListView),
    );
    await tester.drag(homeListView, const Offset(0, -2000));
    await tester.pumpAndSettle();
    await tester.tap(nextProject);
    await tester.pumpAndSettle();

    expect(find.text('Accurate work, from ground up'), findsOneWidget);
  });

  testWidgets('home layout fits narrow and wide viewports', (tester) async {
    for (final width in [390.0, 1280.0]) {
      tester.view.physicalSize = Size(width, 900);
      tester.view.devicePixelRatio = 1;

      await tester.pumpWidget(AbmApp());
      await tester.pumpAndSettle();
      await tester.drag(find.byType(ListView).first, const Offset(0, -600));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    }

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });

  testWidgets('right navigation drawer uses page icons on narrow viewports', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 800);
    tester.view.devicePixelRatio = 1;

    await tester.pumpWidget(AbmApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    final navigationDrawer = find.byType(NavigationDrawer);
    expect(
      tester.getTopRight(navigationDrawer).dx,
      closeTo(tester.view.physicalSize.width, 1),
    );
    for (final icon in [
      Icons.home_outlined,
      Icons.info_outline,
      Icons.engineering,
      Icons.apartment_outlined,
      Icons.flag_outlined,
      Icons.photo_library_outlined,
      Icons.campaign_outlined,
      Icons.work_outline,
      Icons.mail_outline,
    ]) {
      expect(
        find.descendant(of: navigationDrawer, matching: find.byIcon(icon)),
        findsOneWidget,
      );
    }
    expect(
      find.descendant(
        of: navigationDrawer,
        matching: find.byIcon(Icons.circle_outlined),
      ),
      findsNothing,
    );
    expect(tester.takeException(), isNull);

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });

  testWidgets('updates show inline previews, paginate, and remain navigable', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;

    await tester.pumpWidget(AbmApp(initialLocation: '/updates'));
    await _pumpUntilUpdatePreviewsLoad(tester);

    expect(find.byType(UpdatesPage), findsOneWidget);
    expect(find.byType(EmbeddedFrame), findsWidgets);
    expect(find.text('Preview'), findsNothing);
    final previewBox = find.byWidgetPredicate(
      (widget) => widget is SizedBox && widget.height == 340,
    );
    final previewSize = tester.getSize(previewBox.first);
    expect(previewSize.width, greaterThanOrEqualTo(350));
    expect(previewSize.height, greaterThanOrEqualTo(400));
    final fifthUpdate = find.byKey(const ValueKey('update-card-4'));
    expect(fifthUpdate, findsNothing);

    final scrollable = find.byType(Scrollable).first;
    final loadMore = find.byKey(const ValueKey('load-more-updates'));
    await tester.scrollUntilVisible(loadMore, 400, scrollable: scrollable);
    await tester.tap(loadMore);
    await tester.pump();
    await tester.scrollUntilVisible(fifthUpdate, 300, scrollable: scrollable);
    expect(fifthUpdate, findsOneWidget);

    await tester.scrollUntilVisible(
      find.byType(SiteFooter),
      400,
      scrollable: scrollable,
    );
    expect(find.byType(SiteFooter), findsOneWidget);

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(NavigationDrawer),
        matching: find.text('Gallery'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(GalleryPage), findsOneWidget);

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(NavigationDrawer),
        matching: find.text('Career'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Career Opportunities'), findsOneWidget);
    expect(tester.takeException(), isNull);

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });

  testWidgets('translation menu offers English, Telugu, and Hindi', (
    tester,
  ) async {
    await tester.pumpWidget(AbmApp(initialLocation: '/about'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Translate this page'));
    await tester.pumpAndSettle();

    expect(find.text('English'), findsOneWidget);
    expect(find.text('Telugu'), findsOneWidget);
    expect(find.text('Hindi'), findsOneWidget);
  });

  testWidgets('all migrated routes display their page content', (tester) async {
    const routes = {
      '/services': 'Our Services',
      '/projects': 'Our Project Works',
      '/milestones': 'Track Record',
      '/career': 'Career Opportunities',
      '/contact': 'Contact Us',
    };

    for (final route in routes.entries) {
      await tester.pumpWidget(AbmApp(initialLocation: route.key));
      await tester.pumpAndSettle();

      expect(find.text(route.value), findsOneWidget, reason: route.key);
      await tester.scrollUntilVisible(
        find.byType(SiteFooter),
        500,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.byType(SiteFooter), findsOneWidget, reason: route.key);
      expect(
        find.textContaining('Flutter rebuild scaffold'),
        findsNothing,
        reason: route.key,
      );
      expect(tester.takeException(), isNull, reason: route.key);
    }
  });
}
