import 'package:user_gridview/data/models/user_model.dart';

sealed class UserState {}

class UserGridInitial extends UserState {}

class UserGridLoading extends UserState {}

class UserGridLoaded extends UserState {}

class UserGridError extends UserState {}
