import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/skill.dart';

class SkillsSection extends StatelessWidget {
  final List<SkillCategory> skillCategories;

  const SkillsSection({
    Key? key,
    required this.skillCategories,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Skills & Expertise',
            style: Theme.of(context).textTheme.displaySmall,
          ),
          const SizedBox(height: 8),
          Text(
            'Technologies and tools I work with',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 48),
          ...skillCategories.asMap().entries.map((entry) {
            final index = entry.key;
            final category = entry.value;
            return _buildSkillCategory(context, category, index);
          }),
        ],
      ),
    );
  }

  Widget _buildSkillCategory(BuildContext context, SkillCategory category, int categoryIndex) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          category.name,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 24),
        LayoutBuilder(
          builder: (context, constraints) {
            final isMobile = constraints.maxWidth < 768;
            final crossAxisCount = isMobile ? 2 : 4;
            
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: isMobile ? 2 : 2.5,
              ),
              itemCount: category.skills.length,
              itemBuilder: (context, index) {
                final skill = category.skills[index];
                return _buildSkillCard(context, skill, categoryIndex * 100 + index * 50);
              },
            );
          },
        ),
        const SizedBox(height: 48),
      ],
    );
  }

  Widget _buildSkillCard(BuildContext context, Skill skill, int delay) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              skill.name,
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return Icon(
                  index < skill.proficiency ? Icons.star : Icons.star_border,
                  size: 16,
                  color: Theme.of(context).colorScheme.primary,
                );
              }),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: delay.ms, duration: 600.ms).scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1));
  }
}
