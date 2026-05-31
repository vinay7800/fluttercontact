import 'package:equatable/equatable.dart';
import '../../domain/entities/contact.dart';

abstract class ContactState extends Equatable {
  const ContactState();

  @override
  List<Object?> get props => [];
}

class ContactInitial extends ContactState {}

class ContactLoading extends ContactState {}

class ContactLoaded extends ContactState {
  final List<Contact> contacts;
  final List<Contact> favorites;
  final String searchQuery;

  const ContactLoaded({
    required this.contacts,
    required this.favorites,
    this.searchQuery = '',
  });

  ContactLoaded copyWith({
    List<Contact>? contacts,
    List<Contact>? favorites,
    String? searchQuery,
  }) {
    return ContactLoaded(
      contacts: contacts ?? this.contacts,
      favorites: favorites ?? this.favorites,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [contacts, favorites, searchQuery];
}

class ContactError extends ContactState {
  final String message;

  const ContactError(this.message);

  @override
  List<Object?> get props => [message];
}
