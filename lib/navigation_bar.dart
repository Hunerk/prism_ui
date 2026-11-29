import 'package:flutter/widgets.dart';
import 'package:prism_ui/context.dart';
import 'package:prism_ui/press_region.dart';
import 'package:prism_ui/surface.dart';
import 'package:prism_ui/typography.dart';

class NavigationDestination {
  const NavigationDestination({required this.icon, required this.label});

  final Widget icon;
  final String label;
}

/// The bar a window's tabs stand on where the floating dock is turned off.
class NavigationBar extends StatelessWidget {
  const NavigationBar({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
    this.showLabels = true,
  });

  final List<NavigationDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  /// Icon-only bar when false: no label, larger icon.
  final bool showLabels;

  static const _heightWithLabels = 56.0;
  static const _heightIconOnly = 52.0;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    return Surface(
      color: const Color(0xFFF7F7F7),
      child: SafeArea(
        child: SizedBox(
          height: showLabels ? _heightWithLabels : _heightIconOnly,
          child: Row(
            children: [
              for (final (index, destination) in destinations.indexed)
                Expanded(
                  child: _Destination(
                    destination: destination,
                    selected: index == selectedIndex,
                    showLabel: showLabels,
                    onTap: () => onDestinationSelected(index),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Destination extends StatelessWidget {
  const _Destination({
    required this.destination,
    required this.selected,
    required this.showLabel,
    required this.onTap,
  });

  final NavigationDestination destination;
  final bool selected;
  final bool showLabel;
  final VoidCallback onTap;

  static const _iconSize = 24.0;
  static const _iconOnlySize = 27.0;
  static const _gap = 2.0;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final color = selected ? colorScheme.onSurface : colorScheme.onSurfaceVariant;
    return Semantics(
      button: true,
      selected: selected,
      container: true,
      label: showLabel ? null : destination.label,
      child: PressRegion(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: _gap,
          children: [
            IconTheme.merge(
              data: IconThemeData(
                size: showLabel ? _iconSize : _iconOnlySize,
                color: color,
              ),
              child: destination.icon,
            ),
            if (showLabel)
              Text(
                destination.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.caption2
                    .of(context, emphasized: true)
                    .copyWith(color: color),
              ),
          ],
        ),
      ),
    );
  }
}
