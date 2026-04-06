import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resume_builder/provider/resume_provider.dart';
import 'package:resume_builder/services/ai_services.dart';

class SkillsTab extends StatefulWidget {
  const SkillsTab({super.key});

  @override
  State<SkillsTab> createState() => _SkillsTabState();
}

class _SkillsTabState extends State<SkillsTab> {
  final TextEditingController _skillController = TextEditingController();

  bool isSuggesting = false;

  @override
  void dispose() {
    _skillController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ResumeProvider>(
      builder: (context, provider, child) {
        final skills = provider.resumeData.skills;

        return Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Your Skills',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Add your technical and soft skills below.',
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 16),

                  ElevatedButton.icon(
                    onPressed: isSuggesting
                        ? null
                        : () async {
                            String title = provider.resumeData.jobRoll;

                            if (title.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    "Pehle Personal Info mein Job Title toh bhar le bhai!",
                                  ),
                                  backgroundColor: Colors.red,
                                ),
                              );
                              return;
                            }

                            setState(() => isSuggesting = true);

                            List<String> aiSkills =
                                await AiService.suggestSkills(title);

                            if (aiSkills.isNotEmpty) {
                              for (var skill in aiSkills) {
                                if (!provider.resumeData.skills.contains(
                                  skill,
                                )) {
                                  provider.addSkill(skill);
                                }
                              }

                              await provider.saveResumeData();

                              if (mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      "AI Skills saved successfully!",
                                    ),
                                    backgroundColor: Colors.green,
                                  ),
                                );
                              }
                            }

                            setState(() => isSuggesting = false);
                          },
                    icon: isSuggesting
                        ? const SizedBox(
                            width: 15,
                            height: 15,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.psychology),
                    label: const Text("AI Suggest Skills"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo.shade50,
                      foregroundColor: Colors.indigoAccent,
                      elevation: 0,
                    ),
                  ),
                  const SizedBox(height: 20),

                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _skillController,
                          onSubmitted: (value) async {
                            if (value.trim().isNotEmpty) {
                              provider.addSkill(value.trim());
                              _skillController.clear();

                              await provider.saveResumeData();
                            }
                          },
                          decoration: InputDecoration(
                            hintText: 'Add a skill',
                            prefixIcon: const Icon(
                              Icons.add_circle_outline,
                              color: Colors.grey,
                            ),
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(
                                color: Colors.grey.shade300,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(
                                color: Color(0xFF4F46E5),
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      SizedBox(
                        height: 55,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.indigoAccent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () async {
                            final text = _skillController.text.trim();
                            if (text.isNotEmpty) {
                              provider.addSkill(text);
                              _skillController.clear();

                              await provider.saveResumeData();
                            }
                          },
                          child: const Text(
                            'Add',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  if (skills.isEmpty)
                    const Text(
                      "No skills added yet.",
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    )
                  else
                    Wrap(
                      spacing: 8.0,
                      runSpacing: 8.0,
                      children: skills.map((skill) {
                        return Chip(
                          label: Text(
                            skill,
                            style: const TextStyle(
                              color: Colors.indigoAccent,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: BorderSide(color: Colors.grey.shade300),
                          ),
                          deleteIcon: const Icon(
                            Icons.close,
                            size: 18,
                            color: Colors.redAccent,
                          ),
                          onDeleted: () async {
                            provider.removeSkill(skill);

                            await provider.saveResumeData();
                          },
                        );
                      }).toList(),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
