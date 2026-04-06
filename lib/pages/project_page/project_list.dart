import 'package:flutter/material.dart';
import 'package:resume_builder/model/resume_model.dart';
import 'package:resume_builder/provider/resume_provider.dart';

class ProjectList extends StatelessWidget {
  final List<Project> list;
  final ResumeProvider provider;

  const ProjectList({
    super.key,
    required this.list,
    required this.provider,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 16, left: 16, right: 16, bottom: 100),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final proj = list[index];
        return Card(
          color: Colors.white,
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 2,
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            title: Text(
              proj.projectName,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(
                  proj.techStack,
                  style: const TextStyle(color: Color(0xFF4F46E5), fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  proj.description,
                  style: TextStyle(color: Colors.grey.shade700),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
              onPressed: () => provider.removeProject(index),
            ),
          ),
        );
      },
    );
  }
}