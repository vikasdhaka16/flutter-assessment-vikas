import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/user_repository.dart';
import 'user_event.dart';
import 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepository userRepository;

  UserBloc({required this.userRepository}) : super(UserInitial()) {
    on<FetchUsersEvent>(_onFetchUsers);
    on<SearchUsersEvent>(_onSearchUsers);
  }

  Future<void> _onFetchUsers(
    FetchUsersEvent event,
    Emitter<UserState> emit,
  ) async {
    emit(UserLoading());

    try {
      final users = await userRepository.getUsers();

      emit(UserSuccess(users: users, filteredUsers: users));
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  void _onSearchUsers(SearchUsersEvent event, Emitter<UserState> emit) {
    final currentState = state;

    if (currentState is UserSuccess) {
      final query = event.query.toLowerCase().trim();

      final filteredUsers = currentState.users.where((user) {
        return user.name.toLowerCase().contains(query);
      }).toList();

      emit(
        UserSuccess(users: currentState.users, filteredUsers: filteredUsers),
      );
    }
  }
}
