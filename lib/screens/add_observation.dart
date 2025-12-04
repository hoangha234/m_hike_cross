// lib/screens/add_observation_page.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:intl/intl.dart';
import '../l10n/app_localizations.dart';
import '../../models/observation.dart';
import '../db/app_db.dart';


class AddObservationPage extends StatefulWidget {
  final int hikeId; // Bắt buộc phải biết đang thêm cho Hike nào

  const AddObservationPage({Key? key, required this.hikeId}) : super(key: key);

  @override
  State<AddObservationPage> createState() => _AddObservationPageState();
}

class _AddObservationPageState extends State<AddObservationPage> {
  final _formKey = GlobalKey<FormState>();
  final _observationController = TextEditingController();
  final _commentsController = TextEditingController();

  // Yêu cầu (c): Mặc định là ngày giờ hiện tại
  final ImagePicker _picker = ImagePicker();
  DateTime _selectedDateTime = DateTime.now();
  XFile? _selectedImage;

  @override
  void dispose() {
    _observationController.dispose();
    _commentsController.dispose();
    super.dispose();
  }

  // Hàm chọn cả Ngày và Giờ (Unchanged)
  Future<void> _selectDateTime(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDateTime,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null && context.mounted) {
      final TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(_selectedDateTime),
      );

      if (pickedTime != null) {
        setState(() {
          _selectedDateTime = DateTime(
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

  // Hàm chọn ảnh từ thư viện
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
          _selectedImage = image;
        });
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error picking image: $e')),
      );
    }
  }

  // Hàm lưu ảnh vào thư mục ứng dụng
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

  // --- EDIT: This function is now async and saves to the DB ---
  void _saveObservation() async { // <-- Add 'async'
    if (_formKey.currentState!.validate()) {
      // Save image if selected
      String? savedImagePath;
      if (_selectedImage != null) {
        savedImagePath = await _saveImagePermanently(_selectedImage!);
      }

      final newObservation = Observation(
        id: null, // ID will be set by the database
        hikeId: widget.hikeId,
        observation: _observationController.text,
        time: _selectedDateTime,
        comments: _commentsController.text.isEmpty ? null : _commentsController.text,
        imagePath: savedImagePath,
      );

      // --- EDIT: Save to SQLite ---
      // Call the insert function, which returns the new ID
      final newId = await DatabaseHelper.instance.insertObservation(newObservation);

      // Create a new object with the ID from the database
      // This is safer than trying to modify the 'final' id field
      final observationWithId = Observation(
        id: newId,
        hikeId: newObservation.hikeId,
        observation: newObservation.observation,
        time: newObservation.time,
        comments: newObservation.comments,
        imagePath: savedImagePath,
      );
      // --- END EDIT ---

      if (!context.mounted) return; // Check context after await

      // Trả về Observation mới (có ID) cho màn hình List
      Navigator.pop(context, observationWithId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.addNewObservation),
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
                      text: DateFormat('dd/MM/yyyy HH:mm').format(_selectedDateTime),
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
              // Image Picker Section
              Text(
                l10n.addImage,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8.0),
              if (_selectedImage != null)
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.file(
                        File(_selectedImage!.path),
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
                            _selectedImage = null;
                          });
                        },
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
                onPressed: _saveObservation,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                ),
                child: Text(
                  l10n.saveObservation,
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