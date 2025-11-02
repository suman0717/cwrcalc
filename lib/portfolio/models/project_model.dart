class Project {
  final String title;
  final String description;
  final List<String> tags;
  final String? caseStudyUrl;
  final String? demoUrl;
  final String? sourceUrl;
  final List<String> features;
  final String category;

  Project({
    required this.title,
    required this.description,
    required this.tags,
    this.caseStudyUrl,
    this.demoUrl,
    this.sourceUrl,
    required this.features,
    required this.category,
  });

  bool matchesSearch(String query) {
    final lowerQuery = query.toLowerCase();
    return title.toLowerCase().contains(lowerQuery) ||
        description.toLowerCase().contains(lowerQuery) ||
        tags.any((tag) => tag.toLowerCase().contains(lowerQuery)) ||
        features.any((feature) => feature.toLowerCase().contains(lowerQuery)) ||
        category.toLowerCase().contains(lowerQuery);
  }

  bool matchesTags(List<String> filterTags) {
    if (filterTags.isEmpty) return true;
    return filterTags.any((filterTag) =>
        tags.any((tag) => tag.toLowerCase() == filterTag.toLowerCase()));
  }
}
