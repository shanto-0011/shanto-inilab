part of 'r_bloc.dart';

abstract class RepoEvent extends Equatable {
  const RepoEvent();

  @override
  List<Object> get props => [];
}

class FetchRepos extends RepoEvent {
  final String username;

  const FetchRepos(this.username);

  @override
  List<Object> get props => [username];
}

class FilterRepos extends RepoEvent {
  final String query;
  final String filterBy; // e.g., 'name', 'date', 'stars'
  final bool ascending;

  const FilterRepos(this.query, this.filterBy, this.ascending);

  @override
  List<Object> get props => [query, filterBy, ascending];
}

class ToggleView extends RepoEvent {
  const ToggleView();
}