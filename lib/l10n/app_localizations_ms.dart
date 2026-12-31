// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get common_cancel => 'Batal';

  @override
  String get common_confirm => 'Sahkan';

  @override
  String get common_back => 'Kembali';

  @override
  String get common_save => 'Simpan';

  @override
  String get common_loading => 'Memuatkan…';

  @override
  String get common_error => 'Ralat berlaku';

  @override
  String get common_retry => 'Cuba lagi';

  @override
  String get home_title => 'Ingredient Detective';

  @override
  String get home_scanButton => 'Imbas';

  @override
  String get home_inputButton => 'Masukkan sendiri';

  @override
  String get profile_language => 'Bahasa';

  @override
  String get profile_signOut => 'Log keluar';

  @override
  String get profile_healthProfile => 'Profil kesihatan';

  @override
  String get profile_editProfile => 'Ubah maklumat kesihatan';

  @override
  String get profile_subscription => 'Langganan';

  @override
  String get profile_help => 'Bantuan';

  @override
  String get profile_privacyPolicy => 'Dasar privasi';

  @override
  String get profile_deleteAccount => 'Padam akaun';

  @override
  String get analysis_score => 'Skor kesihatan';

  @override
  String get analysis_compliance => 'Semakan label';

  @override
  String get analysis_complianceNoObviousIssue => 'Tiada isu ketara';

  @override
  String get analysis_complianceCheckLabel => 'Semak label';

  @override
  String get analysis_complianceInsufficient => 'Maklumat tidak mencukupi';

  @override
  String get analysis_scoreBasis => 'Butiran skor';

  @override
  String get analysis_scoreBasisHighRiskAdditive =>
      'Bahan tambahan berisiko tinggi';

  @override
  String get analysis_scoreBasisCautionAdditive =>
      'Bahan tambahan yang perlu diberi perhatian';

  @override
  String get analysis_scoreBasisAdditiveCount => 'Banyak bahan tambahan';

  @override
  String get analysis_scoreBasisSugarFirst => 'Gula antara tiga ramuan pertama';

  @override
  String get analysis_scoreBasisSaltFirst =>
      'Garam atau natrium antara tiga ramuan pertama';

  @override
  String get analysis_scoreBasisFatFirst =>
      'Minyak atau lemak antara tiga ramuan pertama';

  @override
  String get analysis_scoreBasisUltraProcessed =>
      'Mengandungi perisa, pewarna dan pemekat';

  @override
  String get analysis_scoreBasisProcessingHigh => 'Tahap pemprosesan tinggi';

  @override
  String get analysis_basisVerified => 'Rujukan';

  @override
  String get analysis_basisUnverified => 'Penilaian model';

  @override
  String get analysis_streamWaitingHeader => 'Menunggu hasil analisis…';

  @override
  String get analysis_streamGenerating => 'Menjana analisis…';

  @override
  String analysis_quotaRemaining(Object count) {
    return 'Baki analisis hari ini: $count';
  }

  @override
  String get analysis_quotaExceeded => 'Had analisis harian dicapai.';

  @override
  String get analysis_rateLimited =>
      'Terlalu banyak permintaan. Cuba lagi sebentar lagi.';

  @override
  String get analysis_cachedHint => 'Hasil analisis terdahulu digunakan.';

  @override
  String get analysis_retry => 'Cuba lagi';

  @override
  String get analysis_errorGeneric => 'Analisis gagal. Cuba lagi kemudian.';

  @override
  String get analysis_errorTimeout => 'Masa analisis tamat. Cuba lagi.';

  @override
  String get analysis_errorOutput => 'Hasil analisis tidak sah. Cuba lagi.';

  @override
  String get analysis_errorNoIngredients => 'Tiada ramuan dikesan.';

  @override
  String get analysis_errorImageTooLarge =>
      'Imej terlalu besar atau tidak disokong. Kecilkan saiznya dan cuba lagi.';

  @override
  String get analysis_warnings => 'Amaran';

  @override
  String get analysis_overallAssessment => 'Penilaian keseluruhan';

  @override
  String get analysis_personalizedAdvice => 'Nasihat untuk anda';

  @override
  String get analysis_streamAdvice => 'Menyediakan nasihat pemakanan…';

  @override
  String get analysis_recommendations => 'Cadangan';

  @override
  String get analysis_ingredients => 'Ramuan';

  @override
  String get analysis_processing => 'Tahap pemprosesan';

  @override
  String get error_sessionExpired => 'Sesi tamat. Sila log masuk semula.';

  @override
  String get error_ocrFailed => 'Pengecaman teks gagal.';

  @override
  String get error_analysisFailed => 'Analisis gagal.';

  @override
  String get error_networkError => 'Masalah rangkaian. Semak sambungan anda.';

  @override
  String get error_unknown => 'Ralat tidak diketahui';

  @override
  String get error_unauthorized => 'Akses tidak dibenarkan';

  @override
  String get error_fetchHistoryFailed => 'Gagal memuatkan sejarah';

  @override
  String get error_deleteFailed => 'Gagal memadam';

  @override
  String get error_accountDeleteFailed => 'Gagal memadam akaun';

  @override
  String get error_subscriptionFailed => 'Gagal mendapatkan status langganan';

  @override
  String get error_syncSubscriptionFailed =>
      'Gagal menyegerakkan status langganan';

  @override
  String get error_notConfigured => 'API belum dikonfigurasikan.';

  @override
  String get error_analysisResultFailed => 'Gagal mendapatkan hasil analisis';

  @override
  String get home_startAnalysis => 'Mulakan analisis';

  @override
  String get home_history => 'Sejarah';

  @override
  String get home_profile => 'Profil';

  @override
  String get home_tagline => 'Imbas ramuan untuk memahami kandungan makanan';

  @override
  String get home_permissionTest => 'Uji kebenaran';

  @override
  String get home_analysisTab => 'Imbas';

  @override
  String get home_historyTab => 'Sejarah';

  @override
  String get guest_trial =>
      'Cuba satu analisis percuma sebagai tetamu. Hasil tidak disimpan.';

  @override
  String get guest_mealUpload =>
      'Selepas pengesahan, foto makanan akan dihantar ke Qwen. Elakkan foto yang mengandungi maklumat peribadi.';

  @override
  String get camera_loginPrompt =>
      'Percubaan percuma telah digunakan. Log masuk untuk meneruskan.';

  @override
  String get camera_loginRegister => 'Log masuk / Cipta akaun';

  @override
  String get camera_proExclusive => 'Eksklusif untuk Pro';

  @override
  String get camera_proDescription =>
      'Analisis ramuan melalui kamera, galeri dan input manual ialah ciri Pro. Sejarah, profil dan ciri lain masih boleh digunakan.';

  @override
  String get camera_later => 'Kemudian';

  @override
  String get camera_upgradePro => 'Naik taraf kepada Pro';

  @override
  String get camera_cropTitle => 'Pilih kawasan senarai ramuan';

  @override
  String get camera_confirm => 'Sahkan';

  @override
  String get camera_ocrFailedMessage =>
      'Teks ramuan tidak dapat dibaca. Gunakan foto yang lebih jelas atau masukkan ramuan secara manual.';

  @override
  String get camera_ocrError => 'Pengecaman teks gagal';

  @override
  String get camera_manualInputError =>
      'Masukkan sekurang-kurangnya satu ramuan';

  @override
  String get camera_manualInputTitle => 'Masukkan ramuan secara manual';

  @override
  String get camera_imagePrefix => 'Imej:';

  @override
  String get camera_productName => 'Nama produk (pilihan)';

  @override
  String get camera_ingredientsLabel => 'Ramuan';

  @override
  String get camera_ingredientsHint =>
      'Contohnya tepung, gula, minyak sayuran, garam, perisa';

  @override
  String get camera_continueAnalysis => 'Teruskan analisis';

  @override
  String get camera_error => 'Ralat';

  @override
  String get camera_preparing => 'Menyediakan analisis…';

  @override
  String get camera_whatYouGet => 'Maklumat yang anda dapat';

  @override
  String get camera_healthScoreTitle => 'Skor dan penilaian kesihatan';

  @override
  String get camera_healthScoreDesc =>
      'Kenal pasti perkara yang perlu diberi perhatian sebelum membeli.';

  @override
  String get camera_ingredientAnalysisTitle => 'Analisis ramuan';

  @override
  String get camera_ingredientAnalysisDesc =>
      'Ketahui fungsi setiap ramuan dalam makanan.';

  @override
  String get camera_healthReminderTitle =>
      'Peringatan berdasarkan profil kesihatan';

  @override
  String get camera_healthReminderDesc =>
      'Panduan khusus untuk kawalan gula, berat badan atau keadaan kesihatan kronik.';

  @override
  String get camera_proActive => 'Pro aktif. Analisis foto dan teks tersedia.';

  @override
  String get camera_proLocked => 'Pro tidak aktif. Ciri analisis dikunci.';

  @override
  String get camera_upgrade => 'Naik taraf';

  @override
  String get camera_takePhotoDesc =>
      'Buka kamera untuk mengambil gambar senarai ramuan.';

  @override
  String get camera_recommended => 'Ambil foto ramuan';

  @override
  String get camera_fromGallery => 'Galeri';

  @override
  String get camera_galleryDesc =>
      'Muat naik foto bungkusan untuk pengecaman dan analisis.';

  @override
  String get camera_manualInputDesc =>
      'Masukkan nama produk dan ramuan secara manual jika tiada foto yang jelas.';

  @override
  String get camera_manualInputButton => 'Masukkan sendiri';

  @override
  String get camera_photoTipsTitle => 'Cara mengambil foto yang lebih jelas';

  @override
  String get camera_mealTips =>
      'Pastikan seluruh pinggan kelihatan. Anda boleh mengambil gambar beberapa hidangan serentak dan melaraskan saiz setiap hidangan kemudian.';

  @override
  String get camera_mealNote =>
      'Minyak dan ramuan tersembunyi sukar dikenal pasti. Julat kalori ialah anggaran.';

  @override
  String get camera_packageTips =>
      'Ratakan bungkusan dan halakan kamera terus ke label. Elakkan silau dan pastikan seluruh senarai ramuan kelihatan.';

  @override
  String get camera_packageNote =>
      'Semak dan sunting ramuan sebelum melihat tahap pemprosesan, nota label dan nasihat pemakanan.';

  @override
  String get login_subtitleSignUp => 'Cipta akaun untuk bermula';

  @override
  String get login_subtitleSignIn =>
      'Log masuk untuk menyimpan dan menyemak semula analisis anda.';

  @override
  String get login_emailLogin => 'Log masuk dengan e-mel';

  @override
  String get login_emailLabel => 'E-mel';

  @override
  String get login_emailHint => 'name@example.com';

  @override
  String get login_emailRequired => 'Sila masukkan e-mel anda';

  @override
  String get login_emailInvalid => 'Masukkan alamat e-mel yang sah';

  @override
  String get login_passwordLabel => 'Kata laluan';

  @override
  String get login_passwordHint => 'Sekurang-kurangnya 6 aksara';

  @override
  String get login_passwordRequired => 'Sila masukkan kata laluan anda';

  @override
  String get login_passwordMinLength =>
      'Kata laluan mesti mengandungi sekurang-kurangnya 6 aksara';

  @override
  String get login_confirmPasswordLabel => 'Sahkan kata laluan';

  @override
  String get login_confirmPasswordHint => 'Masukkan semula kata laluan anda';

  @override
  String get login_confirmPasswordRequired => 'Sila sahkan kata laluan anda';

  @override
  String get login_passwordsNotMatch => 'Kata laluan tidak sepadan';

  @override
  String get login_forgotPassword => 'Lupa kata laluan?';

  @override
  String get login_forgotPasswordTitle => 'Tetapkan semula kata laluan';

  @override
  String get login_forgotPasswordLabel => 'E-mel';

  @override
  String get login_forgotPasswordHint => 'Masukkan e-mel berdaftar anda';

  @override
  String get login_forgotPasswordSend => 'Hantar e-mel';

  @override
  String get login_forgotPasswordInvalidEmail =>
      'Masukkan alamat e-mel yang sah';

  @override
  String get login_signUpButton => 'Cipta akaun';

  @override
  String get login_signInButton => 'Log masuk';

  @override
  String get login_toggleSignUp => 'Belum mempunyai akaun?';

  @override
  String get login_toggleSignIn => 'Sudah mempunyai akaun?';

  @override
  String get login_agreementSignUp => 'Dengan mendaftar, anda bersetuju dengan';

  @override
  String get login_agreementSignIn =>
      'Dengan meneruskan, anda bersetuju dengan';

  @override
  String get login_termsOfService => 'Terma perkhidmatan';

  @override
  String get login_privacyPolicy => 'Dasar privasi';

  @override
  String get login_and => 'dan';

  @override
  String get login_icp => '鲁ICP备2026019011号-2A';

  @override
  String get login_googleFailed => 'Log masuk melalui Google gagal. Cuba lagi.';

  @override
  String get login_appleFailed => 'Log masuk melalui Apple gagal. Cuba lagi.';

  @override
  String get analysis_scoreExcellent => 'Cemerlang';

  @override
  String get analysis_scoreGood => 'Baik';

  @override
  String get analysis_scoreFair => 'Sederhana';

  @override
  String get analysis_scorePoor => 'Perlu perhatian';

  @override
  String get analysis_processingLight => 'Pemprosesan minimum';

  @override
  String get analysis_processingMedium => 'Pemprosesan sederhana';

  @override
  String get analysis_processingHigh => 'Pemprosesan tinggi';

  @override
  String get analysis_processingUnknown => 'Tidak diketahui';

  @override
  String get analysis_ingredientHigh => 'Risiko tinggi';

  @override
  String get analysis_ingredientSafe => 'Selamat';

  @override
  String get analysis_ingredientCaution => 'Awas';

  @override
  String get analysis_ingredientAdditive => 'Bahan tambahan';

  @override
  String get analysis_ingredientNormal => 'Biasa';

  @override
  String get analysis_unknownFood => 'Makanan tidak diketahui';

  @override
  String get analysis_pendingModel => 'Menunggu penilaian model';

  @override
  String get analysis_processingLabel => 'Pemprosesan';

  @override
  String get analysis_resultTitle => 'Hasil analisis';

  @override
  String get analysis_ingredientSection => 'Analisis ramuan';

  @override
  String get analysis_fieldFunction => 'Fungsi';

  @override
  String get analysis_fieldNutrition => 'Nilai pemakanan';

  @override
  String get analysis_fieldComplianceProcessing => 'Pematuhan dan pemprosesan';

  @override
  String get analysis_fieldRisk => 'Risiko';

  @override
  String get analysis_fieldAdvice => 'Nasihat';

  @override
  String get analysis_expandAll => 'Kembangkan semua';

  @override
  String get analysis_collapseAll => 'Runtuhkan semua';

  @override
  String analysis_itemsRemaining(Object count) {
    return 'Ramuan lain yang disembunyikan: $count';
  }

  @override
  String get analysis_generatingDetails => 'Menjana butiran…';

  @override
  String get analysis_noDetails => 'Tiada butiran tersedia';

  @override
  String get analysis_detailFailed => 'Analisis terperinci gagal';

  @override
  String get analysis_detailGenerating => 'Menjana analisis terperinci';

  @override
  String get analysis_detailError => 'Ralat analisis terperinci';

  @override
  String get analysis_detailFailedMessage =>
      'Analisis ramuan terperinci gagal. Cuba lagi.';

  @override
  String get analysis_detailGeneratingMessage =>
      'Analisis ramuan terperinci sedang disediakan.';

  @override
  String get analysis_detailErrorMessage =>
      'Butiran tidak tersedia. Cuba lagi kemudian.';

  @override
  String get analysis_generating => 'Menjana…';

  @override
  String get analysis_refetch => 'Muat semula';

  @override
  String get analysis_refreshDetails => 'Muat semula butiran';

  @override
  String get analysis_extraInfo => 'Maklumat tambahan';

  @override
  String get analysis_extraDesc =>
      'Analisis tuntutan tambahan dan status muat semula dipaparkan di sini.';

  @override
  String get analysis_disclaimer => 'Penafian';

  @override
  String get analysis_disclaimerContent =>
      'Analisis ini dijana oleh model AI berdasarkan senarai ramuan dan sumber awam. Maklumat ini hanya untuk rujukan dan bukan nasihat perubatan atau undang-undang.\nMaklumat bahan tambahan makanan merujuk kepada GB 2760-2024 dan sumber awam.\nPematuhan tertakluk pada penilaian pihak berkuasa dan label produk.\nRujuk doktor atau pakar diet untuk masalah kesihatan tertentu.';

  @override
  String get analysis_reportClaimTitle => 'Analisis tuntutan produk';

  @override
  String get analysis_reportPollTitle => 'Status semakan';

  @override
  String get analysis_reportPollError => 'Ralat muat semula terakhir';

  @override
  String get analysis_reportDetailTitle => 'Status analisis terperinci';

  @override
  String get analysis_reportDetailError => 'Analisis ramuan terperinci gagal';

  @override
  String get analysis_labelCompliance => 'Pematuhan';

  @override
  String get analysis_labelProcessing => 'Pemprosesan';

  @override
  String get history_sourceImage => 'Imbasan imej';

  @override
  String get history_sourceManual => 'Masukkan sendiri';

  @override
  String get history_sourceDefault => 'Analisis ramuan';

  @override
  String get history_all => 'Semua';

  @override
  String get history_meals => 'Kalori';

  @override
  String get history_adjusted => 'Saiz diubah';

  @override
  String get history_title => 'Sejarah analisis';

  @override
  String get history_description =>
      'Ketik untuk melihat butiran, tarik ke bawah untuk memuat semula atau leret ke kiri untuk memadam.';

  @override
  String history_metricTotal(Object count) {
    return 'Jumlah $count';
  }

  @override
  String history_metricHealthy(Object count) {
    return 'Sihat $count';
  }

  @override
  String history_metricAttention(Object count) {
    return 'Perlu perhatian $count';
  }

  @override
  String get history_emptyTitle => 'Belum ada rekod analisis';

  @override
  String get history_emptyDesc =>
      'Ambil gambar hidangan atau senarai ramuan untuk menyimpan hasil pertama anda.';

  @override
  String get history_deleteTitle => 'Sahkan pemadaman';

  @override
  String get history_deleteContent => 'Padam rekod analisis ini?';

  @override
  String get history_delete => 'Padam';

  @override
  String get history_deleteSuccess => 'Berjaya dipadam';

  @override
  String get history_unnamedProduct => 'Produk tanpa nama';

  @override
  String history_ingredientCount(Object count) {
    return '$count ramuan';
  }

  @override
  String get duel_loginPrompt => 'Log masuk untuk bertarung';

  @override
  String get duel_loginDesc =>
      'Kumpul kad, cabar detektif lain dan lihat keputusan pertarungan.';

  @override
  String get camera_ocrUnavailable =>
      'Pengecaman teks tidak tersedia. Cuba lagi kemudian atau masukkan ramuan secara manual.';

  @override
  String get history_loginPrompt => 'Log masuk untuk melihat sejarah analisis';

  @override
  String get history_loginDesc =>
      'Semak kalori, laraskan saiz hidangan dan lihat analisis ramuan terdahulu.';

  @override
  String get history_loginButton => 'Log masuk / Cipta akaun';

  @override
  String get history_syncing => 'Menyegerakkan sejarah…';

  @override
  String history_previewIngredients(Object count) {
    return '$count ramuan dikesan. Ketik untuk melihat butiran.';
  }

  @override
  String get history_previewDefault =>
      'Lihat analisis ramuan penuh dan panduan peribadi.';

  @override
  String get subscription_purchaseCancelled => 'Pembelian dibatalkan';

  @override
  String get subscription_purchaseFailed => 'Pembelian gagal';

  @override
  String get subscription_purchaseError => 'Ralat pembelian';

  @override
  String get subscription_restoreSuccess => 'Pembelian berjaya dipulihkan';

  @override
  String get subscription_restoreNotFound => 'Tiada pembelian untuk dipulihkan';

  @override
  String get subscription_restoreFailed => 'Pemulihan pembelian gagal';

  @override
  String get subscription_restoreError => 'Ralat pemulihan';

  @override
  String get subscription_planAnnual => 'Tahunan';

  @override
  String get subscription_planAnnualDesc =>
      'Analisis foto, muat naik galeri dan input manual tanpa had selama setahun serta panduan kesihatan peribadi';

  @override
  String get subscription_planQuarterly => 'Suku tahunan';

  @override
  String get subscription_planQuarterlyDesc =>
      'Analisis foto, muat naik galeri dan input manual tanpa had selama tiga bulan';

  @override
  String get subscription_planMonthly => 'Bulanan';

  @override
  String get subscription_planMonthlyDesc =>
      'Analisis foto, muat naik galeri dan input manual tanpa had';

  @override
  String get subscription_planDurationYear => '1 tahun';

  @override
  String get subscription_planDurationQuarter => '3 bulan';

  @override
  String get subscription_planDurationMonth => '1 bulan';

  @override
  String get subscription_bestValue => 'Paling berbaloi';

  @override
  String get subscription_unitDay => 'hari';

  @override
  String get subscription_unitWeek => 'minggu';

  @override
  String get subscription_unitMonth => 'bulan';

  @override
  String get subscription_unitYear => 'tahun';

  @override
  String get subscription_trialPrefix => 'Percubaan percuma';

  @override
  String get subscription_title => 'Naik taraf kepada Pro';

  @override
  String get subscription_loadError => 'Gagal memuatkan langganan';

  @override
  String get subscription_retryHint => 'Semak sambungan dan cuba lagi.';

  @override
  String get subscription_infoTitle => 'Maklumat langganan';

  @override
  String get subscription_infoContent =>
      'Langgan untuk menganalisis foto kamera, foto galeri dan input ramuan manual.\nBayaran dikenakan pada akaun iTunes anda. Langganan diperbaharui secara automatik dalam tempoh 24 jam sebelum tempoh semasa tamat. Urus atau batalkan pembaharuan automatik dalam tetapan akaun iTunes anda.';

  @override
  String get subscription_termsOfService => 'Terma perkhidmatan';

  @override
  String get subscription_privacyPolicy => 'Dasar privasi';

  @override
  String get subscription_restorePurchases => 'Pulihkan pembelian';

  @override
  String subscription_trialRenewal(Object price, Object trialInfo) {
    return '$trialInfo, kemudian diperbaharui pada harga $price. Batalkan bila-bila masa.';
  }

  @override
  String get subscription_subscribeNow => 'Langgan sekarang';

  @override
  String get profile_defaultUserName => 'Pengguna';

  @override
  String get profile_loggedInUser => 'Telah log masuk';

  @override
  String get profile_emailBound => 'E-mel dipautkan';

  @override
  String get profile_supabaseAccount => 'Akaun Supabase';

  @override
  String get profile_healthProfileEnabled => 'Profil kesihatan diaktifkan';

  @override
  String get profile_healthProfileDisabled =>
      'Profil kesihatan tidak diaktifkan';

  @override
  String get profile_editHealthInfo => 'Ubah maklumat kesihatan';

  @override
  String get profile_addHealthInfo => 'Tambah maklumat kesihatan';

  @override
  String get profile_healthInfoTitle => 'Maklumat kesihatan';

  @override
  String get profile_healthInfoSubtitle =>
      'Maklumat ini mempengaruhi peringatan pemakanan dan amaran risiko daripada model.';

  @override
  String get profile_statsTitle => 'Statistik analisis';

  @override
  String get profile_statsSubtitle =>
      'Berdasarkan rekod analisis yang disegerakkan dengan akaun ini.';

  @override
  String get profile_analysisCount => 'Analisis';

  @override
  String get profile_healthyFood => 'Makanan sihat';

  @override
  String get profile_attentionFood => 'Perlu perhatian';

  @override
  String get profile_accountSection => 'Akaun';

  @override
  String get profile_accountSectionDesc => 'Urus akaun dan tetapan anda';

  @override
  String get profile_helpDesc =>
      'Panduan muat naik, pengecaman, analisis dan sejarah';

  @override
  String get profile_privacyPolicyDesc =>
      'Cara kami mengendalikan data kesihatan, imej dan hasil analisis';

  @override
  String get profile_icpRecord => 'Pendaftaran ICP';

  @override
  String get profile_deleteAccountDesc =>
      'Padam akaun dan semua rekod analisis secara kekal';

  @override
  String get profile_signOutDesc => 'Log keluar dan teruskan sebagai tetamu';

  @override
  String get profile_pro => 'Ingredient Detective Pro';

  @override
  String get profile_upgradePro => 'Naik taraf kepada Pro';

  @override
  String get profile_proActive => 'Aktif';

  @override
  String get profile_proInactive => 'Tidak aktif';

  @override
  String get profile_proEnabledDesc =>
      'Aktif — muat naik imej dan analisis teks tersedia';

  @override
  String get profile_proDisabledDesc =>
      'Tidak aktif — langgan untuk menganalisis foto kamera, galeri dan input manual';

  @override
  String get profile_checkingStatus => 'Menyemak status…';

  @override
  String get profile_signOutTitle => 'Log keluar';

  @override
  String get profile_signOutContent =>
      'Anda perlu log masuk semula untuk melihat sejarah. Log keluar?';

  @override
  String get profile_cancel => 'Batal';

  @override
  String get profile_signOutConfirm => 'Log keluar';

  @override
  String get profile_deleteAccountTitle => 'Padam akaun';

  @override
  String get profile_deleteAccountContent =>
      'Akaun, semua rekod analisis dan maklumat kesihatan anda akan dipadam secara kekal dan tidak boleh dipulihkan. Teruskan?';

  @override
  String get profile_deleteAccountConfirm => 'Padam akaun';

  @override
  String get profile_finalConfirmTitle => 'Pengesahan akhir';

  @override
  String get profile_finalConfirmContent =>
      'Tindakan ini tidak boleh dibuat asal. Pengesahan akan memadam akaun dan semua data anda serta-merta.';

  @override
  String get profile_thinkAgain => 'Pertimbangkan semula';

  @override
  String get profile_accountDeleted => 'Akaun dipadam';

  @override
  String get profile_deleteFailed => 'Gagal memadam akaun';

  @override
  String get profile_healthDialogTitle => 'Sunting profil kesihatan';

  @override
  String get profile_nickname => 'Nama panggilan';

  @override
  String get profile_gender => 'Jantina';

  @override
  String get profile_height => 'Ketinggian (cm)';

  @override
  String get profile_weight => 'Berat (kg)';

  @override
  String get profile_healthHistory => 'Sejarah kesihatan';

  @override
  String get profile_healthHistoryHint =>
      'Contohnya tekanan darah tinggi, intoleransi glukosa atau penyakit buah pinggang (pilihan)';

  @override
  String get profile_healthNote =>
      'Analisis menggunakan data ini untuk panduan peribadi seperti amaran ramuan tinggi gula atau garam.';

  @override
  String get profile_healthConsent =>
      'Saya bersetuju untuk menghantar maklumat kesihatan di atas kepada perkhidmatan AI pihak ketiga bagi tujuan analisis ini sahaja.';

  @override
  String get profile_healthConsentRequired =>
      'Sila baca dan setujui notis data kesihatan terlebih dahulu.';

  @override
  String get profile_save => 'Simpan';

  @override
  String get profile_ok => 'OK';

  @override
  String get profile_male => 'Lelaki';

  @override
  String get profile_female => 'Perempuan';

  @override
  String get profile_otherGender => 'Lain-lain';

  @override
  String get profile_noDisclose => 'Tidak mahu berkongsi';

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
    return 'Sejarah: $v';
  }

  @override
  String get profile_noHealthData => 'Tiada maklumat kesihatan';

  @override
  String get profile_helpTitle => 'Panduan penggunaan';

  @override
  String get profile_helpStep1 =>
      '1. Muat naik foto senarai ramuan atau masukkan ramuan secara manual.';

  @override
  String get profile_helpStep2 =>
      '2. Sistem mengenal pasti teks dan model menganalisis setiap ramuan.';

  @override
  String get profile_helpStep3 =>
      '3. Jika maklumat kesihatan ditambah, anda akan menerima peringatan pemakanan peribadi.';

  @override
  String get profile_helpStep4 =>
      '4. Setiap analisis disimpan secara automatik dalam sejarah akaun anda.';

  @override
  String get profile_loginPromptTitle => 'Log masuk ke akaun anda';

  @override
  String get profile_loginPromptDesc =>
      'Log masuk untuk mengurus profil kesihatan dan melihat rekod analisis.';

  @override
  String get profile_loginButton => 'Log masuk / Cipta akaun';

  @override
  String get ocr_review_title => 'Semak ramuan';

  @override
  String ocr_review_description(Object count) {
    return 'Anda boleh menyunting atau menambah teks sebelum memulakan analisis.\n$count ramuan dikenal pasti.';
  }

  @override
  String get ocr_review_enterContent => 'Masukkan teks ramuan';

  @override
  String get ocr_review_productName => 'Nama produk (pilihan)';

  @override
  String get ocr_review_productNameHint => 'Contohnya yogurt berperisa';

  @override
  String get ocr_review_ingredients => 'Ramuan';

  @override
  String get ocr_review_ingredientsHint => 'Masukkan ramuan';

  @override
  String get ocr_review_delimiterHint =>
      'Pisahkan ramuan dengan koma, koma bernoktah atau baris baharu. Kekalkan maklumat pemakanan seperti protein dan lemak untuk analisis yang lebih lengkap.';

  @override
  String get ocr_review_proOnly => 'Ahli Pro sahaja';

  @override
  String get ocr_review_later => 'Kemudian';

  @override
  String get ocr_review_upgradePro => 'Naik taraf kepada Pro';

  @override
  String get ocr_review_back => 'Kembali';

  @override
  String get ocr_review_analyzing => 'Menganalisis…';

  @override
  String get ocr_review_startAnalysis => 'Mulakan analisis';

  @override
  String get ocr_review_analysisFailed => 'Analisis gagal';

  @override
  String get login_forgotPasswordUnavailable =>
      'Tetapan semula kata laluan belum tersedia. Hubungi support@ingredient-detective.com menggunakan e-mel berdaftar anda.';

  @override
  String get common_ok => 'OK';

  @override
  String get common_close => 'Tutup';

  @override
  String get common_view => 'Lihat';

  @override
  String get common_remove => 'Alih keluar';

  @override
  String get common_undo => 'Buat asal';

  @override
  String get common_failed => 'Operasi gagal. Cuba lagi.';

  @override
  String get common_loadFailed => 'Gagal memuatkan data. Cuba lagi.';

  @override
  String get home_feedback => 'Maklum balas';

  @override
  String get home_duels => 'Pertarungan';

  @override
  String get home_duelTitle => 'Pertarungan detektif';

  @override
  String get camera_unavailable => 'Tiada kamera tersedia.';

  @override
  String get camera_initFailure => 'Kamera tidak dapat dimulakan.';

  @override
  String get camera_takeFailure => 'Foto gagal diambil.';

  @override
  String get camera_pickFailure => 'Foto gagal dipilih.';

  @override
  String get camera_frameMeal =>
      'Pastikan seluruh hidangan berada dalam bingkai.';

  @override
  String get camera_frameLabel =>
      'Pastikan seluruh senarai ramuan berada dalam bingkai.';

  @override
  String get camera_capture => 'Ambil foto';

  @override
  String get camera_angle =>
      'Ambil gambar seluruh pinggan dari sudut atas dengan pencahayaan yang baik.';

  @override
  String get camera_center =>
      'Letakkan senarai ramuan di tengah dan pastikan semua teks jelas.';

  @override
  String get camera_switch => 'Tukar kamera';

  @override
  String get camera_quotaLoading => 'Menyemak had harian…';

  @override
  String get camera_quick => 'Analisis pantas';

  @override
  String get camera_meal => 'Kalori';

  @override
  String get camera_label => 'Ramuan';

  @override
  String get camera_question => 'Berapa kalori?';

  @override
  String get camera_selectLabel => 'Pilih foto label';

  @override
  String get camera_nutrients =>
      'Ambil gambar seluruh pinggan untuk menganggarkan kalori, protein, lemak dan karbohidrat.';

  @override
  String get camera_clearLabel =>
      'Pilih foto yang jelas bagi keseluruhan senarai ramuan.';

  @override
  String get camera_selectPhoto => 'Pilih gambar';

  @override
  String get camera_takeMeal => 'Ambil gambar makanan';

  @override
  String get camera_mealCost =>
      'Satu kuota analisis akan digunakan jika makanan berjaya dikenal pasti.';

  @override
  String get camera_cardRule =>
      'Kad pertarungan hanya boleh dicipta daripada analisis foto.';

  @override
  String get meal_breakfast => 'Sarapan';

  @override
  String get meal_lunch => 'Tengah hari';

  @override
  String get meal_dinner => 'Malam';

  @override
  String get meal_snack => 'Snek';

  @override
  String get meal_energy => 'Kalori';

  @override
  String get meal_carbs => 'Karbohidrat';

  @override
  String get meal_fat => 'Lemak';

  @override
  String get meal_protein => 'Protein';

  @override
  String get meal_grams => 'g';

  @override
  String get meal_kcal => 'kcal';

  @override
  String get meal_unchanged => 'Hampir sama dengan hidangan asal';

  @override
  String meal_more(Object amount) {
    return 'Lebih $amount daripada hidangan asal';
  }

  @override
  String meal_less(Object amount) {
    return 'Kurang $amount daripada hidangan asal';
  }

  @override
  String get meal_recheck => 'Semak makanan dan saiz hidangan.';

  @override
  String meal_tip(Object food, Object nutrient) {
    return 'Untuk melaraskan $nutrient, mulakan dengan sumber utama, iaitu $food.';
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
  String get meal_editTime => 'Ubah waktu makan';

  @override
  String get meal_future =>
      'Masa makan tidak boleh ditetapkan pada masa hadapan.';

  @override
  String get meal_timeAuto =>
      'Jenis hidangan berubah mengikut masa. Anda juga boleh memilihnya secara manual.';

  @override
  String get meal_time => 'Waktu makan';

  @override
  String get meal_prev => 'Hari sebelumnya';

  @override
  String get meal_next => 'Hari berikutnya';

  @override
  String meal_today(Object count) {
    return 'Hari ini · Bilangan hidangan: $count';
  }

  @override
  String meal_day(Object count) {
    return 'Pengambilan harian · Hidangan: $count';
  }

  @override
  String meal_estimate(Object value) {
    return '≈ $value kcal';
  }

  @override
  String meal_range(Object range) {
    return 'Julat anggaran: $range kcal';
  }

  @override
  String get meal_selectionTime =>
      'Masa foto diambil tidak tersedia. Masa pemilihan digunakan.';

  @override
  String get meal_photoTime => 'Menggunakan masa foto diambil.';

  @override
  String get meal_badPhoto =>
      'Foto tidak dapat dibaca. Pilih imej JPEG atau PNG.';

  @override
  String get meal_noFood =>
      'Tiada makanan dikesan. Cuba foto hidangan yang lebih jelas.';

  @override
  String get meal_quota =>
      'Had harian dicapai. Cuba lagi esok atau tebus mata untuk analisis tambahan.';

  @override
  String get meal_invalid =>
      'Anggaran tidak dapat dipastikan. Cuba ambil foto dari sudut lain.';

  @override
  String get meal_failed =>
      'Anggaran tidak tersedia. Semak sambungan dan cuba lagi.';

  @override
  String get meal_confirm => 'Sahkan foto hidangan';

  @override
  String get meal_title => 'Anggaran kalori';

  @override
  String get meal_review => 'Anggar kalori hidangan ini';

  @override
  String get meal_uploadNotice =>
      'Selepas pengesahan, foto hidangan dan maklumat kesihatan yang anda izinkan untuk dikongsi akan dihantar kepada Qwen. Pelayan kami menyimpan anggaran tetapi tidak menyimpan foto. Elakkan foto yang mengandungi maklumat peribadi.';

  @override
  String get meal_cost =>
      'Satu kuota analisis akan digunakan jika makanan berjaya dikenal pasti.';

  @override
  String get meal_busy => 'Mengenal pasti makanan…';

  @override
  String get meal_send => 'Muat naik dan anggar';

  @override
  String get meal_again => 'Anggar semula';

  @override
  String get meal_reselect => 'Pilih foto lain';

  @override
  String get meal_weight => 'Jumlah dimakan';

  @override
  String get meal_weightHint => '0.1–10000 g';

  @override
  String get meal_unsaved => 'Perubahan belum disimpan';

  @override
  String get meal_discard => 'Buang perubahan';

  @override
  String meal_saved(Object date, Object type) {
    return '✓ $date · $type';
  }

  @override
  String get meal_advice => 'Petua pemakanan';

  @override
  String get meal_include => 'Kira dalam jumlah harian';

  @override
  String get meal_includeHint =>
      'Kira kalori dan nutrien berdasarkan saiz hidangan semasa.';

  @override
  String get meal_excludeHint =>
      'Simpan anggaran tanpa memasukkannya dalam jumlah harian.';

  @override
  String get meal_scale =>
      'Laraskan baki makanan berdasarkan saiz hidangan asal';

  @override
  String get meal_half => 'Separuh';

  @override
  String get meal_one => 'Satu hidangan';

  @override
  String get meal_two => 'Dua hidangan';

  @override
  String get meal_items => 'Butiran makanan';

  @override
  String get meal_edit => 'Ketik makanan untuk mengubah beratnya.';

  @override
  String get meal_autoSave =>
      'Ketik makanan untuk mengubah beratnya. Perubahan disimpan secara automatik tanpa menggunakan kuota analisis tambahan.';

  @override
  String get meal_saveFailed => 'Gagal menyimpan. Ketik untuk mencuba lagi.';

  @override
  String get meal_restore => 'Pulihkan hidangan asal';

  @override
  String get meal_editWeight => 'Ubah berat';

  @override
  String meal_removed(Object food) {
    return '$food dibuang';
  }

  @override
  String get meal_disclaimer =>
      'Foto tidak dapat menunjukkan saiz hidangan, minyak atau sos dengan tepat. Kalori dan nutrien ialah anggaran dan bukan nasihat perubatan.';

  @override
  String get meal_back => 'Kembali ke sejarah';

  @override
  String get meal_new => 'Hidangan lain';

  @override
  String get history_today => 'Hari ini';

  @override
  String get history_daily => 'Ikut hari';

  @override
  String get history_recent => 'Terkini';

  @override
  String get history_excluded => 'Tidak termasuk dalam jumlah harian';

  @override
  String history_counted(Object value) {
    return '✓ ≈ $value kcal';
  }

  @override
  String history_moved(Object date) {
    return 'Dialihkan ke $date';
  }

  @override
  String get history_emptyDay => 'Tiada rekod yang sepadan pada hari ini';

  @override
  String get duel_alreadyMinted => 'Kad telah dicipta untuk analisis ini.';

  @override
  String get duel_unverifiedError =>
      'Kad daripada input manual tidak boleh disenaraikan.';

  @override
  String get duel_full =>
      'Tiada ruang kosong. Tarik balik kad atau tebus mata untuk ruang tambahan.';

  @override
  String get duel_alreadyListed => 'Kad ini sudah berada di pasaran.';

  @override
  String get duel_usedError => 'Kad ini telah digunakan untuk menyerang.';

  @override
  String get duel_defendedError =>
      'Kad ini pernah dicabar dan tidak boleh disenaraikan lagi.';

  @override
  String get duel_limit =>
      'Had pertarungan hari ini dicapai. Cuba esok atau tebus mata.';

  @override
  String get duel_own => 'Anda tidak boleh mencabar kad sendiri.';

  @override
  String get duel_insufficient => 'Mata tidak mencukupi';

  @override
  String get duel_maxError => 'Tahap maksimum dicapai.';

  @override
  String get duel_closed => 'Tawaran telah ditutup. Cuba kad lain.';

  @override
  String get duel_missing => 'Tiada ramuan untuk kad ini.';

  @override
  String get duel_points => 'Mata detektif';

  @override
  String duel_record(Object draws, Object losses, Object wins) {
    return 'Menang $wins · Kalah $losses · Seri $draws';
  }

  @override
  String get duel_redeem => 'Tebus';

  @override
  String get duel_analyses => 'Analisis hari ini';

  @override
  String get duel_today => 'Duel hari ini';

  @override
  String get duel_slots => 'Ruang pasaran';

  @override
  String get duel_cards => 'Kad saya';

  @override
  String get duel_market => 'Pasaran';

  @override
  String get duel_reports => 'Keputusan';

  @override
  String get duel_empty => 'Belum ada kad';

  @override
  String get duel_emptyHint =>
      'Pilih foto label › Mulakan analisis › Cipta kad';

  @override
  String get duel_listed => 'Disenaraikan';

  @override
  String get duel_unverified => 'Koleksi sahaja';

  @override
  String get duel_challenged => 'Pernah dicabar';

  @override
  String get duel_list => 'Senaraikan';

  @override
  String get duel_listings => 'Tawaran saya';

  @override
  String get duel_keep => 'Kad yang berjaya bertahan kekal di pasaran.';

  @override
  String get duel_flipHint =>
      'Hanya bahagian belakang kad kelihatan sebelum kad dibuka.';

  @override
  String get duel_marketEmpty => 'Tiada kad tersedia';

  @override
  String get duel_wait => 'Senaraikan kad dan tunggu cabaran detektif lain.';

  @override
  String duel_challenges(Object count) {
    return 'Cabaran: $count';
  }

  @override
  String duel_counts(Object additives, Object ingredients) {
    return 'Ramuan $ingredients · Bahan tambah $additives';
  }

  @override
  String get duel_yours => 'Kad anda';

  @override
  String get duel_withdraw => 'Tarik balik';

  @override
  String get duel_challenge => 'Cabar';

  @override
  String get duel_noResults => 'Belum ada keputusan';

  @override
  String get duel_start =>
      'Pilih kad di pasaran, bandingkan skor kesihatan atau bahaya dan buka kad untuk melihat hasilnya.';

  @override
  String get duel_drawShort => 'Seri';

  @override
  String get duel_win => 'Menang';

  @override
  String get duel_loss => 'Kalah';

  @override
  String get duel_attacked => 'Menyerang';

  @override
  String get duel_defended => 'Bertahan';

  @override
  String get duel_health => 'Kesihatan';

  @override
  String get duel_harm => 'Risiko';

  @override
  String duel_earned(Object points) {
    return '+$points mata';
  }

  @override
  String get duel_listQuestion => 'Senaraikan di pasaran?';

  @override
  String duel_listConfirm(Object card) {
    return 'Hanya belakang kad $card dipaparkan. Kad kekal jika menang dan dikeluarkan jika kalah atau seri. Maksimum 3 cabaran.';
  }

  @override
  String get duel_publish => 'Senaraikan';

  @override
  String get duel_waiting => 'Kad disenaraikan dan menunggu cabaran.';

  @override
  String get duel_listFailed => 'Kad gagal disenaraikan. Cuba lagi.';

  @override
  String get duel_withdrawn => 'Kad ditarik balik.';

  @override
  String get duel_withdrawFailed => 'Kad gagal ditarik balik. Cuba lagi.';

  @override
  String get duel_noVerified => 'Tiada kad disahkan yang boleh digunakan.';

  @override
  String get duel_failed => 'Cabaran gagal. Cuba lagi.';

  @override
  String get duel_flip => 'Pertarungan kad';

  @override
  String get duel_opponent => 'Lawan';

  @override
  String get duel_select => 'Pilih kad anda';

  @override
  String get duel_dimension => 'Pilih skor';

  @override
  String get duel_healthMode => 'Kesihatan';

  @override
  String get duel_harmMode => 'Risiko';

  @override
  String get duel_higherHealth => 'Skor kesihatan tertinggi menang';

  @override
  String get duel_higherHarm => 'Skor risiko tertinggi menang';

  @override
  String get duel_mine => 'Skor saya';

  @override
  String get duel_play => 'Balikkan kad · 1 duel';

  @override
  String get duel_rules =>
      'Kad lawan tersembunyi sehingga pelayan menentukan keputusan. Setiap kad hanya boleh menyerang sekali. Kad yang berjaya bertahan kekal di pasaran.';

  @override
  String get duel_draw => 'Seri';

  @override
  String get duel_attackWin => 'Cabaran menang';

  @override
  String get duel_defenseWin => 'Pertahanan berjaya';

  @override
  String get duel_attackLoss => 'Cabaran kalah';

  @override
  String get duel_defenseLoss => 'Pertahanan gagal';

  @override
  String get duel_youAttack => 'Serangan anda';

  @override
  String get duel_theyAttack => 'Serangan lawan';

  @override
  String get duel_youDefend => 'Pertahanan anda';

  @override
  String get duel_theyDefend => 'Pertahanan lawan';

  @override
  String get duel_fixed =>
      'Skor ditetapkan semasa kad dicipta. Pelayan menentukan keputusan.';

  @override
  String duel_redeemTitle(Object item) {
    return 'Tebus $item?';
  }

  @override
  String duel_price(Object cost) {
    return '$cost mata';
  }

  @override
  String get duel_accept => 'Sahkan penebusan';

  @override
  String duel_redeemed(Object item) {
    return 'Ditebus · $item';
  }

  @override
  String get duel_redeemFailed => 'Penebusan gagal. Cuba lagi.';

  @override
  String get duel_earnMore =>
      'Mata tidak mencukupi. Menangi lebih banyak pertarungan untuk mengumpul mata.';

  @override
  String get duel_expires =>
      'Kumpul mata dalam pertarungan. Kuota tambahan tamat pada penghujung hari.';

  @override
  String get duel_max => 'Maksimum';

  @override
  String get duel_pending => 'Sedang menebus…';

  @override
  String get duel_ingredientCount => 'Ramuan';

  @override
  String get duel_additives => 'Bahan tambah';

  @override
  String get duel_highRisk => 'Risiko tinggi';

  @override
  String get duel_caution => 'Awas';

  @override
  String get duel_verification => 'Pengesahan';

  @override
  String get duel_verified => 'Disahkan';

  @override
  String get duel_collection => 'Koleksi sahaja';

  @override
  String get duel_attack => 'Serangan';

  @override
  String get duel_used => 'Digunakan';

  @override
  String get duel_available => '1 kali';

  @override
  String get duel_defense => 'Pertahanan';

  @override
  String get duel_canList => 'Boleh disenaraikan sekali';

  @override
  String get duel_ingredients => 'Senarai penuh ramuan';

  @override
  String duel_frozen(Object version) {
    return 'Skor kad ditetapkan semasa penciptaan (versi $version). Peraturan baharu tidak akan mengubah kad ini.';
  }

  @override
  String get duel_legendary => 'Legenda';

  @override
  String get duel_epic => 'Epik';

  @override
  String get duel_rare => 'Jarang';

  @override
  String get duel_common => 'Biasa';

  @override
  String get duel_detective => 'Detektif';

  @override
  String get duel_reset => 'Ditetapkan semula esok';

  @override
  String get duel_simple => 'Ramuan sangat sedikit';

  @override
  String get duel_clean => 'Tiada risiko yang ketara';

  @override
  String get duel_reveal => 'Buka kad untuk melihat skor.';

  @override
  String get duel_created =>
      'Ditambahkan pada koleksi · Pertarungan › Kad saya';

  @override
  String get duel_manual =>
      'Gunakan foto dan bukannya input manual untuk mencipta kad.';

  @override
  String get duel_noData => 'Tiada ramuan untuk analisis ini.';

  @override
  String get duel_mintFailed => 'Kad gagal dicipta. Cuba lagi.';

  @override
  String get duel_manualHint =>
      'Input manual tidak boleh dijadikan kad. Analisis foto dan cipta kad di bahagian bawah hasil analisis.';

  @override
  String get duel_added => 'Ditambahkan pada koleksi';

  @override
  String get duel_create => 'Bina kad daripada analisis ini';

  @override
  String get duel_listHint => 'Pertarungan › Kad saya › Senaraikan';

  @override
  String get duel_canTrade => 'Pertarungan › Senaraikan';

  @override
  String get duel_cardHint =>
      'Skor ini disimpan pada kad. Hanya petunjuk di belakang kad dipaparkan di pasaran.';

  @override
  String get duel_mint => 'Cipta kad';

  @override
  String get auth_invalid => 'E-mel atau kata laluan salah.';

  @override
  String get auth_registered => 'E-mel sudah didaftarkan. Sila log masuk.';

  @override
  String get auth_unavailable =>
      'Perkhidmatan tidak tersedia. Cuba lagi kemudian.';

  @override
  String get profile_version => 'Versi';

  @override
  String get profile_update => 'Semak kemas kini';

  @override
  String get profile_appStore => 'Kemas kini aplikasi melalui App Store.';

  @override
  String get profile_upToDate =>
      'Aplikasi anda sudah menggunakan versi terkini.';

  @override
  String get profile_checking => 'Menyemak kemas kini…';

  @override
  String get update_downloadError => 'Gagal memuat turun';

  @override
  String get update_browser => 'Buka halaman muat turun dalam pelayar.';

  @override
  String get update_retry => 'Muat turun gagal. Semak sambungan dan cuba lagi.';

  @override
  String get update_open => 'Buka halaman muat turun';

  @override
  String get update_permission => 'Kebenaran pemasangan diperlukan';

  @override
  String get update_installHelp =>
      'Benarkan aplikasi ini memasang kemas kini dalam tetapan sistem, kemudian cuba lagi.';

  @override
  String get update_busy => 'Memuat turun kemas kini';

  @override
  String get update_available => 'Kemas kini tersedia';

  @override
  String get update_changes =>
      'Kemas kini ini mengandungi penambahbaikan dan pembetulan pepijat.';

  @override
  String get update_distributor =>
      'Kemas kini Pgyer menggantikan versi semasa dan mengekalkan sejarah analisis anda.';

  @override
  String get update_now => 'Kemas kini sekarang';

  @override
  String get permission_camera => 'Akses kamera diperlukan';

  @override
  String get permission_photos => 'Akses foto diperlukan';

  @override
  String get permission_cameraPurpose =>
      'Gunakan kamera untuk mengambil gambar hidangan atau senarai ramuan bagi tujuan analisis.';

  @override
  String get permission_photosPurpose =>
      'Pilih foto hidangan atau senarai ramuan untuk dianalisis.';

  @override
  String get permission_hint =>
      'Benarkan akses dalam tetapan peranti, kemudian kembali dan cuba lagi.';

  @override
  String get permission_closeApp => 'Tutup aplikasi';
}
