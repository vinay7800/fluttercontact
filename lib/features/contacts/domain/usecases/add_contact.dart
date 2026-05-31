import '../entities/contact.dart';
import '../repositories/contact_repository.dart';

class AddContact {
  final ContactRepository repository;

  AddContact(this.repository);

  Future<int> call(Contact contact) async {
    return await repository.addContact(contact);
  }
}
