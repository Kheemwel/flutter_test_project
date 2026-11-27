import 'package:flutter_test_project/core/extensions/theme_x.dart';
import 'package:material_ui/material_ui.dart';

class NotFoundPage extends StatelessWidget {
  const NotFoundPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = context.textTheme;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 8,
      children: [
        Text('404', style: textTheme.displayLarge),
        Text('Page Not Found', style: context.textTheme.displaySmall),
      ],
    );
  }
}
