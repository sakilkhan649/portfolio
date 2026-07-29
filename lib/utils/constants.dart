// =============================================================================
// File: lib/utils/constants.dart
// Purpose: Store all text content, user data, links, skills, and project list
//          in one single place so that content can be edited easily without
//          touching any UI layout or widget code.
// =============================================================================

import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../models/project_model.dart';

class AppConstants {
  // ===========================================================================
  // 1. PERSONAL INFORMATION
  // ===========================================================================
  static const String name = 'Sakil Hossen';
  static const String role = 'Flutter Developer';
  static const List<String> roleTitles = [
    'Flutter & Dart Developer',
    'Cross-Platform App Specialist',
    'Firebase Developer',
    'Mobile & Web UI Artisan',
  ];

  static const String shortBio =
      'Passionate Flutter & Dart developer dedicated to building responsive, '
      'high-performance cross-platform mobile and web applications. Experienced with '
      'Firebase integration, state management, and crafting minimalist, proportional user experiences.';

  static const String aboutMeDetailed =
      'Hello! I am Sakil Hossen, a passionate Flutter Developer currently working at SparkTech Agency (Betopia Group). '
      'I specialize in transforming creative ideas into high-quality, proportional mobile and web applications '
      'using Flutter, Dart, and GetX.\n\n'
      'I hold a Diploma in Computer Science & Technology from Feni Polytechnic Institute, completed an intensive '
      'Flutter Industrial Attachment at BDCalling Academy, and am studying B.Sc. in CSE at Northern University Bangladesh. '
      'With hands-on experience in App Store & Play Store publishing, REST APIs, Socket.io, and Firebase, I build scalable '
      'architectures that deliver seamless performance across iOS, Android, and the Web.';

  static const String email = 'mdsakilkhan649@gmail.com';
  static const String phone = '01521713748';
  static const String location = 'Dhaka, Bangladesh';
  static const String resumeFilename = 'Sakil_Hossen_Flutter_Developer_CV.pdf';
  static const String profileImagePath = 'assets/images/profile.png';
  static const String flutterCertImagePath = 'assets/images/flutter_certificate.jpg';
  static const String diplomaCertImagePath = 'assets/images/diploma_certificate.jpg';
  static const String flutterPhotoPath = 'assets/images/flutter_photo.jpg';
  static const String diplomaPhotoPath = 'assets/images/diploma_photo.jpg';

  // ===========================================================================
  // 2. SOCIAL LINKS
  // ===========================================================================
  static const String githubLink = 'https://github.com/sakilkhan649?tab=repositories';
  static const String linkedinLink = 'https://www.linkedin.com/in/sakil-khan-b05475338';
  static const String facebookLink = 'https://www.facebook.com/share/1BXbUaegR1/';
  static const String twitterLink = 'https://x.com';

  // ===========================================================================
  // 3. SKILLS LIST
  // ===========================================================================
  static const List<Map<String, dynamic>> skills = [
    {
      'name': 'Flutter & Dart',
      'icon': FontAwesomeIcons.layerGroup,
      'level': 'Advanced',
      'category': 'Mobile & Web',
    },
    {
      'name': 'Firebase',
      'icon': FontAwesomeIcons.fire,
      'level': 'Auth, Firestore, Storage',
      'category': 'Backend & Cloud',
    },
    {
      'name': 'C / C++',
      'icon': FontAwesomeIcons.code,
      'level': 'Strong Fundamentals',
      'category': 'Languages',
    },
    {
      'name': 'Java',
      'icon': FontAwesomeIcons.java,
      'level': 'OOP & Architecture',
      'category': 'Languages',
    },
    {
      'name': 'Python',
      'icon': FontAwesomeIcons.python,
      'level': 'Scripting & Logic',
      'category': 'Languages',
    },
    {
      'name': 'Responsive UI',
      'icon': FontAwesomeIcons.mobileScreenButton,
      'level': 'Mobile, Tablet, Desktop',
      'category': 'Design & UI/UX',
    },
    {
      'name': 'App Store & Play Store Publishing',
      'icon': FontAwesomeIcons.appStoreIos,
      'level': 'iOS & Android Deployment',
      'category': 'Deployment & Cloud',
    },
    {
      'name': 'Git & GitHub',
      'icon': FontAwesomeIcons.github,
      'level': 'Version Control',
      'category': 'Tools',
    },
    {
      'name': 'REST API & Socket.io',
      'icon': FontAwesomeIcons.networkWired,
      'level': 'Real-Time & JSON Integration',
      'category': 'Networking',
    },
  ];

  // ===========================================================================
  // 4. PROJECTS LIST
  // ===========================================================================
  static const List<ProjectModel> projects = [
    ProjectModel(
      title: 'COP UK- PIWC Stoneyburn',
      description:
          'A comprehensive community and church management mobile application featuring push notifications, REST API integration, real-time event updates, sermons, and interactive messaging.',
      techUsed: ['Flutter', 'REST API', 'Push Notifications', 'iOS', 'Android', 'Firebase'],
      link: 'https://github.com/sakilkhan649/handy.git',
      status: 'Published on iOS & Android',
      buttonText: 'Live on Stores',
    ),
    ProjectModel(
      title: 'Ekkali',
      description:
          'A ride-sharing and driver hire platform operating like right-share. Users can select services and hire drivers with real-time messaging using Socket.io and interactive push notifications.',
      techUsed: ['Flutter', 'Socket.io', 'Firebase', 'Push Notifications', 'Real-Time Chat', 'iOS', 'Android'],
      link: 'https://github.com/sakilkhan649/moeb_26.git',
      status: 'Published on iOS & Android',
      buttonText: 'Live on Stores',
    ),
    ProjectModel(
      title: 'DramaBox',
      description:
          'An engaging short-form drama streaming platform that showcases vertical video series like Reels in episode format (Episode 1, 2, 3...). Features seamless video playback, in-app purchase (IAP), and push notifications.',
      techUsed: ['Flutter', 'Firebase', 'In-App Purchase', 'Push Notifications', 'Reels UI', 'Video Stream'],
      link: 'https://github.com/sakilkhan649/uremz100.git',
      status: 'Published App',
      buttonText: 'View Project',
    ),
  ];
}
