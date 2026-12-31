// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get common_cancel => 'İptal';

  @override
  String get common_confirm => 'Onayla';

  @override
  String get common_back => 'Geri';

  @override
  String get common_save => 'Kaydet';

  @override
  String get common_loading => 'Yükleniyor...';

  @override
  String get common_error => 'Bir şey ters gitti yanlış bir şey';

  @override
  String get common_retry => 'Tekrar dene';

  @override
  String get home_title => 'Ingredient Detective';

  @override
  String get home_scanButton => 'Tara';

  @override
  String get home_inputButton => 'Elle gir';

  @override
  String get profile_language => 'Dil';

  @override
  String get profile_signOut => 'Çıkış yap';

  @override
  String get profile_healthProfile => 'Sağlık profili';

  @override
  String get profile_editProfile => 'Sağlık bilgilerini düzenle';

  @override
  String get profile_subscription => 'Abonelik';

  @override
  String get profile_help => 'Yardım';

  @override
  String get profile_privacyPolicy => 'Gizlilik politikası';

  @override
  String get profile_deleteAccount => 'Hesabı sil';

  @override
  String get analysis_score => 'Sağlık puanı';

  @override
  String get analysis_compliance => 'Etiket Check';

  @override
  String get analysis_complianceNoObviousIssue =>
      'Bululan bazı sorunlar bulunamadı';

  @override
  String get analysis_complianceCheckLabel => 'Etiketi kontrol edin';

  @override
  String get analysis_complianceInsufficient => 'Yeterli bilgi değil';

  @override
  String get analysis_scoreBasis => 'Puan ayrıntıları';

  @override
  String get analysis_scoreBasisHighRiskAdditive => 'Yüksek riskli katkılar';

  @override
  String get analysis_scoreBasisCautionAdditive => 'Kayıtları izlemek için';

  @override
  String get analysis_scoreBasisAdditiveCount => 'Birçok katkı maddesi';

  @override
  String get analysis_scoreBasisSugarFirst => 'İlk üç malzemede şeker';

  @override
  String get analysis_scoreBasisSaltFirst => 'İlk üç malzemede Salt/sodium';

  @override
  String get analysis_scoreBasisFatFirst => 'İlk üç malzemede petrol / yağ';

  @override
  String get analysis_scoreBasisUltraProcessed =>
      'Aroma, renklendirici ve kıvam artırıcı birlikte bulunuyor';

  @override
  String get analysis_scoreBasisProcessingHigh => 'Yüksek derecede işlendi';

  @override
  String get analysis_basisVerified => 'Dayanak';

  @override
  String get analysis_basisUnverified => 'Model kararı';

  @override
  String get analysis_streamWaitingHeader => 'Madde listesini okumak...';

  @override
  String get analysis_streamGenerating =>
      'Bir tane tarafından analiz edilen malzemeler...';

  @override
  String analysis_quotaRemaining(Object count) {
    return '$count analizleri bugün ayrıldı';
  }

  @override
  String get analysis_quotaExceeded =>
      'Günlük limit ulaştı. Lütfen yarın tekrar deneyin.';

  @override
  String get analysis_rateLimited =>
      'Çok fazla talep. Lütfen kısa bir süre sonra deneyin.';

  @override
  String get analysis_cachedHint =>
      'Bu bileşen listesi daha önce analiz edildi; sonuçlar yeniden kullanılabilir';

  @override
  String get analysis_retry => 'Tekrar dene';

  @override
  String get analysis_errorGeneric =>
      'Analiz başarısız oldu. Lütfen daha sonra tekrar deneyin.';

  @override
  String get analysis_errorTimeout =>
      'Analiz zamanı çıktı. Lütfen tekrar deneyin.';

  @override
  String get analysis_errorOutput =>
      'Model beklenmedik bir sonuç geri döndü. Lütfen tekrar deneyin.';

  @override
  String get analysis_errorNoIngredients =>
      'Hiçbir malzeme tespit edilmedi. Fotoğrafı geri almak veya onları manuel olarak girin.';

  @override
  String get analysis_errorImageTooLarge =>
      'Görüntü çok büyük ya da desteklenmez. Lütfen onu ve yeniden denemeyi hızlandırın.';

  @override
  String get analysis_warnings => 'Uyarılar';

  @override
  String get analysis_overallAssessment => 'Genel Değerlendirme';

  @override
  String get analysis_personalizedAdvice => 'Sizin için tavsiye';

  @override
  String get analysis_streamAdvice => 'Diyet tavsiyelerini hazırlamak...';

  @override
  String get analysis_recommendations => 'Tavsiyeler';

  @override
  String get analysis_ingredients => 'Malzemeler';

  @override
  String get analysis_processing => 'İşleme Seviye Düzeyi';

  @override
  String get error_sessionExpired =>
      'Oturum sona erdi. Lütfen tekrar imzalayın.';

  @override
  String get error_ocrFailed => 'OCR tanıma başarısız oldu';

  @override
  String get error_analysisFailed => 'Analiz başarısız oldu';

  @override
  String get error_networkError =>
      'Ağ hatası. Lütfen bağlantınızı kontrol edin.';

  @override
  String get error_unknown => 'Bilinmeyen bir hata oluştu';

  @override
  String get error_unauthorized => 'Bu eylem için izniniz yok';

  @override
  String get error_fetchHistoryFailed =>
      'Tarihten uzaklaşmak için başarısız oldu';

  @override
  String get error_deleteFailed => 'Delete başarısız oldu';

  @override
  String get error_accountDeleteFailed => 'Hesap deletion başarısız oldu';

  @override
  String get error_subscriptionFailed =>
      'Abonelik statüsü almak için başarısız oldu';

  @override
  String get error_syncSubscriptionFailed =>
      'Abonelik statüsüne başarısız oldu';

  @override
  String get error_notConfigured => 'Backend API yapılandırılmadı';

  @override
  String get error_analysisResultFailed =>
      'Analiz sonucu elde etmek için başarısız oldu';

  @override
  String get home_startAnalysis => 'Analizi başlat';

  @override
  String get home_history => 'Geçmiş';

  @override
  String get home_profile => 'Profil';

  @override
  String get home_tagline => 'Tarama malzemeleri, sağlık içgörüler';

  @override
  String get home_permissionTest => 'İzin Testi';

  @override
  String get home_analysisTab => 'Tara';

  @override
  String get home_historyTab => 'Geçmiş';

  @override
  String get guest_trial =>
      'Misafir olarak bir ücretsiz analiz deneyin. Sonuç kaydedilmez.';

  @override
  String get guest_mealUpload =>
      'Onayladığınızda yemek fotoğrafı Qwen’e gönderilir. Kişisel bilgi içeren fotoğraflardan kaçının.';

  @override
  String get camera_loginPrompt =>
      'Ücretsiz denemenizi kullandınız. Devam etmek için giriş yapın.';

  @override
  String get camera_loginRegister => 'Giriş yap / Hesap oluştur';

  @override
  String get camera_proExclusive => 'Pro’ya özel';

  @override
  String get camera_proDescription =>
      'Malzemeler analizi, fotoğraf tarama, albüm yükleme ve manuel giriş dahil olmak üzere bir Pro özelliğidir. Tarihi, profili ve diğer özellikleri kullanabilirsiniz.';

  @override
  String get camera_later => 'Daha sonra daha sonra';

  @override
  String get camera_upgradePro => 'Pro’ya yükselt';

  @override
  String get camera_cropTitle => 'Kombinasyon alanı seçin';

  @override
  String get camera_confirm => 'Onayla';

  @override
  String get camera_ocrFailedMessage =>
      'Bu görüntüden malzeme metni çekmeyebilir. Madde listesinin daha net bir fotoğrafını deneyin veya manuel olarak içerik girebilirsiniz.';

  @override
  String get camera_ocrError => 'OCR tanıma başarısız oldu';

  @override
  String get camera_manualInputError => 'Lütfen en az bir bileşene girin';

  @override
  String get camera_manualInputTitle => 'Manual';

  @override
  String get camera_imagePrefix => 'Resim:';

  @override
  String get camera_productName => 'Ürün Adı (optional)';

  @override
  String get camera_ingredientsLabel => 'İçindekiler';

  @override
  String get camera_ingredientsHint =>
      'E.g., un, şeker, sebze yağı, tuz, lezzet';

  @override
  String get camera_continueAnalysis => 'Analize devam et';

  @override
  String get camera_error => 'Hata hatası';

  @override
  String get camera_preparing => 'Analiz Hazırlanması';

  @override
  String get camera_whatYouGet => 'What You Get What You Get';

  @override
  String get camera_healthScoreTitle => 'Sağlık Puanı ve Değerlendirme';

  @override
  String get camera_healthScoreDesc =>
      'Bu yiyeceğin satın almaya karar vermeden önce dikkatinizi değer olup olmadığını görün.';

  @override
  String get camera_ingredientAnalysisTitle => 'İçerik analizi';

  @override
  String get camera_ingredientAnalysisDesc =>
      'Sadece isimleri tanımlamak değil, her bir öğenin gerçek rolünü açıklayın.';

  @override
  String get camera_healthReminderTitle => 'Sağlık profiline özel uyarılar';

  @override
  String get camera_healthReminderDesc =>
      'Kullanıcıların şeker, kilo veya kronik koşulları yönetmek için daha hedefli ipuçları.';

  @override
  String get camera_proActive =>
      'Pro aktif. Fotoğraf ve metin analizi kilitlendi.';

  @override
  String get camera_proLocked =>
      'Proaktif değil. Analiz özellikleri kilitlidir.';

  @override
  String get camera_upgrade => 'Yükseltin';

  @override
  String get camera_takePhotoDesc =>
      'Açık kamera doğrudan öğe listesini yakalamak için önbellek.';

  @override
  String get camera_recommended => 'İçindekileri çek';

  @override
  String get camera_fromGallery => 'Galeri';

  @override
  String get camera_galleryDesc =>
      'Tanık ve analiz için mevcut paket görüntülerini yükleyin.';

  @override
  String get camera_manualInputDesc =>
      'Ürün adı ve malzeme metni, açık bir görüntü mevcut olduğunda manuel olarak girin.';

  @override
  String get camera_manualInputButton => 'Elle gir';

  @override
  String get camera_photoTipsTitle => 'Daha net bir fotoğraf nasıl elde edilir';

  @override
  String get camera_mealTips =>
      'Çerçevedeki tüm plakayı keşfedin. Birkaç yemeği birlikte fotoğraflayabilir ve sonra her bölümü ayarlayabilirsiniz.';

  @override
  String get camera_mealNote =>
      'Petrol ve gizli malzemeler görmek zordur. kalori aralığı bir tahmindir.';

  @override
  String get camera_packageTips =>
      'Paketi kapatın ve doğrudan etiketde kamerayla yüzleşin. glare\'den kaçının ve tüm bileşen listesini içerir.';

  @override
  String get camera_packageNote =>
      'İşleme, etiket notları ve diyet tavsiyelerini incelemeden önce malzemeleri kontrol edin ve düzenler.';

  @override
  String get login_subtitleSignUp => 'Başlamak için bir hesap oluşturun';

  @override
  String get login_subtitleSignIn =>
      'Analizlerinizi kaydetmek ve tekrar görmek için giriş yapın.';

  @override
  String get login_emailLogin => 'E-posta ile oturum açın';

  @override
  String get login_emailLabel => 'E-posta';

  @override
  String get login_emailHint => 'name@example.com';

  @override
  String get login_emailRequired => 'Lütfen e-postanıza girin';

  @override
  String get login_emailInvalid => 'Lütfen geçerli bir e-posta girin';

  @override
  String get login_passwordLabel => 'Şifre';

  @override
  String get login_passwordHint => 'En az 6 karakter';

  @override
  String get login_passwordRequired => 'Lütfen parolanızı girin';

  @override
  String get login_passwordMinLength => 'Şifre en az 6 karakter olmalıdır';

  @override
  String get login_confirmPasswordLabel => 'Onay Şifreyi Onaylayın';

  @override
  String get login_confirmPasswordHint => 'Şifrenizi yeniden girin';

  @override
  String get login_confirmPasswordRequired => 'Lütfen şifrenizi onaylayın';

  @override
  String get login_passwordsNotMatch => 'Şifreler eşleşmez';

  @override
  String get login_forgotPassword => 'Şifreyi mi unuttunuz?';

  @override
  String get login_forgotPasswordTitle => 'Şifre sıfırlama Şifre';

  @override
  String get login_forgotPasswordLabel => 'E-posta';

  @override
  String get login_forgotPasswordHint => 'Kayıtlı e-postanızı girin';

  @override
  String get login_forgotPasswordSend => 'Gönder E-posta gönder';

  @override
  String get login_forgotPasswordInvalidEmail =>
      'Lütfen geçerli bir e-posta adresi girin';

  @override
  String get login_signUpButton => 'Hesap oluştur';

  @override
  String get login_signInButton => 'Giriş yap';

  @override
  String get login_toggleSignUp => 'Bir hesabınız yok mu? Kayıt Ol';

  @override
  String get login_toggleSignIn =>
      'Zaten bir hesabı var mı? Sign In already have an account?';

  @override
  String get login_agreementSignUp =>
      'İmzalayarak, bizim için aynı fikirdesiniz';

  @override
  String get login_agreementSignIn =>
      'Devam ederek, bizim için aynı fikirdesiniz';

  @override
  String get login_termsOfService => 'Kullanım koşulları';

  @override
  String get login_privacyPolicy => 'Gizlilik politikası';

  @override
  String get login_and => 've';

  @override
  String get login_icp => '鲁ICP备2026019011号-2A';

  @override
  String get login_googleFailed =>
      'Google işareti başarısız oldu, lütfen tekrar deneyin';

  @override
  String get login_appleFailed =>
      'Apple işareti başarısız oldu, lütfen tekrar deneyin';

  @override
  String get analysis_scoreExcellent => 'Mükemmel';

  @override
  String get analysis_scoreGood => 'İyi';

  @override
  String get analysis_scoreFair => 'Orta';

  @override
  String get analysis_scorePoor => 'Dikkat';

  @override
  String get analysis_processingLight => 'Az işlenmiş';

  @override
  String get analysis_processingMedium => 'Orta düzeyde işlenmiş';

  @override
  String get analysis_processingHigh => 'Çok işlenmiş';

  @override
  String get analysis_processingUnknown => 'Bilinmiyor';

  @override
  String get analysis_ingredientHigh => 'Yüksek risk';

  @override
  String get analysis_ingredientSafe => 'Güvenli';

  @override
  String get analysis_ingredientCaution => 'Dikkat';

  @override
  String get analysis_ingredientAdditive => 'Katkı maddesi';

  @override
  String get analysis_ingredientNormal => 'Normal';

  @override
  String get analysis_unknownFood => 'Bilinmeyen yiyecekler';

  @override
  String get analysis_pendingModel => 'Pending model yanıt';

  @override
  String get analysis_processingLabel => 'İşleme';

  @override
  String get analysis_resultTitle => 'Analiz sonucu';

  @override
  String get analysis_ingredientSection => 'İçerik analizi';

  @override
  String get analysis_fieldFunction => 'İşlev';

  @override
  String get analysis_fieldNutrition => 'Besin değeri';

  @override
  String get analysis_fieldComplianceProcessing => 'Uyum/Processinging';

  @override
  String get analysis_fieldRisk => 'Risk';

  @override
  String get analysis_fieldAdvice => 'Öneri';

  @override
  String get analysis_expandAll => 'Hepsini göster';

  @override
  String get analysis_collapseAll => 'Çalt Malzemeler';

  @override
  String analysis_itemsRemaining(Object count) {
    return '$count daha fazla malzeme gizli saklı';
  }

  @override
  String get analysis_generatingDetails =>
      'Detaylı bileşen analizi oluşturulur, lütfen bekleyin.';

  @override
  String get analysis_noDetails => 'Henüz ayrıntılı madde bilgisi yok.';

  @override
  String get analysis_detailFailed => 'Detaylı analiz başarısız oldu';

  @override
  String get analysis_detailGenerating => 'Ayrıntılı analiz hazırlanıyor';

  @override
  String get analysis_detailError =>
      'Detaylı sonuç yanlış hata düzeltme hatası';

  @override
  String get analysis_detailFailedMessage =>
      'Model bize uygulanabilir yapılandırılmış sonuçlar vermedi. Lütfen analizi yeniden ifade edin.';

  @override
  String get analysis_detailGeneratingMessage =>
      'Preliminary sonuçlar mevcuttur. Detaylı analiz takviye edilir. manuel olarak bekleyebilir veya yenileme yapabilirsiniz.';

  @override
  String get analysis_detailErrorMessage =>
      'En son yenileme başarısız oldu, ancak gösterilen sonuçlar etkilenmez. tekrar deneyin.';

  @override
  String get analysis_generating => 'Genating Gening';

  @override
  String get analysis_refetch => 'Re-fetch Sonuçları';

  @override
  String get analysis_refreshDetails => 'Yeni Detaylar';

  @override
  String get analysis_extraInfo => 'Tamamlayıcı Bilgi';

  @override
  String get analysis_extraDesc =>
      'Burada gösterilen ek iddia analizi ve yenileme durumu.';

  @override
  String get analysis_disclaimer => 'Feragatname';

  @override
  String get analysis_disclaimerContent =>
      'Bu analiz, bileşen listesinden ve kamu kaynaklarından bir AI modeli tarafından oluşturulur. Sadece referans için ve tıbbi veya yasal tavsiye değildir.\nGıda katkı bilgileri GB 2760-2024 ve halk kaynaklarına atıfta bulunur.\nDüzenlemesel uyumluluk düzenleyiciler ve ürün etiketi tarafından belirlenir.\nBelirli sağlık endişeleri için bir doktor veya diyetçiye danışın.';

  @override
  String get analysis_reportClaimTitle => 'Talepler Analizi';

  @override
  String get analysis_reportPollTitle => 'Kirlilik Durumu';

  @override
  String get analysis_reportPollError => 'Son yenileme hatası';

  @override
  String get analysis_reportDetailTitle => 'Detaylı Analiz durumu';

  @override
  String get analysis_reportDetailError =>
      'Detaylı bileşen analizi başarısız oldu';

  @override
  String get analysis_labelCompliance => 'Uyumluluk';

  @override
  String get analysis_labelProcessing => 'İşleme';

  @override
  String get history_sourceImage => 'Görsel tarama';

  @override
  String get history_sourceManual => 'Elle gir';

  @override
  String get history_sourceDefault => 'Malzeme Analizi';

  @override
  String get history_all => 'Bütün Hepsi';

  @override
  String get history_meals => 'Kalori';

  @override
  String get history_adjusted => 'Porsiyon değişti';

  @override
  String get history_title => 'Analiz Tarihi';

  @override
  String get history_description =>
      'Detaylar için Tap, yenilemeye veya swipe\'yi silmek için bıraktı.';

  @override
  String history_metricTotal(Object count) {
    return 'Toplam ${count}23';
  }

  @override
  String history_metricHealthy(Object count) {
    return 'Sağlıklı $count';
  }

  @override
  String history_metricAttention(Object count) {
    return 'Dikkat $count';
  }

  @override
  String get history_emptyTitle => 'Henüz analiz tarihi yok';

  @override
  String get history_emptyDesc =>
      'İlk sonucunuzu kurtarmak için bir yemek veya malzeme fotoğrafı alın.';

  @override
  String get history_deleteTitle => 'Onay Delete';

  @override
  String get history_deleteContent =>
      'Bu analiz rekorunu silmek istediğinizden emin misiniz?';

  @override
  String get history_delete => 'Sil';

  @override
  String get history_deleteSuccess => 'Deleted başarıyla';

  @override
  String get history_unnamedProduct => 'Unnamed Ürün';

  @override
  String history_ingredientCount(Object count) {
    return '$count malzeme';
  }

  @override
  String get duel_loginPrompt => 'Düelloya katılmak için giriş yap';

  @override
  String get duel_loginDesc =>
      'Kart topla, diğer dedektiflere meydan oku ve sonuçları incele.';

  @override
  String get camera_ocrUnavailable =>
      'Text tanıma kullanılamaz. Tekrar deneyin veya malzemelere manuel olarak gir.';

  @override
  String get history_loginPrompt => 'Analiz tarihini görmek için oturum açın';

  @override
  String get history_loginDesc =>
      'kalorileri gözden geçirmek için oturum açın, porsiyonları ayarlayın ve öğe analizlerini tekrarlayın.';

  @override
  String get history_loginButton => 'Giriş yap / Hesap oluştur';

  @override
  String get history_syncing => 'Tarih senkronize etmek...';

  @override
  String history_previewIngredients(Object count) {
    return 'Detaylı analiz görmek için $count malzeme. Tap.';
  }

  @override
  String get history_previewDefault =>
      'Tam bileşen analizi ve kişiselleştirilmiş ipuçları görüntüle.';

  @override
  String get subscription_purchaseCancelled => 'Satın alma iptal edildi';

  @override
  String get subscription_purchaseFailed =>
      'Satın alma başarısız oldu, lütfen daha sonra deneyin';

  @override
  String get subscription_purchaseError => 'Satın alma başarısız oldu';

  @override
  String get subscription_restoreSuccess => 'Satın Almalar restore edildi';

  @override
  String get subscription_restoreNotFound =>
      'Hiçbir satın alma geri yüklemek için bulunamadı';

  @override
  String get subscription_restoreFailed =>
      'Geri yükleme başarısız oldu, lütfen daha sonra deneyin';

  @override
  String get subscription_restoreError => 'geri yükleme başarısız oldu';

  @override
  String get subscription_planAnnual => 'Yıllık';

  @override
  String get subscription_planAnnualDesc =>
      'Sınırsız fotoğraf analizi, albüm yükleme ve tam bir yıl boyunca manuel giriş, kişisel sağlık ipuçları ile';

  @override
  String get subscription_planQuarterly => 'Üç aylık';

  @override
  String get subscription_planQuarterlyDesc =>
      'Sınırsız fotoğraf analizi, albüm yükleme ve üç ay boyunca manuel giriş';

  @override
  String get subscription_planMonthly => 'Aylık';

  @override
  String get subscription_planMonthlyDesc =>
      'Sınırsız fotoğraf analizi, albüm yükleme ve manuel giriş';

  @override
  String get subscription_planDurationYear => '1 yıl';

  @override
  String get subscription_planDurationQuarter => '3 ay';

  @override
  String get subscription_planDurationMonth => '1 ay';

  @override
  String get subscription_bestValue => 'En İyi Değer';

  @override
  String get subscription_unitDay => 'gün';

  @override
  String get subscription_unitWeek => 'hafta';

  @override
  String get subscription_unitMonth => 'ay';

  @override
  String get subscription_unitYear => 'yıl';

  @override
  String get subscription_trialPrefix => 'Ücretsiz deneme';

  @override
  String get subscription_title => 'Pro’ya yükselt';

  @override
  String get subscription_loadError => 'Abonelik seçenekleri yükleyemez';

  @override
  String get subscription_retryHint => 'Lütfen daha sonra tekrar deneyin';

  @override
  String get subscription_infoTitle => 'Abonelik Bilgileri';

  @override
  String get subscription_infoContent =>
      'kilidini açmak için abone olun: fotoğraf analizi, albüm yükleme analizi, manuel bileşen girişi.\nÖdeme iTunes hesabınıza ücretlendirilir. Abonelik mevcut süre sona ermeden 24 saat içinde otomatik olarak yenilenir veya iTunes hesap ayarlarınızda otomatik olarak iptal edilir.';

  @override
  String get subscription_termsOfService => 'Kullanım koşulları';

  @override
  String get subscription_privacyPolicy => 'Gizlilik politikası';

  @override
  String get subscription_restorePurchases => 'Geri yükleme Satın Almaları';

  @override
  String subscription_trialRenewal(Object price, Object trialInfo) {
    return '$trialInfo, sonra $price\'de yenilenir.';
  }

  @override
  String get subscription_subscribeNow => 'Abone olun Now';

  @override
  String get profile_defaultUserName => 'Kullanıcı';

  @override
  String get profile_loggedInUser => 'Giriş yapıldı';

  @override
  String get profile_emailBound => 'Doğrulandı';

  @override
  String get profile_supabaseAccount => 'Supabase hesabı';

  @override
  String get profile_healthProfileEnabled =>
      'Sağlık profili aktif. Analiz, sağlık verilerinize dayanan kişiselleştirilmiş ipuçları içerecektir.';

  @override
  String get profile_healthProfileDisabled =>
      'Sağlığı profilinizi daha doğru bir şeker, tuz ve ihtiyaçlarınız için katkı maddeleri için tamamlayın.';

  @override
  String get profile_editHealthInfo => 'Sağlık bilgilerini düzenle';

  @override
  String get profile_addHealthInfo => 'Sağlık Bilgi Ekle';

  @override
  String get profile_healthInfoTitle => 'Sağlık Bilgileri';

  @override
  String get profile_healthInfoSubtitle =>
      'Bu veriler, modelden diyet uyarılarını ve risk uyarılarını doğrudan etkiler.';

  @override
  String get profile_statsTitle => 'Kullanım Statsleri';

  @override
  String get profile_statsSubtitle =>
      'Analiz kayıtlarına dayanarak bu hesaba senkronize edildi.';

  @override
  String get profile_analysisCount => 'Analizler';

  @override
  String get profile_healthyFood => 'Sağlıklı';

  @override
  String get profile_attentionFood => 'Dikkat';

  @override
  String get profile_accountSection => 'Hesap ve Hizmetler';

  @override
  String get profile_accountSectionDesc =>
      'Hesabınızı yönetin, kılavuzları görün ve veri kullanımını anlayın.';

  @override
  String get profile_helpDesc => 'Anahtarlama, tanıma, analiz ve tarih rehberi';

  @override
  String get profile_privacyPolicyDesc =>
      'Sağlık verileri, görüntüler ve analiz sonuçları nasıl ele alıyoruz';

  @override
  String get profile_icpRecord => 'ICP kaydı';

  @override
  String get profile_deleteAccountDesc =>
      'Sürekli olarak hesabı sil ve tüm analiz tarihi';

  @override
  String get profile_signOutDesc => 'Çıkış yap ve misafir olarak devam et';

  @override
  String get profile_pro => 'Ingredient Detective Pro';

  @override
  String get profile_upgradePro => 'Pro’ya yükselt';

  @override
  String get profile_proActive => 'Aktif';

  @override
  String get profile_proInactive => 'Inaktif';

  @override
  String get profile_proEnabledDesc =>
      'Aktif - görüntü yükleme ve metin analizi kilitlendi';

  @override
  String get profile_proDisabledDesc =>
      'Inaktif - kamerayı, galeriyi ve manuel giriş analizlerini açmaya abone';

  @override
  String get profile_checkingStatus => 'Abonelik statüsünü kontrol edin...';

  @override
  String get profile_signOutTitle => 'Çıkış yap';

  @override
  String get profile_signOutContent =>
      'Geçmişi görmek için tekrar giriş yapmanız gerekecek. Çıkış yapılsın mı?';

  @override
  String get profile_cancel => 'İptal';

  @override
  String get profile_signOutConfirm => 'Çıkış yap';

  @override
  String get profile_deleteAccountTitle => 'Hesabı sil';

  @override
  String get profile_deleteAccountContent =>
      'Hesabınız, tüm analiz tarihiniz ve sağlık bilgileri kalıcı olarak silinecek ve kurtarılamaz.';

  @override
  String get profile_deleteAccountConfirm => 'Hesabı sil';

  @override
  String get profile_finalConfirmTitle => 'Final Onaylama';

  @override
  String get profile_finalConfirmContent =>
      'Bu eylem geri dönüşümlüdür. Onaylama hesabınızı ve tüm verileri hemen silecektir.';

  @override
  String get profile_thinkAgain => 'Tekrar düşün';

  @override
  String get profile_accountDeleted => 'Hesap silindi';

  @override
  String get profile_deleteFailed => 'Delete başarısız oldu:';

  @override
  String get profile_healthDialogTitle => 'Kişisel & Sağlık Bilgileri';

  @override
  String get profile_nickname => 'Takma ad';

  @override
  String get profile_gender => 'Cinsiyet';

  @override
  String get profile_height => 'Yükseklik (cm)';

  @override
  String get profile_weight => 'Ağırlık (kg)';

  @override
  String get profile_healthHistory => 'Sağlık Tarihi';

  @override
  String get profile_healthHistoryHint =>
      'E.g., hipertansiyon, şeker hoşgörüsüzlük, böbrek hastalığı (isteğen)';

  @override
  String get profile_healthNote =>
      'Analiz, yüksek hacimli veya yüksek malzeme uyarıları gibi kişiselleştirilmiş ipuçları için bu verileri kullanır.';

  @override
  String get profile_healthConsent =>
      'Yukarıdaki sağlık bilgilerimin yalnızca bu analiz için üçüncü taraf bir yapay zekâ hizmetine gönderilmesini kabul ediyorum.';

  @override
  String get profile_healthConsentRequired =>
      'Lütfen önce sağlık verilerinin bildirimini okuyun ve kabul edin.';

  @override
  String get profile_save => 'Kaydet';

  @override
  String get profile_ok => 'Tamam';

  @override
  String get profile_male => 'Erkek';

  @override
  String get profile_female => 'Kadın';

  @override
  String get profile_otherGender => 'Diğer';

  @override
  String get profile_noDisclose => 'Belirtmek istemiyorum';

  @override
  String profile_heightFormat(Object v) {
    return '$v cm';
  }

  @override
  String profile_weightFormat(Object v) {
    return '$v kg';
  }

  @override
  String profile_conditionsFormat(Object v) {
    return 'Tarih: $v';
  }

  @override
  String get profile_noHealthData =>
      'Analiz sonuçlarınızda kişiselleştirilmiş diyet uyarıları için sağlık bilgilerini ekleyin.';

  @override
  String get profile_helpTitle => 'Yardım';

  @override
  String get profile_helpStep1 =>
      '1. Bir gıda paketi görüntüyü veya manuel olarak Analiz sayfasındaki maddeler girin.';

  @override
  String get profile_helpStep2 =>
      '2. Sistem içindekiler listesini okur ve model her bileşeni ayrı ayrı analiz eder.';

  @override
  String get profile_helpStep3 =>
      '3.Sağlık bilgilerini eklediyseniz, sonuçlar kişiselleştirilmiş diyet uyarıları içerecektir.';

  @override
  String get profile_helpStep4 =>
      '4. Her analiz, hesabınızın tarihine otomatik olarak uyarılır.';

  @override
  String get profile_loginPromptTitle => 'Full Özellikler için oturum açın';

  @override
  String get profile_loginPromptDesc =>
      'Analiz tarihini görmek için oturum açın, sağlık profilinizi yönetin ve kişiselleştirilmiş diyet uyarıları alın.';

  @override
  String get profile_loginButton => 'Giriş yap / Hesap oluştur';

  @override
  String get ocr_review_title => 'Örnek Malzemeler';

  @override
  String ocr_review_description(Object count) {
    return 'Aşağıda OCR sonucu. Başlangıç analizinden önce içerik düzenleyebilir veya ekleyebilirsiniz.\nOCR $count malzeme tespit etti.';
  }

  @override
  String get ocr_review_enterContent => 'Lütfen içerik içeriği girin';

  @override
  String get ocr_review_productName => 'Ürün Adı (optional)';

  @override
  String get ocr_review_productNameHint => 'E.g., Flavored Yogurt';

  @override
  String get ocr_review_ingredients => 'İçindekiler';

  @override
  String get ocr_review_ingredientsHint =>
      'E.g., buğday un, şeker, sebze yağı, tuz, lezzet';

  @override
  String get ocr_review_delimiterHint =>
      'İpucu: Komas, yarı sömürgeler veya çizgi molaları ile ayrı malzemeler. Beslenme bilgileri (protein, yağ vs.) daha tam bir analiz için de tutulabilir.';

  @override
  String get ocr_review_proOnly => 'Pro Üyeleri Sadece';

  @override
  String get ocr_review_later => 'Daha sonra daha sonra';

  @override
  String get ocr_review_upgradePro => 'Pro’ya yükselt';

  @override
  String get ocr_review_back => 'Geri';

  @override
  String get ocr_review_analyzing => 'Analyating...';

  @override
  String get ocr_review_startAnalysis => 'Analizi başlat';

  @override
  String get ocr_review_analysisFailed => 'Analiz başarısız oldu:';

  @override
  String get login_forgotPasswordUnavailable =>
      'Parola sıfırlama henüz kullanılamıyor. Kayıtlı e-posta adresinizden support@ingredient-detective.com ile iletişime geçin.';

  @override
  String get common_ok => 'Tamam';

  @override
  String get common_close => 'Kapat';

  @override
  String get common_view => 'Görüntüle';

  @override
  String get common_remove => 'Kaldır';

  @override
  String get common_undo => 'Geri al';

  @override
  String get common_failed => 'Lütfen daha sonra tekrar deneyin.';

  @override
  String get common_loadFailed => 'Yüklenemez. Lütfen tekrar deneyin.';

  @override
  String get home_feedback => 'Geri bildirim';

  @override
  String get home_duels => 'Düello';

  @override
  String get home_duelTitle => 'Dedektif düelloları';

  @override
  String get camera_unavailable => 'Hiçbir kamera mevcut değil.';

  @override
  String get camera_initFailure => 'Kameraya başlamayabilir.';

  @override
  String get camera_takeFailure => 'Bir fotoğraf çekmeyebilir.';

  @override
  String get camera_pickFailure => 'Fotoğrafı seçmeyebilir.';

  @override
  String get camera_frameMeal => 'Tüm yemeği çerçevede otur.';

  @override
  String get camera_frameLabel => 'Çerçevedeki tam madde listesini keşfedin.';

  @override
  String get camera_capture => 'Bir fotoğraf çek';

  @override
  String get camera_angle => 'Fotoğraf, yukarıdaki tüm plakayı iyi bir ışıkta.';

  @override
  String get camera_center =>
      'Grafik listesi merkezi ve tüm metinleri odaklanmaya devam edin.';

  @override
  String get camera_switch => 'Kamerayı değiştir';

  @override
  String get camera_quotaLoading => 'Günlük limiti kontrol edin...';

  @override
  String get camera_quick => 'Hızlı analiz';

  @override
  String get camera_meal => 'Kalori';

  @override
  String get camera_label => 'İçindekiler';

  @override
  String get camera_question => 'Kaç kalori?';

  @override
  String get camera_selectLabel => 'Etiket fotoğrafı seç';

  @override
  String get camera_nutrients =>
      'Kalori, protein, yağ ve karbonhidratları tahmin etmek için tabağın tamamını çek.';

  @override
  String get camera_clearLabel =>
      'Tüm bileşen listesinin açık bir görüntüsünü seçin.';

  @override
  String get camera_selectPhoto => 'Fotoğraf seç';

  @override
  String get camera_takeMeal => 'Yemeği çek';

  @override
  String get camera_mealCost => 'Yemek tanınırsa bir analiz hakkı kullanılır.';

  @override
  String get camera_cardRule =>
      'Düello kartları yalnızca fotoğraf analiziyle oluşturulur.';

  @override
  String get meal_breakfast => 'Kahvaltı';

  @override
  String get meal_lunch => 'Öğle';

  @override
  String get meal_dinner => 'Akşam';

  @override
  String get meal_snack => 'Ara öğün';

  @override
  String get meal_energy => 'Kalori';

  @override
  String get meal_carbs => 'Karbonhidrat';

  @override
  String get meal_fat => 'Yağ';

  @override
  String get meal_protein => 'Protein';

  @override
  String get meal_grams => 'g';

  @override
  String get meal_kcal => 'kcal';

  @override
  String get meal_unchanged => 'Orijinal yemek gibi aynı şey hakkında';

  @override
  String meal_more(Object amount) {
    return 'İlk öğünden $amount fazla';
  }

  @override
  String meal_less(Object amount) {
    return 'İlk öğünden $amount az';
  }

  @override
  String get meal_recheck => 'Yiyecek ve porsiyon boyutlarını kontrol edin.';

  @override
  String meal_tip(Object food, Object nutrient) {
    return '$nutrient miktarını değiştirmek için ana kaynak olan $food ile başlayın.';
  }

  @override
  String meal_summary(
    Object amount,
    Object change,
    Object nutrient,
    Object tip,
  ) {
    return '$nutrient ≈ $amount. $change. $tip';
  }

  @override
  String get meal_editTime => 'Saati değiştir';

  @override
  String get meal_future => 'Meal zaman gelecekte olamaz.';

  @override
  String get meal_timeAuto =>
      'Yemek tipini güncellediğinizde, hala manuel olarak seçebilirsiniz.';

  @override
  String get meal_time => 'Öğün saati';

  @override
  String get meal_prev => 'Önceki gün';

  @override
  String get meal_next => 'Sonraki gün';

  @override
  String meal_today(Object count) {
    return 'Bugün · Sayılan öğün: $count';
  }

  @override
  String meal_day(Object count) {
    return 'Günlük alım · Öğün: $count';
  }

  @override
  String meal_estimate(Object value) {
    return '≈ $value kcal';
  }

  @override
  String meal_range(Object range) {
    return 'Tahmini aralık: $range kcal';
  }

  @override
  String get meal_selectionTime =>
      'Fotoğraf zamanı mevcut değildir. seçimi zamanını kullanarak.';

  @override
  String get meal_photoTime => 'Fotoğrafın alındığı zamanı kullanarak.';

  @override
  String get meal_badPhoto =>
      'Fotoğrafı okuyamıyorum. Bir JPEG veya PNG görüntüsü seçin.';

  @override
  String get meal_noFood =>
      'Yiyecek tespit edilmedi. Daha net bir yemek fotoğrafı deneyin.';

  @override
  String get meal_quota =>
      'Günlük limit ulaştı. yarın deneyin veya daha fazla analiz için puanlar alın.';

  @override
  String get meal_invalid =>
      'Güvenilir bir tahmin yok. Başka bir açıdan fotoğraf çekmeye çalışın.';

  @override
  String get meal_failed =>
      'Tahmini mevcut değildir. bağlantınızı kontrol edin ve tekrar deneyin.';

  @override
  String get meal_confirm => 'Yemek fotoğrafını onayla';

  @override
  String get meal_title => 'Kalori tahmini';

  @override
  String get meal_review => 'Bu öğünün kalorisini tahmin et';

  @override
  String get meal_uploadNotice =>
      'Onayladığınızda yemek fotoğrafınız ve paylaşılmasına izin verdiğiniz sağlık bilgileri Qwen’e gönderilir. Sunucumuz tahmini kaydeder, fotoğrafı saklamaz. Kişisel bilgi içeren fotoğraflardan kaçının.';

  @override
  String get meal_cost => 'Yemek tanınırsa bir analiz hakkı kullanılır.';

  @override
  String get meal_busy => 'Yiyecekler tanımlanıyor…';

  @override
  String get meal_send => 'Yükle ve hesapla';

  @override
  String get meal_again => 'Yeniden hesapla';

  @override
  String get meal_reselect => 'Başka fotoğraf seç';

  @override
  String get meal_weight => 'Yenen miktar';

  @override
  String get meal_weightHint => '0.1–10000 g';

  @override
  String get meal_unsaved => 'Kaydedilmemiş değişiklikler';

  @override
  String get meal_discard => 'Değişiklikleri sil';

  @override
  String meal_saved(Object date, Object type) {
    return '✓ $date · $type';
  }

  @override
  String get meal_advice => 'Beslenme önerileri';

  @override
  String get meal_include => 'Günlük toplama ekle';

  @override
  String get meal_includeHint =>
      'Mevcut porsiyonları kullanarak kalori ve besin miktarı.';

  @override
  String get meal_excludeHint => 'Bunu toplamlara eklemeden tahmini kurtarın.';

  @override
  String get meal_scale => 'Ölçeği orijinal porsiyonlarından kalan yiyecekler';

  @override
  String get meal_half => 'Yarım';

  @override
  String get meal_one => 'Bir porsiyon';

  @override
  String get meal_two => 'İki porsiyon';

  @override
  String get meal_items => 'Yemek ayrıntıları';

  @override
  String get meal_edit => 'Ağırlığını değiştirmek için yiyeceğe dokun.';

  @override
  String get meal_autoSave =>
      'Ağırlığı düzenlemek için yiyeceğe dokun. Değişiklikler başka analiz hakkı kullanılmadan otomatik kaydedilir.';

  @override
  String get meal_saveFailed => 'Kaydedilemedi. Tekrar denemek için dokun.';

  @override
  String get meal_restore => 'İlk porsiyonlara dön';

  @override
  String get meal_editWeight => 'Ağırlığı değiştir';

  @override
  String meal_removed(Object food) {
    return '$food';
  }

  @override
  String get meal_disclaimer =>
      'Fotoğraflar kesin porsiyonlar, petrol veya sos gösteremez. Calories ve besinlerin tahminleri, tıbbi tavsiye değil.';

  @override
  String get meal_back => 'Geçmişe dön';

  @override
  String get meal_new => 'Başka bir öğün';

  @override
  String get history_today => 'Bugün';

  @override
  String get history_daily => 'Günlük';

  @override
  String get history_recent => 'Son kayıtlar';

  @override
  String get history_excluded => 'Excluded from buy';

  @override
  String history_counted(Object value) {
    return '✓ ≈ $value kcal';
  }

  @override
  String history_moved(Object date) {
    return '$date\'e taşındı';
  }

  @override
  String get history_emptyDay => 'Bu gün için eşleştirme kayıtları yok';

  @override
  String get duel_alreadyMinted => 'Bu analiz zaten bir karta sahiptir.';

  @override
  String get duel_unverifiedError =>
      'El girişlerinden gelen kartlar listelenemez.';

  @override
  String get duel_full =>
      'Ücretsiz yuvalar yok. Bir kartı ya da bir slot için puanları geri alın.';

  @override
  String get duel_alreadyListed => 'Bu kart zaten piyasada.';

  @override
  String get duel_usedError => 'Bu kart zaten savaştı.';

  @override
  String get duel_defendedError =>
      'Bu kart zaten meydan okuyor ve tekrar listelenemez.';

  @override
  String get duel_limit =>
      'Bugünkü düello hakkın bitti. Yarın tekrar dene veya puan kullan.';

  @override
  String get duel_own => 'Kendi kartınıza meydan okumazsınız.';

  @override
  String get duel_insufficient => 'Yetersiz puan';

  @override
  String get duel_maxError => 'Maksimum seviyeye ulaştı.';

  @override
  String get duel_closed => 'Kapalı listeleme. Başka bir kart deneyin.';

  @override
  String get duel_missing => 'Bu kart için mevcut olan hiçbir malzeme yok.';

  @override
  String get duel_points => 'Dedektif puanı';

  @override
  String duel_record(Object draws, Object losses, Object wins) {
    return 'Galibiyet $wins · Mağlubiyet $losses · Berabere $draws';
  }

  @override
  String get duel_redeem => 'Puan kullan';

  @override
  String get duel_analyses => 'Günlük analiz';

  @override
  String get duel_today => 'Günlük düello';

  @override
  String get duel_slots => 'Pazar yeri';

  @override
  String get duel_cards => 'Kartlarım';

  @override
  String get duel_market => 'Pazar';

  @override
  String get duel_reports => 'Sonuçlar';

  @override
  String get duel_empty => 'Henüz kart yok';

  @override
  String get duel_emptyHint =>
      'Etiket fotoğrafı seç › Analizi başlat › Kart oluştur';

  @override
  String get duel_listed => 'Pazarda';

  @override
  String get duel_unverified => 'Sadece koleksiyon';

  @override
  String get duel_challenged => 'Zaten çoktan meydan okudu.';

  @override
  String get duel_list => 'Pazara koy';

  @override
  String get duel_listings => 'İlanlarım';

  @override
  String get duel_keep => 'Kazanan bir savunucusu piyasada kalır.';

  @override
  String get duel_flipHint =>
      'Kartlar açılana kadar yalnızca arka yüzleri görünür.';

  @override
  String get duel_marketEmpty => 'Uygun kart yok';

  @override
  String get duel_wait =>
      'Bir kart listesi ve diğer dedektiflerin sizi meydan okumasını bekleyin.';

  @override
  String duel_challenges(Object count) {
    return 'Meydan okumalar: $count';
  }

  @override
  String duel_counts(Object additives, Object ingredients) {
    return 'İçindekiler $ingredients · Katkılar $additives';
  }

  @override
  String get duel_yours => 'Senin listen listesi';

  @override
  String get duel_withdraw => 'Geri çek';

  @override
  String get duel_challenge => 'Düello';

  @override
  String get duel_noResults => 'Henüz sonuç yok';

  @override
  String get duel_start =>
      'Piyasadan bir kart seçin, sağlık veya zararları karşılaştırın ve sonucu görmeye dön.';

  @override
  String get duel_drawShort => 'Berabere';

  @override
  String get duel_win => 'Galibiyet';

  @override
  String get duel_loss => 'Mağlubiyet';

  @override
  String get duel_attacked => 'Saldırdım';

  @override
  String get duel_defended => 'Savundum';

  @override
  String get duel_health => 'Sağlık';

  @override
  String get duel_harm => 'Zarar';

  @override
  String duel_earned(Object points) {
    return '+$points puan';
  }

  @override
  String get duel_listQuestion => 'Pazara koyulsun mu?';

  @override
  String duel_listConfirm(Object card) {
    return '$card pazarda kapalı görünür. Kazanırsa kalır, kaybeder veya berabere kalırsa kaldırılır. En fazla 3 düello.';
  }

  @override
  String get duel_publish => 'Pazara koy';

  @override
  String get duel_waiting => 'Bir meydan okumak ve bir meydan okuma beklemek.';

  @override
  String get duel_listFailed => 'Kartı listeleyemez. Tekrar deneyin.';

  @override
  String get duel_withdrawn => 'Listelenen liste.';

  @override
  String get duel_withdrawFailed => 'Kartı geri çekmeyebilir. Tekrar deneyin.';

  @override
  String get duel_noVerified => 'Oynamak için mevcut doğrulanmış kartlar yok.';

  @override
  String get duel_failed => 'Challenge başarısız oldu. Tekrar deneyin.';

  @override
  String get duel_flip => 'Kart düellosu';

  @override
  String get duel_opponent => 'Rakip';

  @override
  String get duel_select => 'Kartını seç';

  @override
  String get duel_dimension => 'Puan türünü seç';

  @override
  String get duel_healthMode => 'Sağlık';

  @override
  String get duel_harmMode => 'Zarar';

  @override
  String get duel_higherHealth => 'Yüksek sağlık puanı kazanır';

  @override
  String get duel_higherHarm => 'Yüksek zarar puanı kazanır';

  @override
  String get duel_mine => 'Puanım';

  @override
  String get duel_play => 'Kartları aç · 1 düello';

  @override
  String get duel_rules =>
      'Sunucu sonucu belirleyene kadar rakibin kartı gizlidir. Her kart bir kez saldırabilir. Savunmada kazanan kart pazarda kalır.';

  @override
  String get duel_draw => 'Berabere';

  @override
  String get duel_attackWin => 'Saldırı kazandı';

  @override
  String get duel_defenseWin => 'Savunma başarılı';

  @override
  String get duel_attackLoss => 'Saldırı kaybetti';

  @override
  String get duel_defenseLoss => 'Savunma başarısız';

  @override
  String get duel_youAttack => 'Saldırınız senin saldırın';

  @override
  String get duel_theyAttack => 'Onların saldırısı';

  @override
  String get duel_youDefend => 'Senin savunman';

  @override
  String get duel_theyDefend => 'Onların savunmaları';

  @override
  String get duel_fixed =>
      'Puanlar kartların oluşturulduğunda sabitlenir. sunucu sonuca karar verir.';

  @override
  String duel_redeemTitle(Object item) {
    return '$item alınsın mı?';
  }

  @override
  String duel_price(Object cost) {
    return '$cost puan';
  }

  @override
  String get duel_accept => 'Takası onayla';

  @override
  String duel_redeemed(Object item) {
    return 'Alındı · $item';
  }

  @override
  String get duel_redeemFailed => 'Değişim başarısız oldu. Tekrar deneyin.';

  @override
  String get duel_earnMore => 'Puan toplamak için daha fazla düello kazan.';

  @override
  String get duel_expires =>
      'Düellolarda puan kazan. Puanla alınan ek haklar gün sonunda sona erer.';

  @override
  String get duel_max => 'En yüksek';

  @override
  String get duel_pending => 'Puanlar kullanılıyor…';

  @override
  String get duel_ingredientCount => 'İçindekiler';

  @override
  String get duel_additives => 'Katkılar';

  @override
  String get duel_highRisk => 'Yüksek risk';

  @override
  String get duel_caution => 'Dikkat';

  @override
  String get duel_verification => 'Doğrulama';

  @override
  String get duel_verified => 'Doğrulandı';

  @override
  String get duel_collection => 'Sadece koleksiyon';

  @override
  String get duel_attack => 'Saldırı';

  @override
  String get duel_used => 'Kullanıldı';

  @override
  String get duel_available => '1 kullanım';

  @override
  String get duel_defense => 'Savunma';

  @override
  String get duel_canList => 'Bir kez listelenebilir';

  @override
  String get duel_ingredients => 'Tüm içindekiler';

  @override
  String duel_frozen(Object version) {
    return 'Kart puanları Yaratılışta sabitlenir (vers $version). Yeni kurallar bu kartı değiştirmeyecektir.';
  }

  @override
  String get duel_legendary => 'Efsanevi';

  @override
  String get duel_epic => 'Destansı';

  @override
  String get duel_rare => 'Nadir';

  @override
  String get duel_common => 'Sıradan';

  @override
  String get duel_detective => 'Dedektif';

  @override
  String get duel_reset => 'Yarın sıfırlanır';

  @override
  String get duel_simple => 'Çok az bileşen';

  @override
  String get duel_clean => 'Belirgin risk yok';

  @override
  String get duel_reveal => 'Puanları ortaya çıkarmak için Flip.';

  @override
  String get duel_created => 'Koleksiyona eklendi · Düello › Kartlarım';

  @override
  String get duel_manual =>
      'Bir kart oluşturmak için manuel giriş yerine bir fotoğraf kullanın.';

  @override
  String get duel_noData => 'Bu analiz için mevcut olan hiçbir malzeme yok.';

  @override
  String get duel_mintFailed => 'Kartı yaratamaz. Tekrar deneyin.';

  @override
  String get duel_manualHint =>
      'Kılavuz girişleri kart haline gelemez. Bir fotoğraf analiz edin ve sonuçların alt kısmında bir kart oluşturun.';

  @override
  String get duel_added => 'Koleksiyona eklendi';

  @override
  String get duel_create => 'Bu analizden bir kart oluştur';

  @override
  String get duel_listHint => 'Düello › Kartlarım › Pazara koy';

  @override
  String get duel_canTrade => 'Düello › Pazara koy';

  @override
  String get duel_cardHint =>
      'Kart bu puanı tutar. Sadece sırtına ipuçları piyasada görünür.';

  @override
  String get duel_mint => 'Kart oluştur';

  @override
  String get auth_invalid => 'Yanlış e-posta veya şifre.';

  @override
  String get auth_registered =>
      'E-posta zaten kayıtlıdır. Bunun yerine oturum açın.';

  @override
  String get auth_unavailable =>
      'Hizmet kullanılamaz. Daha sonra tekrar deneyin.';

  @override
  String get profile_version => 'Şimdiki sürüm';

  @override
  String get profile_update => 'Güncellemeler için kontrol';

  @override
  String get profile_appStore => 'App Store\'dan uygulamayı güncelleyin.';

  @override
  String get profile_upToDate => 'Uygulamanız tarihe kadar.';

  @override
  String get profile_checking => 'Güncellemeler için kontrol edin...';

  @override
  String get update_downloadError => 'Download başarısız oldu';

  @override
  String get update_browser => 'Tarayıcınızda indirme sayfasını açmak yerine.';

  @override
  String get update_retry =>
      'İndirme başarısız oldu. bağlantınızı kontrol edin ve tekrar deneyin.';

  @override
  String get update_open => 'İndirme sayfasını aç';

  @override
  String get update_permission => 'Kurulum izni gerekli';

  @override
  String get update_installHelp =>
      'Bu uygulamanın sistem ayarlarında güncelleştirmeleri yüklemesine izin verin ve tekrar deneyin.';

  @override
  String get update_busy => 'Güncelleme indiriliyor';

  @override
  String get update_available => 'Güncellemeler mevcut Güncellemeler';

  @override
  String get update_changes =>
      'Bu güncelleme, gelişmeler ve bug düzeltmeleri içerir.';

  @override
  String get update_distributor =>
      'Pgyer\'den bu güncelleme şu anki sürümü değiştirir ve analiz tarihinizi tutar.';

  @override
  String get update_now => 'Güncelleme şimdi';

  @override
  String get permission_camera => 'Kamera erişimi gerekli';

  @override
  String get permission_photos => 'Gerekli Photo access gerekli';

  @override
  String get permission_cameraPurpose =>
      'Analiz için öğünlerin veya içindekiler listesinin fotoğrafını kamerayla çekin.';

  @override
  String get permission_photosPurpose =>
      'Analiz edilecek öğün veya içindekiler listesi fotoğraflarını seçin.';

  @override
  String get permission_hint =>
      'Cihazınızda bu uygulama için erişime izin verin, sonra geri dönün ve tekrar deneyin.';

  @override
  String get permission_closeApp => 'Uygulamayı kapat';
}
