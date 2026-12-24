import 'package:equatable/equatable.dart';

import '../../data/models/user_model.dart';

abstract class UserState extends Equatable {
  const UserState();

  @override
  List<Object?> get props => [];
}

class UserInitial extends UserState {}

class UserLoading extends UserState {}

class UserSuccess extends UserState {
  final List<UserModel> users;
  final List<UserModel> filteredUsers;

  const UserSuccess({required this.users, required this.filteredUsers});

  @override
  List<Object?> get props => [users, filteredUsers];
}

class UserError extends UserState {
  final String message;

  const UserError(this.message);

  @override
  List<Object?> get props => [message];
}
