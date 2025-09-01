import 'package:flutter_api_demo/pages/users/bloc/users_event.dart';
import 'package:flutter_api_demo/pages/users/bloc/users_state.dart';
import 'package:flutter_api_demo/providers.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:collection/collection.dart';

import '../../../repositories/users_repository.dart';

class UsersBloc extends Bloc<UserEvent, UserState> {
  final UsersRepository _usersRepository;

  UsersBloc({required UsersRepository usersRepository})
      : _usersRepository = usersRepository,
        super(UserInitialState()) {
    on<LoadUsersEvent>((event, emit) async {
      emit(UserLoadingState());
      try {
        final users = await _usersRepository.getAll();
        emit(UserLoadedState(users));
      } catch (e) {
        emit(UserErrorState('Failed to load users'));
      }
    });

    on<AddUserEvent>((event, emit) async {
      try {
        emit(UserLoadingState());
        await _usersRepository.store(event.name, event.email);
        emit(UserAddedState());
      } catch (e) {
        emit(UserErrorState('Failed to add user'));
      }
    });

    on<DeleteUserEvent>((event, emit) async {
      try {
        if (state is UserLoadedState) {
          final users = (state as UserLoadedState).users;
          final userToDelete = users.firstWhereOrNull(
                (user) => user.id.toString() == event.id.toString(),
          );

          if (userToDelete != null) {
            await _usersRepository.delete(userToDelete);
            final updatedUsers = users
                .where((user) => user.id.toString() != event.id.toString())
                .toList();
            emit(UserLoadedState(updatedUsers));
          } else {
            emit(UserErrorState('User to delete not found'));
          }
        }
      } catch (e) {
        emit(UserErrorState('Failed to delete user: ${e.toString()}'));
      }
    });
  }
}
