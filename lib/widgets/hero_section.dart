// =============================================================================
// File: lib/widgets/hero_section.dart
// Purpose: Hero header section featuring animated name, dynamic role typing,
//          short bio, Call-to-Action buttons, and Sakil's glowing profile photo.
// =============================================================================

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/portfolio_controller.dart';
import '../theme/app_theme.dart';
import '../utils/constants.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onExploreProjects;
  final VoidCallback onContactTap;

  const HeroSection({
    super.key,
    required this.onExploreProjects,
    required this.onContactTap,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    final isTablet = AppTheme.isTablet(context);
    final horizontalPadding = AppTheme.getHorizontalPadding(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: isMobile ? 40 : 80,
      ),
      child: isMobile || isTablet
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildProfileImage(isMobile: true),
                const SizedBox(height: 32),
                _buildTextContent(context, isMobile: true),
              ],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 7,
                  child: _buildTextContent(context, isMobile: false),
                ),
                const SizedBox(width: 40),
                Expanded(
                  flex: 5,
                  child: Center(
                    child: _buildProfileImage(isMobile: false),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildTextContent(BuildContext context, {required bool isMobile}) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment:
          isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        // =====================================================================
        // 1. WELCOME TAG (Awwwards Futuristic Cyber-Glow & Shimmer Animation)
        // =====================================================================
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppTheme.primaryAccent.withValues(alpha: 0.25),
                AppTheme.secondaryAccent.withValues(alpha: 0.15),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: AppTheme.primaryAccent.withValues(alpha: 0.85),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: AppTheme.primaryAccent.withValues(alpha: 0.35),
                blurRadius: 18,
                spreadRadius: 2,
              ),
            ],
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.bolt, color: AppTheme.primaryAccent, size: 18),
              SizedBox(width: 8),
              Text(
                'WELCOME TO MY PORTFOLIO',
                style: TextStyle(
                  color: AppTheme.primaryAccent,
                  fontWeight: FontWeight.w800,
                  fontSize: 13,
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
        )
            .animate(
              onPlay: (c) => Animate.defaultDuration != Duration.zero
                  ? c.repeat(reverse: true)
                  : null,
            )
            .fadeIn(duration: 600.ms)
            .scale(
              begin: const Offset(0.92, 0.92),
              end: const Offset(1.05, 1.05),
              duration: 1800.ms,
              curve: Curves.easeInOut,
            )
            .moveY(
              begin: 0,
              end: -6,
              duration: 1800.ms,
              curve: Curves.easeInOut,
            ),

        const SizedBox(height: 24),

        // =====================================================================
        // 2. NAME HEADLINE (MEICLOUDIE STYLE GOLDEN CURSIVE NAME)
        // =====================================================================
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: [
            Text(
              "Hello, I'm ",
              style: (isMobile
                      ? textTheme.headlineMedium
                      : textTheme.headlineLarge)
                  ?.copyWith(
                fontWeight: FontWeight.w800,
                color: AppTheme.textPrimary,
              ),
            ),
            Text(
              AppConstants.name,
              style: GoogleFonts.satisfy(
                fontSize: isMobile ? 36 : 46,
                fontWeight: FontWeight.w700,
                color: AppTheme.primaryAccent,
              ),
            ),
          ],
        ).animate().fadeIn(delay: 200.ms, duration: 600.ms),

        const SizedBox(height: 12),

        // =====================================================================
        // 3. ANIMATED TYPING ROLES (WITH SPARKLES ✨ LIKE MEICLOUDIE)
        // =====================================================================
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: [
            Text(
              "I'm a ",
              style: TextStyle(
                color: AppTheme.textSecondary,
                fontSize: isMobile ? 24 : 32,
                fontWeight: FontWeight.w600,
              ),
            ),
            DefaultTextStyle(
              style: TextStyle(
                color: AppTheme.textPrimary,
                fontSize: isMobile ? 26 : 36,
                fontWeight: FontWeight.w900,
              ),
              child: AnimatedTextKit(
                totalRepeatCount: 20,
                pause: const Duration(milliseconds: 1000),
                animatedTexts: AppConstants.roleTitles
                    .map((title) => TypewriterAnimatedText(
                          "$title ✨",
                          speed: const Duration(milliseconds: 70),
                        ))
                    .toList(),
              ),
            ),
          ],
        ).animate().fadeIn(delay: 400.ms, duration: 600.ms),

        const SizedBox(height: 20),

        // =====================================================================
        // 4. BIO PARAGRAPH
        // =====================================================================
        Text(
          AppConstants.shortBio,
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: textTheme.bodyLarge?.copyWith(
            color: AppTheme.textSecondary,
            fontSize: isMobile ? 15 : 18,
          ),
        ).animate().fadeIn(delay: 600.ms, duration: 600.ms),

        const SizedBox(height: 24),

        // =====================================================================
        // 5. TECH BADGES ROW (WITH HEADING LIKE MEICLOUDIE)
        // =====================================================================
        Text(
          'My Main Skills:',
          style: TextStyle(
            color: AppTheme.textPrimary,
            fontSize: isMobile ? 15 : 17,
            fontWeight: FontWeight.w700,
          ),
        ).animate().fadeIn(delay: 650.ms, duration: 600.ms),

        const SizedBox(height: 12),

        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: [
            for (
              int i = 0;
              i <
                  const [
                    'Flutter & Dart',
                    'Android & iOS Apps',
                    'REST API & Socket.io',
                    'Firebase Cloud',
                    'GetX & Riverpod',
                    'UI/UX Design',
                    'App Store & Play Store Publishing',
                  ].length;
              i++
            )
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.cardColor,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppTheme.primaryAccent.withValues(alpha: 0.35),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.code_rounded,
                      size: 16,
                      color: AppTheme.primaryAccent,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      const [
                        'Flutter & Dart',
                        'Android & iOS Apps',
                        'REST API & Socket.io',
                        'Firebase Cloud',
                        'GetX & Riverpod',
                        'UI/UX Design',
                        'App Store & Play Store Publishing',
                      ][i],
                      style: TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              )
                  .animate(
                    onPlay: (c) => Animate.defaultDuration != Duration.zero
                        ? c.repeat(reverse: true)
                        : null,
                  )
                  .moveY(
                    begin: 0,
                    end: -6,
                    duration: (1600 + i * 250).ms,
                    curve: Curves.easeInOut,
                  ),
          ],
        ).animate().fadeIn(delay: 700.ms, duration: 600.ms),

        const SizedBox(height: 32),

        // =====================================================================
        // 6. CALL TO ACTION BUTTONS (SOLID GOLD + DARK CARD BUTTONS)
        // =====================================================================
        Wrap(
          spacing: 16,
          runSpacing: 16,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: [
            _SolidGoldButton(
              text: 'Download CV',
              icon: Icons.file_download_outlined,
              onPressed: () => Get.find<PortfolioController>().downloadCV(),
            ),
            _DarkCardButton(
              text: 'Contact Me',
              icon: Icons.send_rounded,
              onPressed: onContactTap,
            ),
          ],
        ).animate().fadeIn(delay: 800.ms, duration: 600.ms),
      ],
    );
  }

  Widget _buildProfileImage({required bool isMobile}) {
    final double width = isMobile ? 240 : 280;
    final double height = isMobile ? 320 : 380;
    final controller = Get.find<PortfolioController>();

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // =====================================================================
        // 1. INTERACTIVE 3D PARALLAX FLOATING PORTRAIT CARD
        // =====================================================================
        _InteractivePortraitCard(width: width, height: height),

        if (!isMobile) ...[
          const SizedBox(width: 28),
          // ===================================================================
          // 2. STAGGERED ANIMATED INTERACTIVE SOCIAL BAR
          // ===================================================================
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _InteractiveSocialButton(
                index: 0,
                icon: Icons.link_rounded,
                tooltip: 'LinkedIn',
                onTap: () =>
                    controller.launchSocialLink(AppConstants.linkedinLink),
              ),
              const SizedBox(height: 14),
              _InteractiveSocialButton(
                index: 1,
                icon: Icons.code_rounded,
                tooltip: 'GitHub',
                onTap: () =>
                    controller.launchSocialLink(AppConstants.githubLink),
              ),
              const SizedBox(height: 14),
              _InteractiveSocialButton(
                index: 2,
                icon: Icons.public_rounded,
                tooltip: 'Facebook',
                onTap: () =>
                    controller.launchSocialLink(AppConstants.facebookLink),
              ),
              const SizedBox(height: 14),
              _InteractiveSocialButton(
                index: 3,
                icon: Icons.alternate_email_rounded,
                tooltip: 'X / Twitter',
                onTap: () =>
                    controller.launchSocialLink(AppConstants.twitterLink),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

// =============================================================================
// INTERACTIVE 3D PARALLAX PORTRAIT CARD WITH LEVITATION & SHIMMER
// =============================================================================
class _InteractivePortraitCard extends StatelessWidget {
  final double width;
  final double height;

  const _InteractivePortraitCard({
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    final RxBool isHovered = false.obs;

    return Obx(() {
      final bool hovered = isHovered.value;

      return MouseRegion(
        onEnter: (_) => isHovered.value = true,
        onExit: (_) => isHovered.value = false,
        child: SizedBox(
          width: width + 28,
          height: height + 28,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // ===============================================================
              // LAYER 1: PARALLAX GOLDEN-OLIVE OFFSET BACKGROUND FRAME
              // ===============================================================
              AnimatedPositioned(
                duration: const Duration(milliseconds: 350),
                curve: Curves.easeOutCubic,
                top: hovered ? 24 : 16,
                left: hovered ? 24 : 16,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 350),
                  width: width,
                  height: height,
                  decoration: BoxDecoration(
                    color: const Color(0xFF3B3214),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: hovered
                          ? AppTheme.primaryAccent
                          : AppTheme.primaryAccent.withValues(alpha: 0.45),
                      width: hovered ? 2.5 : 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.primaryAccent.withValues(
                          alpha: hovered ? 0.35 : 0.0,
                        ),
                        blurRadius: hovered ? 24.0 : 0.0,
                        spreadRadius: hovered ? 2.0 : 0.0,
                      ),
                    ],
                  ),
                ),
              ),

              // ===============================================================
              // LAYER 2: MAIN PHOTO CARD WITH 3D ELEVATION & CYBER GLOW
              // ===============================================================
              AnimatedPositioned(
                duration: const Duration(milliseconds: 350),
                curve: Curves.easeOutCubic,
                top: hovered ? -6 : 0,
                left: hovered ? -6 : 0,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 350),
                  curve: Curves.easeOutCubic,
                  width: width,
                  height: height,
                  transform: Matrix4.identity()
                    ..scaleByDouble(
                      hovered ? 1.03 : 1.0,
                      hovered ? 1.03 : 1.0,
                      1.0,
                      1.0,
                    ),
                  decoration: BoxDecoration(
                    color: AppTheme.cardColor,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: hovered
                          ? AppTheme.primaryAccent
                          : AppTheme.primaryAccent.withValues(alpha: 0.75),
                      width: hovered ? 2.5 : 2.0,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.primaryAccent.withValues(
                          alpha: hovered ? 0.55 : 0.25,
                        ),
                        blurRadius: hovered ? 45 : 30,
                        spreadRadius: hovered ? 6 : 0,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          AppConstants.profileImagePath,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                            color: AppTheme.cardColor,
                            child: const Icon(
                              Icons.person,
                              size: 90,
                              color: AppTheme.primaryAccent,
                            ),
                          ),
                        ),
                        // Soft cyber overlay on hover
                        AnimatedOpacity(
                          duration: const Duration(milliseconds: 300),
                          opacity: hovered ? 0.12 : 0.0,
                          child: Container(
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  AppTheme.primaryAccent,
                                  Colors.transparent,
                                ],
                                begin: Alignment.topRight,
                                end: Alignment.bottomLeft,
                              ),
                            ),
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
    })
        .animate(
          onPlay: (c) => Animate.defaultDuration != Duration.zero
              ? c.repeat(reverse: true)
              : null,
        )
        // Zero-gravity continuous levitation
        .moveY(
          begin: 0,
          end: -14,
          duration: 3000.ms,
          curve: Curves.easeInOut,
        );
  }
}

