import 'package:flutter/material.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/utils.dart';

class PillTabs extends StatefulWidget {
  const PillTabs({
    super.key,
    required this.segments,
    this.initialIndex = 0,
    this.onChanged,
    this.height = 40,
    this.padding = const EdgeInsets.all(4),
    this.backgroundColor = AppColors.onIsland,
    this.thumbColor = AppColors.globe,
    this.selectedTextColor = Colors.white,
    this.unselectedTextColor = AppColors.textTertiary,
    this.textStyle,
    this.elevation = 6,
    this.borderRadius = 24,
  });

  final List<String> segments;
  final int initialIndex;
  final ValueChanged<String>? onChanged;

  final double height;
  final EdgeInsets padding;
  final Color? backgroundColor;
  final Color thumbColor;
  final Color selectedTextColor;
  final Color unselectedTextColor;
  final TextStyle? textStyle;
  final double elevation;
  final double borderRadius;

  @override
  State<PillTabs> createState() => _PillTabsState();
}

class _PillTabsState extends State<PillTabs> {
  late int index = widget.initialIndex;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final radius = BorderRadius.circular(widget.borderRadius);
        final trackWidth = constraints.maxWidth == double.infinity
            ? MediaQuery.of(context).size.width
            : constraints.maxWidth;
        final segmentCount = widget.segments.length;
        final innerWidth = trackWidth - widget.padding.horizontal;
        final thumbWidth = innerWidth / segmentCount;

        return Material(
          color: Colors.transparent,
          child: Container(
            height: widget.height,
            decoration: BoxDecoration(
              color: widget.backgroundColor,
              borderRadius: radius,
              boxShadow: [
                BoxShadow(
                  blurRadius: widget.elevation,
                  spreadRadius: 0,
                  offset: const Offset(0, 2),
                  color: Colors.black.withOpacity(0.25),
                ),
              ],
            ),
            padding: widget.padding,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // Moving thumb
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOut,
                  right: isArabic ? index * thumbWidth : null,
                  left: isArabic ? null : index * thumbWidth,
                  top: 0,
                  bottom: 0,
                  width: thumbWidth,
                  child: Container(
                    decoration: BoxDecoration(
                      color: widget.thumbColor,
                      borderRadius: radius,
                    ),
                  ),
                ),
                // Labels & taps
                Row(
                  children: List.generate(segmentCount, (i) {
                    final isSelected = i == index;
                    return Expanded(
                      child: InkWell(
                        borderRadius: radius,
                        onTap: () {
                          if (index != i) {
                            setState(() => index = i);
                            widget.onChanged?.call(widget.segments[i]);
                          }
                        },
                        child: Center(
                          child: AnimatedDefaultTextStyle(
                            duration: const Duration(milliseconds: 150),
                            curve: Curves.easeOut,
                            style: (widget.textStyle ??
                                const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ))
                                .copyWith(
                              color: isSelected
                                  ? widget.selectedTextColor
                                  : widget.unselectedTextColor,
                            ),
                            child: Text(widget.segments[i]),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
