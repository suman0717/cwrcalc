class Certification {
  final String title;
  final String issuer;
  final String date;
  final String? credentialUrl;

  Certification({
    required this.title,
    required this.issuer,
    required this.date,
    this.credentialUrl,
  });
}
