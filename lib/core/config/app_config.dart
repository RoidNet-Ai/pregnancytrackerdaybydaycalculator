/// Central app configuration. Every app-wide value flows through here.
class AppConfig {
  AppConfig._();

  static const String packageName =
      'com.roidnet.pregnancytrackerdaybydaycalculator';
  static const String packageSuffix = 'pregnancytrackerdaybydaycalculator';
  static const String appNameEn = 'Pregnancy Tracker & Bump Baby';
  static const String appNameAr = 'متابعة الحمل يوم بيوم | حملي';
  static const String developerName = 'RoidNet';
  static const String supportEmail = 'info@roidnet.com';

  /// Health and wellbeing app: tracking and general information only.
  /// No screen makes a diagnostic or treatment claim.
  static const bool isHealthApp = true;

  /// AI assistant proxy on Muhammad's own Cloudflare account (Workers AI).
  /// No key ships in the app; the Worker holds the model binding.
  static const String aiEndpoint =
      'https://pregnancytracker-ai-proxy.mohamad-wafaee.workers.dev/ask';

  static String get website => 'https://roidnet.com/?utm_source=$packageSuffix';
  static String get privacyPolicyUrl =>
      'https://roidnet.com/links/app-privacy.html?utm_source=$packageSuffix';
  static String get termsOfUseUrl =>
      'https://roidnet.com/links/app-terms.html?utm_source=$packageSuffix';
  static String get ourAppsUrl =>
      'https://roidnet.com/links/apps.html?utm_source=$packageSuffix';
  static String get playStoreUrl =>
      'https://play.google.com/store/apps/details?id=$packageName';
  static String get supportEmailUrl =>
      'mailto:$supportEmail?subject=${Uri.encodeComponent(appNameEn)}';

  /// In-app contact by market (owner rule 2026-12-18): Arabic UI leads
  /// with the WhatsApp button (development-intent message); English UI
  /// leads with support email, WhatsApp only secondary in settings with
  /// an app-support message. The number is never displayed as text.
  static const String whatsappNumber = '963933025098';

  static String getWhatsappUrl(String languageCode) {
    final isArabic = languageCode == 'ar';
    final appName = isArabic ? appNameAr : appNameEn;
    final message = isArabic
        ? 'السلام عليكم، أنا قادم من تطبيق $appName وأرغب في الاستفسار عن خدمات تطوير التطبيقات مخصصة.'
        : 'Hello, I need help with the $appName app.';
    return 'https://wa.me/$whatsappNumber?text=${Uri.encodeComponent(message)}';
  }
}
