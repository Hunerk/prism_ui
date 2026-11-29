import 'package:flutter/widgets.dart';
import 'package:prism_ui/context.dart';
import 'package:prism_ui/press_region.dart';
import 'package:prism_ui/surface.dart';

class NavigationDestination {
  const NavigationDestination({required this.icon, required this.label});

  final Widget icon;
  final String label;
}

/// The bar a window's tabs stand on where the floating dock is turned off.
/// Icon-only; the selected tab sits in a dark rounded square.
class NavigationBar extends StatelessWidget {
  const NavigationBar({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  final List<NavigationDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  static const _height = 48.0;

  @override
  Widget build(BuildContext context) {
    return Surface(
      color: const Color(0xFFF7F7F7),
      child: SafeArea(
        child: SizedBox(
          height: _height,
          child: Row(
            children: [
              for (final (index, destination) in destinations.indexed)
                Expanded(
                  child: _Destination(
                    destination: destination,
                    selected: index == selectedIndex,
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
    required this.onTap,
  });

  final NavigationDestination destination;
  final bool selected;
  final VoidCallback onTap;

  static const _box = Size(40, 34);
  static const _radius = 10.0;
  static const _iconSize = 28.0;
  static const _motion = Duration(milliseconds: 300);

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    return Semantics(
      button: true,
      selected: selected,
      container: true,
      label: destination.label,
      child: PressRegion(
        onTap: onTap,
        child: Center(
          child: SizedBox.fromSize(
            size: _box,
            child: Stack(
              alignment: Alignment.center,
              children: [
                TweenAnimationBuilder<double>(
                  tween: Tween(end: selected ? 1 : 0),
                  duration: context.motionDuration(_motion),
                  curve: Curves.easeInOutCubicEmphasized,
                  builder: (context, t, _) => Opacity(
                    opacity: t.clamp(0.0, 1.0),
                    child: Transform.scale(
                      scale: 0.85 + 0.15 * t,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: colorScheme.onSurface,
                          borderRadius: BorderRadius.circular(_radius),
                        ),
                        child: const SizedBox.expand(),
                      ),
                    ),
                  ),
                ),
                IconTheme.merge(
                  data: IconThemeData(
                    size: _iconSize,
                    color: selected ? colorScheme.surface : colorScheme.onSurface,
                  ),
                  child: destination.icon,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
