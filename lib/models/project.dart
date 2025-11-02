class Project {
  final String title;
  final String description;
  final List<String> tags;
  final List<String> features;
  final String? link;
  final String? caseStudyLink;
  final String category;

  Project({
    required this.title,
    required this.description,
    required this.tags,
    required this.features,
    this.link,
    this.caseStudyLink,
    required this.category,
  });

  bool matchesSearch(String query) {
    final lowerQuery = query.toLowerCase();
    return title.toLowerCase().contains(lowerQuery) ||
        description.toLowerCase().contains(lowerQuery) ||
        tags.any((tag) => tag.toLowerCase().contains(lowerQuery)) ||
        features.any((feature) => feature.toLowerCase().contains(lowerQuery));
  }

  bool matchesTags(List<String> selectedTags) {
    if (selectedTags.isEmpty) return true;
    return selectedTags.any((selectedTag) =>
        tags.any((tag) => tag.toLowerCase() == selectedTag.toLowerCase()));
  }
}
