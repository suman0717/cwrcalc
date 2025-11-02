import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:provider/provider.dart';
import '../theme/theme_provider.dart';
import '../data/portfolio_data.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({Key? key}) : super(key: key);

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 768;
          
          if (isMobile) {
            return Column(
              children: [
                _buildLogo(context),
                const SizedBox(height: 16),
                _buildThemeToggle(context, themeProvider),
                const SizedBox(height: 16),
                _buildSocialLinks(context),
              ],
            );
          }
          
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildLogo(context),
              Row(
                children: [
                  _buildSocialLinks(context),
                  const SizedBox(width: 24),
                  _buildThemeToggle(context, themeProvider),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildLogo(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          PortfolioData.fullName,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          'Senior Consultant',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.primary,
              ),
        ),
      ],
    );
  }

  Widget _buildSocialLinks(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const FaIcon(FontAwesomeIcons.linkedin, size: 20),
          onPressed: () => _launchUrl('https://${PortfolioData.linkedin}'),
          tooltip: 'LinkedIn',
        ),
        IconButton(
          icon: const FaIcon(FontAwesomeIcons.envelope, size: 20),
          onPressed: () => _launchUrl('mailto:${PortfolioData.email}'),
          tooltip: 'Email',
        ),
        IconButton(
          icon: const FaIcon(FontAwesomeIcons.phone, size: 20),
          onPressed: () => _launchUrl('tel:${PortfolioData.phone}'),
          tooltip: 'Phone',
        ),
      ],
    );
  }

  Widget _buildThemeToggle(BuildContext context, ThemeProvider themeProvider) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: Icon(
              Icons.light_mode,
              color: !themeProvider.isDarkMode
                  ? Theme.of(context).colorScheme.primary
                  : Theme.of(context).textTheme.bodyMedium?.color,
            ),
            onPressed: () => themeProvider.setTheme(false),
            tooltip: 'Light Mode',
          ),
          IconButton(
            icon: Icon(
              Icons.dark_mode,
              color: themeProvider.isDarkMode
                  ? Theme.of(context).colorScheme.primary
                  : Theme.of(context).textTheme.bodyMedium?.color,
            ),
            onPressed: () => themeProvider.setTheme(true),
            tooltip: 'Dark Mode',
          ),
        ],
      ),
    );
  }
}
