import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:image_picker/image_picker.dart' as image_picker;
import 'package:workbee_frontend/clients/business_client.dart';
import 'package:workbee_frontend/constants/app_colors.dart';
import 'package:workbee_frontend/helpers/alert_helper.dart';
import 'package:workbee_frontend/services/token_service.dart';

/// Separate edit profile page opened from the business profile page.
class BusinessEditProfilePage extends StatefulWidget {
  const BusinessEditProfilePage({super.key});

  @override
  State<BusinessEditProfilePage> createState() => _BusinessEditProfilePageState();
}

class _BusinessEditProfilePageState extends State<BusinessEditProfilePage> {
  final _nameController = TextEditingController();
  final _categoryController = TextEditingController();
  final _aboutController = TextEditingController();
  final _locationController = TextEditingController();

  bool _isSaving = false;
  File? _pickedImage;
  String? _profilePictureUrl;

  @override
  void initState() {
    super.initState();
    _loadExistingValues();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _categoryController.dispose();
    _aboutController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  Future<void> _loadExistingValues() async {
    final profile = await BusinessClient.getProfile();
    final name = await TokenService.getName() ??
        (profile['full_name'] as String?) ??
        '';
    final category = (profile['business_type'] as String?) ?? '';
    final about = (profile['about'] as String?) ?? '';
    final location = await TokenService.getLocation() ??
        (profile['location'] as String?) ??
        '';
    final profilePictureUrl = (profile['profile_picture'] as String?) ??
        await TokenService.getProfilePictureUrl();

    if (!mounted) return;
    setState(() {
      _nameController.text = name;
      _categoryController.text = category;
      _aboutController.text = about;
      _locationController.text = location;
      _profilePictureUrl = profilePictureUrl;
    });
  }

  Future<void> _pickImage() async {
    final picker = image_picker.ImagePicker();
    final picked = await picker.pickImage(
      source: image_picker.ImageSource.gallery,
      imageQuality: 85,
      maxWidth: 1600,
    );
    if (!mounted) return;
    if (picked != null) {
      setState(() => _pickedImage = File(picked.path));
    }
  }

  Future<void> _saveProfile() async {
    final data = {
      'full_name': _nameController.text.trim(),
      'business_type': _categoryController.text.trim(),
      'about': _aboutController.text.trim(),
      'location': _locationController.text.trim(),
    };

    setState(() => _isSaving = true);

    Map<String, dynamic> result;
    if (_pickedImage != null) {
      result = await BusinessClient.updateProfileWithImage(
        _pickedImage!,
        fields: data,
      );
    } else {
      result = await BusinessClient.updateProfile(data);
    }

    if (!mounted) return;

    if (result.containsKey('error')) {
      setState(() => _isSaving = false);
      showAlert(
        context,
        message: result['error'] as String? ?? 'Save failed',
        isError: true,
      );
      return;
    }

    final newProfilePictureUrl = result['profile_picture'] as String?;
    await TokenService.updateProfile(
      name: _nameController.text.trim(),
      location: _locationController.text.trim(),
      profilePictureUrl: newProfilePictureUrl,
    );

    if (!mounted) return;
    setState(() {
      _isSaving = false;
      _profilePictureUrl = newProfilePictureUrl;
      _pickedImage = null;
    });
    showAlert(context, message: 'Profile saved');
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.darkText),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Edit Profile',
          style: TextStyle(
            color: AppColors.darkText,
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildAvatarSection(),
                  const SizedBox(height: 24),
                  const Text(
                    'Business Info',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.darkText,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildTextField(
                    controller: _nameController,
                    label: 'Business Name',
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _categoryController,
                    label: 'Category',
                    hint: 'e.g. Restaurant, Design Agency',
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _locationController,
                    label: 'Location',
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'About',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.darkText,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildTextField(
                    controller: _aboutController,
                    label: 'About the business',
                    maxLines: 3,
                    hint: 'Tell us about your business',
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _isSaving ? null : _saveProfile,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryBlue,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: _isSaving
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Text(
                              'Save Changes',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    String? hint,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.labelRegister,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: AppColors.inputFill,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.primaryBlue),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAvatarSection() {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: AppColors.softBlueBg,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.borderColor),
              ),
              child: ClipOval(child: _buildAvatar()),
            ),
            Positioned(
              right: -4,
              bottom: -4,
              child: Container(
                decoration: const BoxDecoration(
                  color: AppColors.primaryBlue,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: const Icon(
                    Icons.camera_alt,
                    color: Colors.white,
                    size: 20,
                  ),
                  onPressed: _isSaving ? null : _pickImage,
                  padding: const EdgeInsets.all(8),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'Change photo',
          style: TextStyle(
            fontSize: 12,
            color: AppColors.primaryBlue,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildAvatar() {
    if (_pickedImage != null) {
      return Image.file(
        _pickedImage!,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
      );
    }
    final url = _profilePictureUrl;
    if (url != null && url.isNotEmpty) {
      return CachedNetworkImage(
        imageUrl: url,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        placeholder: (context, _) => Container(
          color: AppColors.softBlueBg,
        ),
        errorWidget: (context, _, __) => _buildInitials(),
      );
    }
    return _buildInitials();
  }

  Widget _buildInitials() {
    final name = _nameController.text.trim();
    final initials = name.isNotEmpty ? name[0].toUpperCase() : 'B';
    return Center(
      child: Text(
        initials,
        style: TextStyle(
          fontSize: 34,
          fontWeight: FontWeight.w800,
          color: AppColors.primaryBlue,
        ),
      ),
    );
  }
}
