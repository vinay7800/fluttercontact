import '../entities/contact.dart';

abstract class ContactRepository {
  Future<List<Contact>> getContacts();
  Future<List<Contact>> getFavoriteContacts();
  Future<List<Contact>> searchContacts(String query);
  Future<int> addContact(Contact contact);
  Future<int> updateContact(Contact contact);
  Future<int> deleteContact(int id);
}
