import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluttercontact/features/contacts/presentation/bloc/contact_bloc.dart';
import 'package:fluttercontact/features/contacts/presentation/bloc/contact_event.dart';
import 'package:fluttercontact/features/contacts/presentation/bloc/contact_state.dart';
import 'package:fluttercontact/features/contacts/presentation/pages/contact_form_page.dart';

class FakeContactBloc extends Bloc<ContactEvent, ContactState> implements ContactBloc {
  FakeContactBloc() : super(ContactInitial()) {
    on<ContactEvent>((event, emit) {});
  }

  @override
  dynamic noSuchMethod(Invocation invocation) {
    return super.noSuchMethod(invocation);
  }
}

void main() {
  late FakeContactBloc fakeContactBloc;

  setUp(() {
    fakeContactBloc = FakeContactBloc();
  });

  tearDown(() {
    fakeContactBloc.close();
  });

  Widget createWidgetUnderTest() {
    return MaterialApp(
      home: BlocProvider<ContactBloc>.value(
        value: fakeContactBloc,
        child: const ContactFormPage(),
      ),
    );
  }

  group('ContactFormPage Validation Tests', () {
    testWidgets('should show error when phone number is empty', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      // Try to save without entering anything
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(find.text('Please enter a name'), findsOneWidget);
      expect(find.text('Please enter a phone number'), findsOneWidget);
    });

    testWidgets('should show error when phone number does not start with 6,7,8,9', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      // Enter valid name, invalid phone starting with 5 (10 digits)
      await tester.enterText(find.byType(TextFormField).at(0), 'John Doe');
      await tester.enterText(find.byType(TextFormField).at(1), '5555555555');
      
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(find.text('Enter a valid 10-digit number starting with 6, 7, 8, or 9'), findsOneWidget);
    });

    testWidgets('should show error when phone number is less than 10 digits', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      // Enter valid name, invalid phone (9 digits starting with 9)
      await tester.enterText(find.byType(TextFormField).at(0), 'John Doe');
      await tester.enterText(find.byType(TextFormField).at(1), '987654321');
      
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(find.text('Enter a valid 10-digit number starting with 6, 7, 8, or 9'), findsOneWidget);
    });

    testWidgets('should limit phone input to 10 digits and save successfully when starting with 6-9', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      await tester.enterText(find.byType(TextFormField).at(0), 'John Doe');
      // Enter 11 digits starting with 9
      await tester.enterText(find.byType(TextFormField).at(1), '98765432100');
      
      // The length limiter should restrict the input to 10 digits
      expect(find.text('9876543210'), findsOneWidget);
      expect(find.text('98765432100'), findsNothing);
      
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      
      // Since it is valid, no error should show, and the page should pop
      expect(find.text('Enter a valid 10-digit number starting with 6, 7, 8, or 9'), findsNothing);
      expect(find.byType(ContactFormPage), findsNothing);
    });

    testWidgets('should filter out non-digit characters from phone input', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      await tester.enterText(find.byType(TextFormField).at(0), 'John Doe');
      // Enter phone with letters
      await tester.enterText(find.byType(TextFormField).at(1), '98765abcde');
      
      // The digitsOnly formatter should filter out letters
      expect(find.text('98765'), findsOneWidget);
      expect(find.text('98765abcde'), findsNothing);
      
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      
      expect(find.text('Enter a valid 10-digit number starting with 6, 7, 8, or 9'), findsOneWidget);
    });

    testWidgets('should show error when email is not empty and does not end with @gmail.com', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      await tester.enterText(find.byType(TextFormField).at(0), 'John Doe');
      await tester.enterText(find.byType(TextFormField).at(1), '9876543210');
      
      // Enter invalid email
      await tester.enterText(find.byType(TextFormField).at(2), 'john@yahoo.com');

      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(find.text('Email must end with @gmail.com'), findsOneWidget);
    });

    testWidgets('should show error when email has invalid formatting', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      await tester.enterText(find.byType(TextFormField).at(0), 'John Doe');
      await tester.enterText(find.byType(TextFormField).at(1), '9876543210');
      
      // Enter invalid email structure (just @gmail.com)
      await tester.enterText(find.byType(TextFormField).at(2), '@gmail.com');

      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(find.text('Enter a valid Gmail address'), findsOneWidget);
    });

    testWidgets('should save successfully when email and phone are valid', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      await tester.enterText(find.byType(TextFormField).at(0), 'John Doe');
      await tester.enterText(find.byType(TextFormField).at(1), '9876543210');
      await tester.enterText(find.byType(TextFormField).at(2), 'john.doe@gmail.com');

      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(find.text('Email must end with @gmail.com'), findsNothing);
      expect(find.text('Enter a valid Gmail address'), findsNothing);
      expect(find.byType(ContactFormPage), findsNothing);
    });

    testWidgets('should convert email to lowercase automatically', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      await tester.enterText(find.byType(TextFormField).at(0), 'John Doe');
      await tester.enterText(find.byType(TextFormField).at(1), '9876543210');
      
      // Enter email with uppercase characters
      await tester.enterText(find.byType(TextFormField).at(2), 'JOHN.doe@GMAIL.COM');
      
      // It should be auto-formatted to lowercase
      expect(find.text('john.doe@gmail.com'), findsOneWidget);
      expect(find.text('JOHN.doe@GMAIL.COM'), findsNothing);

      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(find.text('Email must end with @gmail.com'), findsNothing);
      expect(find.text('Enter a valid Gmail address'), findsNothing);
      expect(find.byType(ContactFormPage), findsNothing);
    });
  });
}
