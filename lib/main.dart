import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'flutter-meal',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List<String> _mockSchoolChildren = [
    'Fredrik Lankreijer',
    'Rosalina Luitjes',
    'Willemien Mariën',
    'Carolus van der Vinne',
    'Gonda Veltrop',
    'Melle Proost',
  ];

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final Set<int> _selectedSchoolChildren = {};
  final Map<int, String> _completedMealOptions = {};
  int _selectedIndex = 0;

  Future<void> _addSchoolChild(BuildContext context) async {
    final newName = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => const EditSchoolChildPage(
          initialName: '',
          title: 'Kleuter toevoegen',
        ),
      ),
    );
    if (newName != null && mounted) {
      setState(() {
        _mockSchoolChildren.add(newName);
      });
    }
  }

  // TODO @Bram: Maybe once one child is completed the feature
  //  to remove and updated childs should be disabled.
  //  This can be done by not showing the "Kleuters" menu item in the sidenavbar
  void _deleteSelectedSchoolChildren() {
    setState(() {
      final indices = _selectedSchoolChildren.toList()..sort((a, b) => b.compareTo(a));
      for (final index in indices) {
        _mockSchoolChildren.removeAt(index);
      }
      final updatedCompleted = <int, String>{};
      for (final entry in _completedMealOptions.entries) {
        if (_selectedSchoolChildren.contains(entry.key)) continue;
        final shift = _selectedSchoolChildren
            .where((deletedIndex) => deletedIndex < entry.key)
            .length;
        updatedCompleted[entry.key - shift] = entry.value;
      }
      _completedMealOptions
        ..clear()
        ..addAll(updatedCompleted);
      _selectedSchoolChildren.clear();
    });
  }

  Future<void> _editSchoolChild(BuildContext context, int index) async {
    final updatedName = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => EditSchoolChildPage(initialName: _mockSchoolChildren[index]),
      ),
    );
    if (updatedName != null && mounted) {
      setState(() {
        _mockSchoolChildren[index] = updatedName;
      });
    }
  }

  Future<void> _openMealOptions(BuildContext context, int index) async {
    final selectedOption = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => MealOptionsPage(childName: _mockSchoolChildren[index]),
      ),
    );
    if (selectedOption != null && mounted) {
      setState(() {
        _completedMealOptions[index] = selectedOption;
      });
    }
  }

  Widget _buildHome(BuildContext context) {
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
            for (var i = 0; i < _mockSchoolChildren.length; i++)
              _ImageTextTile(
                name: _mockSchoolChildren[i],
                // TODO @Bram: Comparing indexes here doesn't feel like a good approach
                isCompleted: _completedMealOptions.containsKey(i),
                onTap: _completedMealOptions.containsKey(i)
                    ? null
                    : () => _openMealOptions(context, i),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSchoolChildren(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: _mockSchoolChildren.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Checkbox(
                    value: _selectedSchoolChildren.contains(index),
                    onChanged: (checked) {
                      setState(() {
                        if (checked ?? false) {
                          _selectedSchoolChildren.add(index);
                        } else {
                          _selectedSchoolChildren.remove(index);
                        }
                      });
                    },
                  ),
                  title: Text(_mockSchoolChildren[index]),
                  trailing: const Icon(Icons.edit_outlined),
                  onTap: () => _editSchoolChild(context, index),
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
                    onPressed: () => _addSchoolChild(context),
                    icon: const Icon(Icons.add),
                    label: const Text('Kleuter toevoegen'),
                  ),
                ),
                if (_selectedSchoolChildren.isNotEmpty) ...[
                  const SizedBox(width: 12),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.error,
                      foregroundColor: Theme.of(context).colorScheme.onError,
                    ),
                    onPressed: _deleteSelectedSchoolChildren,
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

  Widget _buildJufElissa(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final sortedIndices = [
      for (var i = 0; i < _mockSchoolChildren.length; i++)
        if (!_completedMealOptions.containsKey(i)) i,
      for (var i = 0; i < _mockSchoolChildren.length; i++)
        if (_completedMealOptions.containsKey(i)) i,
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
                      decoration: _completedMealOptions.containsKey(i)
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
                            _mockSchoolChildren[i],
                            style: _completedMealOptions.containsKey(i)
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
                            _completedMealOptions[i] ?? 'Afwezig',
                            style: _completedMealOptions.containsKey(i)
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

  Widget _buildBody(BuildContext context) {
    return switch (_selectedIndex) {
      0 => _buildHome(context),
      1 => _buildSchoolChildren(context),
      _ => _buildJufElissa(context),
    };
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      key: _scaffoldKey,
      drawerEdgeDragWidth: MediaQuery.sizeOf(context).width,
      drawer: NavigationDrawer(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
          Navigator.of(context).pop();
        },
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(28, 16, 16, 10),
            child: Text(
              'Menu',
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
          const NavigationDrawerDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: Text('Home'),
          ),
          const NavigationDrawerDestination(
            icon: Icon(Icons.groups_outlined),
            selectedIcon: Icon(Icons.groups),
            label: Text('Kleuters'),
          ),
          const NavigationDrawerDestination(
            icon: Icon(Icons.person_outlined),
            selectedIcon: Icon(Icons.person),
            label: Text('Juf Elissa'),
          ),
        ],
      ),
      body: CallbackShortcuts(
        bindings: <ShortcutActivator, VoidCallback>{
          const SingleActivator(LogicalKeyboardKey.keyS, control: true): () {
            _scaffoldKey.currentState?.openDrawer();
          },
        },
        child: Focus(
          autofocus: true,
          child: _buildBody(context),
        ),
      ),
    );
  }
}

