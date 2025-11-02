import 'package:flutter/material.dart';
import '../models/skill_model.dart';

class SkillChip extends StatelessWidget {
  final Skill skill;

  const SkillChip({Key key, @required this.skill}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            theme.primaryColor.withOpacity(0.1),
            theme.accentColor.withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: theme.primaryColor.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            skill.name,
            style: TextStyle(
              color: theme.textTheme.bodyText1.color,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(width: 8),
          ...List.generate(
            5,
            (index) => Padding(
              padding: EdgeInsets.only(left: 2),
              child: Icon(
                Icons.circle,
                size: 6,
                color: index < skill.level
                    ? theme.primaryColor
                    : theme.primaryColor.withOpacity(0.2),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
