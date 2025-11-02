class Skill {
  final String name;
  final String category;
  final int level; // 1-5

  Skill({
    required this.name,
    required this.category,
    this.level = 3,
  });
}

class SkillCategory {
  final String name;
  final List<Skill> skills;

  SkillCategory({
    required this.name,
    required this.skills,
  });
}
