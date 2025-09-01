import 'package:flutter/material.dart';
import 'package:flutter_api_demo/pages/users/bloc/users_bloc.dart';
import 'package:flutter_api_demo/repositories/users_repository.dart';
import 'package:flutter_api_demo/services/auth_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupProviders() {
  getIt.registerLazySingleton<AuthService>(() => AuthService());
  getIt.registerLazySingleton<UsersRepository>(() => UsersRepository());
  getIt.registerLazySingleton<UsersBloc>(() => UsersBloc(
   usersRepository: getIt<UsersRepository>(),
  ));
}

final List<SingleChildWidget> providers = [
  Provider<UsersRepository>(
    create: (_) => UsersRepository(),
  ),
  BlocProvider<UsersBloc>(
    create: (context) => UsersBloc(
      usersRepository: context.read<UsersRepository>(),
    ),
  ),
];
