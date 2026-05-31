import '../../domain/entities/contact.dart';
import '../../domain/repositories/contact_repository.dart';
import '../models/contact_model.dart';
import '../../../../core/database/database_helper.dart';

class ContactRepositoryImpl implements ContactRepository {
  final DatabaseHelper dbHelper;

  ContactRepositoryImpl({required this.dbHelper});

  @override
  Future<List<Contact>> getContacts() async {
    final maps = await dbHelper.queryAll();
    return maps.map((map) => ContactModel.fromMap(map)).toList();
  }

  @override
  Future<List<Contact>> getFavoriteContacts() async {
    final maps = await dbHelper.queryFavorites();
    return maps.map((map) => ContactModel.fromMap(map)).toList();
  }

  @override
  Future<List<Contact>> searchContacts(String query) async {
    if (query.trim().isEmpty) {
      return await getContacts();
    }
    final maps = await dbHelper.searchContacts(query);
    return maps.map((map) => ContactModel.fromMap(map)).toList();
  }

  @override
  Future<int> addContact(Contact contact) async {
    final model = ContactModel.fromEntity(contact);
    return await dbHelper.insert(model.toMap());
  }

  @override
  Future<int> updateContact(Contact contact) async {
    final model = ContactModel.fromEntity(contact);
    return await dbHelper.update(model.toMap());
  }

  @override
  Future<int> deleteContact(int id) async {
    return await dbHelper.delete(id);
  }
}
