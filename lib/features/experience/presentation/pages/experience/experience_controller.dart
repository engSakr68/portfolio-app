part of 'experience_imports.dart';

class ExperienceController {
  ExperienceController({required this.experience, required this.education});

  List<Job> experience;
  Education education;

  void update({required List<Job> experience, required Education education}) {
    this.experience = experience;
    this.education = education;
  }

  String companyLabel(Job job) {
    return [
      job.company,
      if (job.context?.isNotEmpty ?? false) job.context,
    ].join(' · ');
  }
}