// =============================================================================
// INTERACTIVE SPRING-ANIMATED SOCIAL BUTTON
// =============================================================================
class _InteractiveSocialButton extends StatelessWidget {
  final int index;
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  const _InteractiveSocialButton({
    required this.index,
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final RxBool isHovered = false.obs;

    return Obx(() {
      final bool hovered = isHovered.value;

      return MouseRegion(
        onEnter: (_) => isHovered.value = true,
        onExit: (_) => isHovered.value = false,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutCubic,
          transform: Matrix4.identity()
            ..translateByDouble(hovered ? 6.0 : 0.0, 0.0, 0.0, 1.0)
            ..scaleByDouble(
              hovered ? 1.15 : 1.0,
              hovered ? 1.15 : 1.0,
              1.0,
              1.0,
            ),
          decoration: BoxDecoration(
            color: hovered
                ? AppTheme.primaryAccent
                : Colors.white.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: AppTheme.primaryAccent.withValues(
                  alpha: hovered ? 0.55 : 0.0,
                ),
                blurRadius: hovered ? 18.0 : 0.0,
                spreadRadius: hovered ? 2.0 : 0.0,
                offset: hovered ? const Offset(0, 4) : Offset.zero,
              ),
            ],
          ),
          child: IconButton(
            tooltip: tooltip,
            onPressed: onTap,
            icon: Icon(
              icon,
              color: hovered ? const Color(0xFF0B0F19) : Colors.white,
              size: 22,
            ),
            style: IconButton.styleFrom(
              padding: const EdgeInsets.all(12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
      );
    })
        .animate()
        .fadeIn(
          delay: (500 + index * 140).ms,
          duration: 500.ms,
        )
        .slideX(
          begin: 0.6,
          end: 0,
          delay: (500 + index * 140).ms,
          duration: 650.ms,
          curve: Curves.easeOutBack,
        );
  }
}

class _SolidGoldButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final VoidCallback onPressed;

  const _SolidGoldButton({
    required this.text,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final RxBool isHovered = false.obs;

    return Obx(() {
      final bool hovered = isHovered.value;

      return MouseRegion(
        onEnter: (_) => isHovered.value = true,
        onExit: (_) => isHovered.value = false,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutCubic,
          transform: Matrix4.identity()
            ..translateByDouble(0.0, hovered ? -4.0 : 0.0, 0.0, 1.0)
            ..scaleByDouble(
              hovered ? 1.05 : 1.0,
              hovered ? 1.05 : 1.0,
              1.0,
              1.0,
            ),
          decoration: BoxDecoration(
            color: AppTheme.primaryAccent,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: AppTheme.primaryAccent.withValues(
                  alpha: hovered ? 0.65 : 0.35,
                ),
                blurRadius: hovered ? 28.0 : 16.0,
                spreadRadius: hovered ? 2.0 : 0.0,
                offset: Offset(0, hovered ? 8 : 4),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onPressed,
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 14,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeOutCubic,
                      transform: Matrix4.identity()
                        ..translateByDouble(
                          0.0,
                          hovered ? 2.5 : 0.0,
                          0.0,
                          1.0,
                        ),
                      child: Icon(
                        icon,
                        color: const Color(0xFF0B0F19),
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      text,
                      style: const TextStyle(
                        color: Color(0xFF0B0F19),
                        fontWeight: FontWeight.w800,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    })
        .animate(
          onPlay: (c) => Animate.defaultDuration != Duration.zero
              ? c.repeat(reverse: true)
              : null,
        )
        .scale(
          begin: const Offset(1.0, 1.0),
          end: const Offset(1.03, 1.03),
          duration: 1600.ms,
          curve: Curves.easeInOut,
        );
  }
}

class _DarkCardButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final VoidCallback onPressed;

  const _DarkCardButton({
    required this.text,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final RxBool isHovered = false.obs;

    return Obx(() {
      final bool hovered = isHovered.value;

      return MouseRegion(
        onEnter: (_) => isHovered.value = true,
        onExit: (_) => isHovered.value = false,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutCubic,
          transform: Matrix4.identity()
            ..translateByDouble(hovered ? 8.0 : 0.0, 0.0, 0.0, 1.0),
          decoration: BoxDecoration(
            color: hovered
                ? const Color(0xFF2C2510)
                : const Color(0xFF1E2433),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: hovered
                  ? AppTheme.primaryAccent
                  : const Color(0xFF2E3748),
              width: hovered ? 2.0 : 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: AppTheme.primaryAccent.withValues(
                  alpha: hovered ? 0.35 : 0.0,
                ),
                blurRadius: hovered ? 20.0 : 0.0,
                spreadRadius: hovered ? 1.0 : 0.0,
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onPressed,
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 14,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeOutCubic,
                      transform: Matrix4.identity()
                        ..translateByDouble(
                          hovered ? 5.0 : 0.0,
                          0.0,
                          0.0,
                          1.0,
                        ),
                      child: Icon(
                        icon,
                        color: hovered
                            ? AppTheme.primaryAccent
                            : Colors.white,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      text,
                      style: TextStyle(
                        color: hovered
                            ? AppTheme.primaryAccent
                            : Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    })
        .animate(
          onPlay: (c) => Animate.defaultDuration != Duration.zero
              ? c.repeat(reverse: true)
              : null,
        )
        .moveX(
          begin: 0,
          end: 5,
          duration: 2200.ms,
          curve: Curves.easeInOut,
        );
  }
}
