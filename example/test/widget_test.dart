import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tapresearch_flutter_plugin_example/main.dart';

/// Verifies that launching the example requests SDK initialization and shows its loading state.
void main() {
  testWidgets('Shows the TapResearch initialization state', (tester) async {
    const channel = MethodChannel('tapresearch_flutter_plugin');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    final methods = <String>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      methods.add(call.method);
      return null;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    await tester.pumpWidget(const MyApp());

    expect(methods, ['initialize']);
    expect(find.text('Please wait while initializing...'), findsOneWidget);
  });
}
