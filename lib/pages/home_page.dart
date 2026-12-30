import 'package:material_ui/material_ui.dart';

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
  final Map<int, String> completedMealOptions;
  final void Function(int index) onSelectChild;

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
            for (var i = 0; i < children.length; i++)
              ImageTextTile(
                name: children[i].name,
                // TODO @Bram: Comparing indexes here doesn't feel like a good approach
                isCompleted: completedMealOptions.containsKey(i),
                onTap: completedMealOptions.containsKey(i)
                    ? null
                    : () => onSelectChild(i),
              ),
          ],
        ),
      ),
    );
  }
}
