import 'package:flutter/material.dart';


class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'warning': 'Disclaimer',
      'warning sub':'Warning:',
      'warning Text':'The medication information provided in the scan medication application may be accurate or inaccurate, '
          'so do not take any medication based on the information provided. '
          'You should always consult a doctor before taking any medication.',
      'disclaimer': 'DISCLAIMER',
      'disclaimer text':'Please read this disclaimer carefully before using the medication scanner app. '
          'The app is designed to help identify medications by scanning their barcodes or by entering their name. '
          'It should not be used as a substitute for professional medical advice. '
          'The information provided by the app is for informational purposes only and should not be considered medical advice. '
          'Always consult a healthcare professional before taking any medication. '
          'The medication scanner app cannot guarantee the accuracy of the information it provides, '
          'as medication information might change over time, and the app might not be up to date.',
      'agreed':'I have read all the information and I agree',
      'start':'Start',
      // Add all the other strings you want to localize
    },
    'ar': {
      'warning': 'إخلاء المسؤولية',
      'warning sub':'تحذير:',
      'warning Text':'المعلومات المقدمة في تطبيق مسح الأدوية قد تكون دقيقة أو غير دقيقة، '
          'لذلك لا تتناول أي دواء بناءً على المعلومات المقدمة. '
          'يجب دائمًا استشارة الطبيب قبل تناول أي دواء.',
      'disclaimer': 'إخلاء المسؤولية',
      'disclaimer text':'يرجى قراءة إخلاء المسؤولية هذا بعناية قبل استخدام تطبيق مسح الأدوية. '
          'التطبيق مصمم لمساعدتك في التعرف على الأدوية من خلال مسح الباركود الخاص بها أو عن طريق إدخال اسمها. '
          'لا ينبغي استخدامه كبديل عن استشارة متخصص طبي. '
          'المعلومات المقدمة من التطبيق هي لأغراض توضيحية فقط ولا ينبغي اعتبارها نصائح طبية. '
          'من المهم دائمًا استشارة أخصائي الرعاية الصحية قبل تناول أي دواء. '
          'تطبيق مسح الأدوية لا يمكنه ضمان دقة المعلومات التي يوفرها، لأن معلومات الأدوية قد تتغير مع مرور الوقت، ومن الممكن أن التطبيق غير محدث.',
      'agreed':'لقد قرأت كل المعلومات وأنا موافق',
      'start':'ابدأ',
    },
    'fr': {
      'warning': 'Clause de non-responsabilité',
      'warning sub':'Avertissement:',
      'warning Text':'Les informations sur le médicament fournies dans l\'application peut être exacte ou non, alors faites-le\n'
          'ne prendre aucun médicament sur la base de\n'
          'donné des informations. Doit consulter\n'
          'médecin avant de consommer un médicament.',
      'disclaimer': 'AVIS DE NON-RESPONSABILITÉ',
      'disclaimer text':'Veuillez lire attentivement cet avis de non-responsabilité avant d utiliser l application de scanne de médicaments.'
          '\n L application de scanne de médicaments est conçue pour vous aider à identifier les médicaments en scannant leur code-barres ou en saisissant leur nom. '
          'Elle ne doit pas être utilisée comme un substitut à l avis d un professionnel de la santé.\n Les informations '
          'fournies par l application de scanne de médicaments sont à titre informatif uniquement et ne doivent pas être considérées comme des conseils médicaux.'
          '\'Il est important de toujours consulter un professionnel de la santé avant de prendre un médicament, quel que soit le médicament.'
          '\n L application de scanne de médicaments ne peut pas garantir l exactitude des informations qu elle fournit. '
          'Les informations sur les médicaments peuvent changer au fil du temps et il est possible que l application ne soit pas à jour.',
      'agreed':'J\'ai lu toutes les informations et je suis d\'accord',
      'start':'Démarrer',
    },
  };

  String? translate(String key) {
    return _localizedValues[locale.languageCode]?[key];
  }
}