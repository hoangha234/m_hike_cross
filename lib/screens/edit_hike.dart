import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/hike.dart';
import '../../db/app_db.dart';
import '../l10n/app_localizations.dart';

class EditHikePage extends StatefulWidget {
  final Map<String, dynamic> hikeData;

  const EditHikePage({Key? key, required this.hikeData}) : super(key: key);

  @override
  State<EditHikePage> createState() => _EditHikePageState();
}

class _EditHikePageState extends State<EditHikePage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _lengthController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _weatherController = TextEditingController();
  final TextEditingController _equipmentController = TextEditingController();

  DateTime? _selectedDate;
  bool _parkingAvailable = false;
  DifficultyLevel? _selectedDifficulty;

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.hikeData['name'] ?? '';
    _locationController.text = widget.hikeData['location'] ?? '';
    _lengthController.text = widget.hikeData['length']?.toString() ?? '';
    _descriptionController.text = widget.hikeData['description'] ?? '';
    _selectedDate = DateTime.parse(widget.hikeData['date']);
    _parkingAvailable = widget.hikeData['parking_available'] == 1;
    _selectedDifficulty = DifficultyLevelExtension.fromDisplayName(widget.hikeData['difficulty']);
    _weatherController.text = widget.hikeData['weather_condition'] ?? '';
    _equipmentController.text = widget.hikeData['equipment_needed'] ?? '';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    _lengthController.dispose();
    _descriptionController.dispose();
    _weatherController.dispose();
    _equipmentController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _updateHike() async {
    if (_formKey.currentState!.validate()) {
      final updatedDataMap = {
        'id': widget.hikeData['id'],
        'name': _nameController.text,
        'location': _locationController.text,
        'date': _selectedDate!.toIso8601String().split('T')[0],
        'parking_available': _parkingAvailable ? 1 : 0,
        'length': double.parse(_lengthController.text),
        'difficulty': _selectedDifficulty!.displayName,
        'description': _descriptionController.text.isEmpty ? null : _descriptionController.text,
        'weather_condition': _weatherController.text.isEmpty ? null : _weatherController.text,
        'equipment_needed': _equipmentController.text.isEmpty ? null : _equipmentController.text,
      };

      if (!context.mounted) return;
      final l10n = AppLocalizations.of(context)!;
      final bool? isConfirmed = await showDialog(
        context: context,
        builder: (BuildContext dialogContext) {
          return AlertDialog(
            title: Text(l10n.confirmUpdate),
            content: Text(l10n.confirmUpdateHike),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: Text(l10n.cancel),
              ),
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, true),
                child: Text(l10n.save),
              ),
            ],
          );
        },
      );

      if (isConfirmed == true) {
        final updatedHike = Hike.fromMap(updatedDataMap);
        await DatabaseHelper.instance.updateHike(updatedHike);

        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.hikeUpdated)),
        );
        Navigator.pop(context, updatedDataMap);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.editHike),
        actions: const [],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: l10n.hikeNameLabel,
                  border: const OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) { return l10n.hikeNameEmpty; }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                controller: _locationController,
                decoration: InputDecoration(
                  labelText: l10n.locationLabel,
                  border: const OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) { return l10n.locationEmpty; }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),
              GestureDetector(
                onTap: () => _selectDate(context),
                child: AbsorbPointer(
                  child: TextFormField(
                    readOnly: true,
                    controller: TextEditingController(
                      text: _selectedDate == null
                          ? ''
                          : DateFormat('dd/MM/yyyy').format(_selectedDate!),
                    ),
                    decoration: InputDecoration(
                      labelText: l10n.selectDate,
                      border: const OutlineInputBorder(),
                      suffixIcon: const Icon(Icons.calendar_today),
                    ),
                    validator: (value) {
                      if (_selectedDate == null) { return l10n.dateEmpty; }
                      return null;
                    },
                  ),
                ),
              ),
              const SizedBox(height: 16.0),
              Text(l10n.parkingAvailable, style: Theme.of(context).textTheme.titleMedium),
              Row(
                children: [
                  Expanded(
                    child: RadioListTile<bool>(
                      title: Text(l10n.yes),
                      value: true,
                      groupValue: _parkingAvailable,
                      onChanged: (bool? value) { setState(() { _parkingAvailable = value!; }); },
                    ),
                  ),
                  Expanded(
                    child: RadioListTile<bool>(
                      title: Text(l10n.no),
                      value: false,
                      groupValue: _parkingAvailable,
                      onChanged: (bool? value) { setState(() { _parkingAvailable = value!; }); },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                controller: _lengthController,
                decoration: InputDecoration(
                  labelText: l10n.lengthLabel,
                  border: const OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) { return l10n.lengthEmpty; }
                  if (double.tryParse(value) == null) { return l10n.enterValidNumber; }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),
              DropdownButtonFormField<DifficultyLevel>(
                value: _selectedDifficulty,
                decoration: InputDecoration(
                  labelText: l10n.difficultyLabel,
                  border: const OutlineInputBorder(),
                ),
                items: DifficultyLevel.values.map((level) {
                  return DropdownMenuItem(
                    value: level,
                    child: Text(level.displayName),
                  );
                }).toList(),
                onChanged: (DifficultyLevel? newValue) { setState(() { _selectedDifficulty = newValue; }); },
                validator: (value) {
                  if (value == null) { return l10n.difficultyEmpty; }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                controller: _descriptionController,
                decoration: InputDecoration(
                  labelText: l10n.descriptionLabel,
                  border: const OutlineInputBorder(),
                ),
                maxLines: 3,
                keyboardType: TextInputType.multiline,
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                controller: _weatherController,
                decoration: InputDecoration(
                  labelText: l10n.weatherLabel,
                  border: const OutlineInputBorder(),
                ),
                keyboardType: TextInputType.text,
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                controller: _equipmentController,
                decoration: InputDecoration(
                  labelText: l10n.equipmentLabel,
                  border: const OutlineInputBorder(),
                ),
                keyboardType: TextInputType.text,
              ),
              const SizedBox(height: 24.0),
              ElevatedButton(
                onPressed: _updateHike,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
                child: Text(
                  l10n.continueButton,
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
