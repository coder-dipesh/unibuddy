import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:unibuddy/src/icons/app_svg_icon.dart';
import 'package:unibuddy/src/theme/app_tokens.dart';

class AddTagScreen extends StatefulWidget {
  const AddTagScreen({super.key});

  @override
  State<AddTagScreen> createState() => _AddTagScreenState();
}

class _AddTagScreenState extends State<AddTagScreen> {
  final TextEditingController _tagNameController = TextEditingController();
  Color? _selectedColor;

  final List<Color> _colors = [
    Colors.red,
    Colors.blue,
    Colors.lightGreen,
    Colors.green,
    Colors.yellow,
    Colors.orange,
    Colors.brown,
    Colors.blueGrey,
    Colors.lime,
    Colors.pink,
  ];

  void _submitTag() {
    print('New Tag: ${_tagNameController.text}');
    print('Color: $_selectedColor');
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Add New Tag'),
        previousPageTitle: '',
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              const Text(
                'Tag Name',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: AppColors.text,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 8),
              CupertinoTextField(
                controller: _tagNameController,
                placeholder: 'e.g. Urgent, Meeting, Hobby, etc.',
                padding: const EdgeInsets.fromLTRB(10, 18, 10, 18),
                decoration: BoxDecoration(
                  color: AppColors.surfaceAlt,
                  borderRadius: BorderRadius.circular(AppRadii.m),
                  border: Border.all(color: AppColors.outline, width: 2.5),
                ),
                style: const TextStyle(color: CupertinoColors.label),
                placeholderStyle: const TextStyle(color: AppColors.textMuted),
              ),
              const SizedBox(height: 24),
              const Text(
                'Color',
                style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: _colors.map((color) {
                  final isSelected = _selectedColor == color;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedColor = color),
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: isSelected
                            ? Border.all(color: Colors.white, width: 2)
                            : null,
                      ),
                    ),
                  );
                }).toList(),
              ),
              const Spacer(),
              Row(
                children: [
                  Expanded(
                    child: CupertinoButton(
                      color: AppColors.surface,
                      child: const Text(
                        'Cancel',
                        style: TextStyle(color: AppColors.text),
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: CupertinoButton(
                      color: AppColors.primary,
                      onPressed: _submitTag,
                      child: const Text(
                        'Add',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
