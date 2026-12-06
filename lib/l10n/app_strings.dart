class AppStrings {
  final String locale;

  const AppStrings(this.locale);

  bool get isHausa => locale == 'ha';

  String get appTitle => isHausa
      ? 'Kano ResidentHub — Manhajar Mai Unguwa'
      : 'Kano ResidentHub — Ward Head Capture';

  String get govSubtitle => isHausa
      ? 'Gwamnatin Jihar Kano • Tsarin Rijistar Mazauna Al’umma'
      : 'Kano State Government • Community Data Capture System';

  String get signInTitle => isHausa
      ? 'Shigar Mai Unguwa / Jami’in Bayanai'
      : 'Ward Head / Data Officer Sign In';

  String get identifierLabel => isHausa
      ? 'Imel, Lambar Waya ko Lambar Shaidar Mai Unguwa'
      : 'Official Email, Phone, or Ward Head ID';

  String get passwordLabel => isHausa ? 'Kalmar Sirri (Password)' : 'Password';

  String get deviceUuidLabel => isHausa
      ? 'Lambar Na’urar Gwamnati (Authorized Device UUID)'
      : 'Authorized Government Device UUID';

  String get biometricUnlock => isHausa
      ? 'Tantance Hannu / Fuska (Biometric)'
      : 'Biometric Device Attestation Active';

  String get loginButton => isHausa ? 'Shiga Manhaja' : 'Sign In & Bind Device';

  String get dashboardTab => isHausa ? 'Babban Shafi' : 'Dashboard';
  String get registerTab => isHausa ? 'Sabuwar Rijista' : 'New Resident';
  String get residentsTab => isHausa ? 'Mazauna & Canji' : 'Ward Registry';
  String get trainingTab => isHausa ? 'Horarwa & Tsaro' : 'Training & Security';

  String get offlineModeBanner => isHausa
      ? 'Yanayin Ba da Intanet (Offline): Ana adana bayanai a cikin rufaffiyar ma’ajiyar na’ura.'
      : 'Offline Capture Ready: Encrypted local queue active. Auto-syncs when online.';

  String get onlineModeBanner => isHausa
      ? 'Haɗin Intanet Yana Aiki: Bayanai suna tafiya kai tsaye zuwa uwar garken Gwamnati.'
      : 'Secure Government Network Connected: Encrypted TLS synchronization active.';

  String get totalWardResidents =>
      isHausa ? 'Jimillar Mazauna Unguwa' : 'Registered in Ward';

  String get pendingOfflineSync =>
      isHausa ? 'Masu Jiran Tura Uwar Garke' : 'Pending Offline Sync';

  String get syncNowButton =>
      isHausa ? 'Tura Bayanai Yanzu (Sync)' : 'Synchronize Queue Now';

  String get step1Title =>
      isHausa ? 'Mataki 1: Tantance Shaida' : 'Step 1: Identification';
  String get step2Title =>
      isHausa ? 'Mataki 2: Daukar Bayanai' : 'Step 2: Personal & Origin Info';
  String get step3Title => isHausa
      ? 'Mataki 3: Adireshi & Mai Gida'
      : 'Step 3: Residence, GPS & Landlord';
  String get step4Title => isHausa
      ? 'Mataki 4: Tabbatarwa & Aikawa'
      : 'Step 4–5: Review & Record Creation';

  String get reportLostDeviceTitle => isHausa
      ? 'Kai Rahoton Batar Na’ura ko Matsalar Tsaro'
      : 'Report Lost/Stolen Device or Security Breach';

  String get nonDiscriminationNotice => isHausa
      ? 'Muhimmiyar Sanarwa: Sabon zuwa ko fitowa daga wata Jiha ba laifi ba ne kuma ba alamar rashin tsaro ba ce.'
      : 'Policy Safeguard: Being newly settled or from outside Kano State does not constitute a security alert.';
}
