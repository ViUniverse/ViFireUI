import 'package:flutter_test/flutter_test.dart';

import 'package:vi_fire_ui_example/main.dart';

void main() {
  testWidgets('renders the vi_fire_ui showcase', (WidgetTester tester) async {
    await tester.pumpWidget(const ViFireUiShowcaseApp());

    expect(find.text('Dashboard'), findsNWidgets(2));
    expect(find.text('Vi Fire UI'), findsOneWidget);
    expect(find.text('Utility-first app shell for Vi products'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Release checklist'),
      300,
    );

    expect(find.text('Release checklist'), findsOneWidget);
  });
}
