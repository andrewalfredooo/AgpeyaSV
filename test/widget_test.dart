import 'package:flutter_test/flutter_test.dart';
import 'package:agpeya_app/main.dart';
import 'package:agpeya_app/providers/app_settings_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('App launches and shows home screen', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final settings = AppSettingsProvider();
    await settings.init();

    await tester.pumpWidget(
      ChangeNotifierProvider<AppSettingsProvider>.value(
        value: settings,
        child: const AgpeyaApp(),
      ),
    );

    expect(find.text('AGPEYA'), findsOneWidget);
    expect(find.text('Morgonbönen'), findsOneWidget);
    expect(find.text('Tredje timmen'), findsOneWidget);
    expect(find.text('Elfte timmen'), findsOneWidget);
    expect(find.text('Nattbönen'), findsOneWidget);
  });
}
