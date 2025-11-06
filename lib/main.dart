import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shanto_inilab/shanto/view/query/profile_query_s.dart';

import 'core/services/setup_rotation.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_cubit.dart';
import 'shanto/controller/profile_bloc/p_bloc.dart';
import 'shanto/controller/repo_bloc/r_bloc.dart';
import 'shanto/model/fetch/fetch_repo.dart';

void main() {
  rotation();
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ThemeCubit>(
          create: (context) => ThemeCubit(),
        ),
        BlocProvider<ProfileBloc>(
          create: (context) => ProfileBloc(
            githubRepository: GitHubRepository(), 
          ),
        ),
        BlocProvider<RepoBloc>(
          create: (context) => RepoBloc(
            githubRepository: GitHubRepository(), 
          ),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return GetMaterialApp(
            title: 'GitHub Repo Viewer',
            theme: AppThemes.lightTheme,
            darkTheme: AppThemes.darkTheme,
            themeMode: themeMode,
            debugShowCheckedModeBanner: false,
            home: ProfileQueryScreen(),
          );
        },
      ),
    );
  }
}