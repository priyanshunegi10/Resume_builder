import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resume_builder/provider/resume_provider.dart';
import 'package:resume_builder/services/ai_services.dart';
import 'package:resume_builder/widgets/custom_button.dart';
import 'package:resume_builder/widgets/custom_textfield.dart';

class PersonalInfotab extends StatefulWidget {
  const PersonalInfotab({super.key});

  @override
  State<PersonalInfotab> createState() => _PersonalInfoTabState();
}

class _PersonalInfoTabState extends State<PersonalInfotab> {
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController jobTitleController;
  late TextEditingController locationController;
  late TextEditingController professionalSummaryController;
  bool isAiLoading = false;
  @override
  void initState() {
    super.initState();

    final provider = Provider.of<ResumeProvider>(context, listen: false);
    nameController = TextEditingController(text: provider.resumeData.fullName);
    emailController = TextEditingController(text: provider.resumeData.email);
    phoneController = TextEditingController(text: provider.resumeData.phone);
    jobTitleController = TextEditingController(
      text: provider.resumeData.jobRoll,
    );
    locationController = TextEditingController(
      text: provider.resumeData.location,
    );
    professionalSummaryController = TextEditingController(
      text: provider.resumeData.profSummary,
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    jobTitleController.dispose();
    locationController.dispose();
    professionalSummaryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Personal Details",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Professional Summary",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                isAiLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : TextButton.icon(
                        onPressed: () async {
                          // 1. Check kar ki user ne job title dala hai ya nahi
                          if (jobTitleController.text.trim().isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Pehle Job Title daal bhai, AI ko context chahiye!",
                                ),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }

                          setState(() {
                            isAiLoading = true;
                          });

                          String generatedText =
                              await AiService.generateSummary(
                                jobTitleController.text.trim(),
                              );

                          setState(() {
                            professionalSummaryController.text = generatedText;
                            isAiLoading = false;
                          });
                        },
                        icon: const Icon(
                          Icons.auto_awesome,
                          color: Colors.indigoAccent,
                          size: 18,
                        ),
                        label: const Text(
                          "Generate AI",
                          style: TextStyle(color: Colors.indigoAccent),
                        ),
                      ),
              ],
            ),
            SizedBox(height: 20),
            CustomTextField(
              icon: Icons.person,
              label: "Full Name",
              hint: "Entre your name",
              controller: nameController,
            ),
            CustomTextField(
              icon: Icons.work,
              label: "Job Title / Role",
              hint: "Entre your Job title / Role",
              controller: jobTitleController,
            ),
            CustomTextField(
              label: "Email",
              hint: "Entre your Email",
              controller: emailController,
              icon: Icons.email,
            ),
            CustomTextField(
              label: "Location",
              hint: "Entre your Location",
              controller: locationController,
              icon: Icons.location_on_outlined,
            ),
            CustomTextField(
              label: "Phone",
              hint: "Entre your Phone",
              controller: phoneController,
              icon: Icons.phone,
            ),
            CustomTextField(
              label: "Professional Summary",
              hint: "Entre Professional Summary",
              controller: professionalSummaryController,
              maxLines: 7,
            ),
            SizedBox(height: 20),
            CustomButton(
              icon: Icons.save_as,
              title: "Save Personal Info",
              ontap: () {
                final name = nameController.text.trim();
                final email = emailController.text.trim();
                final phone = phoneController.text.trim();
                final jobTitle = jobTitleController.text.trim();
                final location = locationController.text.trim();
                if (name.isEmpty ||
                    email.isEmpty ||
                    phone.isEmpty ||
                    jobTitle.isEmpty ||
                    location.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Please fill all the required fields"),
                      backgroundColor: Colors.redAccent,
                    ),
                  );
                  return;
                }
                final provider = Provider.of<ResumeProvider>(
                  context,
                  listen: false,
                );
                provider.updatePersonalInfo(
                  name: nameController.text.trim(),
                  email: emailController.text.trim(),
                  phone: phoneController.text.trim(),
                  jobRoll: jobTitleController.text.trim(),
                  location: locationController.text.trim(),
                  profSummary: professionalSummaryController.text.trim(),
                );

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Personal Info Saved!"),
                    backgroundColor: Colors.green,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
