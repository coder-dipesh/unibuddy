import 'package:flutter/material.dart';

class AppTabMenu<T> extends StatelessWidget {
  final T selected;
  final List<({T value, String label})> items;
  final ValueChanged<T> onChanged;
  final List<T>? disabled;

  const AppTabMenu({
    super.key,
    required this.selected,
    required this.items,
    required this.onChanged,
    this.disabled,
  });

  @override
  Widget build(BuildContext context) {
    final entries = items
        .map(
          (e) => ButtonSegment<T>(
            value: e.value,
            label: Text(e.label),
            enabled: !(disabled?.contains(e.value) ?? false),
          ),
        )
        .toList();

    return SegmentedButton<T>(
      segments: entries,
      selected: {selected},
      onSelectionChanged: (set) => onChanged(set.first),
      style: ButtonStyle(
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}
