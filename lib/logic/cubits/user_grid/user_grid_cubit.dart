import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_gridview/data/repositories/user_repository.dart';
import 'package:user_gridview/logic/cubits/user_grid/user_grid.state.dart';

class UserGridCubit extends Cubit<UserState> {
  final IUserRepository _userRepository;

  UserGridCubit(this._userRepository) : super(UserGridInitial());

  Future<void> fetchUser() async {
    try {
      emit(UserGridLoading()); //*Ekran Yükleniyor

      final users = await _userRepository.getAllUsers();

      emit(UserGridLoaded(users: users));
    } catch (e) {
      emit(UserGridError(message: 'Kullanıcılar Yüklenemedi !'));
    }
  }
}
