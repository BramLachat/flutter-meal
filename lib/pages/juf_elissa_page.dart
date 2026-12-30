import 'package:material_ui/material_ui.dart';

import '../models/school_child.dart';

class JufElissaPage extends StatelessWidget {
  const JufElissaPage({
    super.key,
    required this.children,
    required this.completedMealOptions,
  });

  final List<SchoolChild> children;
  final Map<int, String> completedMealOptions;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final sortedIndices = [
      for (var i = 0; i < children.length; i++)
        if (!completedMealOptions.containsKey(i)) i,
      for (var i = 0; i < children.length; i++)
        if (completedMealOptions.containsKey(i)) i,
    ];

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              'Antwoorden',
              style: textTheme.headlineSmall,
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: SingleChildScrollView(
              child: Table(
                border: TableBorder(
                  horizontalInside: BorderSide(
                    color: colorScheme.outlineVariant,
                  ),
                ),
                columnWidths: const {
                  0: FlexColumnWidth(),
                  1: FlexColumnWidth(),
                },
                children: [
                  TableRow(
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest,
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        child: Text(
                          'Kleuter',
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        child: Text(
                          'Keuze',
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  for (final i in sortedIndices)
                    TableRow(
                      decoration: completedMealOptions.containsKey(i)
                          ? null
                          : BoxDecoration(
                              color: colorScheme.errorContainer.withValues(
                                alpha: 0.3,
                              ),
                            ),
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          child: Text(
                            children[i].name,
                            style: completedMealOptions.containsKey(i)
                                ? null
                                : TextStyle(
                                    color: colorScheme.onErrorContainer,
                                    fontWeight: FontWeight.bold,
                                  ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          child: Text(
                            completedMealOptions[i] ?? 'Afwezig',
                            style: completedMealOptions.containsKey(i)
                                ? null
                                : TextStyle(
                                    color: colorScheme.error,
                                    fontStyle: FontStyle.italic,
                                    fontWeight: FontWeight.bold,
                                  ),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(16),
            child: FilledButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Antwoorden bevestigd')),
                );
              },
              icon: const Icon(Icons.check),
              label: const Text('Verzenden'),
            ),
          ),
        ],
      ),
    );
  }
}
