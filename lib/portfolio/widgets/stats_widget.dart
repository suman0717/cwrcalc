import 'package:flutter/material.dart';
import '../models/stats_model.dart';

class StatsWidget extends StatelessWidget {
  final PortfolioStats stats;

  const StatsWidget({Key key, @required this.stats}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isSmallScreen = MediaQuery.of(context).size.width < 600;

    return Container(
      padding: EdgeInsets.symmetric(vertical: 40),
      child: isSmallScreen
          ? Column(
              children: [
                _buildStatItem(
                  context,
                  "${stats.yearsExperience}+",
                  "Years Experience",
                  Icons.work,
                ),
                SizedBox(height: 24),
                _buildStatItem(
                  context,
                  "${stats.projectsCompleted}+",
                  "Projects Completed",
                  Icons.assignment_turned_in,
                ),
                SizedBox(height: 24),
                _buildStatItem(
                  context,
                  "${stats.appsPublished}+",
                  "Apps Published",
                  Icons.mobile_friendly,
                ),
                SizedBox(height: 24),
                _buildStatItem(
                  context,
                  "${stats.countriesServed}+",
                  "Countries Served",
                  Icons.public,
                ),
              ],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: _buildStatItem(
                    context,
                    "${stats.yearsExperience}+",
                    "Years Experience",
                    Icons.work,
                  ),
                ),
                Expanded(
                  child: _buildStatItem(
                    context,
                    "${stats.projectsCompleted}+",
                    "Projects Completed",
                    Icons.assignment_turned_in,
                  ),
                ),
                Expanded(
                  child: _buildStatItem(
                    context,
                    "${stats.appsPublished}+",
                    "Apps Published",
                    Icons.mobile_friendly,
                  ),
                ),
                Expanded(
                  child: _buildStatItem(
                    context,
                    "${stats.countriesServed}+",
                    "Countries Served",
                    Icons.public,
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildStatItem(
      BuildContext context, String value, String label, IconData icon) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Icon(
          icon,
          size: 40,
          color: theme.primaryColor,
        ),
        SizedBox(height: 12),
        Text(
          value,
          style: theme.textTheme.headline3.copyWith(
            color: theme.primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 4),
        Text(
          label,
          style: theme.textTheme.bodyText2,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
