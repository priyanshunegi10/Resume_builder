import 'package:flutter/material.dart';
import 'package:resume_builder/pages/education_page/education_page.dart';
import 'package:resume_builder/pages/experience_page/experience_page.dart';
import 'package:resume_builder/pages/personal_info_page/personal_info_tab.dart';
import 'package:resume_builder/pages/project_page/project_page.dart';
import 'package:resume_builder/pages/skills_page/skills_tab.dart';

class EditResumeScreen extends StatelessWidget {
  const EditResumeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.indigoAccent,
          elevation: 0,
          title: const Text(
            "Edit Resume",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          bottom: const TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            indicatorColor: Colors.white,
            indicatorWeight: 3,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(icon: Icon(Icons.person_outline), text: 'Personal'),
              Tab(icon: Icon(Icons.school_outlined), text: 'Education'),
              Tab(icon: Icon(Icons.work_outline), text: 'Experience'),
              Tab(icon: Icon(Icons.bolt_outlined), text: 'Skills'),
              Tab(icon: Icon(Icons.rocket_launch_outlined), text: 'Projects'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            PersonalInfotab(),
            EducationTab(),
            ExperienceTab(),
            SkillsTab(),
            ProjectTab(),
          ],
        ),
      ),
    );
  }
}
