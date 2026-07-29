// =============================================================================
// File: lib/controllers/portfolio_controller.dart
// Purpose: GetX Controller managing navigation, scrolling, reactive state, and
//          contact form actions for the portfolio app.
// =============================================================================

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/project_model.dart';
import '../theme/app_theme.dart';
import '../utils/constants.dart';
import '../utils/download_helper.dart';

class PortfolioController extends GetxController {
  // ===========================================================================
  // 1. REACTIVE NAVIGATION STATE
  // ===========================================================================
  final RxInt activeNavIndex = 0.obs;
  final RxBool isDarkMode = true.obs;

  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
  }

  final Rx<Offset> mousePosition = const Offset(400, 300).obs;

  void updateMousePosition(Offset pos) {
    mousePosition.value = pos;
  }

  final GlobalKey heroKey = GlobalKey();
  final GlobalKey aboutKey = GlobalKey();
  final GlobalKey skillsKey = GlobalKey();
  final GlobalKey projectsKey = GlobalKey();
  final GlobalKey experienceKey = GlobalKey();
  final GlobalKey educationKey = GlobalKey();
  final GlobalKey contactKey = GlobalKey();
  final ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final double offset = scrollController.offset;
    int newIndex = 0;

    final aboutOffset = _getSectionOffset(aboutKey) - 140;
    final skillsOffset = _getSectionOffset(skillsKey) - 140;
    final projectsOffset = _getSectionOffset(projectsKey) - 140;
    final experienceOffset = _getSectionOffset(experienceKey) - 140;
    final educationOffset = _getSectionOffset(educationKey) - 140;
    final contactOffset = _getSectionOffset(contactKey) - 140;

    if (offset >= contactOffset && contactOffset > 0) {
      newIndex = 6;
    } else if (offset >= educationOffset && educationOffset > 0) {
      newIndex = 5;
    } else if (offset >= experienceOffset && experienceOffset > 0) {
      newIndex = 4;
    } else if (offset >= projectsOffset && projectsOffset > 0) {
      newIndex = 3;
    } else if (offset >= skillsOffset && skillsOffset > 0) {
      newIndex = 2;
    } else if (offset >= aboutOffset && aboutOffset > 0) {
      newIndex = 1;
    } else {
      newIndex = 0;
    }

    if (activeNavIndex.value != newIndex) {
      activeNavIndex.value = newIndex;
    }
  }

  double _getSectionOffset(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      final box = context.findRenderObject() as RenderBox?;
      if (box != null) {
        final position = box.localToGlobal(Offset.zero);
        return position.dy + scrollController.offset;
      }
    }
    return 0.0;
  }

  // ===========================================================================
  // 2. PROJECT FILTERING REACTIVE STATE
  // ===========================================================================
  final RxString selectedCategory = 'All'.obs;

  final List<String> categories = ['All', 'Mobile App', 'Web App', 'Cross-Platform'];

  List<ProjectModel> get filteredProjects {
    final category = selectedCategory.value;
    if (category == 'All') {
      return AppConstants.projects;
    }
    return AppConstants.projects.where((project) {
      if (category == 'Mobile App') {
        return project.techUsed.any((t) =>
                t.toLowerCase().contains('flutter') ||
                t.toLowerCase().contains('ios') ||
                t.toLowerCase().contains('android') ||
                t.toLowerCase().contains('mobile')) ||
            project.description.toLowerCase().contains('mobile');
      } else if (category == 'Cross-Platform') {
        return project.techUsed.any((t) =>
                t.toLowerCase().contains('flutter') ||
                t.toLowerCase().contains('cross') ||
                t.toLowerCase().contains('ios') ||
                t.toLowerCase().contains('android')) ||
            project.description.toLowerCase().contains('platform');
      } else if (category == 'Web App') {
        return project.techUsed.any((t) =>
                t.toLowerCase().contains('flutter') ||
                t.toLowerCase().contains('web') ||
                t.toLowerCase().contains('firebase') ||
                t.toLowerCase().contains('rest api') ||
                t.toLowerCase().contains('socket.io')) ||
            project.description.toLowerCase().contains('platform');
      }
      return true;
    }).toList();
  }

  void filterByCategory(String category) {
    selectedCategory.value = category;
  }

  // ===========================================================================
  // 3. SMOOTH SCROLLING MANAGEMENT
  // ===========================================================================
  void scrollToSection(int index) {
    activeNavIndex.value = index;
    GlobalKey targetKey;
    switch (index) {
      case 0:
        targetKey = heroKey;
        break;
      case 1:
        targetKey = aboutKey;
        break;
      case 2:
        targetKey = skillsKey;
        break;
      case 3:
        targetKey = projectsKey;
        break;
      case 4:
        targetKey = experienceKey;
        break;
      case 5:
        targetKey = educationKey;
        break;
      case 6:
      default:
        targetKey = contactKey;
        break;
    }

    final context = targetKey.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  // ===========================================================================
  // 4. REACTIVE CONTACT FORM STATE & SUBMISSION
  // ===========================================================================
  final GlobalKey<FormState> contactFormKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController messageController = TextEditingController();
  final RxBool isSending = false.obs;

  @override
  void onClose() {
    scrollController.dispose();
    nameController.dispose();
    emailController.dispose();
    messageController.dispose();
    super.onClose();
  }

  void submitContactForm() async {
    if (contactFormKey.currentState?.validate() ?? false) {
      await sendContactMessage(
        name: nameController.text,
        email: emailController.text,
        message: messageController.text,
      );
      nameController.clear();
      emailController.clear();
      messageController.clear();
    }
  }

  Future<void> sendContactMessage({
    required String name,
    required String email,
    required String message,
  }) async {
    isSending.value = true;
    try {
      final Uri mailUrl = Uri(
        scheme: 'mailto',
        path: AppConstants.email,
        query: _encodeQueryParameters({
          'subject': 'Portfolio Contact from $name',
          'body': '$message\n\nFrom: $name ($email)',
        }),
      );

      if (await canLaunchUrl(mailUrl)) {
        await launchUrl(mailUrl);
        Get.snackbar(
          'Message Sent',
          'Thank you, $name! Your email client has been opened.',
          backgroundColor: AppTheme.primaryAccent,
          colorText: AppTheme.background,
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(16),
          borderRadius: 12,
          duration: const Duration(seconds: 4),
        );
      } else {
        Get.snackbar(
          'Notice',
          'Could not open mail client directly. Please email ${AppConstants.email}',
          backgroundColor: AppTheme.cardColor,
          colorText: AppTheme.textPrimary,
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(16),
          borderRadius: 12,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Something went wrong: $e',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
    } finally {
      isSending.value = false;
    }
  }

  String? _encodeQueryParameters(Map<String, String> params) {
    return params.entries
        .map((e) =>
            '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
        .join('&');
  }

  // ===========================================================================
  // 5. DOWNLOAD CV METHOD
  // ===========================================================================
  Future<void> downloadCV() async {
    try {
      await triggerCVDownload();
      Get.snackbar(
        'Downloading CV...',
        'Sakil_Hossen_Flutter_Developer_CV.pdf is downloading to your device.',
        backgroundColor: AppTheme.primaryAccent,
        colorText: AppTheme.background,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
        duration: const Duration(seconds: 3),
      );
    } catch (e) {
      Get.snackbar(
        'Download CV',
        'CV File: Sakil_Hossen_Flutter_Developer_CV.pdf',
        backgroundColor: AppTheme.primaryAccent,
        colorText: AppTheme.background,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
    }
  }

  // ===========================================================================
  // 6. LAUNCH SOCIAL MEDIA LINKS
  // ===========================================================================
  Future<void> launchSocialLink(String urlString) async {
    try {
      final Uri url = Uri.parse(urlString);
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      debugPrint('Could not launch $urlString: $e');
    }
  }
}
