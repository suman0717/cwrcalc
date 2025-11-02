import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../data/portfolio_data.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onViewProjects;
  final VoidCallback onDownloadResume;

  const HeroSection({
    Key? key,
    required this.onViewProjects,
    required this.onDownloadResume,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 768;
          
          return Column(
            children: [
              Text(
                'Hello, I\'m',
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.3, end: 0),
              const SizedBox(height: 16),
              Text(
                PortfolioData.fullName,
                style: isMobile
                    ? Theme.of(context).textTheme.displaySmall
                    : Theme.of(context).textTheme.displayLarge,
                textAlign: TextAlign.center,
              ).animate().fadeIn(delay: 200.ms, duration: 600.ms).slideY(begin: -0.3, end: 0),
              const SizedBox(height: 16),
              Text(
                PortfolioData.title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                textAlign: TextAlign.center,
              ).animate().fadeIn(delay: 400.ms, duration: 600.ms).slideY(begin: -0.3, end: 0),
              const SizedBox(height: 32),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: Text(
                  PortfolioData.summary,
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
              ).animate().fadeIn(delay: 600.ms, duration: 600.ms),
              const SizedBox(height: 48),
              Wrap(
                spacing: 16,
                runSpacing: 16,
                alignment: WrapAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: onViewProjects,
                    icon: const Icon(Icons.work_outline),
                    label: const Text('View Projects'),
                  ),
                  OutlinedButton.icon(
                    onPressed: onDownloadResume,
                    icon: const Icon(Icons.download),
                    label: const Text('Download Resume'),
                  ),
                ],
              ).animate().fadeIn(delay: 800.ms, duration: 600.ms).slideY(begin: 0.3, end: 0),
            ],
          );
        },
      ),
    );
  }
}
