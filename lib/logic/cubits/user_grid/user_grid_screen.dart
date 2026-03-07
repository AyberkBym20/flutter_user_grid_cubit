import 'package:flutter/material.dart';
import 'package:user_gridview/logic/cubits/user_grid/user_grid.state.dart';
import 'package:user_gridview/logic/cubits/user_grid/user_grid_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_gridview/presentation/widgets/user_card.dart';

class UserGridScreen extends StatelessWidget {
  const UserGridScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Users'),
      ),
      body: BlocBuilder<UserGridCubit, UserState>(builder: (context, state) {
        if (state is UserGridLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else if (state is UserGridLoaded) {
          return GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.85),
              itemCount: state.users.length,
              itemBuilder: (context, index) {
                final user = state.users[index];
                return UserCard(user: user);
              });
        } else if (state is UserGridError) {
          return Center(
            child: Text(state.message),
          );
        }
        return const Center(
          child: Text('Veri yüklemek için buttona basın'),
        );
      }),
    );
  }
}
