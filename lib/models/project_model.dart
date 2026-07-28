// =============================================================================
// File: lib/models/project_model.dart
// Purpose: Defines the ProjectModel class representing portfolio projects.
//          Holds project details such as name, description, tech stack, and links.
// =============================================================================

class ProjectModel {
  final String title;
  final String description;
  final List<String> techUsed;
  final String link;
  final String status;
  final String buttonText;

  const ProjectModel({
    required this.title,
    required this.description,
    required this.techUsed,
    required this.link,
    this.status = '',
    this.buttonText = 'Coming soon',
  });
}
