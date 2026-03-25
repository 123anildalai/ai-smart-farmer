// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Oriya (`or`).
class AppLocalizationsOr extends AppLocalizations {
  AppLocalizationsOr([String locale = 'or']) : super(locale);

  @override
  String get appTitle => 'କୃଷକ ସହାୟକ';

  @override
  String get takePhoto => 'ଫଟୋ ନିଅନ୍ତୁ';

  @override
  String get chooseGallery => 'ଗ୍ୟାଲେରୀରୁ ବାଛନ୍ତୁ';

  @override
  String get analyzing => 'ଆପଣଙ୍କ ଗଛର ବିଶ୍ଳେଷଣ ହେଉଛି...';

  @override
  String get takePlantPhoto => 'ଆପଣଙ୍କ ଗଛର ଫଟୋ ନିଅନ୍ତୁ';

  @override
  String get analysisResult => 'ବିଶ୍ଳେଷଣ ଫଳ';

  @override
  String get confidenceLabel => 'ଭରସା';

  @override
  String get waterLabel => 'ପାଣି';

  @override
  String get sunlightLabel => 'ସୂର୍ଯ୍ୟାଲୋକ';

  @override
  String get growsInLabel => 'ବୃଦ୍ଧି ସମୟ';

  @override
  String get daysLabel => 'ଦିନ';

  @override
  String get healthy => 'ଗଛ ସ୍ୱସ୍ଥ ଅଛି';

  @override
  String get severityLabel => 'ତୀବ୍ରତା';

  @override
  String get treatmentLabel => 'ଚିକିତ୍ସା';

  @override
  String get readAloud => 'ଫଳାଫଳ ଶୁଣାନ୍ତୁ';

  @override
  String speechPlant(Object plantName) {
    return 'ଆପଣଙ୍କ ଗଛ $plantName।';
  }

  @override
  String speechConfidence(Object confidence) {
    return 'ଭରସା $confidence ଶତଂଶ।';
  }

  @override
  String get speechHealthy => 'ଗଛଟି ସ୍ୱସ୍ଥ ଦେଖାଯାଉଛି।';

  @override
  String speechDisease(Object disease, Object treatment) {
    return 'ରୋଗ ଚିହ୍ନଟ ହୋଇଛି: $disease। $treatment';
  }
}
