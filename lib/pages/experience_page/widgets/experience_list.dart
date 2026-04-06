import 'package:flutter/material.dart';
import 'package:resume_builder/model/resume_model.dart';
import 'package:resume_builder/provider/resume_provider.dart';

class ExperienceList extends StatelessWidget {
  final List<Experience> list;
  final ResumeProvider provider;

  const ExperienceList({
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
        final exp = list[index];
        return Card(
          color: Colors.white,
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 2,
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            title: Text(
              exp.jobTitle,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(exp.company, style: TextStyle(color: Colors.grey.shade700)),
                const SizedBox(height: 4),
                Text(
                  exp.duration,
                  style: const TextStyle(color: Color(0xFF4F46E5), fontWeight: FontWeight.w600),
                ),
              ],
            ),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
              onPressed: () => provider.removeExperience(index),
            ),
          ),
        );
      },
    );
  }
}