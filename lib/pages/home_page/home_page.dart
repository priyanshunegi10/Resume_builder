import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resume_builder/pages/edit_resume_page/edit_resume_page.dart';
import 'package:resume_builder/pages/home_page/pdf_preview.dart';
import 'package:resume_builder/pages/home_page/widgets/horizontal_cards.dart';
import 'package:resume_builder/pages/home_page/widgets/template_selector.dart';
import 'package:resume_builder/provider/resume_provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedTemplate = 'Modern';

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ResumeProvider>(context);
    final data = provider.resumeData;

    int expCount = data.experienceList.length;
    int eduCount = data.educationList.length;
    int skillsCount = data.skills.length;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Resume Builder",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
            ),
            Text(
              "Build your professional resume",
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.red, size: 30),
            onPressed: () {
              provider.clearAllData();
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: HorizontalCards(
                    icon: Icons.work_outline,
                    count: expCount.toString(),
                    label: "Experience",
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: HorizontalCards(
                    icon: Icons.school_outlined,
                    count: eduCount.toString(),
                    label: "Education",
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: HorizontalCards(
                    icon: Icons.bolt_outlined,
                    count: skillsCount.toString(),
                    label: "Skills",
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),

            const Text(
              "Choose Template",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.indigoAccent,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TemplateSelector(
                    title: "Modern",
                    subtitle: "Navy sidebar\n+ amber accent",
                    isSelected: provider.selectedTemplate == "Modern",
                    onTap: () {
                      provider.updateTemplate("Modern");
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TemplateSelector(
                    title: "Classic Pro",
                    subtitle: "Teal header\n+ two columns",
                    isSelected: provider.selectedTemplate == "Classic Pro",
                    onTap: () {
                      provider.updateTemplate("Classic Pro");
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigoAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.edit_document, color: Colors.white),
                label: const Text(
                  "Build / Edit Resume",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => EditResumeScreen()),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.indigoAccent, width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(
                  Icons.picture_as_pdf,
                  color: Colors.indigoAccent,
                ),
                label: const Text(
                  "Preview & Export PDF",
                  style: TextStyle(
                    color: Colors.indigoAccent,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: () {
                  
                  if (provider.resumeData.fullName.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please fill your Personal Info first!"),
                        backgroundColor: Colors.redAccent,
                      ),
                    );
                    return;
                  }

                  
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PdfPreviewPage(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
