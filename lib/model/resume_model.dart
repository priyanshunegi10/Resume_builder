import 'dart:convert';

class Education {
  String degree;
  String institution;
  String year;
  String description;

  Education({
    required this.degree,
    required this.institution,
    required this.year,
    this.description = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'degree': degree,
      'institution': institution,
      'year': year,
      'description': description,
    };
  }

  factory Education.fromMap(Map<String, dynamic> map) {
    return Education(
      degree: map['degree'] ?? '',
      institution: map['institution'] ?? '',
      year: map['year'] ?? '',
      description: map['description'] ?? '',
    );
  }
}

class Experience {
  String jobTitle;
  String company;
  String duration;
  String description;

  Experience({
    required this.jobTitle,
    required this.company,
    required this.duration,
    required this.description,
  });

  Map<String, dynamic> toMap() {
    return {
      'jobTitle': jobTitle,
      'company': company,
      'duration': duration,
      'description': description,
    };
  }

  factory Experience.fromMap(Map<String, dynamic> map) {
    return Experience(
      jobTitle: map['jobTitle'] ?? '',
      company: map['company'] ?? '',
      duration: map['duration'] ?? '',
      description: map['description'] ?? '',
    );
  }
}

class Project {
  String projectName;
  String techStack;
  String description;

  Project({
    required this.projectName,
    required this.techStack,
    required this.description,
  });

  Map<String, dynamic> toMap() {
    return {
      'projectName': projectName,
      'techStack': techStack,
      'description': description,
    };
  }

  factory Project.fromMap(Map<String, dynamic> map) {
    return Project(
      projectName: map['projectName'] ?? '',
      techStack: map['techStack'] ?? '',
      description: map['description'] ?? '',
    );
  }
}

class ResumeModel {
  String fullName;
  String email;
  String phone;
  String jobRoll;
  String location;
  String profSummary;

  List<String> skills = [];
  List<Education> educationList = [];
  List<Experience> experienceList = [];
  List<Project> projectList = [];

  ResumeModel({
    this.fullName = '',
    this.email = '',
    this.phone = '',
    this.jobRoll = '',
    this.location = '',
    this.profSummary = '',
    List<String>? skills,
    List<Education>? educationList,
    List<Experience>? experienceList,
    List<Project>? projectList,
  }) {
    if (skills != null) this.skills = skills;
    if (educationList != null) this.educationList = educationList;
    if (experienceList != null) this.experienceList = experienceList;
    if (projectList != null) this.projectList = projectList;
  }

  Map<String, dynamic> toMap() {
    return {
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'skills': skills,
      'jobRoll': jobRoll,
      'location': location,
      'profSummary': profSummary,
      'educationList': educationList.map((x) => x.toMap()).toList(),
      'experienceList': experienceList.map((x) => x.toMap()).toList(),
      'projectList': projectList.map((x) => x.toMap()).toList(),
    };
  }

  factory ResumeModel.fromMap(Map<String, dynamic> map) {
    return ResumeModel(
      fullName: map['fullName'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      jobRoll: map['jobRoll'] ?? '',
      location: map['location'] ?? '',
      profSummary: map['profSummary'] ?? '',

      skills: List<String>.from(map['skills'] ?? []),
      educationList: map['educationList'] != null
          ? List<Education>.from(
              map['educationList']?.map((x) => Education.fromMap(x)),
            )
          : [],
      experienceList: map['experienceList'] != null
          ? List<Experience>.from(
              map['experienceList']?.map((x) => Experience.fromMap(x)),
            )
          : [],
      projectList: map['projectList'] != null
          ? List<Project>.from(
              map['projectList']?.map((x) => Project.fromMap(x)),
            )
          : [],
    );
  }

  String toJson() => json.encode(toMap());
  factory ResumeModel.fromJson(String source) =>
      ResumeModel.fromMap(json.decode(source));
}
