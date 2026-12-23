import 'package:material_ui/material_ui.dart';
import 'package:portfolio/app/app_dimension.dart';

/// Colored card that rises slightly on hover, unless reduced motion is on.
class HoverCard extends StatefulWidget {
  const HoverCard({
    super.key,
    required this.color,
    required this.padding,
    required this.child,
  });

  final Color color;
  final double padding;
  final Widget child;

  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isRaised = _isHovered && !MediaQuery.disableAnimationsOf(context);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        width: double.infinity,
        transform: Matrix4.translationValues(0, isRaised ? -4 : 0, 0),
        padding: EdgeInsets.all(widget.padding),
        decoration: BoxDecoration(
          color: widget.color,
          borderRadius: BorderRadius.circular(AppDimension.cardBorderRadius),
        ),
        child: widget.child,
      ),
    );
  }
}
