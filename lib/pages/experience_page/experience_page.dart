import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resume_builder/model/resume_model.dart';
import 'package:resume_builder/pages/experience_page/widgets/empty_state.dart';
import 'package:resume_builder/pages/experience_page/widgets/experience_list.dart';
import 'package:resume_builder/provider/resume_provider.dart';
import 'package:resume_builder/services/ai_services.dart';
import 'package:resume_builder/widgets/custom_textfield.dart';

class ExperienceTab extends StatefulWidget {
  const ExperienceTab({super.key});

  @override
  State<ExperienceTab> createState() => _ExperienceTabState();
}

class _ExperienceTabState extends State<ExperienceTab> {
  bool isEnhancing = false;
  @override
  Widget build(BuildContext context) {
    return Consumer<ResumeProvider>(
      builder: (context, provider, child) {
        final experienceList = provider.resumeData.experienceList;

        return Scaffold(
          backgroundColor: const Color(0xFFF8F9FA),
          body: experienceList.isEmpty
              ? EmptyState()
              : ExperienceList(list: experienceList, provider: provider),

          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => _showAddExperienceSheet(context, provider),
            backgroundColor: const Color(0xFF4F46E5),
            icon: const Icon(Icons.add, color: Colors.white),
            label: const Text(
              "Add Experience",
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

  void _showAddExperienceSheet(BuildContext context, ResumeProvider provider) {
    final titleController = TextEditingController();
    final companyController = TextEditingController();
    final durationController = TextEditingController();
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
            top: 16,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Add Experience",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                CustomTextField(
                  label: "Job Title",
                  hint: "e.g. Flutter Developer",
                  controller: titleController,
                  icon: Icons.work,
                ),
                CustomTextField(
                  label: "Company",
                  hint: "e.g. Google",
                  controller: companyController,
                  icon: Icons.house,
                ),
                CustomTextField(
                  label: "Duration",
                  hint: "e.g. Jan 2022 - Present",
                  controller: durationController,
                  icon: Icons.timelapse_outlined,
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Description",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    isEnhancing
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : TextButton.icon(
                            onPressed: () async {
                              if (descController.text.trim().isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      "Pehle thoda raw description daal, jisko AI theek kare!",
                                    ),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                                return;
                              }

                              String currentRole = titleController.text.isEmpty
                                  ? "Professional"
                                  : titleController.text;

                              setState(() {
                                isEnhancing = true;
                              });

                              String enhancedText =
                                  await AiService.enhanceExperience(
                                    currentRole,
                                    descController.text.trim(),
                                  );

                              setState(() {
                                descController.text = enhancedText;
                                isEnhancing = false;
                              });
                            },
                            icon: const Icon(
                              Icons.auto_fix_high,
                              color: Colors.indigoAccent,
                              size: 18,
                            ),
                            label: const Text(
                              "Enhance",
                              style: TextStyle(color: Colors.indigoAccent),
                            ),
                          ),
                  ],
                ),

                CustomTextField(
                  label: "Responsibilities",
                  hint: "Describe your role...",
                  controller: descController,
                  maxLines: 5,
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
                      if (titleController.text.isEmpty ||
                          companyController.text.isEmpty) {
                        return;
                      }

                      provider.addExperience(
                        Experience(
                          jobTitle: titleController.text,
                          company: companyController.text,
                          duration: durationController.text,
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
          ),
        );
      },
    );
  }
}
