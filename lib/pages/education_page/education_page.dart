import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resume_builder/model/resume_model.dart';
import 'package:resume_builder/pages/education_page/widgets/education_list.dart';
import 'package:resume_builder/pages/education_page/widgets/empty_state.dart';
import 'package:resume_builder/provider/resume_provider.dart';
import 'package:resume_builder/widgets/custom_textfield.dart';

class EducationTab extends StatelessWidget {
  const EducationTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ResumeProvider>(
      builder: (context, provider, child) {
        final educationList = provider.resumeData.educationList;

        return Scaffold(
          body: educationList.isEmpty
              ? EmptyState()
              : EducationList(list: educationList, provider: provider),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => _showAddEducationSheet(context, provider),
            backgroundColor: const Color(0xFF4F46E5),
            icon: const Icon(Icons.add, color: Colors.white),
            label: const Text(
              "Add Education",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      },
    );
  }

  void _showAddEducationSheet(BuildContext context, ResumeProvider provider) {
    final degreeController = TextEditingController();
    final collegeController = TextEditingController();
    final durationController = TextEditingController();
    final desController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Add Education",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              CustomTextField(
                label: "Degree / Course",
                hint: "e.g. B.Tech in Computer Science",
                controller: degreeController,
                icon: Icons.cast_for_education,
              ),
              CustomTextField(
                label: "College / University",
                hint: "e.g. Delhi University",
                icon: Icons.school_outlined,
                controller: collegeController,
              ),
              CustomTextField(
                icon: Icons.timelapse_outlined,
                label: "Duration",
                hint: "e.g. 2021 - 2025",
                controller: durationController,
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigoAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    if (degreeController.text.trim().isEmpty ||
                        collegeController.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Degree and College are required!"),
                        ),
                      );
                      return;
                    }

                    provider.addEducation(
                      Education(
                        degree: degreeController.text.trim(),
                        institution: collegeController.text.trim(),
                        year: durationController.text.trim(),
                        description: desController.text.trim(),
                      ),
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Education added successfully!"),
                        backgroundColor: Colors.green,
                      ),
                    );
                    Navigator.pop(context);
                  },
                  child: const Text(
                    "Save Education",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }
}
