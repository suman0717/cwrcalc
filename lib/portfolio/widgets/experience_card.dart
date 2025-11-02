import 'package:flutter/material.dart';
import '../models/experience_model.dart';

class ExperienceCard extends StatelessWidget {
  final Experience experience;
  final bool isLast;

  const ExperienceCard({
    Key key,
    @required this.experience,
    this.isLast = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Timeline
        Column(
          children: [
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: theme.primaryColor,
                shape: BoxShape.circle,
                border: Border.all(
                  color: theme.scaffoldBackgroundColor,
                  width: 3,
                ),
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 200,
                color: theme.primaryColor.withOpacity(0.3),
              ),
          ],
        ),
        SizedBox(width: 24),

        // Content
        Expanded(
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            color: isDark ? Color(0xFF252B48) : Colors.white,
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Company and Duration
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          experience.company,
                          style: theme.textTheme.headline6,
                        ),
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: theme.primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          experience.duration.split('–')[0].trim(),
                          style: TextStyle(
                            color: theme.primaryColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),

                  // Role
                  Text(
                    experience.role,
                    style: theme.textTheme.subtitle1.copyWith(
                      color: theme.primaryColor,
                    ),
                  ),
                  SizedBox(height: 4),

                  // Location
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 16,
                        color: theme.textTheme.bodyText2.color,
                      ),
                      SizedBox(width: 4),
                      Text(
                        experience.location,
                        style: theme.textTheme.bodyText2,
                      ),
                    ],
                  ),
                  SizedBox(height: 16),

                  // Responsibilities
                  Text(
                    "Key Responsibilities:",
                    style: theme.textTheme.subtitle2.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 8),
                  ...experience.responsibilities.take(3).map((resp) => Padding(
                        padding: EdgeInsets.only(bottom: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.arrow_right,
                              size: 20,
                              color: theme.primaryColor,
                            ),
                            SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                resp,
                                style: theme.textTheme.bodyText2,
                              ),
                            ),
                          ],
                        ),
                      )),
                  if (experience.responsibilities.length > 3)
                    Text(
                      "+${experience.responsibilities.length - 3} more responsibilities",
                      style: theme.textTheme.bodyText2.copyWith(
                        fontStyle: FontStyle.italic,
                        color: theme.primaryColor,
                      ),
                    ),
                  SizedBox(height: 16),

                  // Key Projects
                  if (experience.keyProjects.isNotEmpty) ...[
                    Text(
                      "Key Projects:",
                      style: theme.textTheme.subtitle2.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: experience.keyProjects
                          .map((project) => Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: theme.accentColor.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: theme.accentColor.withOpacity(0.3),
                                    width: 1,
                                  ),
                                ),
                                child: Text(
                                  project,
                                  style: TextStyle(
                                    color: theme.accentColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ))
                          .toList(),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
