/// Store-facing app details.
abstract final class AppInfo {
  static const name = 'One Dialer';

  /// Required by Google Play for apps using call-log and phone permissions. Must be live before release
  /// (source: `docs/privacy-policy.md`).
  static const privacyPolicyUrl = 'https://syedarhamraza.github.io/one-dialer/privacy/';

  /// Where copies not installed from Google Play are sent (closed beta: the Play listing shows
  /// nothing to non-testers).
  static const officialUrl = 'https://syedarhamraza.github.io/one-dialer/';

  static const developerName = 'Syed Arham Raza';
  static const developerGithub = 'syedarhamraza';

  /// Where Settings › Help & feedback › Send feedback mails to (not shown in the app).
  static const feedbackEmail = 'arhamraza399@gmail.com';

  /// The community server, linked from Settings › Help & feedback (and the website's footer).
  static const discordUrl = 'https://discord.gg/yyKKr5nxbk';

  /// Settings › Support One Dialer's Rate on Google Play and Share One Dialer.
  static const playStoreUrl = 'https://play.google.com/store/apps/details?id=com.syedarhamraza.onedialer';
}
