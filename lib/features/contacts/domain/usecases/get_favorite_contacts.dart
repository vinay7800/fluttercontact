import '../entities/contact.dart';
import '../repositories/contact_repository.dart';

class GetFavoriteContacts {
  final ContactRepository repository;

  GetFavoriteContacts(this.repository);

  Future<List<Contact>> call() async {
    return await repository.getFavoriteContacts();
  }
}
