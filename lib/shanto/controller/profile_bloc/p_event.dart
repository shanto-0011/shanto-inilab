

part of 'p_bloc.dart';



abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object> get props => [];
}

class FetchProfile extends ProfileEvent {
  final String username;

  const FetchProfile(this.username);

  @override
  List<Object> get props => [username];
}