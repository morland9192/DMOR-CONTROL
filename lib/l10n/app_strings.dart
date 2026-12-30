import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

class AppStrings {
  const AppStrings(this.locale);

  final Locale locale;

  static const supportedLocales = [
    Locale('ar'),
    Locale('tr'),
    Locale('en'),
  ];

  static const _values = <String, Map<String, String>>{
    'ar': {
      'setup_title': 'إعداد الاتصال مطلوب',
      'setup_body': 'أضف عنوان Supabase ومفتاح Publishable في إعدادات البناء. لم يتم فتح لوحة الإدارة لأن الاتصال غير مُعدّ.',
      'setup_error': 'تعذر تهيئة اتصال Supabase. راجع الإعدادات ثم أعد البناء.',
      'login_title': 'تسجيل دخول المالك',
      'login_subtitle': 'لوحة إدارة خاصة — حساب المدير المصرّح فقط',
      'email': 'البريد الإلكتروني',
      'password': 'كلمة المرور',
      'sign_in': 'تسجيل الدخول',
      'forgot_password': 'نسيت كلمة المرور؟',
      'reset_sent': 'تم إرسال رابط الاستعادة إن كان البريد مسجلاً.',
      'login_error': 'تعذر تسجيل الدخول. تحقق من البيانات والاتصال.',
      'checking': 'جارٍ التحقق من صلاحية المدير…',
      'access_denied': 'هذا الحساب ليس لديه صلاحية إدارة DMOR CONTROL.',
      'access_error': 'تعذر التحقق من صلاحية المدير. لن يتم فتح لوحة التحكم.',
      'sign_out': 'تسجيل الخروج',
      'dashboard': 'مركز التحكم',
      'subtitle': 'مركز الإدارة الرئيسي',
      'pending': 'الربط قيد التجهيز',
      'modules_note': 'هذه واجهات تأسيسية. لا تعرض بيانات وهمية ولا تنفّذ عمليات قبل ربط خدمات Supabase واختبارها.',
      'messages': 'الرسائل',
      'media': 'الوسائط',
      'content': 'إدارة المحتوى',
      'memories': 'الذكريات',
      'surprises': 'المفاجآت',
      'website': 'إدارة الموقع',
      'app': 'إدارة التطبيق',
      'notifications': 'الإشعارات',
      'music_video': 'الموسيقى والفيديو',
      'calendar': 'التقويم',
      'analytics': 'التحليلات',
      'security': 'الأمان',
      'settings': 'الإعدادات',
      'retry': 'إعادة المحاولة',
    },
    'tr': {
      'setup_title': 'Bağlantı kurulumu gerekli',
      'setup_body': 'Derleme ayarlarına Supabase URL ve Publishable anahtarını ekleyin. Bağlantı kurulmadığı için yönetim paneli açılmadı.',
      'setup_error': 'Supabase başlatılamadı. Ayarları kontrol edip yeniden derleyin.',
      'login_title': 'Yönetici girişi',
      'login_subtitle': 'Özel yönetim paneli — yalnızca yetkili yönetici hesabı',
      'email': 'E-posta',
      'password': 'Şifre',
      'sign_in': 'Giriş yap',
      'forgot_password': 'Şifremi unuttum',
      'reset_sent': 'E-posta kayıtlıysa sıfırlama bağlantısı gönderildi.',
      'login_error': 'Giriş yapılamadı. Bilgileri ve bağlantıyı kontrol edin.',
      'checking': 'Yönetici yetkisi doğrulanıyor…',
      'access_denied': 'Bu hesap DMOR CONTROL yönetici yetkisine sahip değil.',
      'access_error': 'Yönetici yetkisi doğrulanamadı. Kontrol paneli açılmayacak.',
      'sign_out': 'Çıkış yap',
      'dashboard': 'Kontrol Merkezi',
      'subtitle': 'Ana Yönetim Merkezi',
      'pending': 'Bağlantı hazırlanıyor',
      'modules_note': 'Bunlar başlangıç arayüzleridir. Supabase servisleri bağlanıp test edilmeden sahte veri gösterilmez veya işlem yapılmaz.',
      'messages': 'Mesajlar',
      'media': 'Medya',
      'content': 'İçerik Yönetimi',
      'memories': 'Anılar',
      'surprises': 'Sürprizler',
      'website': 'Web Sitesi Yönetimi',
      'app': 'Uygulama Yönetimi',
      'notifications': 'Bildirimler',
      'music_video': 'Müzik ve Video',
      'calendar': 'Takvim',
      'analytics': 'Analizler',
      'security': 'Güvenlik',
      'settings': 'Ayarlar',
      'retry': 'Tekrar dene',
    },
    'en': {
      'setup_title': 'Connection setup required',
      'setup_body': 'Add the Supabase URL and Publishable key to the build environment. The admin panel stays locked until configuration is present.',
      'setup_error': 'Supabase could not be initialized. Check configuration and rebuild.',
      'login_title': 'Owner sign in',
      'login_subtitle': 'Private control panel — authorized administrator only',
      'email': 'Email address',
      'password': 'Password',
      'sign_in': 'Sign in',
      'forgot_password': 'Forgot password?',
      'reset_sent': 'A reset link was sent if the email is registered.',
      'login_error': 'Sign in failed. Check credentials and connection.',
      'checking': 'Verifying administrator access…',
      'access_denied': 'This account is not authorized to administer DMOR CONTROL.',
      'access_error': 'Administrator access could not be verified. The dashboard remains locked.',
      'sign_out': 'Sign out',
      'dashboard': 'Control Center',
      'subtitle': 'The Master Control Center',
      'pending': 'Integration pending',
      'modules_note': 'These are foundation screens. No fake data or actions are shown before Supabase services are connected and tested.',
      'messages': 'Messages',
      'media': 'Media',
      'content': 'Content Manager',
      'memories': 'Memories',
      'surprises': 'Surprises',
      'website': 'Website Manager',
      'app': 'App Manager',
      'notifications': 'Notifications',
      'music_video': 'Music & Video',
      'calendar': 'Calendar',
      'analytics': 'Analytics',
      'security': 'Security',
      'settings': 'Settings',
      'retry': 'Retry',
    },
  };

  String text(String key) =>
      _values[locale.languageCode]?[key] ?? _values['en']![key] ?? key;

  static AppStrings of(BuildContext context) =>
      Localizations.of<AppStrings>(context, AppStrings)!;
}

class AppStringsDelegate extends LocalizationsDelegate<AppStrings> {
  const AppStringsDelegate();

  @override
  bool isSupported(Locale locale) =>
      AppStrings.supportedLocales.any((item) => item.languageCode == locale.languageCode);

  @override
  Future<AppStrings> load(Locale locale) =>
      SynchronousFuture<AppStrings>(AppStrings(locale));

  @override
  bool shouldReload(AppStringsDelegate old) => false;
}
