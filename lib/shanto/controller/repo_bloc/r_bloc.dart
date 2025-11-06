

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../model/fetch/fetch_repo.dart';
import '../../model/repo_model.dart';



part 'r_event.dart';
part 'r_state.dart';

class RepoBloc extends Bloc<RepoEvent, RepoState> {
  final GitHubRepository githubRepository;
  List<GitHubRepo> _allRepos = []; 

  RepoBloc({required this.githubRepository}) : super(const RepoInitial()) {
    on<FetchRepos>(_onFetchRepos);
    on<FilterRepos>(_onFilterRepos);
    on<ToggleView>(_onToggleView);
  }

  void _onFetchRepos(FetchRepos event, Emitter<RepoState> emit) async {
    emit(RepoLoading(viewMode: state is RepoLoaded ? (state as RepoLoaded).viewMode : RepoViewMode.list));
    try {
      _allRepos = await githubRepository.getProfileRepos(event.username);
      emit(RepoLoaded(
        repos: _allRepos,
        filteredRepos: _allRepos,
        viewMode: state is RepoLoaded ? (state as RepoLoaded).viewMode : RepoViewMode.list,
      ));
    } catch (e) {
      emit(RepoError(e.toString(), viewMode: state is RepoLoaded ? (state as RepoLoaded).viewMode : RepoViewMode.list));
    }
  }

  void _onFilterRepos(FilterRepos event, Emitter<RepoState> emit) {
    if (state is RepoLoaded) {
      final currentState = state as RepoLoaded;
      List<GitHubRepo> filtered = List.from(_allRepos);

      // Apply search query
      if (event.query.isNotEmpty) {
        filtered = filtered.where((repo) =>
            repo.name.toLowerCase().contains(event.query.toLowerCase()) ||
            (repo.description?.toLowerCase().contains(event.query.toLowerCase()) ?? false)
        ).toList();
      }

      // Apply filter and sort
      switch (event.filterBy) {
        case 'name':
          filtered.sort((a, b) => event.ascending
              ? a.name.compareTo(b.name)
              : b.name.compareTo(a.name));
          break;
        case 'date': // Latest first (descending) by default
          filtered.sort((a, b) => event.ascending
              ? a.createdAt.compareTo(b.createdAt)
              : b.createdAt.compareTo(a.createdAt));
          break;
        case 'stars':
          filtered.sort((a, b) => event.ascending
              ? a.stargazersCount.compareTo(b.stargazersCount)
              : b.stargazersCount.compareTo(a.stargazersCount));
          break;
        // Add more filter options as needed
      }

      emit(currentState.copyWith(filteredRepos: filtered));
    }
  }

  void _onToggleView(ToggleView event, Emitter<RepoState> emit) {
    if (state is RepoLoaded) {
      final currentState = state as RepoLoaded;
      emit(currentState.copyWith(
        viewMode: currentState.viewMode == RepoViewMode.list
            ? RepoViewMode.grid
            : RepoViewMode.list,
      ));
    } else if (state is RepoInitial) {
      emit(RepoInitial(viewMode: RepoViewMode.grid));
    } else if (state is RepoLoading) {
      emit(RepoLoading(viewMode: RepoViewMode.grid));
    } else if (state is RepoError) {
      final currentState = state as RepoError;
      emit(RepoError(currentState.message, viewMode: RepoViewMode.grid));
    }
  }
}