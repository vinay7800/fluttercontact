import 'package:flutter_test/flutter_test.dart';
import 'package:fluttercontact/features/contacts/data/models/contact_model.dart';
import 'package:fluttercontact/features/contacts/domain/entities/contact.dart';

void main() {
  group('ContactModel Tests', () {
    const contactModel = ContactModel(
      id: 1,
      name: 'John Doe',
      phone: '1234567890',
      email: 'john.doe@example.com',
      company: 'Acme Corp',
      jobTitle: 'Developer',
      notes: 'Some notes',
      isFavorite: true,
      profilePicture: '/path/to/pic.jpg',
      colorIndex: 3,
    );

    test('should be a subclass of Contact entity', () {
      expect(contactModel, isA<Contact>());
    });

    test('fromMap should return a valid model from Map', () {
      final Map<String, dynamic> map = {
        'id': 1,
        'name': 'John Doe',
        'phone': '1234567890',
        'email': 'john.doe@example.com',
        'company': 'Acme Corp',
        'job_title': 'Developer',
        'notes': 'Some notes',
        'is_favorite': 1,
        'profile_picture': '/path/to/pic.jpg',
        'color_index': 3,
      };

      final result = ContactModel.fromMap(map);

      expect(result, equals(contactModel));
    });

    test('toMap should return a Map containing correct data', () {
      final result = contactModel.toMap();

      final expectedMap = {
        'id': 1,
        'name': 'John Doe',
        'phone': '1234567890',
        'email': 'john.doe@example.com',
        'company': 'Acme Corp',
        'job_title': 'Developer',
        'notes': 'Some notes',
        'is_favorite': 1,
        'profile_picture': '/path/to/pic.jpg',
        'color_index': 3,
      };

      expect(result, equals(expectedMap));
    });

    test('fromEntity should return a valid model from Contact entity', () {
      const entity = Contact(
        id: 2,
        name: 'Jane Smith',
        phone: '0987654321',
        email: 'jane.smith@example.com',
        company: 'Globex',
        jobTitle: 'Manager',
        notes: 'Notes here',
        isFavorite: false,
        profilePicture: null,
        colorIndex: 5,
      );

      final result = ContactModel.fromEntity(entity);

      expect(result.id, equals(2));
      expect(result.name, equals('Jane Smith'));
      expect(result.phone, equals('0987654321'));
      expect(result.isFavorite, isFalse);
      expect(result.colorIndex, equals(5));
    });
  });
}
