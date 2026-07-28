// =============================================================================
// File: lib/widgets/contact_section.dart
// Purpose: Contact section featuring email/phone/location info cards and an
//          interactive contact form with GetX reactive submission & snackbars.
// =============================================================================

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../controllers/portfolio_controller.dart';
import '../theme/app_theme.dart';
import '../utils/constants.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final PortfolioController controller = Get.put(PortfolioController());
    return Obx(() {
      final _ = controller.isDarkMode.value;
      final bool isMobile = !AppTheme.isDesktop(context);
      final horizontalPadding = AppTheme.getHorizontalPadding(context);

      return Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: 80,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ===================================================================
            // 1. SECTION HEADER
            // ===================================================================
            Text(
              'GET IN TOUCH',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppTheme.primaryAccent,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Have a question or want to work together?',
              style: TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: 60,
              height: 4,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppTheme.primaryAccent, AppTheme.secondaryAccent],
                ),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 48),

            // ===================================================================
            // 2. CONTACT INFO CARDS & CONTACT FORM
            // ===================================================================
            isMobile
                ? Column(
                    children: [
                      _buildContactInfoCards(context),
                      const SizedBox(height: 40),
                      _buildContactForm(context, controller),
                    ],
                  )
                : IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          flex: 5,
                          child: _buildContactInfoCards(context, isMobile: false),
                        ),
                        const SizedBox(width: 48),
                        Expanded(
                          flex: 7,
                          child: _buildContactForm(context, controller),
                        ),
                      ],
                    ),
                  ),
          ],
        ),
      );
    });
  }

  Widget _buildContactInfoCards(BuildContext context, {bool isMobile = true}) {
    final List<Widget> cards = [
      _ContactInfoCard(
        icon: Icons.email_outlined,
        title: 'Email Address',
        value: AppConstants.email,
        onTap: () => _launchUrl('mailto:${AppConstants.email}'),
      ),
      _ContactInfoCard(
        icon: Icons.phone_outlined,
        title: 'Phone Number',
        value: AppConstants.phone,
        onTap: () => _launchUrl('tel:${AppConstants.phone}'),
      ),
      _ContactInfoCard(
        icon: Icons.location_on_outlined,
        title: 'Location',
        value: AppConstants.location,
        onTap: null,
      ),
    ];

    return (isMobile
            ? Column(
                children: [
                  cards[0],
                  const SizedBox(height: 16),
                  cards[1],
                  const SizedBox(height: 16),
                  cards[2],
                ],
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: cards[0]),
                  const SizedBox(height: 20),
                  Expanded(child: cards[1]),
                  const SizedBox(height: 20),
                  Expanded(child: cards[2]),
                ],
              ))
        .animate()
        .fadeIn(duration: 600.ms)
        .slideX(begin: -0.1, end: 0);
  }

  Widget _buildContactForm(BuildContext context, PortfolioController controller) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Form(
        key: controller.contactFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Send a Message',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppTheme.textPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 22,
                  ),
            ),
            const SizedBox(height: 24),
            _buildTextField(
              controller: controller.nameController,
              label: 'Your Name',
              hint: 'e.g. John Doe',
              icon: Icons.person_outline,
              validator: (val) =>
                  val == null || val.trim().isEmpty ? 'Please enter your name' : null,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: controller.emailController,
              label: 'Your Email',
              hint: 'e.g. john@example.com',
              icon: Icons.email_outlined,
              validator: (val) {
                if (val == null || val.trim().isEmpty) {
                  return 'Please enter your email';
                }
                if (!val.contains('@')) {
                  return 'Please enter a valid email address';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: controller.messageController,
              label: 'Your Message',
              hint: 'Tell me about your project or inquiry...',
              icon: Icons.message_outlined,
              maxLines: 5,
              validator: (val) => val == null || val.trim().isEmpty
                  ? 'Please write your message'
                  : null,
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              child: Obx(
                () => ElevatedButton(
                  onPressed: controller.isSending.value
                      ? null
                      : controller.submitContactForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryAccent,
                    foregroundColor: AppTheme.background,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: controller.isSending.value
                      ? SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppTheme.background,
                          ),
                        )
                      : const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.send_rounded, size: 18),
                            SizedBox(width: 8),
                            Text(
                              'Send Message',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      validator: validator,
      style: TextStyle(color: AppTheme.textPrimary),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        labelStyle: TextStyle(color: AppTheme.textSecondary),
        hintStyle: const TextStyle(color: AppTheme.textMuted),
        prefixIcon: maxLines == 1
            ? Icon(icon, color: AppTheme.textSecondary, size: 20)
            : null,
        filled: true,
        fillColor: AppTheme.background,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppTheme.borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppTheme.primaryAccent, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
        ),
      ),
    );
  }

  Future<void> _launchUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }
}

class _ContactInfoCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String value;
  final VoidCallback? onTap;

  const _ContactInfoCard({
    required this.icon,
    required this.title,
    required this.value,
    this.onTap,
  });

  @override
  State<_ContactInfoCard> createState() => _ContactInfoCardState();
}

class _ContactInfoCardState extends State<_ContactInfoCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      try {
        if (Get.isRegistered<PortfolioController>()) {
          final _ = Get.find<PortfolioController>().isDarkMode.value;
        }
      } catch (_) {}
      return MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: _isHovered
                  ? AppTheme.cardHoverColor
                  : AppTheme.cardColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: _isHovered
                    ? AppTheme.primaryAccent
                    : AppTheme.borderColor,
              ),
            ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.primaryAccent.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  widget.icon,
                  color: AppTheme.primaryAccent,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      widget.title,
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.value,
                      style: TextStyle(
                        color: _isHovered && widget.onTap != null
                            ? AppTheme.primaryAccent
                            : AppTheme.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              if (widget.onTap != null)
                Icon(
                  Icons.arrow_outward,
                  size: 18,
                  color: _isHovered
                      ? AppTheme.primaryAccent
                      : AppTheme.textSecondary,
                ),
            ],
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 650.ms)
        .slideY(
          begin: 0.35,
          end: 0,
          curve: Curves.easeOutCubic,
        )
        .shimmer(
          duration: 2200.ms,
          delay: 1500.ms,
          color: AppTheme.primaryAccent.withValues(alpha: 0.25),
        );
    });
  }
}
