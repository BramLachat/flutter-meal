import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../models/school_child.dart';
import '../widgets/image_text_tile.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.children,
    required this.completedMealOptions,
    required this.onSelectChild,
  });

  final List<SchoolChild> children;
  final Map<UuidValue, String> completedMealOptions;
  final void Function(UuidValue id) onSelectChild;

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.sizeOf(context).height * 0.05;

    return SingleChildScrollView(
      padding: EdgeInsets.only(
        top: topPadding,
        left: 16,
        right: 16,
        bottom: 16,
      ),
      child: Align(
        alignment: Alignment.topCenter,
        child: Wrap(
          alignment: WrapAlignment.center,
          spacing: 16,
          runSpacing: 16,
          children: [
            for (final child in children)
              ImageTextTile(
                name: child.name,
                isCompleted: completedMealOptions.containsKey(child.id),
                onTap: completedMealOptions.containsKey(child.id)
                    ? null
                    : () => onSelectChild(child.id),
              ),
          ],
        ),
      ),
    );
  }
}
