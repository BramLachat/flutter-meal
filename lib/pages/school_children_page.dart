import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../models/school_child.dart';

class SchoolChildrenPage extends StatelessWidget {
  const SchoolChildrenPage({
    super.key,
    required this.children,
    required this.selectedIds,
    required this.onToggleSelection,
    required this.onEdit,
    required this.onAdd,
    required this.onDeleteSelected,
  });

  final List<SchoolChild> children;
  final Set<UuidValue> selectedIds;
  final void Function(UuidValue id, bool selected) onToggleSelection;
  final void Function(UuidValue id) onEdit;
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
                final child = children[index];
                return ListTile(
                  leading: Checkbox(
                    value: selectedIds.contains(child.id),
                    onChanged: (checked) => onToggleSelection(child.id, checked ?? false),
                  ),
                  title: Text(child.name),
                  trailing: const Icon(Icons.edit_outlined),
                  onTap: () => onEdit(child.id),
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
                if (selectedIds.isNotEmpty) ...[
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
