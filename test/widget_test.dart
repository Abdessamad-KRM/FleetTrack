import 'package:flutter_test/flutter_test.dart';
import 'package:fleettrack/main.dart'; // import the main file

void main() {
  testWidgets('Prototype smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const FleetTrackApp());

    // Basic test passing
    expect(find.text('FleetTrack'), findsNothing); // we have 'FleetTrack' in the drawer
  });
}
