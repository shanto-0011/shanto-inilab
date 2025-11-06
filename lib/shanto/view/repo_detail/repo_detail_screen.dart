import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../model/repo_model.dart';



class RepoDetailScreen extends StatelessWidget {
   final GitHubRepo repo;

  // ignore: use_super_parameters
  const RepoDetailScreen({Key? key, required this.repo}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dateFormatter = DateFormat('yyyy-MM-dd HH:mm');

    return Scaffold(
      appBar: AppBar(
        title: Text(repo.name),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              repo.fullName,
              style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            if (repo.description != null && repo.description!.isNotEmpty)
              Text(
                repo.description!,
                style: theme.textTheme.bodyLarge,
              ),
            const SizedBox(height: 20),
            _buildDetailRow(
              context,
              icon: Icons.star,
              label: 'Stars',
              value: repo.stargazersCount.toString(),
            ),
            _buildDetailRow(
              context,
              icon: Icons.fork_right,
              label: 'Forks',
              value: repo.forksCount.toString(),
            ),
            if (repo.language != null && repo.language!.isNotEmpty)
              _buildDetailRow(
                context,
                icon: Icons.code,
                label: 'Language',
                value: repo.language!,
              ),
            _buildDetailRow(
              context,
              icon: Icons.date_range,
              label: 'Created At',
              value: dateFormatter.format(repo.createdAt),
            ),
            _buildDetailRow(
              context,
              icon: Icons.update,
              label: 'Last Updated',
              value: dateFormatter.format(repo.updatedAt),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => _launchURL(repo.htmlUrl),
              
              icon: const Icon(Icons.link),
              label: const Text('View on GitHub'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.limeAccent,
                foregroundColor: Colors.black,
                minimumSize: const Size.fromHeight(50), 
                textStyle: const TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(BuildContext context, {required IconData icon, required String label, required String value}) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.orange, size: 24),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              Text(
                value,
                style: theme.textTheme.bodyLarge,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _launchURL(String url) async {
    if (!await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication)) {
      Get.snackbar('Error', 'Could not launch $url',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white);
    }
  }
}