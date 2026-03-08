import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

import '../l10n/app_strings.dart';
import '../models/festival_preset.dart';
import '../services/generate_service.dart';
import '../widgets/skeleton_loader.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key, required this.languageNotifier});

  final AppLanguageNotifier languageNotifier;

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  final _formKey = GlobalKey<FormState>();
  final _brandController = TextEditingController();
  final _service = GenerateService();

  FestivalPreset? _selectedFestival;
  XFile? _selectedImage;
  bool _isUploading = false;
  bool _isGenerating = false;
  String? _optimisticStatus;
  GenerateResponse? _result;

  @override
  void dispose() {
    _brandController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image == null) return;

    final cropped = await ImageCropper().cropImage(
      sourcePath: image.path,
      uiSettings: [
        AndroidUiSettings(toolbarTitle: 'Crop Product'),
        IOSUiSettings(title: 'Crop Product'),
      ],
    );

    if (cropped != null) {
      setState(() {
        _selectedImage = XFile(cropped.path);
      });
    }
  }

  Future<void> _generate(AppLanguage language) async {
    if (!_formKey.currentState!.validate() ||
        _selectedFestival == null ||
        _selectedImage == null) {
      return;
    }

    setState(() {
      _isUploading = true;
      _optimisticStatus = AppStrings.t(language, 'uploading');
      _result = GenerateResponse(
        imageUrl: _selectedImage!.path,
        prompt: 'Preparing preview...',
      );
    });

    await Future.delayed(const Duration(milliseconds: 500));

    setState(() {
      _isUploading = false;
      _isGenerating = true;
      _optimisticStatus = AppStrings.t(language, 'processing');
    });

    final response = await _service.generate(
      GenerateRequest(
        brandName: _brandController.text,
        festival: _selectedFestival!.label,
        imagePath: _selectedImage!.path,
      ),
    );

    if (!mounted) return;

    setState(() {
      _isGenerating = false;
      _optimisticStatus = null;
      _result = response;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppLanguage>(
      valueListenable: widget.languageNotifier,
      builder: (context, language, _) {
        return Scaffold(
          appBar: AppBar(title: Text(AppStrings.t(language, 'upload'))),
          body: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                TextFormField(
                  controller: _brandController,
                  decoration: InputDecoration(
                    labelText: AppStrings.t(language, 'brandName'),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return AppStrings.t(language, 'brandName');
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<FestivalPreset>(
                  value: _selectedFestival,
                  decoration: InputDecoration(
                    labelText: AppStrings.t(language, 'festival'),
                  ),
                  hint: Text(AppStrings.t(language, 'selectFestival')),
                  items: FestivalPreset.values
                      .map(
                        (festival) => DropdownMenuItem(
                          value: festival,
                          child: Text(festival.label),
                        ),
                      )
                      .toList(),
                  onChanged: (value) => setState(() => _selectedFestival = value),
                ),
                const SizedBox(height: 16),
                OutlinedButton(
                  onPressed: _pickImage,
                  child: Text(AppStrings.t(language, 'pickImage')),
                ),
                if (_selectedImage != null) ...[
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.file(
                      File(_selectedImage!.path),
                      height: 180,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: _isUploading || _isGenerating
                      ? null
                      : () => _generate(language),
                  child: Text(AppStrings.t(language, 'generate')),
                ),
                const SizedBox(height: 20),
                Text(
                  AppStrings.t(language, 'result'),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: _isUploading || _isGenerating
                      ? Column(
                          key: const ValueKey('loading'),
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SkeletonLoader(height: 180),
                            const SizedBox(height: 12),
                            const SkeletonLoader(height: 16, width: 220),
                            const SizedBox(height: 8),
                            Text(_optimisticStatus ?? ''),
                          ],
                        )
                      : _result != null
                      ? Column(
                          key: const ValueKey('result'),
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image.file(
                                File(_result!.imageUrl),
                                height: 180,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(_result!.prompt),
                          ],
                        )
                      : Text(
                          key: const ValueKey('empty'),
                          AppStrings.t(language, 'emptyState'),
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
