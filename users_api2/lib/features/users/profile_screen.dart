import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ImagePicker _picker = ImagePicker();
  final SharedPreferencesAsync _prefs = SharedPreferencesAsync();
  String? _photoPath;

  @override
  void initState() {
    super.initState();
    _loadPhoto();
  }

  Future<void> _loadPhoto() async {
    final path = await _prefs.getString('avatarPath');

    if (!mounted) return;

    setState(() {
      _photoPath = path;
    });
  }

  Future<void> _savePhoto(XFile image) async {
    final directory = await getApplicationDocumentsDirectory();
    final savedImage = await File(image.path)
        .copy('${directory.path}/avatar.jpg');

    await _prefs.setString('avatarPath', savedImage.path);

    if (!mounted) return;

    setState(() {
      _photoPath = savedImage.path;
    });
  }

  Future<void> _chooseGallery() async {
    final image = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1024,
      imageQuality: 85,
    );

    if (image == null) return;

    await _savePhoto(image);
  }

  Future<void> _takePhoto() async {
    final status = await Permission.camera.request();

    if (!mounted) return;

    if (status.isGranted) {
      final image = await _picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1024,
        imageQuality: 85,
      );

      if (image == null) return;

      await _savePhoto(image);
    } else if (status.isPermanentlyDenied) {
      _showSettingsDialog();
    } else if (status.isDenied) {
      _showMessage('Camera permission denied');
    } else if (status.isRestricted) {
      _showMessage('Camera access is restricted');
    } else {
      _showMessage('Camera permission is unavailable');
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _showSettingsDialog() async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Camera permission required'),
          content: const Text(
            'Camera access is permanently denied. '
            'Open settings to enable it.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                openAppSettings();
              },
              child: const Text('Open settings'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 65,
              backgroundImage: _photoPath != null
                  ? FileImage(File(_photoPath!))
                  : null,
              child: _photoPath == null
                  ? const Icon(Icons.person, size: 65)
                  : null,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _chooseGallery,
              icon: const Icon(Icons.photo_library),
              label: const Text('Choose photo'),
            ),
            ElevatedButton.icon(
              onPressed: _takePhoto,
              icon: const Icon(Icons.camera_alt),
              label: const Text('Take photo'),
            ),
          ],
        ),
      ),
    );
  }
}
