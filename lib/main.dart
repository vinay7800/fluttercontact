import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/database/database_helper.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_cubit.dart';
import 'features/contacts/data/repositories/contact_repository_impl.dart';
import 'features/contacts/domain/usecases/add_contact.dart';
import 'features/contacts/domain/usecases/delete_contact.dart';
import 'features/contacts/domain/usecases/get_contacts.dart';
import 'features/contacts/domain/usecases/get_favorite_contacts.dart';
import 'features/contacts/domain/usecases/search_contacts.dart';
import 'features/contacts/domain/usecases/update_contact.dart';
import 'features/contacts/presentation/bloc/contact_bloc.dart';
import 'features/contacts/presentation/pages/home_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  final dbHelper = DatabaseHelper.instance;
  // Warm up SQLite database helper in the background to optimize startup performance
  dbHelper.database;

  final repository = ContactRepositoryImpl(dbHelper: dbHelper);

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<ThemeCubit>(
          create: (context) => ThemeCubit(),
        ),
        BlocProvider<ContactBloc>(
          create: (context) => ContactBloc(
            getContacts: GetContacts(repository),
            getFavoriteContacts: GetFavoriteContacts(repository),
            searchContacts: SearchContacts(repository),
            addContact: AddContact(repository),
            updateContact: UpdateContact(repository),
            deleteContact: DeleteContact(repository),
          ),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        return MaterialApp(
          title: 'Google Contacts Clone',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeMode,
          home: const HomePage(),
        );
      },
    );
  }
}
