import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:unibuddy/src/icons/app_svg_icon.dart';
import 'package:unibuddy/src/screens/manage_project_screen.dart';
import 'package:unibuddy/src/theme/app_tokens.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final TextEditingController _taskNameController = TextEditingController();
  int _selectedPomodoro = 1;
  String? _selectedProject;
  final Set<String> _selectedTags = {};
  Color? _selectedColor;
  IconData? _selectedIcon;
  final List<IconData> _recentlyUsedIcons = [];

  final List<String> _projects = ['Project A', 'Project B', 'Project C'];
  final List<String> _tags = [
    'General',
    'Design',
    'Urgent',
    'Work',
    'Personal',
    'Study',
    'Meeting',
    'Shopping',
    'Health',
    'Travel',
    'Fitness',
    'Hobby',
    'Other',
  ];

  final List<Color> _colors = [
    Colors.red,
    Colors.purple,
    Colors.indigo,
    Colors.blue,
    Colors.lightGreen,
    Colors.green,
    Colors.yellow,
    Colors.orange,
    Colors.brown,
    Colors.blueGrey,
    Colors.teal,
    Colors.pink,
  ];

  final Map<String, IconData> _iconMap = {
    'pencil': CupertinoIcons.pencil,
    'book': CupertinoIcons.book,
    'briefcase': CupertinoIcons.briefcase,
    'clock': CupertinoIcons.clock,
    'heart': CupertinoIcons.heart,
    'person': CupertinoIcons.person,
    'globe': CupertinoIcons.globe,
    'settings': CupertinoIcons.settings,
    'tag': CupertinoIcons.tag,
    'music_note': CupertinoIcons.music_note,
    'video_camera': CupertinoIcons.video_camera,
    'camera': CupertinoIcons.camera,
    'flame': CupertinoIcons.flame,
    'game_controller': CupertinoIcons.game_controller,
    'star': CupertinoIcons.star,
    'cart': CupertinoIcons.cart,
    'chat_bubble': CupertinoIcons.chat_bubble,
    'mail': CupertinoIcons.mail,
    'bolt': CupertinoIcons.bolt,
    'flag': CupertinoIcons.flag,
  };

  void _toggleTag(String tag) {
    setState(() {
      _selectedTags.contains(tag)
          ? _selectedTags.remove(tag)
          : _selectedTags.add(tag);
    });
  }

  void _submitTask() {
    print('Task: ${_taskNameController.text}');
    print('Pomodoros: $_selectedPomodoro');
    print('Project: $_selectedProject');
    print('Tags: $_selectedTags');
    print('Color: $_selectedColor');
    print('Icon: $_selectedIcon');
  }

  void _showIconPicker() {
    showCupertinoModalPopup(
      context: context,
      builder: (context) {
        String localSearchQuery = '';
        List<MapEntry<String, IconData>> localFilteredIcons = _iconMap.entries
            .toList();

        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              height: MediaQuery.of(context).size.height * 0.75,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              decoration: const BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 36,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.outline,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Center(
                    child: Text(
                      'Add Icon',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.text,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  CupertinoTextField(
                    placeholder: 'Search icon',
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 14,
                    ),
                    style: const TextStyle(color: AppColors.text),
                    placeholderStyle: const TextStyle(
                      color: AppColors.textMuted,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceAlt,
                      borderRadius: BorderRadius.circular(AppRadii.m),
                      border: Border.all(color: AppColors.outline, width: 2),
                    ),
                    prefix: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Icon(
                        CupertinoIcons.search,
                        color: AppColors.textMuted,
                      ),
                    ),
                    onChanged: (value) {
                      localSearchQuery = value.toLowerCase();
                      setModalState(() {
                        localFilteredIcons = _iconMap.entries
                            .where(
                              (entry) => entry.key.contains(localSearchQuery),
                            )
                            .toList();
                      });
                    },
                  ),
                  const SizedBox(height: 20),

                  if (_recentlyUsedIcons.isNotEmpty) ...[
                    const Text(
                      'Recently Used',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: AppColors.text,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 10),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: _recentlyUsedIcons.map((icon) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: GestureDetector(
                              onTap: () {
                                setState(() => _selectedIcon = icon);
                                Navigator.pop(context);
                              },
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: AppColors.surface,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  icon,
                                  color: AppColors.textMuted,
                                  size: 22,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],

                  Expanded(
                    child: GridView.builder(
                      itemCount: localFilteredIcons.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 6,
                            crossAxisSpacing: 14,
                            mainAxisSpacing: 14,
                          ),
                      itemBuilder: (context, index) {
                        final entry = localFilteredIcons[index];
                        final icon = entry.value;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedIcon = icon;
                              _recentlyUsedIcons.remove(icon);
                              _recentlyUsedIcons.insert(0, icon);
                              if (_recentlyUsedIcons.length > 10) {
                                _recentlyUsedIcons.removeLast();
                              }
                            });
                            Navigator.pop(context);
                          },
                          child: Container(
                            padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(icon, color: Colors.white, size: 22),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text('Add New Task'),
        trailing: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            Navigator.of(context).push(
              CupertinoPageRoute(builder: (_) => const ManageProjectsScreen()),
            );
          },
          child: Icon(
            CupertinoIcons.ellipsis_vertical,
            color: Colors.white,
            size: 24,
          ),
        ),
        previousPageTitle: '',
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
                'Task Name',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: AppColors.text,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 8),
              CupertinoTextField(
                controller: _taskNameController,
                placeholder: 'e.g. Write proposal, Designing, etc.',
                padding: const EdgeInsets.fromLTRB(10, 18, 10, 18),
                decoration: BoxDecoration(
                  color: AppColors.surfaceAlt,
                  borderRadius: BorderRadius.circular(AppRadii.m),
                  border: Border.all(color: AppColors.outline, width: 2.5),
                ),
                style: const TextStyle(color: CupertinoColors.label),
                placeholderStyle: const TextStyle(color: AppColors.textMuted),
              ),
              const SizedBox(height: 20),
              const Text(
                'Estimated Pomodoros',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: AppColors.text,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(9, (i) {
                    final count = i + 1;
                    final isSelected = _selectedPomodoro == count;
                    return Padding(
                      padding: const EdgeInsets.only(right: 14),
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedPomodoro = count),
                        child: Container(
                          padding: const EdgeInsets.all(AppRadii.l),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isSelected
                                ? (_selectedColor ?? AppColors.primary)
                                : Colors.transparent,
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.text
                                  : AppColors.textMuted,
                              width: 1,
                            ),
                          ),
                          child: Text(
                            '$count',
                            style: const TextStyle(
                              color: AppColors.text,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Project',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: AppColors.text,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 10),
              CupertinoButton(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 18,
                ),
                color: AppColors.surface,
                focusColor: AppColors.surfaceAlt,
                borderRadius: BorderRadius.circular(AppRadii.m),
                onPressed: () async {
                  final selected = await showCupertinoModalPopup<String>(
                    context: context,
                    builder: (context) => CupertinoActionSheet(
                      title: const Text(
                        'Select Project',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: AppColors.text,
                        ),
                      ),
                      actions: _projects
                          .map(
                            (e) => CupertinoActionSheetAction(
                              child: Text(e),
                              onPressed: () => Navigator.pop(context, e),
                            ),
                          )
                          .toList(),
                      cancelButton: CupertinoActionSheetAction(
                        isDefaultAction: true,
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancel'),
                      ),
                    ),
                  );
                  if (selected != null) {
                    setState(() => _selectedProject = selected);
                  }
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _selectedProject ?? 'Select project',
                      style: const TextStyle(
                        color: AppColors.text,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const AppSvgIcon(
                      'assets/icons/arrow-down.svg',
                      color: AppColors.textMuted,
                      size: 24,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Tags',
                style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
              ),
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _tags.map((tag) {
                    final isSelected = _selectedTags.contains(tag);
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: GestureDetector(
                        onTap: () => _toggleTag(tag),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? (_selectedColor ?? AppColors.primary)
                                : AppColors.surface,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.text
                                  : AppColors.outline,
                              width: 1.5,
                            ),
                          ),
                          child: Text(
                            tag,
                            style: const TextStyle(
                              color: AppColors.text,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Color',
                style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
              ),
              const SizedBox(height: 10),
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
              Container(height: 1, color: AppColors.outline),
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
                      onPressed: _submitTask,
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
