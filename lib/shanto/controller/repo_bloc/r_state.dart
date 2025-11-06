part of 'r_bloc.dart';

enum RepoViewMode { list, grid }

abstract class RepoState extends Equatable {
  const RepoState();

  @override
  List<Object> get props => [];
}

class RepoInitial extends RepoState {
  final RepoViewMode viewMode;
  const RepoInitial({this.viewMode = RepoViewMode.list});
  @override
  List<Object> get props => [viewMode];
}

class RepoLoading extends RepoState {
  final RepoViewMode viewMode;
  const RepoLoading({this.viewMode = RepoViewMode.list});
  @override
  List<Object> get props => [viewMode];
}

class RepoLoaded extends RepoState {
  final List<GitHubRepo> repos;
  final List<GitHubRepo> filteredRepos;
  final RepoViewMode viewMode;

  const RepoLoaded({
    required this.repos,
    required this.filteredRepos,
    this.viewMode = RepoViewMode.list,
  });

  @override
  List<Object> get props => [repos, filteredRepos, viewMode];

  RepoLoaded copyWith({
    List<GitHubRepo>? repos,
    List<GitHubRepo>? filteredRepos,
    RepoViewMode? viewMode,
  }) {
    return RepoLoaded(
      repos: repos ?? this.repos,
      filteredRepos: filteredRepos ?? this.filteredRepos,
      viewMode: viewMode ?? this.viewMode,
    );
  }
}

class RepoError extends RepoState {
  final String message;
  final RepoViewMode viewMode;

  const RepoError(this.message, {this.viewMode = RepoViewMode.list});

  @override
  List<Object> get props => [message, viewMode];
}