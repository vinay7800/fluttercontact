import '../entities/contact.dart';
import '../repositories/contact_repository.dart';

class SearchContacts {
  final ContactRepository repository;

  SearchContacts(this.repository);

  Future<List<Contact>> call(String query) async {
    return await repository.searchContacts(query);
  }
}
