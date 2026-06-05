class AppConstants {
  // ← هتحط الـ Gist ID هنا بعد ما تعمله
  static const String gistId = 'YOUR_GIST_ID';
  
  static const String gistUrl =
      'https://api.github.com/gists/$gistId';

  // اسم الملف داخل الـ Gist
  static const String gistFileName = 'signature.json';
  
  // Channel name للـ native code
  static const String channelName =
      'com.alaa.test_protection/signature';
}
