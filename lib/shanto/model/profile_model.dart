class GitHubProfile {
  final String login;
  final String avatarUrl;
  final String? name;
  final String? bio;
  final int publicRepos;
  final int followers;
  final int following;
  final String? company;
  final String? location;
  final String? blog;

  GitHubProfile({
    required this.login,
    required this.avatarUrl,
    this.name,
    this.bio,
    required this.publicRepos,
    required this.followers,
    required this.following,
    this.company,
    this.location,
    this.blog,
  });

  factory GitHubProfile.fromJson(Map<String, dynamic> json) {
    return GitHubProfile(
      login: json['login'] as String,
      avatarUrl: json['avatar_url'] as String,
      name: json['name'] as String?,
      bio: json['bio'] as String?,
      publicRepos: json['public_repos'] as int,
      followers: json['followers'] as int,
      following: json['following'] as int,
      company: json['company'] as String?,
      location: json['location'] as String?,
      blog: json['blog'] as String?,
    );
  }
}