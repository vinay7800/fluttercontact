import 'package:equatable/equatable.dart';
import '../../domain/entities/contact.dart';

abstract class ContactEvent extends Equatable {
  const ContactEvent();

  @override
  List<Object?> get props => [];
}

class LoadContactsEvent extends ContactEvent {}

class AddContactEvent extends ContactEvent {
  final Contact contact;

  const AddContactEvent(this.contact);

  @override
  List<Object?> get props => [contact];
}

class UpdateContactEvent extends ContactEvent {
  final Contact contact;

  const UpdateContactEvent(this.contact);

  @override
  List<Object?> get props => [contact];
}

class DeleteContactEvent extends ContactEvent {
  final int id;

  const DeleteContactEvent(this.id);

  @override
  List<Object?> get props => [id];
}

class ToggleFavoriteEvent extends ContactEvent {
  final Contact contact;

  const ToggleFavoriteEvent(this.contact);

  @override
  List<Object?> get props => [contact];
}

class SearchContactsEvent extends ContactEvent {
  final String query;

  const SearchContactsEvent(this.query);

  @override
  List<Object?> get props => [query];
}
