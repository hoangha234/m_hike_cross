import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('vi'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'M-Hike'**
  String get appTitle;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name, location...'**
  String get searchHint;

  /// No description provided for @noHikesYet.
  ///
  /// In en, this message translates to:
  /// **'No hikes yet.'**
  String get noHikesYet;

  /// No description provided for @noHikesFound.
  ///
  /// In en, this message translates to:
  /// **'No hikes found.'**
  String get noHikesFound;

  /// No description provided for @resetDatabaseTooltip.
  ///
  /// In en, this message translates to:
  /// **'Reset Database'**
  String get resetDatabaseTooltip;

  /// No description provided for @addHikeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add new hike'**
  String get addHikeTooltip;

  /// No description provided for @observations.
  ///
  /// In en, this message translates to:
  /// **'Observations'**
  String get observations;

  /// No description provided for @observationDeleted.
  ///
  /// In en, this message translates to:
  /// **'Observation deleted.'**
  String get observationDeleted;

  /// No description provided for @observationUpdated.
  ///
  /// In en, this message translates to:
  /// **'Observation updated.'**
  String get observationUpdated;

  /// No description provided for @noObservationsYet.
  ///
  /// In en, this message translates to:
  /// **'No observations yet.'**
  String get noObservationsYet;

  /// No description provided for @addObservation.
  ///
  /// In en, this message translates to:
  /// **'Add Observation'**
  String get addObservation;

  /// No description provided for @observation.
  ///
  /// In en, this message translates to:
  /// **'Observation'**
  String get observation;

  /// No description provided for @addNewObservation.
  ///
  /// In en, this message translates to:
  /// **'Add New Observation'**
  String get addNewObservation;

  /// No description provided for @observationExample.
  ///
  /// In en, this message translates to:
  /// **'*Observation (e.g., Saw a deer)'**
  String get observationExample;

  /// No description provided for @observationEmptyError.
  ///
  /// In en, this message translates to:
  /// **'Observation cannot be empty'**
  String get observationEmptyError;

  /// No description provided for @timeOfObservation.
  ///
  /// In en, this message translates to:
  /// **'*Time of observation'**
  String get timeOfObservation;

  /// No description provided for @additionalNotes.
  ///
  /// In en, this message translates to:
  /// **'Additional Notes (Optional)'**
  String get additionalNotes;

  /// No description provided for @saveObservation.
  ///
  /// In en, this message translates to:
  /// **'SAVE OBSERVATION'**
  String get saveObservation;

  /// No description provided for @observationDetails.
  ///
  /// In en, this message translates to:
  /// **'Observation Details'**
  String get observationDetails;

  /// No description provided for @confirmDelete.
  ///
  /// In en, this message translates to:
  /// **'Confirm Delete'**
  String get confirmDelete;

  /// No description provided for @confirmDeleteObservation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this observation: \"{observationName}\"?'**
  String confirmDeleteObservation(Object observationName);

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @observationLabel.
  ///
  /// In en, this message translates to:
  /// **'Observation:'**
  String get observationLabel;

  /// No description provided for @timeLabel.
  ///
  /// In en, this message translates to:
  /// **'Time:'**
  String get timeLabel;

  /// No description provided for @notesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes:'**
  String get notesLabel;

  /// No description provided for @noNotes.
  ///
  /// In en, this message translates to:
  /// **'(None)'**
  String get noNotes;

  /// No description provided for @editObservation.
  ///
  /// In en, this message translates to:
  /// **'Edit Observation'**
  String get editObservation;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// No description provided for @addImage.
  ///
  /// In en, this message translates to:
  /// **'Add Image'**
  String get addImage;

  /// No description provided for @selectImage.
  ///
  /// In en, this message translates to:
  /// **'Select Image'**
  String get selectImage;

  /// No description provided for @imageLabel.
  ///
  /// In en, this message translates to:
  /// **'Image:'**
  String get imageLabel;

  /// No description provided for @noImage.
  ///
  /// In en, this message translates to:
  /// **'(No image)'**
  String get noImage;

  /// No description provided for @changeImage.
  ///
  /// In en, this message translates to:
  /// **'Change Image'**
  String get changeImage;

  /// No description provided for @removeImage.
  ///
  /// In en, this message translates to:
  /// **'Remove Image'**
  String get removeImage;

  /// No description provided for @addNewHike.
  ///
  /// In en, this message translates to:
  /// **'Add New Hike'**
  String get addNewHike;

  /// No description provided for @confirmAdd.
  ///
  /// In en, this message translates to:
  /// **'Confirm Add'**
  String get confirmAdd;

  /// No description provided for @confirmAddHike.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to add this hike?'**
  String get confirmAddHike;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @hikeSaved.
  ///
  /// In en, this message translates to:
  /// **'Hike saved!'**
  String get hikeSaved;

  /// No description provided for @hikeNameLabel.
  ///
  /// In en, this message translates to:
  /// **'*Hike name (e.g., Snowdon)'**
  String get hikeNameLabel;

  /// No description provided for @hikeNameEmpty.
  ///
  /// In en, this message translates to:
  /// **'Hike name cannot be empty'**
  String get hikeNameEmpty;

  /// No description provided for @locationLabel.
  ///
  /// In en, this message translates to:
  /// **'*Location (e.g., Wales)'**
  String get locationLabel;

  /// No description provided for @locationEmpty.
  ///
  /// In en, this message translates to:
  /// **'Location cannot be empty'**
  String get locationEmpty;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'*Select date:'**
  String get selectDate;

  /// No description provided for @dateEmpty.
  ///
  /// In en, this message translates to:
  /// **'Date cannot be empty'**
  String get dateEmpty;

  /// No description provided for @parkingAvailable.
  ///
  /// In en, this message translates to:
  /// **'*Parking available?'**
  String get parkingAvailable;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @lengthLabel.
  ///
  /// In en, this message translates to:
  /// **'*Length (km)'**
  String get lengthLabel;

  /// No description provided for @lengthEmpty.
  ///
  /// In en, this message translates to:
  /// **'Length cannot be empty'**
  String get lengthEmpty;

  /// No description provided for @enterValidNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid number'**
  String get enterValidNumber;

  /// No description provided for @difficultyLabel.
  ///
  /// In en, this message translates to:
  /// **'*Difficulty'**
  String get difficultyLabel;

  /// No description provided for @difficultyEmpty.
  ///
  /// In en, this message translates to:
  /// **'Difficulty cannot be empty'**
  String get difficultyEmpty;

  /// No description provided for @descriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description (Optional)'**
  String get descriptionLabel;

  /// No description provided for @weatherLabel.
  ///
  /// In en, this message translates to:
  /// **'Weather conditions (e.g., Sunny, Cloudy)'**
  String get weatherLabel;

  /// No description provided for @equipmentLabel.
  ///
  /// In en, this message translates to:
  /// **'Equipment (e.g., Water, Jacket, Map)'**
  String get equipmentLabel;

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'CONTINUE'**
  String get continueButton;

  /// No description provided for @confirmDeleteHike.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete the hike \"{hikeName}\"?'**
  String confirmDeleteHike(Object hikeName);

  /// No description provided for @hikeName.
  ///
  /// In en, this message translates to:
  /// **'Hike name:'**
  String get hikeName;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location:'**
  String get location;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date:'**
  String get date;

  /// No description provided for @parking.
  ///
  /// In en, this message translates to:
  /// **'Parking:'**
  String get parking;

  /// No description provided for @length.
  ///
  /// In en, this message translates to:
  /// **'Length:'**
  String get length;

  /// No description provided for @difficulty.
  ///
  /// In en, this message translates to:
  /// **'Difficulty:'**
  String get difficulty;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description:'**
  String get description;

  /// No description provided for @weather.
  ///
  /// In en, this message translates to:
  /// **'Weather:'**
  String get weather;

  /// No description provided for @equipment.
  ///
  /// In en, this message translates to:
  /// **'Equipment:'**
  String get equipment;

  /// No description provided for @observationsColon.
  ///
  /// In en, this message translates to:
  /// **'Observations:'**
  String get observationsColon;

  /// No description provided for @viewAddObservations.
  ///
  /// In en, this message translates to:
  /// **'View & Add Observations'**
  String get viewAddObservations;

  /// No description provided for @editHike.
  ///
  /// In en, this message translates to:
  /// **'Edit Hike'**
  String get editHike;

  /// No description provided for @confirmUpdate.
  ///
  /// In en, this message translates to:
  /// **'Confirm Update'**
  String get confirmUpdate;

  /// No description provided for @confirmUpdateHike.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to save these changes?'**
  String get confirmUpdateHike;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @hikeUpdated.
  ///
  /// In en, this message translates to:
  /// **'Hike updated!'**
  String get hikeUpdated;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
