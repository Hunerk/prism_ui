import 'package:flutter/widgets.dart';
import 'package:prism_ui/context.dart';
import 'package:prism_ui/hct/hct.dart';
import 'package:prism_ui/press_region.dart';
import 'package:prism_ui/shape.dart';
import 'package:prism_ui/surface.dart';

class NavigationDestination {
  const NavigationDestination({required this.icon, required this.label});
  final Widget icon;
  final String label;
}

/// Compact icon-only fixed navigation bar, matched to the floating dock.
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

  static const _height = 46.0;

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

  static const _box = Size(55, 38);
  static const _iconSize = 28.0;
  static const _motion = Duration(milliseconds: 300);

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final secondary = Hct.fromInt(colorScheme.secondary.toARGB32());
    final tone = colorScheme.brightness == Brightness.dark ? 4.0 : 90.0;
    final indicator = Color(
      Hct.from(secondary.hue, secondary.chroma, tone).toInt(),
    ).withValues(alpha: 0.85);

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
                        decoration: ShapeDecoration(
                          color: indicator,
                          shape: AppShape.full,
                        ),
                        child: const SizedBox.expand(),
                      ),
                    ),
                  ),
                ),
                IconTheme.merge(
                  data: IconThemeData(
                    size: _iconSize,
                    color: selected
                        ? colorScheme.primary
                        : colorScheme.onSurface,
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
