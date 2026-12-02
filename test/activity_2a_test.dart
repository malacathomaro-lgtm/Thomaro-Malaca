import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:malaca_mobprog/main.dart';

void main() {
  testWidgets('newsfeed scrolls to the tenth post', (tester) async {
    tester.view.physicalSize = const Size(360, 690);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Enjoying the little things in life.'),
      400,
    );

    expect(find.text('Enjoying the little things in life.'), findsOneWidget);
  });

  testWidgets('notifications tab shows a scrollable list', (tester) async {
    tester.view.physicalSize = const Size(360, 690);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.notifications));
    await tester.pumpAndSettle();

    expect(find.text('Notifications'), findsNWidgets(2));
    expect(find.text('Posted: Walang kanin buseng!'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Thomaro shared a new post.'),
      400,
    );

    expect(find.text('Thomaro shared a new post.'), findsOneWidget);
  });
}
