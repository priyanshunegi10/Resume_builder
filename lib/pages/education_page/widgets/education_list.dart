import 'package:flutter/material.dart';
import 'package:resume_builder/model/resume_model.dart';
import 'package:resume_builder/provider/resume_provider.dart';

class EducationList extends StatelessWidget {
  final List<Education> list;
  final ResumeProvider provider;

  const EducationList({super.key, required this.list, required this.provider});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(
        top: 16.0,
        left: 16.0,
        right: 16.0,
        bottom: 80.0,
      ),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final edu = list[index];
        return Card(
          color: Colors.white,
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 2,
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            title: Text(
              edu.degree,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),

                Text(
                  edu.institution,
                  style: TextStyle(color: Colors.grey.shade700),
                ),
                const SizedBox(height: 4),

                Text(
                  edu.year,
                  style: const TextStyle(
                    color: Color(0xFF4F46E5),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
              onPressed: () {
                provider.removeEducation(index);
              },
            ),
          ),
        );
      },
    );
  }
}
