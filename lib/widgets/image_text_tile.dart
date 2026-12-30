import 'package:material_ui/material_ui.dart';

class ImageTextTile extends StatelessWidget {
  const ImageTextTile({
    super.key,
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
                child: ColoredBox(
                  color: const Color.fromRGBO(1, 103, 115, 1),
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
                          style: textTheme.titleSmall?.copyWith(color: Colors.white),
                        ),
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
