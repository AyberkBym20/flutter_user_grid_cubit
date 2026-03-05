class UserModel {
  final int id;
  final String name;
  final String phone;
  final String job;
  final bool isSingle;
  final String imageUrl;

  UserModel(
      {required this.id,
      required this.name,
      required this.phone,
      required this.job,
      required this.isSingle,
      required this.imageUrl});
}
