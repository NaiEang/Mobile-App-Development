// lib/widgets/expandable_card.dart
import 'package:flutter/material.dart';

class ExpandableCard extends StatefulWidget {
  final String title;
  final Widget content; // body shown when expanded

  const ExpandableCard({super.key, required this.title, required this.content});

  @override
  State<ExpandableCard> createState() => _ExpandableCardState();
}

class _ExpandableCardState extends State<ExpandableCard> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    // TODO 4: Provide a duration of 250ms and Curves.easeInOut
    const duration = Duration(milliseconds: 250);
    const curve = Curves.easeInOut;

    // TODO 1: Build a Card with a Column containing:
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          //   - ListTile (title + trailing animated chevron, rotates 180°)
          ListTile(
            title: Text(widget.title),
            // TODO 3: Tapping the ListTile toggles _open with setState
            onTap: () {
              setState(() {
                _open = !_open;
              });
            },
            // TODO 2: Use AnimatedRotation for the chevron (turns: _open ? 0.5 : 0)
            trailing: AnimatedRotation(
              turns: _open ? 0.5 : 0.0,
              duration: duration,
              curve: curve,
              child: const Icon(Icons.expand_more),
            ),
          ),
          //   - AnimatedCrossFade(firstChild: SizedBox.shrink(), secondChild: widget.content)
          AnimatedCrossFade(
            firstChild: const SizedBox(width: double.infinity, height: 0),
            secondChild: widget.content,
            crossFadeState: _open 
                ? CrossFadeState.showSecond 
                : CrossFadeState.showFirst,
            duration: duration,
            firstCurve: curve,
            secondCurve: curve,
            sizeCurve: curve,
          ),
        ],
      ),
    );
  }
}