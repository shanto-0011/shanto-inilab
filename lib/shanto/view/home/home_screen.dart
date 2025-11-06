import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shanto_inilab/shanto/model/profile_model.dart';

import '../../../core/theme/theme_cubit.dart';
import '../../controller/repo_bloc/r_bloc.dart';
import '../../model/repo_model.dart';
import '../repo_detail/repo_detail_screen.dart';
import 'widgets/repo_grid_item.dart';
import 'widgets/repo_list_item.dart';

class HomeScreen extends StatefulWidget {
  final GitHubProfile userProfile;

  
  const HomeScreen({Key? key, required this.userProfile}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'date';
  bool _isAscending = false; 

  @override
  void initState() {
    super.initState();
    context.read<RepoBloc>().add(FetchRepos(widget.userProfile.login));
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    context.read<RepoBloc>().add(FilterRepos(
      _searchController.text,
      _selectedFilter,
      _isAscending,
    ));
  }

  void _onFilterChanged(String? newValue) {
    if (newValue != null) {
      setState(() {
        _selectedFilter = newValue;
        
        _isAscending = newValue == 'date' ? false : true;
      });
      context.read<RepoBloc>().add(FilterRepos(
        _searchController.text,
        _selectedFilter,
        _isAscending,
      ));
    }
  }

  void _onSortDirectionChanged(bool? newValue) {
    if (newValue != null) {
      setState(() {
        _isAscending = newValue;
      });
      context.read<RepoBloc>().add(FilterRepos(
        _searchController.text,
        _selectedFilter,
        _isAscending,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.userProfile.login}\'s Repositories'),
        actions: [
          IconButton(
            icon: Icon(context.watch<ThemeCubit>().state == ThemeMode.dark
                ? Icons.light_mode
                : Icons.dark_mode),
            onPressed: () {
              context.read<ThemeCubit>().toggleTheme();
            },
          ),
          BlocBuilder<RepoBloc, RepoState>(
            builder: (context, state) {
              final currentViewMode = (state is RepoLoaded) ? state.viewMode : RepoViewMode.list;
              return IconButton(
                icon: Icon(currentViewMode == RepoViewMode.list
                    ? Icons.grid_on
                    : Icons.list),
                onPressed: () {
                  context.read<RepoBloc>().add(const ToggleView());
                },
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _builduserProfileProfileHeader(theme),
          SizedBox(height: 16),
          _buildSearchBarAndFilters(theme),
          Expanded(
            child: BlocBuilder<RepoBloc, RepoState>(
              builder: (context, state) {
                if (state is RepoLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is RepoLoaded) {
                  if (state.filteredRepos.isEmpty) {
                    return const Center(child: Text('No repositories found.'));
                  }
                  return _buildRepoListOrGrid(state.filteredRepos, state.viewMode);
                } else if (state is RepoError) {
                  return Center(child: Text('Error: ${state.message}'));
                }
                return const Center(child: Text('Please wait...'));
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _builduserProfileProfileHeader(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        //color: theme.cardColor,
        color: Colors.amberAccent,
        border: Border(
          bottom: BorderSide(color: theme.dividerColor, width: 0.5),
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundImage: NetworkImage(widget.userProfile.avatarUrl),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.userProfile.name ?? widget.userProfile.login,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: theme.primaryColor,
                  ),
                 
                  overflow: TextOverflow.ellipsis,
                ),
                if (widget.userProfile.bio != null && widget.userProfile.bio!.isNotEmpty)
                  Text(
                    widget.userProfile.bio!,
                    //style: theme.textTheme.bodyMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  children: [
                    _buildInfoChip(Icons.code, '${widget.userProfile.publicRepos} Repos'),
                    _buildInfoChip(Icons.people, '${widget.userProfile.followers} Followers'),
                    _buildInfoChip(Icons.person_add, '${widget.userProfile.following} Following'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String text) {
    return Chip(
      avatar: Icon(icon, size: 18,color: Colors.black,),
      label: Text(text, style: const TextStyle(fontSize: 12 ,color: Colors.black,)),
      padding: const EdgeInsets.all(4),
      backgroundColor: Colors.white,
      
    );
  }

  Widget _buildSearchBarAndFilters(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Search repositories...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: _selectedFilter,
                  decoration: InputDecoration(
                    labelText: 'Filter By',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'date', child: Text('Date Created')),
                    DropdownMenuItem(value: 'name', child: Text('Name')),
                    DropdownMenuItem(value: 'stars', child: Text('Stars')),
                  ],
                  onChanged: _onFilterChanged,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: DropdownButtonFormField<bool>(
                  value: _isAscending,
                  decoration: InputDecoration(
                    labelText: 'Sort Order',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  items: const [
                    DropdownMenuItem(value: false, child: Text('Descending')),
                    DropdownMenuItem(value: true, child: Text('Ascending')),
                  ],
                  onChanged: _onSortDirectionChanged,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRepoListOrGrid(List<GitHubRepo> repos, RepoViewMode viewMode) {
    if (viewMode == RepoViewMode.list) {
      return ListView.builder(
        itemCount: repos.length,
        itemBuilder: (context, index) {
          final repo = repos[index];
          return RepoListItem(
            repo: repo,
            onTap: () {
              Get.to(() => RepoDetailScreen(repo: repo));
            },
          );
        },
      );
    } else {
      return GridView.builder(
        padding: const EdgeInsets.all(8.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8.0,
          mainAxisSpacing: 8.0,
          childAspectRatio: 0.9, 
        ),
        itemCount: repos.length,
        itemBuilder: (context, index) {
          final repo = repos[index];
          return RepoGridItem(
            repo: repo,
            onTap: () {
              Get.to(() => RepoDetailScreen( repo: repo ));
            },
          );
        },
      );
    }
  }
}