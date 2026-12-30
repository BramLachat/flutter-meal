import 'package:material_ui/material_ui.dart';

import '../models/school_child.dart';

class SchoolChildrenPage extends StatelessWidget {
  const SchoolChildrenPage({
    super.key,
    required this.children,
    required this.selectedIndices,
    required this.onToggleSelection,
    required this.onEdit,
    required this.onAdd,
    required this.onDeleteSelected,
  });

  final List<SchoolChild> children;
  final Set<int> selectedIndices;
  final void Function(int index, bool selected) onToggleSelection;
  final void Function(int index) onEdit;
  final VoidCallback onAdd;
  final VoidCallback onDeleteSelected;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: children.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Checkbox(
                    value: selectedIndices.contains(index),
                    onChanged: (checked) => onToggleSelection(index, checked ?? false),
                  ),
                  title: Text(children[index].name),
                  trailing: const Icon(Icons.edit_outlined),
                  onTap: () => onEdit(index),
                );
              },
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: onAdd,
                    icon: const Icon(Icons.add),
                    label: const Text('Kleuter toevoegen'),
                  ),
                ),
                if (selectedIndices.isNotEmpty) ...[
                  const SizedBox(width: 12),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.error,
                      foregroundColor: Theme.of(context).colorScheme.onError,
                    ),
                    onPressed: onDeleteSelected,
                    icon: const Icon(Icons.delete_outline),
                    label: const Text('Delete Selected'),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
