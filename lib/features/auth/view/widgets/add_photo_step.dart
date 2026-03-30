import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../../../../repositories/auth_repository.dart';
import '../../../../ui/constants/app_colors.dart';
import '../../../../utils/extensions/context_extension.dart';

class AddPhotoStep extends StatefulWidget {
  const AddPhotoStep({super.key, required this.onComplete});
  final VoidCallback onComplete;

  @override
  State<AddPhotoStep> createState() => AddPhotoStepState();
}

class AddPhotoStepState extends State<AddPhotoStep> {
  final _authRepository = AuthRepository();
  final _picker = ImagePicker();
  File? _imageFile;

  @override
  void initState() {
    super.initState();
    final savedPath = _authRepository.userPhotoPath;
    if (savedPath != null) {
      _imageFile = File(savedPath);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 217,
          height: 217,
          clipBehavior: .hardEdge,
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: .circle,
          ),
          child: _imageFile != null
              ? Image.file(_imageFile!, fit: .cover)
              : const Stack(
                alignment: .center,
                children: [
                  Positioned(
                    bottom: -50,
                    child: Icon(Icons.person, size: 250, color: Color(0xFF3D4434)),
                  ),
                ],
              ),
        ),
        const SizedBox(height: 27),
        TextButton(
          onPressed: _onPickImage,
          child: Text(
            _imageFile == null ? 'Добавить фото' : 'Изменить',
            style: context.textTheme.labelLarge,
          ),
        ),
      ],
    );
  }

  Future<void> submitPhoto() async {
    if (_imageFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Пожалуйста, добавьте фото профиля')),
      );
      return;
    }
    widget.onComplete();
  }

  Future<void> _onPickImage() async {
    final ImageSource? source = await showModalBottomSheet<ImageSource>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Text(
                'Выберите источник',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Камера'),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Галерея'),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );

    if (source == null) return;

    final XFile? pickedFile = await _picker.pickImage(source: source);
    if (pickedFile == null) return;

    final CroppedFile? croppedFile = await ImageCropper().cropImage(
      sourcePath: pickedFile.path,
      aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: '',
          toolbarColor: Colors.white,
          toolbarWidgetColor: Colors.black,
          backgroundColor: Colors.white,
          activeControlsWidgetColor: AppColors.primaryColor,
          showCropGrid: true,
          lockAspectRatio: true,
          hideBottomControls: true,
          initAspectRatio: CropAspectRatioPreset.square,
        ),
        IOSUiSettings(
          doneButtonTitle: 'Готово',
          cancelButtonTitle: 'Отменить',
          aspectRatioPickerButtonHidden: true,
          aspectRatioLockEnabled: true,
          showActivitySheetOnDone: false,
        ),
      ],
    );

    if (croppedFile == null) return;

    final directory = await getApplicationDocumentsDirectory();
    final String fileName = '${const Uuid().v4()}.jpg';
    final File finalFile = await File(croppedFile.path).copy('${directory.path}/$fileName');

    await _authRepository.savePhotoPath(finalFile.path);

    setState(() => _imageFile = finalFile);
  }
}