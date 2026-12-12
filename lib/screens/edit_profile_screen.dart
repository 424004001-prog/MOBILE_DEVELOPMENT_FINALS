import 'package:flutter/material.dart';
import '../models/uride_models.dart';
import '../theme/app_theme.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _studentIdController;
  late final TextEditingController _schoolController;
  late final TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    final account = URideSession.currentAccount.value;
    _nameController = TextEditingController(text: account.fullName);
    _studentIdController = TextEditingController(text: account.studentId);
    _schoolController = TextEditingController(text: account.school);
    _emailController = TextEditingController(text: account.email);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _studentIdController.dispose();
    _schoolController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    final name = _nameController.text.trim();
    final studentId = _studentIdController.text.trim();

    if (name.isEmpty || studentId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Full Name and Student ID cannot be empty.'),
        ),
      );
      return;
    }

    final current = URideSession.currentAccount.value;
    URideSession.currentAccount.value = current.copyWith(
      fullName: name,
      studentId: studentId,
      school: _schoolController.text.trim().isEmpty
          ? current.school
          : _schoolController.text.trim(),
      email: _emailController.text.trim().isEmpty
          ? current.email
          : _emailController.text.trim(),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Student profile updated successfully.')),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primaryNavy,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'EDIT PROFILE',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.0,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Update your student identity. Changes will automatically reflect on your Home greeting and Profile pass.',
              style: TextStyle(
                fontSize: 13,
                color: AppColors.textMuted,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.borderLight),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Full Name',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryNavy,
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _nameController,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.person_outline_rounded),
                      hintText: 'Enter full name',
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Student ID',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryNavy,
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _studentIdController,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.badge_outlined),
                      hintText: 'e.g. 2024-123456',
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'School / Campus',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryNavy,
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _schoolController,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.school_outlined),
                      hintText: 'National Teachers College',
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'School Email',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryNavy,
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.email_outlined),
                      hintText: 'student@ntc.edu.ph',
                    ),
                  ),
                  const SizedBox(height: 22),
                  ElevatedButton(
                    onPressed: _saveProfile,
                    child: const Text('Save Changes'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}