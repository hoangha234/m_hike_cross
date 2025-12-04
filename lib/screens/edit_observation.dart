import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import '../l10n/app_localizations.dart';
import '../models/observation.dart';
import '../db/app_db.dart';

class EditObservationPage extends StatefulWidget {
  final Observation observation;

  const EditObservationPage({Key? key, required this.observation}) : super(key: key);

  @override
  State<EditObservationPage> createState() => _EditObservationPageState();
}

class _EditObservationPageState extends State<EditObservationPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _observationController;
  late TextEditingController _commentsController;
  late DateTime _selectedTime;
  final ImagePicker _picker = ImagePicker();

  String? _currentImagePath;
  XFile? _newSelectedImage;
  bool _imageRemoved = false;

  @override
  void initState() {
    super.initState();
    _observationController = TextEditingController(text: widget.observation.observation);
    _commentsController = TextEditingController(text: widget.observation.comments);
    _selectedTime = widget.observation.time;
    _currentImagePath = widget.observation.imagePath;
  }

  @override
  void dispose() {
    _observationController.dispose();
    _commentsController.dispose();
    super.dispose();
  }

  Future<void> _selectDateTime(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedTime,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null && context.mounted) {
      final TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(_selectedTime),
      );

      if (pickedTime != null) {
        setState(() {
          _selectedTime = DateTime(
            pickedDate.year,
            pickedDate.month,
            pickedDate.day,
            pickedTime.hour,
            pickedTime.minute,
          );
        });
      }
    }
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (image != null) {
        setState(() {
          _newSelectedImage = image;
          _imageRemoved = false;
        });
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error picking image: $e')),
      );
    }
  }

  Future<String?> _saveImagePermanently(XFile image) async {
    try {
      final Directory appDir = await getApplicationDocumentsDirectory();
      final String imagePath = path.join(
        appDir.path,
        'observations',
        '${DateTime.now().millisecondsSinceEpoch}_${path.basename(image.path)}',
      );

      final Directory imageDir = Directory(path.dirname(imagePath));
      if (!await imageDir.exists()) {
        await imageDir.create(recursive: true);
      }

      final File newImage = await File(image.path).copy(imagePath);
      return newImage.path;
    } catch (e) {
      return null;
    }
  }

  void _removeImage() {
    setState(() {
      _imageRemoved = true;
      _newSelectedImage = null;
    });
  }

  Future<void> _updateObservation() async {
    if (_formKey.currentState!.validate()) {
      String? finalImagePath;

      if (_imageRemoved) {
        // Delete old image if exists
        if (_currentImagePath != null) {
          try {
            final file = File(_currentImagePath!);
            if (await file.exists()) {
              await file.delete();
            }
          } catch (e) {
            // Ignore deletion errors
          }
        }
        finalImagePath = null;
      } else if (_newSelectedImage != null) {
        // Delete old image and save new one
        if (_currentImagePath != null) {
          try {
            final file = File(_currentImagePath!);
            if (await file.exists()) {
              await file.delete();
            }
          } catch (e) {
            // Ignore deletion errors
          }
        }
        finalImagePath = await _saveImagePermanently(_newSelectedImage!);
      } else {
        // Keep existing image
        finalImagePath = _currentImagePath;
      }

      final updatedObservation = Observation(
        id: widget.observation.id,
        hikeId: widget.observation.hikeId,
        observation: _observationController.text,
        time: _selectedTime,
        comments: _commentsController.text.isEmpty ? null : _commentsController.text,
        imagePath: finalImagePath,
      );

      await DatabaseHelper.instance.updateObservation(updatedObservation);

      if (context.mounted) {
        Navigator.pop(context, updatedObservation);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.editObservation),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _observationController,
                decoration: InputDecoration(
                  labelText: l10n.observationExample,
                  border: const OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return l10n.observationEmptyError;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),
              GestureDetector(
                onTap: () => _selectDateTime(context),
                child: AbsorbPointer(
                  child: TextFormField(
                    readOnly: true,
                    controller: TextEditingController(
                      text: DateFormat('dd/MM/yyyy HH:mm').format(_selectedTime),
                    ),
                    decoration: InputDecoration(
                      labelText: l10n.timeOfObservation,
                      border: const OutlineInputBorder(),
                      suffixIcon: const Icon(Icons.calendar_today),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                controller: _commentsController,
                decoration: InputDecoration(
                  labelText: l10n.additionalNotes,
                  border: const OutlineInputBorder(),
                ),
                maxLines: 3,
                keyboardType: TextInputType.multiline,
              ),
              const SizedBox(height: 16.0),
              // Image Section
              Text(
                l10n.imageLabel,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8.0),
              if (_newSelectedImage != null)
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.file(
                        File(_newSelectedImage!.path),
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: IconButton(
                        icon: const Icon(Icons.close, color: Colors.white),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.black54,
                        ),
                        onPressed: () {
                          setState(() {
                            _newSelectedImage = null;
                          });
                        },
                      ),
                    ),
                  ],
                )
              else if (_currentImagePath != null && !_imageRemoved)
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.file(
                        File(_currentImagePath!),
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.white),
                            style: IconButton.styleFrom(
                              backgroundColor: Colors.black54,
                            ),
                            onPressed: _pickImage,
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.white),
                            style: IconButton.styleFrom(
                              backgroundColor: Colors.black54,
                            ),
                            onPressed: _removeImage,
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              else
                OutlinedButton.icon(
                  onPressed: _pickImage,
                  icon: const Icon(Icons.add_photo_alternate),
                  label: Text(l10n.selectImage),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                  ),
                ),
              const SizedBox(height: 24.0),
              ElevatedButton(
                onPressed: _updateObservation,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                ),
                child: Text(
                  l10n.saveChanges,
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

