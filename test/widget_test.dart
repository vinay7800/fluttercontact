import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluttercontact/features/contacts/domain/entities/contact.dart';
import 'package:fluttercontact/features/contacts/presentation/widgets/contact_avatar.dart';

void main() {
  testWidgets('ContactAvatar shows correct initials', (WidgetTester tester) async {
    const contact = Contact(
      id: 1,
      name: 'Vinay Kumar',
      phone: '1234567890',
      colorIndex: 0,
    );

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ContactAvatar(contact: contact),
        ),
      ),
    );

    // Verify that the avatar shows the initials VK
    expect(find.text('VK'), findsOneWidget);
  });
}
