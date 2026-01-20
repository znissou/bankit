import 'package:flutter/material.dart';
import 'package:bankit/extensions.dart';

class AnimatedBottomBar extends StatefulWidget {
  final List<BarItem> barItems;
  final Duration animationDuration;
  final Function(int) onBarTap;
  final BarStyle barStyle;

  const AnimatedBottomBar({
    super.key,
    required this.barItems,
    this.animationDuration = const Duration(milliseconds: 150),
    required this.onBarTap,
    this.barStyle = const BarStyle(fontSize: 16.0, iconSize: 25.0),
  });

  @override
  State<AnimatedBottomBar> createState() => _AnimatedBottomBarState();
}

class _AnimatedBottomBarState extends State<AnimatedBottomBar> {
  int selectedBarIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 10.0,
      color: context.backgroundColor,
      child: Padding(
        padding: const EdgeInsets.only(
          bottom: 15.0,
          left: 16.0,
          right: 16.0,
          top: 16.0,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: _buildBarItems(context.isDark, context),
        ),
      ),
    );
  }

  List<Widget> _buildBarItems(bool isDark, BuildContext context) {
    List<Widget> barItems = [];

    for (var item in widget.barItems) {
      int index = widget.barItems.indexOf(item);
      bool isSelected = selectedBarIndex == index;

      barItems.add(
        InkWell(
          splashColor: Colors.transparent,
          onTap: () {
            setState(() {
              selectedBarIndex = index;
              widget.onBarTap(index);
            });
          },
          child: AnimatedContainer(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 8.0,
            ),
            duration: widget.animationDuration,
            decoration: BoxDecoration(
              color: isSelected
                  ? item.color.withOpacity(context.isDark ? 0.25 : 0.15)
                  : Colors.transparent,
              borderRadius: const BorderRadius.all(Radius.circular(30.0)),
            ),
            child: Row(
              children: [
                Icon(
                  item.iconData,
                  color: isSelected
                      ? item.color
                      : (context.isDark
                            ? context.theme.iconTheme.color?.withOpacity(0.6)
                            : Colors.black.withOpacity(0.6)),
                  size: widget.barStyle.iconSize,
                ),
                const SizedBox(width: 10.0),
                AnimatedSize(
                  duration: widget.animationDuration,
                  curve: Curves.easeInOut,
                  child: Text(
                    isSelected ? item.text : "",
                    style: TextStyle(
                      color: item.color,
                      fontWeight: widget.barStyle.fontWeight,
                      fontSize: widget.barStyle.fontSize,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return barItems;
  }
}

class BarStyle {
  final double fontSize, iconSize;
  final FontWeight fontWeight;

  const BarStyle({
    this.fontSize = 18.0,
    this.iconSize = 32.0,
    this.fontWeight = FontWeight.w600,
  });
}

class BarItem {
  String text;
  IconData iconData;
  Color color;

  BarItem({
    required this.text,
    required this.iconData,
    required this.color,
  });
}
