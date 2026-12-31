import 'package:material_ui/material_ui.dart';

import '../widgets/image_text_tile.dart';
import 'meal_confirmation_page.dart';

class MealOptionsPage extends StatelessWidget {
  const MealOptionsPage({super.key, required this.childName});

  final String childName;

  static const List<String> _options = [
    'Warme Maaltijd',
    'Boterhammen',
    'Naar Huis',
  ];

  static const double _spacing = 16;

  double _tilesWidth(double availableWidth) {
    const threeWide = ImageTextTile.width * 3 + _spacing * 2;
    const twoWide = ImageTextTile.width * 2 + _spacing;
    if (availableWidth >= threeWide) return threeWide;
    if (availableWidth >= twoWide) return twoWide;
    return availableWidth < ImageTextTile.width ? availableWidth : ImageTextTile.width;
  }

  Future<void> _selectOption(BuildContext context, String option) async {
    final confirmed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => MealConfirmationPage(
          childName: childName,
          mealOption: option,
        ),
      ),
    );
    if (confirmed == true && context.mounted) {
      Navigator.of(context).pop(option);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(132, 209, 222, 1),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final tilesWidth = _tilesWidth(constraints.maxWidth - 32);

          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: tilesWidth,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _ChildHeader(childName: childName),
                    const SizedBox(height: 24),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: _spacing,
                      runSpacing: _spacing,
                      children: [
                        for (final option in _options)
                          ImageTextTile(
                            name: option,
                            onTap: () => _selectOption(context, option),
                          ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    FilledButton.tonalIcon(
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color.fromRGBO(132, 39, 0, 1),
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Terug'),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ChildHeader extends StatelessWidget {
  const _ChildHeader({required this.childName});

  final String childName;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 12,
        horizontal: 16,
      ),
      decoration: BoxDecoration(
        color: const Color.fromRGBO(1, 103, 115, 1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        childName,
        textAlign: TextAlign.center,
        style: textTheme.titleMedium?.copyWith(color: Colors.white),
      ),
    );
  }
}
