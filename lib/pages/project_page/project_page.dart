import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resume_builder/model/resume_model.dart';
import 'package:resume_builder/pages/project_page/project_list.dart';
import 'package:resume_builder/provider/resume_provider.dart';
import 'package:resume_builder/widgets/custom_textfield.dart';

class ProjectTab extends StatelessWidget {
  const ProjectTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ResumeProvider>(
      builder: (context, provider, child) {
        final projectList = provider.resumeData.projectList;

        return Scaffold(
          backgroundColor: const Color(0xFFF8F9FA),
          body: projectList.isEmpty
              ? _buildEmptyState()
              : ProjectList(list: projectList, provider: provider),

          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => _showAddProjectSheet(context, provider),
            backgroundColor: const Color(0xFF4F46E5),
            icon: const Icon(Icons.add, color: Colors.white),
            label: const Text(
              "Add Project",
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

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.rocket_launch_outlined, size: 80, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            "No projects added yet.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text("Tap + to add a project.", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  void _showAddProjectSheet(BuildContext context, ResumeProvider provider) {
    final nameController = TextEditingController();
    final techController = TextEditingController();
    final descController = TextEditingController();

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
                "Add Project",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              CustomTextField(
                label: "Project Name",
                hint: "e.g. Smart Health App",
                controller: nameController,
                icon: Icons.rocket_launch_outlined,
              ),
              CustomTextField(
                label: "Tech Stack",
                hint: "e.g. Flutter, FastAPI",
                controller: techController,
                icon: Icons.book,
              ),
              CustomTextField(
                label: "Description",
                hint: "What does this project do?",
                controller: descController,
                maxLines: 6,
              ),

              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4F46E5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    if (nameController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Project Name is required"),
                        ),
                      );
                      return;
                    }

                    provider.addProject(
                      Project(
                        projectName: nameController.text,
                        techStack: techController.text,
                        description: descController.text,
                      ),
                    );
                    Navigator.pop(context);
                  },
                  child: const Text(
                    "Add",
                    style: TextStyle(color: Colors.white),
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
