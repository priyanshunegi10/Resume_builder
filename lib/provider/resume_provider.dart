import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/resume_model.dart';

class ResumeProvider extends ChangeNotifier {
  ResumeModel _resumeData = ResumeModel();

  ResumeModel get resumeData => _resumeData;
  String _selectedTemplate = 'Modern';

  String get selectedTemplate => _selectedTemplate;

  ResumeProvider() {
    _loadData();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final String? savedData = prefs.getString('saved_resume');

    if (savedData != null && savedData.isNotEmpty) {
      _resumeData = ResumeModel.fromJson(savedData);
      notifyListeners();
    }
  }

  Future<void> updateTemplate(String templateName) async {
    _selectedTemplate = templateName;
    notifyListeners();
  }

  Future<void> saveResumeData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('saved_resume', _resumeData.toJson());
    notifyListeners();
  }

  // 1. Personal Info
  void updatePersonalInfo({
    String? name,
    String? email,
    String? phone,
    String? jobRoll,
    String? location,
    String? profSummary,
  }) {
    if (name != null) _resumeData.fullName = name;
    if (email != null) _resumeData.email = email;
    if (phone != null) _resumeData.phone = phone;
    if (jobRoll != null) _resumeData.jobRoll = jobRoll;
    if (location != null) _resumeData.location = location;
    if (profSummary != null) _resumeData.profSummary = profSummary;
    saveResumeData();
  }

  // 2. Skills
  void addSkill(String skill) {
    if (skill.isNotEmpty && !_resumeData.skills.contains(skill)) {
      _resumeData.skills.add(skill);
      saveResumeData();
      notifyListeners();
    }
  }

  void removeSkill(String skill) {
    _resumeData.skills.remove(skill);
    saveResumeData();
  }

  // 3. Education
  void addEducation(Education education) {
    _resumeData.educationList.add(education);
    saveResumeData();
  }

  void updateEducation(int index, Education updatedEducation) {
    if (index >= 0 && index < _resumeData.educationList.length) {
      _resumeData.educationList[index] = updatedEducation;
      saveResumeData();
    }
  }

  void removeEducation(int index) {
    if (index >= 0 && index < _resumeData.educationList.length) {
      _resumeData.educationList.removeAt(index);
      saveResumeData();
    }
  }

  // 4. Experience
  void addExperience(Experience experience) {
    _resumeData.experienceList.add(experience);
    saveResumeData();
  }

  void updateExperience(int index, Experience updatedExperience) {
    if (index >= 0 && index < _resumeData.experienceList.length) {
      _resumeData.experienceList[index] = updatedExperience;
      saveResumeData();
    }
  }

  void removeExperience(int index) {
    if (index >= 0 && index < _resumeData.experienceList.length) {
      _resumeData.experienceList.removeAt(index);
      saveResumeData();
    }
  }

  // 5. Projects
  void addProject(Project project) {
    _resumeData.projectList.add(project);
    saveResumeData();
  }

  void updateProject(int index, Project updatedProject) {
    if (index >= 0 && index < _resumeData.projectList.length) {
      _resumeData.projectList[index] = updatedProject;
      saveResumeData();
    }
  }

  void removeProject(int index) {
    if (index >= 0 && index < _resumeData.projectList.length) {
      _resumeData.projectList.removeAt(index);
      saveResumeData();
    }
  }

  // 6. Clear Data
  Future<void> clearAllData() async {
    _resumeData = ResumeModel();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('saved_resume');
    notifyListeners();
  }
}
