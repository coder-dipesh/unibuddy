import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:unibuddy/src/theme/app_tokens.dart';

class AddProjectScreen extends StatefulWidget {
  const AddProjectScreen({super.key});

  @override
  State<AddProjectScreen> createState() => _AddProjectScreenState();
}

class _AddProjectScreenState extends State<AddProjectScreen> {
  final TextEditingController _projectNameController = TextEditingController();
  Color? _selectedColor;
  IconData? _selectedIcon;

  final List<Color> _colors = [
    Colors.red,
    Colors.purple,
    Colors.indigo,
    Colors.blue,
    Colors.green,
    Colors.orange,
    Colors.yellow,
    Colors.teal,
    Colors.brown,
    Colors.pink,
  ];

  final Map<String, IconData> _iconMap = {
    'briefcase': CupertinoIcons.briefcase,
    'folder': CupertinoIcons.folder,
    'book': CupertinoIcons.book,
  };

  void _showIconPicker() {
    showCupertinoModalPopup(
      context: context,
      builder: (context) => Container(
        height: 300,
        color: AppColors.surface,
        child: GridView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: _iconMap.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 5,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            final entry = _iconMap.entries.elementAt(index);
            return GestureDetector(
              onTap: () {
                setState(() => _selectedIcon = entry.value);
                Navigator.pop(context);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.surfaceAlt,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(entry.value, color: Colors.white),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Add New Project'),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              const SizedBox(height: 24),
              Center(
                child: GestureDetector(
                  onTap: _showIconPicker,
                  child: Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _selectedColor ?? Colors.transparent,
                      border: Border.all(color: AppColors.outline, width: 1.5),
                    ),
                    child: _selectedIcon == null
                        ? const Icon(CupertinoIcons.add, color: AppColors.text)
                        : Icon(_selectedIcon, color: Colors.white, size: 28),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Project Name',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: AppColors.text,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 8),
              CupertinoTextField(
                controller: _projectNameController,
                placeholder: 'e.g. App Development, Thesis, etc.',
                padding: const EdgeInsets.symmetric(
                  vertical: 18,
                  horizontal: 14,
                ),
                style: const TextStyle(color: AppColors.text),
                placeholderStyle: const TextStyle(color: AppColors.textMuted),
                decoration: BoxDecoration(
                  color: AppColors.surfaceAlt,
                  border: Border.all(color: AppColors.outline, width: 2),
                  borderRadius: BorderRadius.circular(12),
                ),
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
              const SizedBox(height: 40),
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
                      onPressed: () {
                        // Submit logic here
                      },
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
            ],
          ),
        ),
      ),
    );
  }
}
