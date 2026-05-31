import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_contacts.dart';
import '../../domain/usecases/get_favorite_contacts.dart';
import '../../domain/usecases/search_contacts.dart';
import '../../domain/usecases/add_contact.dart';
import '../../domain/usecases/update_contact.dart';
import '../../domain/usecases/delete_contact.dart';
import 'contact_event.dart';
import 'contact_state.dart';

class ContactBloc extends Bloc<ContactEvent, ContactState> {
  final GetContacts getContacts;
  final GetFavoriteContacts getFavoriteContacts;
  final SearchContacts searchContacts;
  final AddContact addContact;
  final UpdateContact updateContact;
  final DeleteContact deleteContact;

  ContactBloc({
    required this.getContacts,
    required this.getFavoriteContacts,
    required this.searchContacts,
    required this.addContact,
    required this.updateContact,
    required this.deleteContact,
  }) : super(ContactInitial()) {
    on<LoadContactsEvent>(_onLoadContacts);
    on<AddContactEvent>(_onAddContact);
    on<UpdateContactEvent>(_onUpdateContact);
    on<DeleteContactEvent>(_onDeleteContact);
    on<ToggleFavoriteEvent>(_onToggleFavorite);
    on<SearchContactsEvent>(_onSearchContacts);
  }

  Future<void> _onLoadContacts(
    LoadContactsEvent event,
    Emitter<ContactState> emit,
  ) async {
    emit(ContactLoading());
    try {
      final contacts = await getContacts();
      final favorites = contacts.where((c) => c.isFavorite).toList();
      emit(ContactLoaded(contacts: contacts, favorites: favorites));
    } catch (e) {
      emit(ContactError(e.toString()));
    }
  }

  Future<void> _onAddContact(
    AddContactEvent event,
    Emitter<ContactState> emit,
  ) async {
    try {
      await addContact(event.contact);
      add(LoadContactsEvent());
    } catch (e) {
      emit(ContactError(e.toString()));
    }
  }

  Future<void> _onUpdateContact(
    UpdateContactEvent event,
    Emitter<ContactState> emit,
  ) async {
    try {
      await updateContact(event.contact);
      add(LoadContactsEvent());
    } catch (e) {
      emit(ContactError(e.toString()));
    }
  }

  Future<void> _onDeleteContact(
    DeleteContactEvent event,
    Emitter<ContactState> emit,
  ) async {
    try {
      await deleteContact(event.id);
      add(LoadContactsEvent());
    } catch (e) {
      emit(ContactError(e.toString()));
    }
  }

  Future<void> _onToggleFavorite(
    ToggleFavoriteEvent event,
    Emitter<ContactState> emit,
  ) async {
    try {
      final updatedContact = event.contact.copyWith(
        isFavorite: !event.contact.isFavorite,
      );
      await updateContact(updatedContact);
      add(LoadContactsEvent());
    } catch (e) {
      emit(ContactError(e.toString()));
    }
  }

  Future<void> _onSearchContacts(
    SearchContactsEvent event,
    Emitter<ContactState> emit,
  ) async {
    try {
      final contacts = await searchContacts(event.query);
      
      final currentState = state;
      final favorites = (currentState is ContactLoaded)
          ? currentState.favorites
          : contacts.where((c) => c.isFavorite).toList();

      emit(ContactLoaded(
        contacts: contacts,
        favorites: favorites,
        searchQuery: event.query,
      ));
    } catch (e) {
      emit(ContactError(e.toString()));
    }
  }
}
