import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shanto_inilab/shanto/model/profile_model.dart';

import '../../model/fetch/fetch_repo.dart';

part 'p_event.dart';
part 'p_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GitHubRepository githubRepository;

  ProfileBloc({required this.githubRepository}) : super(ProfileInitial()) {
    on<FetchProfile>(_onFetchUser);
  }

  void _onFetchUser(FetchProfile event, Emitter<ProfileState> emit) async {
    emit(ProfileLoading());
    try {
      final user = await githubRepository.getProfile(event.username);
      emit(ProfileLoaded(user));
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }
}
