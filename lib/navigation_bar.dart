import 'package:flutter/widgets.dart';
import 'package:prism_ui/context.dart';
import 'package:prism_ui/hct/hct.dart';
import 'package:prism_ui/press_region.dart';
import 'package:prism_ui/shape.dart';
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
  });

  final List<NavigationDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  static const _height = 49.0;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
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

  static const _indicator = Size(45, 28);
  static const _iconSize = 26.0;
  static const _gap = 1.5;
  // Content is anchored to the bar's bottom edge: 2.75 dp, as at 50 dp.
  static const _bottomInset = 2.75;
  static const _motion = Duration(milliseconds: 500);

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    // Same light platter as the floating dock's selected lens.
    final secondary = Hct.fromInt(colorScheme.secondary.toARGB32());
    final platter = Color(
      Hct.from(
        secondary.hue,
        secondary.chroma,
        colorScheme.brightness == Brightness.dark ? 4.0 : 90.0,
      ).toInt(),
    ).withValues(alpha: 0.85);
    return Semantics(
      button: true,
      selected: selected,
      container: true,
      child: PressRegion(
        onTap: onTap,
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.only(bottom: _bottomInset),
            child: Column(
              mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: _gap,
          children: [
            SizedBox.fromSize(
              size: _indicator,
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
                        scaleX: t,
                        child: DecoratedBox(
                          decoration: ShapeDecoration(
                            color: platter,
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
                          : colorScheme.onSurfaceVariant,
                    ),
                    child: destination.icon,
                  ),
                ],
              ),
            ),
            Text(
              destination.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyle.caption2
                  .of(context, emphasized: true)
                  .copyWith(
                    color: selected
                        ? colorScheme.onSurface
                        : colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
          ),
        ),
      ),
    );
  }
}
