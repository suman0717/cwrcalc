import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/project_model.dart';

class ProjectCard extends StatelessWidget {
  final Project project;

  const ProjectCard({Key key, @required this.project}) : super(key: key);

  void _launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      color: isDark ? Color(0xFF252B48) : Colors.white,
      child: Container(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title and Category
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    project.title,
                    style: theme.textTheme.headline5,
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: theme.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    project.category,
                    style: TextStyle(
                      color: theme.primaryColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),

            // Description
            Text(
              project.description,
              style: theme.textTheme.bodyText2,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 16),

            // Features
            if (project.features.isNotEmpty) ...[
              Text(
                "Key Features:",
                style: theme.textTheme.subtitle2.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 8),
              ...project.features.take(3).map((feature) => Padding(
                    padding: EdgeInsets.only(bottom: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.check_circle,
                          size: 16,
                          color: theme.primaryColor,
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            feature,
                            style: theme.textTheme.bodyText2,
                          ),
                        ),
                      ],
                    ),
                  )),
              if (project.features.length > 3)
                Padding(
                  padding: EdgeInsets.only(top: 4),
                  child: Text(
                    "+${project.features.length - 3} more features",
                    style: theme.textTheme.bodyText2.copyWith(
                      fontStyle: FontStyle.italic,
                      color: theme.primaryColor,
                    ),
                  ),
                ),
              SizedBox(height: 16),
            ],

            // Tags
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: project.tags
                  .map((tag) => Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: theme.accentColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: theme.accentColor.withOpacity(0.3),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          tag,
                          style: TextStyle(
                            color: theme.accentColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ))
                  .toList(),
            ),
            SizedBox(height: 16),

            // Action Buttons
            Row(
              children: [
                if (project.caseStudyUrl != null)
                  Expanded(
                    child: OutlineButton.icon(
                      icon: FaIcon(FontAwesomeIcons.book, size: 14),
                      label: Text("Case Study"),
                      onPressed: () => _launchURL(project.caseStudyUrl),
                      borderSide: BorderSide(color: theme.primaryColor),
                      textColor: theme.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                if (project.caseStudyUrl != null && project.demoUrl != null)
                  SizedBox(width: 8),
                if (project.demoUrl != null)
                  Expanded(
                    child: OutlineButton.icon(
                      icon: FaIcon(FontAwesomeIcons.externalLinkAlt, size: 14),
                      label: Text("Demo"),
                      onPressed: () => _launchURL(project.demoUrl),
                      borderSide: BorderSide(color: theme.accentColor),
                      textColor: theme.accentColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
