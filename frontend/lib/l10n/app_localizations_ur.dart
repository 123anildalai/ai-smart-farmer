// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appTitle => 'کسان معاون';

  @override
  String get takePhoto => 'تصویر لیں';

  @override
  String get chooseGallery => 'گیلری سے منتخب کریں';

  @override
  String get analyzing => 'آپ کے پودے کا تجزیہ کیا جا رہا ہے...';

  @override
  String get takePlantPhoto => 'اپنے پودے کی تصویر لیں';

  @override
  String get analysisResult => 'تجزیہ نتیجہ';

  @override
  String get confidenceLabel => 'اعتماد';

  @override
  String get waterLabel => 'پانی';

  @override
  String get sunlightLabel => 'دھوپ';

  @override
  String get growsInLabel => 'اگنے کا وقت';

  @override
  String get daysLabel => 'دن';

  @override
  String get healthy => 'پودا صحت مند ہے';

  @override
  String get severityLabel => 'شدت';

  @override
  String get treatmentLabel => 'علاج';

  @override
  String get readAloud => 'نتائج سنائیں';

  @override
  String speechPlant(Object plantName) {
    return 'آپ کا پودا $plantName ہے۔';
  }

  @override
  String speechConfidence(Object confidence) {
    return 'اعتماد $confidence فیصد ہے۔';
  }

  @override
  String get speechHealthy => 'پودا صحت مند لگ رہا ہے۔';

  @override
  String speechDisease(Object disease, Object treatment) {
    return 'بیماری پائی گئی: $disease۔ $treatment';
  }
}
