import 'package:user_gridview/data/models/user_model.dart';

sealed class UserState {}

class UserGridInitial extends UserState {}

class UserGridLoading extends UserState {}

class UserGridLoaded extends UserState {
  final List<UserModel> users;

  UserGridLoaded({required this.users});
}

class UserGridError extends UserState {
  final String message;

  UserGridError({required this.message});
}