class _ImageTextTile extends StatelessWidget {
  const _ImageTextTile({
    required this.name,
    this.onTap,
    this.isCompleted = false,
  });

  static const double width = 160;

  final String name;
  final VoidCallback? onTap;
  final bool isCompleted;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SizedBox(
      width: width,
      height: 180,
      child: Card(
        margin: EdgeInsets.zero,
        elevation: isCompleted ? 0 : null,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: isCompleted ? null : onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 2,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ColoredBox(
                      color: colorScheme.surfaceContainerHighest,
                      child: Opacity(
                        opacity: isCompleted ? 0.45 : 1,
                        child: Icon(
                          Icons.image_outlined,
                          size: 40,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    if (isCompleted)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Icon(
                          Icons.check_circle,
                          color: colorScheme.primary,
                        ),
                      ),
                  ],
                ),
              ),
              Expanded(
                flex: 1,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Center(
                    child: Opacity(
                      opacity: isCompleted ? 0.45 : 1,
                      child: Text(
                        name,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleSmall,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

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
    const threeWide = _ImageTextTile.width * 3 + _spacing * 2;
    const twoWide = _ImageTextTile.width * 2 + _spacing;
    if (availableWidth >= threeWide) return threeWide;
    if (availableWidth >= twoWide) return twoWide;
    return availableWidth < _ImageTextTile.width ? availableWidth : _ImageTextTile.width;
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
                          _ImageTextTile(
                            name: option,
                            onTap: () => _selectOption(context, option),
                          ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    FilledButton.tonalIcon(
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
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 12,
        horizontal: 16,
      ),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        childName,
        textAlign: TextAlign.center,
        style: textTheme.titleMedium,
      ),
    );
  }
}

class MealConfirmationPage extends StatelessWidget {
  const MealConfirmationPage({
    super.key,
    required this.childName,
    required this.mealOption,
  });

  final String childName;
  final String mealOption;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _ImageTextTile.width * 2 + 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    _ImageTextTile(name: childName),
                    _ImageTextTile(name: mealOption),
                  ],
                ),
                const SizedBox(height: 32),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.tonalIcon(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.arrow_back),
                        label: const Text('Terug'),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () => Navigator.of(context).pop(true),
                        icon: const Icon(Icons.check),
                        label: const Text('Bevestig'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class EditSchoolChildPage extends StatefulWidget {
  const EditSchoolChildPage({
    super.key,
    required this.initialName,
    this.title = 'Kleuter bewerken',
  });

  final String initialName;
  final String title;

  @override
  State<EditSchoolChildPage> createState() => _EditSchoolChildPageState();
}

class _EditSchoolChildPageState extends State<EditSchoolChildPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialName);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    if (_formKey.currentState?.validate() ?? false) {
      Navigator.of(context).pop(_controller.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _controller,
                autofocus: true,
                textInputAction: TextInputAction.done,
                decoration: const InputDecoration(
                  labelText: 'Naam',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Name cannot be empty';
                  }
                  return null;
                },
                onFieldSubmitted: (_) => _save(),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _save,
                child: const Text('Opslaan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
