// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'M-Hike';

  @override
  String get settings => 'Settings';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get language => 'Language';

  @override
  String get searchHint => 'Search by name, location...';

  @override
  String get noHikesYet => 'No hikes yet.';

  @override
  String get noHikesFound => 'No hikes found.';

  @override
  String get resetDatabaseTooltip => 'Reset Database';

  @override
  String get addHikeTooltip => 'Add new hike';

  @override
  String get observations => 'Observations';

  @override
  String get observationDeleted => 'Observation deleted.';

  @override
  String get observationUpdated => 'Observation updated.';

  @override
  String get noObservationsYet => 'No observations yet.';

  @override
  String get addObservation => 'Add Observation';

  @override
  String get observation => 'Observation';

  @override
  String get addNewObservation => 'Add New Observation';

  @override
  String get observationExample => '*Observation (e.g., Saw a deer)';

  @override
  String get observationEmptyError => 'Observation cannot be empty';

  @override
  String get timeOfObservation => '*Time of observation';

  @override
  String get additionalNotes => 'Additional Notes (Optional)';

  @override
  String get saveObservation => 'SAVE OBSERVATION';

  @override
  String get observationDetails => 'Observation Details';

  @override
  String get confirmDelete => 'Confirm Delete';

  @override
  String confirmDeleteObservation(Object observationName) {
    return 'Are you sure you want to delete this observation: \"$observationName\"?';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get observationLabel => 'Observation:';

  @override
  String get timeLabel => 'Time:';

  @override
  String get notesLabel => 'Notes:';

  @override
  String get noNotes => '(None)';

  @override
  String get editObservation => 'Edit Observation';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get addImage => 'Add Image';

  @override
  String get selectImage => 'Select Image';

  @override
  String get imageLabel => 'Image:';

  @override
  String get noImage => '(No image)';

  @override
  String get changeImage => 'Change Image';

  @override
  String get removeImage => 'Remove Image';

  @override
  String get addNewHike => 'Add New Hike';

  @override
  String get confirmAdd => 'Confirm Add';

  @override
  String get confirmAddHike => 'Are you sure you want to add this hike?';

  @override
  String get add => 'Add';

  @override
  String get hikeSaved => 'Hike saved!';

  @override
  String get hikeNameLabel => '*Hike name (e.g., Snowdon)';

  @override
  String get hikeNameEmpty => 'Hike name cannot be empty';

  @override
  String get locationLabel => '*Location (e.g., Wales)';

  @override
  String get locationEmpty => 'Location cannot be empty';

  @override
  String get selectDate => '*Select date:';

  @override
  String get dateEmpty => 'Date cannot be empty';

  @override
  String get parkingAvailable => '*Parking available?';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get lengthLabel => '*Length (km)';

  @override
  String get lengthEmpty => 'Length cannot be empty';

  @override
  String get enterValidNumber => 'Please enter a valid number';

  @override
  String get difficultyLabel => '*Difficulty';

  @override
  String get difficultyEmpty => 'Difficulty cannot be empty';

  @override
  String get descriptionLabel => 'Description (Optional)';

  @override
  String get weatherLabel => 'Weather conditions (e.g., Sunny, Cloudy)';

  @override
  String get equipmentLabel => 'Equipment (e.g., Water, Jacket, Map)';

  @override
  String get continueButton => 'CONTINUE';

  @override
  String confirmDeleteHike(Object hikeName) {
    return 'Are you sure you want to delete the hike \"$hikeName\"?';
  }

  @override
  String get hikeName => 'Hike name:';

  @override
  String get location => 'Location:';

  @override
  String get date => 'Date:';

  @override
  String get parking => 'Parking:';

  @override
  String get length => 'Length:';

  @override
  String get difficulty => 'Difficulty:';

  @override
  String get description => 'Description:';

  @override
  String get weather => 'Weather:';

  @override
  String get equipment => 'Equipment:';

  @override
  String get observationsColon => 'Observations:';

  @override
  String get viewAddObservations => 'View & Add Observations';

  @override
  String get editHike => 'Edit Hike';

  @override
  String get confirmUpdate => 'Confirm Update';

  @override
  String get confirmUpdateHike =>
      'Are you sure you want to save these changes?';

  @override
  String get save => 'Save';

  @override
  String get hikeUpdated => 'Hike updated!';
}
