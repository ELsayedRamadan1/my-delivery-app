// lib/features/seller/presentation/pages/my_profile_page.dart

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/utils/validators.dart';
import '../../../../features/auth/domain/entities/user_entity.dart';

class MyProfilePage extends StatefulWidget {
  final UserEntity user;
  final VoidCallback onSaved;

  const MyProfilePage({super.key, required this.user, required this.onSaved});

  @override
  State<MyProfilePage> createState() => _MyProfilePageState();
}

class _MyProfilePageState extends State<MyProfilePage> {
  File? _imageFile;
  bool _editingUsername = false;
  bool _editingPhone = false;
  bool _editingPassword = false;

  final _usernameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _currentPassCtrl = TextEditingController();
  final _newPassCtrl = TextEditingController();
  final _confirmPassCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _usernameCtrl.text = widget.user.name;
    _phoneCtrl.text = widget.user.phone;
  }

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _phoneCtrl.dispose();
    _currentPassCtrl.dispose();
    _newPassCtrl.dispose();
    _confirmPassCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (file != null) setState(() => _imageFile = File(file.path));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          AppStrings.myProfile,
          style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Profile image
            GestureDetector(
              onTap: _pickImage,
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 65,
                    backgroundColor: AppColors.primary,
                    backgroundImage: _imageFile != null ? FileImage(_imageFile!) : null,
                    child: _imageFile == null
                        ? const Icon(Icons.person, color: AppColors.white, size: 60)
                        : null,
                  ),
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: AppColors.accent,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.camera_alt, color: AppColors.white, size: 18),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(AppStrings.changeImage,
                style: const TextStyle(color: AppColors.grey, fontSize: 14)),

            const SizedBox(height: 32),

            // Username section
            _ProfileSection(
              title: AppStrings.username,
              value: widget.user.name,
              isEditing: _editingUsername,
              onEditTap: () => setState(() => _editingUsername = !_editingUsername),
              editWidget: _editingUsername
                  ? Column(
                      children: [
                        AppTextField(
                          hint: 'Enter new username',
                          controller: _usernameCtrl,
                          validator: Validators.validateRequired,
                        ),
                        const SizedBox(height: 12),
                        AppButton(
                          label: AppStrings.save,
                          height: 44,
                          fontSize: 16,
                          onTap: () => setState(() => _editingUsername = false),
                        ),
                      ],
                    )
                  : null,
            ),

            const Divider(height: 32),

            // Email (read only)
            _InfoRow(
              title: AppStrings.email,
              value: widget.user.email,
            ),

            const Divider(height: 32),

            // Phone section
            _ProfileSection(
              title: AppStrings.phoneNumber,
              value: widget.user.phone,
              isEditing: _editingPhone,
              onEditTap: () => setState(() => _editingPhone = !_editingPhone),
              editWidget: _editingPhone
                  ? Column(
                      children: [
                        AppTextField(
                          hint: 'Enter new phone number',
                          keyboardType: TextInputType.phone,
                          controller: _phoneCtrl,
                          validator: Validators.validatePhone,
                        ),
                        const SizedBox(height: 12),
                        AppButton(
                          label: AppStrings.save,
                          height: 44,
                          fontSize: 16,
                          onTap: () => setState(() => _editingPhone = false),
                        ),
                      ],
                    )
                  : null,
            ),

            const Divider(height: 32),

            // Password section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  AppStrings.password,
                  style: TextStyle(fontSize: 20, color: AppColors.primary, fontWeight: FontWeight.w600),
                ),
                IconButton(
                  onPressed: () => setState(() => _editingPassword = !_editingPassword),
                  icon: const Icon(Icons.edit, color: AppColors.primary),
                ),
              ],
            ),

            if (_editingPassword) ...[
              AppTextField(
                hint: AppStrings.enterCurrentPassword,
                isPassword: true,
                controller: _currentPassCtrl,
              ),
              const SizedBox(height: 12),
              AppTextField(
                hint: AppStrings.enterNewPassword,
                isPassword: true,
                controller: _newPassCtrl,
                validator: Validators.validatePassword,
              ),
              const SizedBox(height: 12),
              AppTextField(
                hint: AppStrings.confirmNewPassword,
                isPassword: true,
                controller: _confirmPassCtrl,
                validator: (v) => Validators.validateConfirmPassword(v, _newPassCtrl.text),
              ),
              const SizedBox(height: 16),
              AppButton(
                label: AppStrings.save,
                height: 44,
                onTap: () => setState(() => _editingPassword = false),
              ),
            ],

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class _ProfileSection extends StatelessWidget {
  final String title;
  final String value;
  final bool isEditing;
  final VoidCallback onEditTap;
  final Widget? editWidget;

  const _ProfileSection({
    required this.title,
    required this.value,
    required this.isEditing,
    required this.onEditTap,
    this.editWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
            IconButton(
              onPressed: onEditTap,
              icon: Icon(
                isEditing ? Icons.close : Icons.edit,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
        if (!isEditing)
          Text(value, style: const TextStyle(fontSize: 16, color: AppColors.darkGrey)),
        if (isEditing && editWidget != null) editWidget!,
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String title;
  final String value;

  const _InfoRow({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            color: AppColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontSize: 14, color: AppColors.darkGrey)),
      ],
    );
  }
}
