import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../model/repo_model.dart';



class RepoGridItem extends StatelessWidget {
  final GitHubRepo repo;
  final VoidCallback onTap;

  const RepoGridItem({Key? key, required this.repo, required this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dateFormatter = DateFormat('yyyy-MM-dd');

    return Card(
      color: Colors.limeAccent,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                repo.name,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              Expanded(
                child: Text(
                  repo.description ?? 'No description available.',
                  //style: theme.textTheme.bodySmall,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildIconText(Icons.star, repo.stargazersCount.toString()),
                  _buildIconText(Icons.fork_right, repo.forksCount.toString()),
                ],
              ),
              const SizedBox(height: 4),
              if (repo.language != null && repo.language!.isNotEmpty)
                _buildIconText(Icons.code, repo.language!),
              const SizedBox(height: 4),
              _buildIconText(Icons.calendar_today, dateFormatter.format(repo.createdAt)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIconText(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 14, color: Colors.black),
        const SizedBox(width: 4),
        Text(text, style: const TextStyle(fontSize: 10, color: Colors.black)),
      ],
    );
  }
}