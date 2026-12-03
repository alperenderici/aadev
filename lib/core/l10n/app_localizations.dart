import 'package:flutter/material.dart';

/// App localizations
class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [
    Locale('en', 'US'),
    Locale('tr', 'TR'),
  ];

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      // Navigation
      'nav_home': 'Home',
      'nav_products': 'Products',
      'nav_about': 'About',
      'nav_experience': 'Experience',
      'nav_certificates': 'Certificates',
      'nav_contact': 'Contact',

      // Hero Section
      'hero_greeting': 'Hi, I\'m',
      'hero_name': 'Ali Alperen Derici',
      'hero_title': 'Software Developer · Product Engineer',
      'hero_subtitle':
          "From idea to launch: I build robust products across mobile, web and cloud, with AI at the core of how I work. 5+ years of experience.",
      'hero_cta_contact': 'Get in Touch',
      'hero_cta_products': 'See My Products',

      // Featured products
      'products_title': 'Featured Products',
      'products_subtitle': 'Built and published by me',
      'product_mixory_category': 'Audio · iOS',
      'product_mixory_desc':
          'Multitrack recorder and mixer with a native audio engine, AUv3 plugin hosting, Ableton Link and MIDI control.',
      'product_analog_category': 'Photography · iOS & Android',
      'product_analog_desc':
          'Film photography companion: light meter, frame log, live film looks, negative scanner and darkroom timer.',
      'product_rembetika_category': 'Music · iOS & Android',
      'product_rembetika_desc':
          'Tuner for traditional Rebetiko instruments with real-time pitch detection and a custom A4 reference.',
      'product_json_category': 'Open source · Flutter package',
      'product_json_desc':
          'JSON editor for Flutter with tree and text views, search, code folding and precise bracket error marks.',
      'geo_apps_title': 'Apps I Worked On at Geo Sports Group',
      'geo_wellnow_desc':
          'Discover and book gyms, yoga, pilates, spas and kids activities.',
      'geo_party_desc':
          'Plan birthdays, baby showers and parties from a single app.',
      'geo_pink_desc':
          'Member app for a ballet and pilates studio: class schedule and bookings.',
      'geo_wou_desc':
          'App for a fitness club and e-sports arena, with phone entry at the turnstile.',

      // About Section
      'about_title': 'About Me',
      'about_description':
          "I'm a software developer and product engineer who takes ideas from first sketch to production. Flutter is my strongest tool, I also work with React, Next.js, Supabase and Firebase, and AI is part of my daily workflow.",
      'about_skills_title': 'Skills & Technologies',

      // Experience Section
      'experience_title': 'Experience & Projects',
      'experience_current': 'Current',
      'experience_stopped': 'Stopped',
      'side_pages_title': 'Beyond the Code',
      'side_pages_film_desc': 'My film photography archive',
      'side_pages_art_desc': 'Interactive generative art',
      'experience_ongoing': 'Ongoing',
      'experience_view_project': 'View Project',
      'experience_view_code': 'View Code',
      'experience_technologies': 'Technologies',

      // Certificates Section
      'certificates_title': 'Certificates & Achievements',
      'certificates_view': 'View Certificate',

      // Social Links Section
      'social_title': 'Connect With Me',
      'social_subtitle': 'Find me on these platforms',

      // CV Download Section
      'cv_title': 'Request Documents',
      'cv_download': 'Request CV',
      'cv_cover_letter': 'Request Cover Letter',
      'cv_english': 'English',
      'cv_turkish': 'Turkish',

      // Contact Section
      'contact_title': 'Get In Touch',
      'contact_subtitle':
          'I\'m always open to discussing new projects, creative ideas, or opportunities to be part of your vision.',
      'contact_email': 'Email Me',
      'contact_form_name': 'Your Name',
      'contact_form_email': 'Your Email',
      'contact_form_message': 'Your Message',
      'contact_form_send': 'Send Message',
      'contact_success': 'Message sent successfully!',
      'contact_error': 'Failed to send message. Please try again.',

      // Footer
      'footer_copyright': '© 2026 Ali Alperen Derici. All rights reserved.',
      'footer_built_with': 'Built with Flutter & ❤️',

      // Theme
      'theme_light': 'Light Mode',
      'theme_dark': 'Dark Mode',
      'theme_system': 'System',

      // Language
      'language_english': 'English',
      'language_turkish': 'Türkçe',

      // Common
      'common_loading': 'Loading...',
      'common_error': 'An error occurred',
      'common_retry': 'Retry',
      'common_close': 'Close',
      'common_view_more': 'View More',
      'common_view_less': 'View Less',

      // Experiences
      'exp_opex_title': 'Opex',
      'exp_opex_desc':
          "Hotel operation, CRM and guest products.\n\nMobile: Opex Quality, Voyage, Maxx Royal, Akra, NG Phaselis, Hillside.\nWeb: BackOffice, Biblos, Akra Loyalty, Yaşmak and a chatbot widget for websites.\n\nI also built the opex.app website with Next.js and produced the LinkedIn social media content.",
      'exp_upwork_title': 'Upwork',
      'exp_upwork_desc':
          'Developed several application MVPs. Such as Social Networking app, News & Politics, Lifestyle apps.',
      'exp_fitgo_title': 'Train One',
      'exp_fitgo_desc':
          'Developed a comprehensive fitness and wellness platform with features including workout tracking, nutrition planning, and social features.',
      'exp_akilli_konum_title': 'Akıllı Ekip & Kanguru',
      'exp_akilli_konum_desc':
          "Akıllı Ekip: built the web platform where admins and managers track their field teams, with real-time geofencing.\n\nKanguru Family Tracking (TÜBİTAK 1507): built the Flutter mobile app and web admin panel, with native Android sensor streaming over MethodChannel.",
      'exp_boly_title': 'Flutter Dev. - Boly',
      'exp_boly_desc': 'A volunteer team project application.',
      'exp_hygge_title': 'Hygge - Web App',
      'exp_hygge_desc':
          'Web app for Hygge Skin Art. Includes admin panel and spin wheel feature.',
      'exp_biko_title': 'Product Development Solution',
      'exp_biko_desc': 'A product development solution for BİKO Mühendislik.',
      'exp_alper_bekat_title': 'Personal Website',
      'exp_alper_bekat_desc':
          'Personal information website for Alper Bekat with multi-language option.',
      'exp_gagas_title': 'Restaurant Loyalty App',
      'exp_gagas_desc':
          'Loyalty web application for Gaga\'s Hot Fried Chicken restaurant.',
      'exp_mrlt_title': 'Mrlt',
      'exp_mrlt_desc':
          'Web app for Arda Nural. Personal information, portfolio and gallery site.',
      'exp_mobilist_title': 'Jr. Flutter Dev. - Mobilist',
      'exp_mobilist_desc':
          'Full-time position at Mobilist. Mostly worked with Amber project. Also handled problem fixes on Turksat project.',
      'exp_appy_title': 'MVP Of An Application',
      'exp_appy_desc':
          'As an intern at Appy Ventures, developed minimum viable product with responsive design.',

      // WellNow / Geo Spor
      'exp_wellnow_title': 'WellNow & Party Wizard',
      'exp_wellnow_desc':
          'Full Stack developer at Geo Spor, building apps including WellNow — discover and book gyms, yoga, pilates, spas and more with one tap; Fabrika Mensa — industrial site tenant management system; and a customer app for Pink Point Ballet & Pilates Studio.',

      // Analog Buddy
      'exp_analog_buddy_title': 'Analog Buddy',
      'exp_analog_buddy_desc':
          'A companion app for film photographers. Light metering, frame tracking, film simulation, negative scanning, and GPS shot logging — all in one minimalist app.',

      // Rembetika
      'exp_rembetika_title': 'Rembetika',
      'exp_rembetika_desc':
          'A professional tuner for traditional Rebetiko instruments. Real-time pitch detection, customizable A4 reference, and in-depth tuning information.',

      // Caproll
      'exp_caproll_title': 'Caproll',
      'exp_caproll_desc':
          'A private photo-sharing platform for weddings and special events. Guests scan a QR code and upload photos to a locked gallery that is revealed simultaneously to all participants at a host-chosen moment.',

      // json_studio
      'building_title': 'Currently Building',
      'exp_parkflick_title': 'Parkflick',
      'exp_parkflick_desc':
          'An iOS app in development to play your own playlists, media libraries and local videos on the CarPlay screen while parked.',

      'exp_json_studio_title': 'json_studio',
      'exp_json_studio_desc':
          'An open-source JSON editor package for Flutter, published on pub.dev. Tree and text views, search, code folding and precise bracket error marks. Works on web, mobile and desktop.',

      // Mixory
      'exp_mixory_title': 'Mixory',
      'exp_mixory_desc':
          'An iOS-only multitrack audio mixer and recorder, positioned between AUM and Tape It. Flutter UI layer paired with a native Swift audio engine (AVAudioEngine/Core Audio) for real-time mixing, with AUv3 hosting on the roadmap.',

      // Fildişi Çikolata ve Makaron Atölyesi
      'exp_fildisiatelier_title': 'Fildişi Çikolata & Makaron Atölyesi',
      'exp_fildisiatelier_desc':
          'Bilingual website for a handmade chocolate and macaron atelier, built with Next.js and deployed as a static export on Firebase Hosting. Includes a blog, a generated responsive image pipeline, and full SEO and GEO (AI search engine) optimization.',

      // Upwork Service
      'upwork_service_title': 'Freelance Services on Upwork',
      'upwork_service_cta': 'View My Service',

      // Events & Conferences
      'events_title': 'Events & Conferences',
      'events_subtitle': 'Community Engagement & Learning',
      'event_attendee': 'Attendee',
      'event_member': 'Member',
      'event_gdg_izmir_devfest': 'GDG Izmir DevFest',
      'event_wtm_izmir': 'Women Techmakers Izmir',
      'event_gdg_manisa_devfest': 'GDG Manisa DevFest',
      'event_dsc_galatasaray_flutter':
          'Google DSC Galatasaray Club Flutter Camp',
      'event_google_io_extended_izmir': 'Google I/O Extended Izmir',
      'event_fuckup_nights_izmir': 'Fuck Up Nights Izmir',
      'event_cloud_jam_a_thon': 'Cloud Jam a Thon',
      'event_hack_n_break': 'Hack\'N Break',
      'event_create_in_izmir': 'Create In Izmir Pitching Day',
      'event_tmug_app_community_night_izmir': 'TMUG APP Community Night İzmir',
      'event_teknokratlar_dernegi': 'TEK Teknokratlar Derneği',
    },
    'tr': {
      // Navigation
      'nav_home': 'Ana Sayfa',
      'nav_products': 'Ürünler',
      'nav_about': 'Hakkımda',
      'nav_experience': 'Deneyim',
      'nav_certificates': 'Sertifikalar',
      'nav_contact': 'İletişim',

      // Hero Section
      'hero_greeting': 'Merhaba, Ben',
      'hero_name': 'Ali Alperen Derici',
      'hero_title': 'Yazılım Geliştirici · Product Engineer',
      'hero_subtitle':
          "Fikirden yayına: mobil, web ve bulutta sağlam ürünler geliştiriyorum; AI çalışma şeklimin merkezinde. 5+ yıllık deneyim.",
      'hero_cta_contact': 'İletişime Geç',
      'hero_cta_products': 'Ürünlerimi Gör',

      // Featured products
      'products_title': 'Öne Çıkan Ürünler',
      'products_subtitle': 'Geliştirip yayınladığım ürünler',
      'product_mixory_category': 'Ses · iOS',
      'product_mixory_desc':
          'Native ses motoru, AUv3 eklenti desteği, Ableton Link ve MIDI kontrolü olan çok kanallı kayıt ve miks uygulaması.',
      'product_analog_category': 'Fotoğraf · iOS ve Android',
      'product_analog_desc':
          'Analog fotoğrafçılar için yardımcı: ışık ölçer, kare kaydı, canlı film görünümü, negatif tarayıcı ve karanlık oda zamanlayıcısı.',
      'product_rembetika_category': 'Müzik · iOS ve Android',
      'product_rembetika_desc':
          'Geleneksel Rembetiko enstrümanları için gerçek zamanlı ses algılamalı, A4 referansı ayarlanabilen akort uygulaması.',
      'product_json_category': 'Açık kaynak · Flutter paketi',
      'product_json_desc':
          'Ağaç ve metin görünümü, arama, kod katlama ve hassas parantez hatası işaretleri sunan Flutter JSON editörü.',
      'geo_apps_title': 'Geo Sports Group\'ta Geliştirdiğim Uygulamalar',
      'geo_wellnow_desc':
          'Spor salonu, yoga, pilates, spa ve çocuk aktivitelerini keşfet ve rezerve et.',
      'geo_party_desc':
          'Doğum günü, baby shower ve partileri tek uygulamadan planla.',
      'geo_pink_desc':
          'Bale ve pilates stüdyosunun üye uygulaması: ders programı ve rezervasyon.',
      'geo_wou_desc':
          'Fitness salonu ve e-spor arenası kulübünün uygulaması; turnikeden telefonla giriş.',

      // About Section
      'about_title': 'Hakkımda',
      'about_description':
          "Fikirleri ilk taslaktan canlıya taşıyan bir yazılım geliştirici ve product engineer'ım. En güçlü olduğum araç Flutter; React, Next.js, Supabase ve Firebase ile de çalışıyorum ve AI günlük iş akışımın bir parçası.",
      'about_skills_title': 'Yetenekler & Teknolojiler',

      // Experience Section
      'experience_title': 'Deneyim & Projeler',
      'experience_current': 'Güncel',
      'experience_stopped': 'Durduruldu',
      'side_pages_title': 'Kodun Ötesinde',
      'side_pages_film_desc': 'Analog fotoğraf arşivim',
      'side_pages_art_desc': 'Etkileşimli üretken sanat',
      'experience_ongoing': 'Devam Ediyor',
      'experience_view_project': 'Projeyi Görüntüle',
      'experience_view_code': 'Kodu Görüntüle',
      'experience_technologies': 'Teknolojiler',

      // Certificates Section
      'certificates_title': 'Sertifikalar & Başarılar',
      'certificates_view': 'Sertifikayı Görüntüle',

      // Social Links Section
      'social_title': 'Benimle İletişime Geçin',
      'social_subtitle': 'Beni bu platformlarda bulabilirsiniz',

      // CV Download Section
      'cv_title': 'Belgeleri Talep Et',
      'cv_download': 'CV Talep Et',
      'cv_cover_letter': 'Ön Yazı Talep Et',
      'cv_english': 'İngilizce',
      'cv_turkish': 'Türkçe',

      // Contact Section
      'contact_title': 'İletişime Geçin',
      'contact_subtitle':
          'Yeni projeler, yaratıcı fikirler veya vizyonunuzun bir parçası olma fırsatları hakkında konuşmaya her zaman açığım.',
      'contact_email': 'E-posta Gönder',
      'contact_form_name': 'Adınız',
      'contact_form_email': 'E-posta Adresiniz',
      'contact_form_message': 'Mesajınız',
      'contact_form_send': 'Mesaj Gönder',
      'contact_success': 'Mesaj başarıyla gönderildi!',
      'contact_error': 'Mesaj gönderilemedi. Lütfen tekrar deneyin.',

      // Footer
      'footer_copyright': '© 2026 Ali Alperen Derici. Tüm hakları saklıdır.',
      'footer_built_with': 'Flutter & ❤️ ile yapıldı',

      // Theme
      'theme_light': 'Açık Mod',
      'theme_dark': 'Koyu Mod',
      'theme_system': 'Sistem',

      // Language
      'language_english': 'English',
      'language_turkish': 'Türkçe',

      // Common
      'common_loading': 'Yükleniyor...',
      'common_error': 'Bir hata oluştu',
      'common_retry': 'Tekrar Dene',
      'common_close': 'Kapat',
      'common_view_more': 'Daha Fazla',
      'common_view_less': 'Daha Az',

      // Experiences
      'exp_opex_title': 'Opex',
      'exp_opex_desc':
          "Otel operasyon, CRM ve misafir ürünleri.\n\nMobil: Opex Quality, Voyage, Maxx Royal, Akra, NG Phaselis, Hillside.\nWeb: BackOffice, Biblos, Akra Loyalty, Yaşmak ve web siteleri için chatbot widget'ı.\n\nAyrıca opex.app web sitesini Next.js ile geliştirdim ve LinkedIn sosyal medya paylaşımlarını ürettim.",
      'exp_upwork_title': 'Upwork',
      'exp_upwork_desc':
          'Birkaç uygulama MVP\'si geliştirdim. Sosyal Ağ uygulaması, Haber & Politika, Yaşam Tarzı uygulamaları gibi.',
      'exp_fitgo_title': 'Train One',
      'exp_fitgo_desc':
          'Antrenman takibi, beslenme planlaması ve sosyal özellikler içeren kapsamlı bir fitness ve wellness platformu geliştirdim.',
      'exp_akilli_konum_title': 'Akıllı Ekip & Kanguru',
      'exp_akilli_konum_desc':
          "Akıllı Ekip: yöneticilerin saha ekiplerini gerçek zamanlı bölge takibiyle izlediği web platformunu geliştirdim.\n\nKanguru Aile Takip (TÜBİTAK 1507): Flutter mobil uygulamasını ve web yönetim panelini geliştirdim; MethodChannel ile native Android sensör verisi aktarımını ekledim.",
      'exp_boly_title': 'Flutter Dev. - Boly',
      'exp_boly_desc': 'Gönüllü ekip projesi uygulaması.',
      'exp_hygge_title': 'Hygge - Web Uygulaması',
      'exp_hygge_desc':
          'Hygge Skin Art için web uygulaması. Admin paneli ve çark çevirme özelliği içerir.',
      'exp_biko_title': 'Ürün Geliştirme Çözümü',
      'exp_biko_desc': 'BİKO Mühendislik için ürün geliştirme çözümü.',
      'exp_alper_bekat_title': 'Kişisel Web Sitesi',
      'exp_alper_bekat_desc':
          'Alper Bekat için çok dilli seçeneğe sahip kişisel bilgi web sitesi.',
      'exp_gagas_title': 'Restoran Sadakat Uygulaması',
      'exp_gagas_desc':
          'Gaga\'s Hot Fried Chicken restoranı için sadakat web uygulaması.',
      'exp_mrlt_title': 'Mrlt',
      'exp_mrlt_desc':
          'Arda Nural için web uygulaması. Kişisel bilgi, portföy ve galeri sitesi.',
      'exp_mobilist_title': 'Jr. Flutter Dev. - Mobilist',
      'exp_mobilist_desc':
          'Mobilist\'te tam zamanlı pozisyon. Çoğunlukla Amber projesi üzerinde çalıştım. Ayrıca Turksat projesinde sorun düzeltmeleri yaptım.',
      'exp_appy_title': 'Bir Uygulamanın MVP\'si',
      'exp_appy_desc':
          'Appy Ventures\'ta stajyer olarak, responsive tasarıma sahip minimum uygulanabilir ürün geliştirdim.',

      // WellNow / Geo Spor
      'exp_wellnow_title': 'WellNow & Party Wizard',
      'exp_wellnow_desc':
          'Geo Spor bünyesinde Full Stack geliştirici olarak birden fazla uygulama geliştirdim: WellNow — spor salonları, yoga, pilates, spa ve daha fazlasını keşfet, tek tıkla rezerve et; Fabrika Mensa — endüstriyel site kiracı yönetim sistemi; ve Pink Point Ballet & Pilates Studio için bir müşteri uygulaması.',

      // Analog Buddy
      'exp_analog_buddy_title': 'Analog Buddy',
      'exp_analog_buddy_desc':
          'Film fotoğrafçıları için bir yardımcı uygulama. Işık ölçümü, kare takibi, film simülasyonu, negatif tarama ve GPS ile konum kaydı — hepsi tek minimalist uygulamada.',

      // Rembetika
      'exp_rembetika_title': 'Rembetika',
      'exp_rembetika_desc':
          'Geleneksel Rebetiko enstrümanları için profesyonel akordaj uygulaması. Gerçek zamanlı tespit, özelleştirilebilir A4 referansı ve derinlemesine akort bilgisi.',

      // Caproll
      'exp_caproll_title': 'Caproll',
      'exp_caproll_desc':
          'Düğün ve özel etkinlikler için gizli fotoğraf paylaşım platformu. Misafirler QR kod okutup galeriye fotoğraf yükler; host\'un belirlediği anda tüm katılımcılara aynı anda açılır.',

      // json_studio
      'building_title': 'Şu An Geliştiriyorum',
      'exp_parkflick_title': 'Parkflick',
      'exp_parkflick_desc':
          'Kendi oynatma listelerini, medya kütüphaneni ve yerel videolarını park halindeyken CarPlay ekranında oynatmak için geliştirdiğim iOS uygulaması.',

      'exp_json_studio_title': 'json_studio',
      'exp_json_studio_desc':
          'Flutter için pub.dev\'de yayınlanan açık kaynak JSON editör paketi. Ağaç ve metin görünümü, arama, kod katlama ve hatalı parantez işaretleme. Web, mobil ve masaüstünde çalışır.',

      // Mixory
      'exp_mixory_title': 'Mixory',
      'exp_mixory_desc':
          'AUM ve Tape It arasında konumlanan, sadece iOS için çoklu kanal ses mixer ve multitrack kayıt uygulaması. Flutter UI katmanı, gerçek zamanlı mixing için native Swift ses motoruyla (AVAudioEngine/Core Audio) birleşiyor; AUv3 desteği yol haritasında.',

      // Fildişi Çikolata ve Makaron Atölyesi
      'exp_fildisiatelier_title': 'Fildişi Çikolata & Makaron Atölyesi',
      'exp_fildisiatelier_desc':
          'El yapımı çikolata ve makaron atölyesi için Next.js ile geliştirilen, Firebase Hosting üzerinde statik export olarak yayınlanan iki dilli web sitesi. Blog, otomatik responsive görsel pipeline ve tam SEO ile GEO (yapay zeka arama motoru) optimizasyonu içeriyor.',

      // Upwork Hizmeti
      'upwork_service_title': 'Upwork\'te Freelance Hizmetlerim',
      'upwork_service_cta': 'Hizmetimi Görüntüle',

      // Etkinlikler & Konferanslar
      'events_title': 'Etkinlikler & Konferanslar',
      'events_subtitle': 'Topluluk Katılımı & Öğrenme',
      'event_attendee': 'Katılımcı',
      'event_member': 'Üye',
      'event_gdg_izmir_devfest': 'GDG Izmir DevFest',
      'event_wtm_izmir': 'Women Techmakers Izmir',
      'event_gdg_manisa_devfest': 'GDG Manisa DevFest',
      'event_dsc_galatasaray_flutter':
          'Google DSC Galatasaray Kulübü Flutter Kampı',
      'event_google_io_extended_izmir': 'Google I/O Extended Izmir',
      'event_fuckup_nights_izmir': 'Fuck Up Nights Izmir',
      'event_cloud_jam_a_thon': 'Cloud Jam a Thon',
      'event_hack_n_break': 'Hack\'N Break',
      'event_create_in_izmir': 'Create In Izmir Pitching Day',
      'event_tmug_app_community_night_izmir': 'TMUG APP Community Night İzmir',
      'event_teknokratlar_dernegi': 'TEK Teknokratlar Derneği',
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }

  // Convenience getters
  String get navHome => translate('nav_home');
  String get navProducts => translate('nav_products');
  String get navAbout => translate('nav_about');
  String get navExperience => translate('nav_experience');
  String get navCertificates => translate('nav_certificates');
  String get navContact => translate('nav_contact');

  String get heroGreeting => translate('hero_greeting');
  String get heroName => translate('hero_name');
  String get heroTitle => translate('hero_title');
  String get heroSubtitle => translate('hero_subtitle');
  String get heroCtaContact => translate('hero_cta_contact');
  String get heroCtaProducts => translate('hero_cta_products');

  String get aboutTitle => translate('about_title');
  String get aboutDescription => translate('about_description');
  String get aboutSkillsTitle => translate('about_skills_title');

  String get experienceTitle => translate('experience_title');
  String get experienceCurrent => translate('experience_current');
  String get experienceViewProject => translate('experience_view_project');
  String get experienceViewCode => translate('experience_view_code');
  String get experienceTechnologies => translate('experience_technologies');

  String get certificatesTitle => translate('certificates_title');
  String get certificatesView => translate('certificates_view');

  String get socialTitle => translate('social_title');
  String get socialSubtitle => translate('social_subtitle');

  String get cvTitle => translate('cv_title');
  String get cvDownload => translate('cv_download');
  String get cvCoverLetter => translate('cv_cover_letter');
  String get cvEnglish => translate('cv_english');
  String get cvTurkish => translate('cv_turkish');

  String get contactTitle => translate('contact_title');
  String get contactSubtitle => translate('contact_subtitle');
  String get contactEmail => translate('contact_email');
  String get contactFormName => translate('contact_form_name');
  String get contactFormEmail => translate('contact_form_email');
  String get contactFormMessage => translate('contact_form_message');
  String get contactFormSend => translate('contact_form_send');
  String get contactSuccess => translate('contact_success');
  String get contactError => translate('contact_error');

  String get footerCopyright => translate('footer_copyright');
  String get footerBuiltWith => translate('footer_built_with');

  String get themeLight => translate('theme_light');
  String get themeDark => translate('theme_dark');
  String get themeSystem => translate('theme_system');

  String get languageEnglish => translate('language_english');
  String get languageTurkish => translate('language_turkish');

  String get commonLoading => translate('common_loading');
  String get commonError => translate('common_error');
  String get commonRetry => translate('common_retry');
  String get commonClose => translate('common_close');
  String get commonViewMore => translate('common_view_more');
  String get commonViewLess => translate('common_view_less');
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'tr'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
