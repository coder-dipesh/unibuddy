import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Colors;

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Fake user state (replace with your auth/user model later)
  String name = 'Dipesh Siwakoti';
  String email = 'dipesh@example.com';
  String phone = '+61 4••• ••• ••';
  bool notifPush = true;

  // Edit mode fields
  bool isEditing = false;
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    nameCtrl.text = name;
    emailCtrl.text = email;
    phoneCtrl.text = phone;
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    phoneCtrl.dispose();
    super.dispose();
  }

  void _toggleEdit() {
    setState(() => isEditing = !isEditing);
  }

  void _save() {
    setState(() {
      name = nameCtrl.text.trim();
      email = emailCtrl.text.trim();
      phone = phoneCtrl.text.trim();
      isEditing = false;
    });
    showCupertinoDialog(
      context: context,
      builder: (_) => CupertinoAlertDialog(
        title: const Text('Profile Updated'),
        actions: [
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = CupertinoTheme.of(context);

    return CupertinoPageScaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      navigationBar: CupertinoNavigationBar(
        middle: const Text('Profile'),
        trailing: isEditing
            ? CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: _save,
                child: const Text('Save'),
              )
            : CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: _toggleEdit,
                child: const Text('Edit'),
              ),
      ),
      child: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          children: [
            const SizedBox(height: 8),
            // Avatar with edit badge
            Center(
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Hero(
                    tag: 'profile_avatar',
                    child: Container(
                      width: 104,
                      height: 104,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFF2B3038),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black54,
                            blurRadius: 18,
                            offset: Offset(0, 8),
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        CupertinoIcons.person_alt_circle_fill,
                        size: 92,
                        color: Color(0xFF9AA4B2),
                      ),
                    ),
                  ),
                  Positioned(
                    right: -2,
                    bottom: -2,
                    child: CupertinoButton(
                      padding: EdgeInsets.zero,
                      onPressed: () {},
                      minimumSize: Size(36, 36),
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: const BoxDecoration(
                          color: Color(0xFF0A84FF),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          CupertinoIcons.pencil,
                          size: 18,
                          color: CupertinoColors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'To access our comprehensive features, please complete your profile.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xFFB6BEC9)),
            ),
            const SizedBox(height: 20),

            if (isEditing)
              _EditForm(
                nameCtrl: nameCtrl,
                emailCtrl: emailCtrl,
                phoneCtrl: phoneCtrl,
              )
            else
              _ReadonlyInfo(name: name, email: email, phone: phone),

            const SizedBox(height: 28),

            // Preferences / Settings
            CupertinoListSection.insetGrouped(
              header: const Text('Preferences'),
              children: [
                CupertinoListTile(
                  title: const Text('Push Notifications'),
                  trailing: CupertinoSwitch(
                    value: notifPush,
                    onChanged: (v) => setState(() => notifPush = v),
                  ),
                ),
                const CupertinoListTile(
                  title: Text('Language'),
                  additionalInfo: Text('English'),
                  trailing: Icon(CupertinoIcons.chevron_forward),
                ),
              ],
            ),

            // About / Logout
            CupertinoListSection.insetGrouped(
              header: const Text('Account'),
              children: [
                const CupertinoListTile(
                  title: Text('Privacy & Security'),
                  trailing: Icon(CupertinoIcons.chevron_forward),
                ),
                CupertinoListTile(
                  title: const Text('Log Out'),
                  leading: const Icon(CupertinoIcons.square_arrow_right),
                  onTap: () {},
                ),
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

/// READ-ONLY section styled like iOS fields
class _ReadonlyInfo extends StatelessWidget {
  final String name;
  final String email;
  final String phone;
  const _ReadonlyInfo({
    required this.name,
    required this.email,
    required this.phone,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoListSection.insetGrouped(
      header: const Text('Your Info'),
      children: [
        CupertinoListTile(
          title: const Text('Name'),
          additionalInfo: Text(name),
        ),
        CupertinoListTile(
          title: const Text('Email'),
          additionalInfo: Text(email),
        ),
        CupertinoListTile(
          title: const Text('Phone'),
          additionalInfo: Text(phone),
        ),
      ],
    );
  }
}

/// EDIT FORM using Cupertino form rows
class _EditForm extends StatelessWidget {
  final TextEditingController nameCtrl;
  final TextEditingController emailCtrl;
  final TextEditingController phoneCtrl;
  const _EditForm({
    required this.nameCtrl,
    required this.emailCtrl,
    required this.phoneCtrl,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoFormSection.insetGrouped(
      header: const Text('Edit Details'),
      children: [
        CupertinoTextFormFieldRow(
          placeholder: 'Your name',
          controller: nameCtrl,
          prefix: const Text('Name'),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        ),
        CupertinoTextFormFieldRow(
          placeholder: 'name@email.com',
          controller: emailCtrl,
          prefix: const Text('Email'),
          keyboardType: TextInputType.emailAddress,
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        ),
        CupertinoTextFormFieldRow(
          placeholder: '+61',
          controller: phoneCtrl,
          prefix: const Text('Phone'),
          keyboardType: TextInputType.phone,
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        ),
      ],
    );
  }
}
