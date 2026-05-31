import 'package:flutter_test/flutter_test.dart';
import 'package:fluttercontact/features/contacts/domain/entities/contact.dart';
import 'package:fluttercontact/features/contacts/domain/repositories/contact_repository.dart';
import 'package:fluttercontact/features/contacts/domain/usecases/add_contact.dart';
import 'package:fluttercontact/features/contacts/domain/usecases/get_contacts.dart';

class MockContactRepository implements ContactRepository {
  final List<Contact> _contacts = [];

  @override
  Future<int> addContact(Contact contact) async {
    final newContact = contact.copyWith(id: _contacts.length + 1);
    _contacts.add(newContact);
    return newContact.id!;
  }

  @override
  Future<int> deleteContact(int id) async {
    _contacts.removeWhere((c) => c.id == id);
    return 1;
  }

  @override
  Future<List<Contact>> getContacts() async {
    return _contacts;
  }

  @override
  Future<List<Contact>> getFavoriteContacts() async {
    return _contacts.where((c) => c.isFavorite).toList();
  }

  @override
  Future<List<Contact>> searchContacts(String query) async {
    return _contacts
        .where((c) => c.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  @override
  Future<int> updateContact(Contact contact) async {
    final idx = _contacts.indexWhere((c) => c.id == contact.id);
    if (idx != -1) {
      _contacts[idx] = contact;
      return 1;
    }
    return 0;
  }
}

void main() {
  late MockContactRepository mockRepository;
  late AddContact addContactUseCase;
  late GetContacts getContactsUseCase;

  setUp(() {
    mockRepository = MockContactRepository();
    addContactUseCase = AddContact(mockRepository);
    getContactsUseCase = GetContacts(mockRepository);
  });

  group('Contacts Use Cases Tests', () {
    const contact = Contact(
      name: 'Vinay Kumar',
      phone: '9876543210',
      email: 'vinay@example.com',
      colorIndex: 2,
    );

    test('should add contact and retrieve it successfully', () async {
      // 1. Add contact
      final id = await addContactUseCase(contact);
      expect(id, equals(1));

      // 2. Fetch contacts list
      final list = await getContactsUseCase();
      
      expect(list.length, equals(1));
      expect(list.first.name, equals('Vinay Kumar'));
      expect(list.first.phone, equals('9876543210'));
      expect(list.first.id, equals(1));
    });

    test('should fetch only favorites when requested', () async {
      await addContactUseCase(contact.copyWith(isFavorite: true));
      await addContactUseCase(contact.copyWith(name: 'Another User', isFavorite: false));

      final allContacts = await getContactsUseCase();
      final favorites = await mockRepository.getFavoriteContacts();

      expect(allContacts.length, equals(2));
      expect(favorites.length, equals(1));
      expect(favorites.first.name, equals('Vinay Kumar'));
    });

    test('should filter contacts via search', () async {
      await addContactUseCase(contact);
      await addContactUseCase(contact.copyWith(name: 'Alice Johnson'));

      final searchResults = await mockRepository.searchContacts('Alice');

      expect(searchResults.length, equals(1));
      expect(searchResults.first.name, equals('Alice Johnson'));
    });
  });
}
