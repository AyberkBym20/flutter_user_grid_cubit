import 'package:user_gridview/data/models/user_model.dart';

abstract class IUserRepository {
  Future<List<UserModel>> getAllUsers();
}

class MockUserRepository implements IUserRepository {
  @override
  Future<List<UserModel>> getAllUsers() async {
    await Future.delayed(Duration(seconds: 2));

    return [
      UserModel(
          id: 1,
          name: 'Ayberk Bayam',
          phone: '05469528613',
          job: 'Mobile Developer',
          isSingle: true,
          imageUrl: ''),
      UserModel(
          id: 2,
          name: 'Mamie Reyes',
          phone: '2222222',
          job: 'Police',
          isSingle: false,
          imageUrl: ''),
      UserModel(
          id: 3,
          name: 'Edward Gonzalez',
          phone: '333333',
          job: 'Teacher',
          isSingle: false,
          imageUrl: ''),
      UserModel(
          id: 4,
          name: 'Ayberk Bayam',
          phone: '05469528613',
          job: 'Mobile Developer',
          isSingle: true,
          imageUrl: ''),
      UserModel(
          id: 5,
          name: 'Mamie Reyes',
          phone: '2222222',
          job: 'Police',
          isSingle: false,
          imageUrl: ''),
      UserModel(
          id: 6,
          name: 'Edward Gonzalez',
          phone: '333333',
          job: 'Teacher',
          isSingle: true,
          imageUrl: ''),
    ];
  }
}
