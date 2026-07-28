// =============================================================================
// File: lib/widgets/hero_section.dart
// Purpose: Hero header section featuring animated name, dynamic role typing,
//          short bio, Call-to-Action buttons, and Sakil's glowing profile photo.
// =============================================================================

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:get/get.dart';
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
            .shimmer(
              duration: 2000.ms,
              color: Colors.white.withValues(alpha: 0.8),
            )
            .moveY(
              begin: 0,
              end: -6,
              duration: 1800.ms,
              curve: Curves.easeInOut,
            ),

        const SizedBox(height: 24),

        // =====================================================================
        // 2. NAME HEADLINE
        // =====================================================================
        Text(
          "Hi, I'm ${AppConstants.name}",
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: (isMobile ? textTheme.displayMedium : textTheme.displayLarge)
              ?.copyWith(
            fontWeight: FontWeight.w900,
            color: AppTheme.textPrimary,
          ),
        ).animate().fadeIn(delay: 200.ms, duration: 600.ms),

        const SizedBox(height: 12),

        // =====================================================================
        // 3. ANIMATED TYPING ROLES
        // =====================================================================
        SizedBox(
          height: 44,
          child: DefaultTextStyle(
            style: (isMobile ? textTheme.headlineMedium : textTheme.headlineLarge)!
                .copyWith(
              color: AppTheme.primaryAccent,
              fontWeight: FontWeight.w700,
            ),
            child: AnimatedTextKit(
              totalRepeatCount: 20,
              pause: const Duration(milliseconds: 1000),
              animatedTexts: AppConstants.roleTitles
                  .map((title) => TypewriterAnimatedText(
                        title,
                        speed: const Duration(milliseconds: 70),
                      ))
                  .toList(),
            ),
          ),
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

        // Tech Badges Row
        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: [
            for (int i = 0; i < const [
              'Flutter & Dart',
              'App Store & Play Store',
              'REST API & Socket.io',
              'Firebase Cloud',
              'GetX State',
              'iOS & Android'
            ].length; i++)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.cardColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppTheme.primaryAccent.withValues(alpha: 0.35),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.check_circle,
                      size: 14,
                      color: AppTheme.primaryAccent,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      const [
                        'Flutter & Dart',
                        'App Store & Play Store',
                        'REST API & Socket.io',
                        'Firebase Cloud',
                        'GetX State',
                        'iOS & Android'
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
        // 5. CALL TO ACTION BUTTONS
        // =====================================================================
        Wrap(
          spacing: 16,
          runSpacing: 16,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: [
            _GradientButton(
              text: 'Download CV',
              icon: Icons.file_download_outlined,
              onPressed: () => Get.find<PortfolioController>().downloadCV(),
            ),
            _OutlinedButton(
              text: 'Explore Projects',
              icon: Icons.rocket_launch_outlined,
              onPressed: onExploreProjects,
            ),
            _OutlinedButton(
              text: 'Contact Me',
              icon: Icons.mail_outline,
              onPressed: onContactTap,
            ),
          ],
        ).animate().fadeIn(delay: 800.ms, duration: 600.ms),
      ],
    );
  }

  Widget _buildProfileImage({required bool isMobile}) {
    final double size = isMobile ? 240 : 360;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [AppTheme.primaryAccent, AppTheme.secondaryAccent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryAccent.withValues(alpha: 0.25),
            blurRadius: 40,
            spreadRadius: 8,
          ),
        ],
      ),
      padding: const EdgeInsets.all(4),
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.cardColor,
          shape: BoxShape.circle,
        ),
        padding: const EdgeInsets.all(8),
        child: ClipOval(
          child: Image.asset(
            AppConstants.profileImagePath,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              color: AppTheme.cardColor,
              child: const Icon(
                Icons.person,
                size: 80,
                color: AppTheme.primaryAccent,
              ),
            ),
          ),
        ),
      ),
    )
        .animate()
        .scale(
          begin: const Offset(0.9, 0.9),
          duration: 800.ms,
          curve: Curves.easeOutBack,
        )
        .fadeIn(duration: 600.ms)
        .then()
        .animate(
          onPlay: (c) => Animate.defaultDuration != Duration.zero
              ? c.repeat(reverse: true)
              : null,
        )
        .moveY(
          begin: 0,
          end: -14,
          duration: 2500.ms,
          curve: Curves.easeInOut,
        );
  }

  Future<void> _launchUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }
}

class _GradientButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final VoidCallback onPressed;

  const _GradientButton({
    required this.text,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.primaryAccent, AppTheme.secondaryAccent],
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryAccent.withValues(alpha: 0.35),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(30),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 15),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: AppTheme.background, size: 18),
                const SizedBox(width: 8),
                Text(
                  text,
                  style: TextStyle(
                    color: AppTheme.background,
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    )
        .animate(
          onPlay: (c) => Animate.defaultDuration != Duration.zero
              ? c.repeat(reverse: false)
              : null,
        )
        .shimmer(
          duration: 2200.ms,
          delay: 1800.ms,
          color: Colors.white.withValues(alpha: 0.45),
        );
  }
}

class _OutlinedButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final VoidCallback onPressed;

  const _OutlinedButton({
    required this.text,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppTheme.borderColor, width: 1.5),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(30),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: AppTheme.textPrimary, size: 18),
                const SizedBox(width: 8),
                Text(
                  text,
                  style: TextStyle(
                    color: AppTheme.textPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
