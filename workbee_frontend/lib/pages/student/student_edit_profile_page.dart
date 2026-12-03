import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:image_picker/image_picker.dart' as image_picker;
import 'package:workbee_frontend/clients/student_client.dart';
import 'package:workbee_frontend/constants/app_colors.dart';
import 'package:workbee_frontend/helpers/alert_helper.dart';
import 'package:workbee_frontend/services/token_service.dart';

/// Separate edit profile page opened from the profile page.
class StudentEditProfilePage extends StatefulWidget {
  const StudentEditProfilePage({super.key});

  @override
  State<StudentEditProfilePage> createState() => _StudentEditProfilePageState();
}

class _StudentEditProfilePageState extends State<StudentEditProfilePage> {
  final _nameController = TextEditingController();
  final _locationController = TextEditingController();
  final _collegeController = TextEditingController();
  final _courseController = TextEditingController();
  final _aboutController = TextEditingController();
  final _skillsController = TextEditingController();
  final _portfolioController = TextEditingController();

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
    _locationController.dispose();
    _collegeController.dispose();
    _courseController.dispose();
    _aboutController.dispose();
    _skillsController.dispose();
    _portfolioController.dispose();
    super.dispose();
  }

  Future<void> _loadExistingValues() async {
    final name = await TokenService.getName() ?? '';
    final location = await TokenService.getLocation() ?? '';
    final college = await TokenService.getCollegeUniversity() ?? '';
    final program = await TokenService.getProgram() ?? '';
    final semester = await TokenService.getSemester() ?? '';
    final about = await TokenService.getBio() ?? '';
    final skills = await TokenService.getSkills();
    final portfolio = await TokenService.getPortfolioUrl() ?? '';
    final profilePictureUrl = await TokenService.getProfilePictureUrl();

    if (!mounted) return;
    setState(() {
      _nameController.text = name;
      _locationController.text = location;
      _collegeController.text = college;
      _courseController.text = (program.isNotEmpty && semester.isNotEmpty)
          ? '$program · $semester'
          : (program.isNotEmpty ? program : (semester.isNotEmpty ? semester : ''));
      _aboutController.text = about;
      _skillsController.text = skills.join(', ');
      _portfolioController.text = portfolio;
      _profilePictureUrl = profilePictureUrl;
    });
  }

  bool _isValidUrl(String url) {
    final regex = RegExp(
      r'^(https?://)?([\w-]+\.)+[\w-]+(/[\w-./?%&=]*)?$',
      caseSensitive: false,
    );
    return regex.hasMatch(url);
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
    final portfolioUrl = _portfolioController.text.trim();

    if (portfolioUrl.isNotEmpty && !_isValidUrl(portfolioUrl)) {
      if (!mounted) return;
      showAlert(
        context,
        message:
            'Please enter a valid URL (e.g., example.com or https://example.com)',
        isError: true,
      );
      return;
    }

    final courseText = _courseController.text.trim();
    final courseParts = courseText.split(' · ');
    final program = courseParts.isNotEmpty ? courseParts.first : '';
    final semester = courseParts.length > 1 ? courseParts.last : '';

    final skillsList = _skillsController.text.trim().split(',')
        .where((s) => s.trim().isNotEmpty)
        .map((s) => s.trim())
        .toList();

    final data = {
      'full_name': _nameController.text.trim(),
      'location': _locationController.text.trim(),
      'college_university': _collegeController.text.trim(),
      'program': program,
      'semester': semester,
      'bio': _aboutController.text.trim(),
      'skills': skillsList,
      'portfolio_url': portfolioUrl,
    };

    setState(() => _isSaving = true);

    Map<String, dynamic> result;
    if (_pickedImage != null) {
      result = await StudentClient.updateProfileWithImage(
        _pickedImage!,
        fields: data,
      );
    } else {
      result = await StudentClient.updateProfile(data);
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
      collegeUniversity: _collegeController.text.trim(),
      program: program,
      semester: semester,
      bio: _aboutController.text.trim(),
      skills: skillsList,
      portfolioUrl: portfolioUrl,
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
                    'Personal Info',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.darkText,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildTextField(
                    controller: _nameController,
                    label: 'Full name',
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _locationController,
                    label: 'Location',
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _collegeController,
                    label: 'College / University',
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _courseController,
                    label: 'Course · Semester',
                    hint: 'e.g. Computer Science · 5th',
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'About & Skills',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.darkText,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildTextField(
                    controller: _aboutController,
                    label: 'About me',
                    maxLines: 3,
                    hint: 'Tell us a bit about yourself',
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _skillsController,
                    label: 'Skills',
                    hint: 'e.g. Flutter, UI Design, Python',
                    helperText: 'Separate multiple skills with commas',
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _portfolioController,
                    label: 'Portfolio link',
                    hint: 'https://your-portfolio.com',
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
    String? helperText,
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
            helperText: helperText,
            helperStyle: const TextStyle(
              fontSize: 11,
              color: AppColors.hintText,
            ),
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
    final initials = name.isNotEmpty ? name[0].toUpperCase() : 'A';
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
