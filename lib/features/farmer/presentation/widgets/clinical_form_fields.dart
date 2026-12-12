import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../l10n/app_localizations.dart';

class ClinicalFormFields extends StatelessWidget {
  final String animalType;
  final String fever;
  final String appetite;
  final String lesions;
  final TextEditingController locationController;
  final TextEditingController notesController;
  final FocusNode notesFocusNode;
  final XFile? selectedImage;
  final Uint8List? selectedImageBytes;
  final ValueChanged<String> onAnimalTypeChanged;
  final ValueChanged<String> onFeverChanged;
  final ValueChanged<String> onAppetiteChanged;
  final ValueChanged<String> onLesionsChanged;
  final VoidCallback onPickImage;
  final VoidCallback onRemoveImage;

  const ClinicalFormFields({
    super.key,
    required this.animalType,
    required this.fever,
    required this.appetite,
    required this.lesions,
    required this.locationController,
    required this.notesController,
    required this.notesFocusNode,
    required this.selectedImage,
    required this.selectedImageBytes,
    required this.onAnimalTypeChanged,
    required this.onFeverChanged,
    required this.onAppetiteChanged,
    required this.onLesionsChanged,
    required this.onPickImage,
    required this.onRemoveImage,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildDropdown(
          animalType,
          const ['Cattle', 'Buffalo', 'Goat', 'Sheep'],
          (v) => onAnimalTypeChanged(v!),
          label: l10n.animalType,
        ),
        const SizedBox(height: 14),
        _buildGlassTextField(controller: locationController, labelText: l10n.location),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _buildDropdown(
                fever,
                const ['High', 'Medium', 'Low', 'None'],
                (v) => onFeverChanged(v!),
                label: l10n.fever,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildDropdown(
                appetite,
                const ['Normal', 'Low', 'Very Low', 'Not Eating'],
                (v) => onAppetiteChanged(v!),
                label: l10n.appetite,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildDropdown(
                lesions,
                const ['Skin', 'Udder', 'Eyes', 'Legs', 'Mouth', 'None'],
                (v) => onLesionsChanged(v!),
                label: l10n.lesions,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        _buildGlassTextField(
          controller: notesController,
          focusNode: notesFocusNode,
          labelText: l10n.additionalNotes,
          maxLines: 2,
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            OutlinedButton.icon(
              onPressed: onPickImage,
              icon: const Icon(Icons.add_a_photo, size: 18),
              label: Text(l10n.attachPhoto),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF2563EB),
                backgroundColor: Colors.white.withValues(alpha: 0.65),
                side: BorderSide(color: const Color(0xFF2563EB).withValues(alpha: 0.4)),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
            ),
            const SizedBox(width: 12),
            if (selectedImage != null)
              Stack(
                alignment: Alignment.topRight,
                children: [
                  Container(
                    height: 56,
                    width: 56,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFF2563EB).withValues(alpha: 0.3)),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: kIsWeb && selectedImageBytes != null
                          ? Image.memory(selectedImageBytes!, fit: BoxFit.cover)
                          : Image.file(File(selectedImage!.path), fit: BoxFit.cover),
                    ),
                  ),
                  GestureDetector(
                    onTap: onRemoveImage,
                    child: Container(
                      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                      child: const Icon(Icons.cancel, color: Colors.red, size: 18),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildDropdown(
    String value,
    List<String> items,
    ValueChanged<String?> onChanged, {
    required String label,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.black87)),
        const SizedBox(height: 6),
        Container(
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.45),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white.withValues(alpha: 0.5)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              isDense: true,
              dropdownColor: Colors.white.withValues(alpha: 0.98),
              icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black54, size: 18),
              style: const TextStyle(color: Colors.black87, fontSize: 14, fontWeight: FontWeight.w500),
              items: items.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGlassTextField({
    required TextEditingController controller,
    required String labelText,
    FocusNode? focusNode,
    int maxLines = 1,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: 0.5)),
      ),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        maxLines: maxLines,
        style: const TextStyle(color: Colors.black87, fontSize: 14),
        decoration: InputDecoration(
          labelText: labelText,
          alignLabelWithHint: maxLines > 1,
          labelStyle: const TextStyle(color: Colors.black54, fontSize: 13),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          filled: false,
        ),
      ),
    );
  }
}
