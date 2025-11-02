class Skill {
  final String name;
  final String category;
  final int proficiency; // 1-5

  Skill({
    required this.name,
    required this.category,
    required this.proficiency,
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
