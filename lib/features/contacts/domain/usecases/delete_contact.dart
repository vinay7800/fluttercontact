import '../repositories/contact_repository.dart';

class DeleteContact {
  final ContactRepository repository;

  DeleteContact(this.repository);

  Future<int> call(int id) async {
    return await repository.deleteContact(id);
  }
}
