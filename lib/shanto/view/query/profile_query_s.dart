import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shanto_inilab/shanto/view/home/home_screen.dart';

import '../../../core/common/custom_toast.dart';
import '../../../core/theme/theme_cubit.dart';
import '../../controller/profile_bloc/p_bloc.dart';

class ProfileQueryScreen extends StatefulWidget {
  const ProfileQueryScreen({super.key});

  @override
  State<ProfileQueryScreen> createState() => _ProfileQueryScreenState();
}

class _ProfileQueryScreenState extends State<ProfileQueryScreen> {
  final TextEditingController _usernameController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('GitHub Profile Search'),
        actions: [
          IconButton(
            icon: Icon(
              context.watch<ThemeCubit>().state == ThemeMode.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            onPressed: () {
              context.read<ThemeCubit>().toggleTheme();
            },
          ),
        ],
      ),
      body: BlocListener<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state is ProfileLoaded) {
            Get.to(() => HomeScreen(userProfile: state.user));
          } else if (state is ProfileError) {
            showCustomToast(
              title: 'Error',
              description: state.message,
              color: Colors.red,
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: _usernameController,
                decoration: const InputDecoration(
                  labelText: 'Enter GitHub Username',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                onSubmitted: (_) => _fetchUser(),
              ),
              const SizedBox(height: 20),
              BlocBuilder<ProfileBloc, ProfileState>(
                builder: (context, state) {
                  if (state is ProfileLoading) {
                    return const CircularProgressIndicator();
                  }
                  return Column(
                    children: [
                      ElevatedButton.icon(
                        onPressed: () => _usernameController.clear(),
                        icon: const Icon(Icons.clean_hands),
                        label: const Text('Clean Input'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.amber,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 15,
                          ),
                          textStyle: const TextStyle(fontSize: 18),
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: _fetchUser,
                        icon: const Icon(Icons.search),
                        label: const Text('Search Profile'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.amber,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 15,
                          ),
                          textStyle: const TextStyle(fontSize: 18),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _fetchUser() {
    final username = _usernameController.text.trim();
    if (username.isNotEmpty) {
      context.read<ProfileBloc>().add(FetchProfile(username));
    } else {
      showCustomToast(
        title: 'Input Error',
        description: "Please enter a username",
        color: Colors.orange,
      );
    }
  }
}
