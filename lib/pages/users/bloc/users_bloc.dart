import 'package:flutter_api_demo/pages/users/bloc/users_event.dart';
import 'package:flutter_api_demo/pages/users/bloc/users_state.dart';
import 'package:flutter_api_demo/providers.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../repositories/users_repository.dart';




class UsersBloc extends Bloc<UserEvent, UserState>{
  final UsersRepository _usersRepository;


  UsersBloc()
      : _usersRepository = getIt<UsersRepository>(),
        super(UserInitialState()) {
    on<LoadUsersEvent>((event, emit) async {
      emit(UserLoadingState());
      try {
        final users = await _usersRepository.getAll();
        emit(UserLoadedState(users));
      } catch (e) {
        emit(UserErrorState('Failed to load users'));
      };
    })