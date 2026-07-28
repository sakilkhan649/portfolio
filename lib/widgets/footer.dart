// =============================================================================
// File: lib/widgets/footer.dart
// Purpose: Minimalist footer widget displaying copyright information, credit
//          text, and interactive social media icon buttons matching design.
// =============================================================================

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../controllers/portfolio_controller.dart';
import '../theme/app_theme.dart';
import '../utils/constants.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      try {
        if (Get.isRegistered<PortfolioController>()) {
          final _ = Get.find<PortfolioController>().isDarkMode.value;
        }
      } catch (_) {}
      final horizontalPadding = AppTheme.getHorizontalPadding(context);

      return Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: 48,
        ),
        decoration: BoxDecoration(
          color: AppTheme.background,
          border: Border(
            top: BorderSide(
              color: AppTheme.borderColor.withValues(alpha: 0.6),
              width: 1,
            ),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildCopyrightText(),
            const SizedBox(height: 8),
            _buildCreditText(),
            const SizedBox(height: 24),
            _buildSocialIcons(),
          ],
        ),
      );
    });
  }

  Widget _buildCopyrightText() {
    return Text(
      '© 2026 Sakil Hossen. All rights reserved.',
      textAlign: TextAlign.center,
      style: TextStyle(
        color: AppTheme.textPrimary,
        fontSize: 15,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildCreditText() {
    return Text(
      'Special thanks to Flutter, Dart, GetX, and ScreenUtil for empowering the development of this portfolio.',
      textAlign: TextAlign.center,
      style: TextStyle(
        color: AppTheme.textSecondary,
        fontSize: 13.5,
        fontWeight: FontWeight.w400,
        height: 1.5,
      ),
    );
  }

  Widget _buildSocialIcons() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _SocialIconButton(
          icon: FontAwesomeIcons.linkedinIn,
          url: AppConstants.linkedinLink,
          tooltip: 'LinkedIn',
        ),
        const SizedBox(width: 16),
        _SocialIconButton(
          icon: FontAwesomeIcons.github,
          url: AppConstants.githubLink,
          tooltip: 'GitHub',
        ),
        const SizedBox(width: 16),
        _SocialIconButton(
          icon: FontAwesomeIcons.facebookF,
          url: AppConstants.facebookLink,
          tooltip: 'Facebook',
        ),
        const SizedBox(width: 16),
        _SocialIconButton(
          icon: FontAwesomeIcons.xTwitter,
          url: AppConstants.twitterLink,
          tooltip: 'X (Twitter)',
        ),
      ],
    );
  }
}

class _SocialIconButton extends StatefulWidget {
  final FaIconData icon;
  final String url;
  final String tooltip;

  const _SocialIconButton({
    required this.icon,
    required this.url,
    required this.tooltip,
  });

  @override
  State<_SocialIconButton> createState() => _SocialIconButtonState();
}

class _SocialIconButtonState extends State<_SocialIconButton> {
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
        child: Tooltip(
          message: widget.tooltip,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: _isHovered
                  ? AppTheme.primaryAccent.withValues(alpha: 0.15)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => _openUrl(widget.url),
                borderRadius: BorderRadius.circular(10),
                child: Center(
                  child: FaIcon(
                    widget.icon,
                    size: 18,
                    color: _isHovered
                        ? AppTheme.primaryAccent
                        : AppTheme.textPrimary,
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    });
  }

  Future<void> _openUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }
}
