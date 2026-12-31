// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get common_cancel => 'Batal';

  @override
  String get common_confirm => 'Konfirmasi';

  @override
  String get common_back => 'Kembali';

  @override
  String get common_save => 'Simpan';

  @override
  String get common_loading => 'Memuat...';

  @override
  String get common_error => 'Sesuatu yang tidak beres';

  @override
  String get common_retry => 'Coba lagi';

  @override
  String get home_title => 'Ingredient Detective';

  @override
  String get home_scanButton => 'Pindai';

  @override
  String get home_inputButton => 'Input manual';

  @override
  String get profile_language => 'Bahasa';

  @override
  String get profile_signOut => 'Keluar';

  @override
  String get profile_healthProfile => 'Profil kesehatan';

  @override
  String get profile_editProfile => 'Edit data kesehatan';

  @override
  String get profile_subscription => 'Berlangganan';

  @override
  String get profile_help => 'Bantuan';

  @override
  String get profile_privacyPolicy => 'Kebijakan privasi';

  @override
  String get profile_deleteAccount => 'Hapus akun';

  @override
  String get analysis_score => 'Skor kesehatan';

  @override
  String get analysis_compliance => 'Periksa Label';

  @override
  String get analysis_complianceNoObviousIssue =>
      'Tidak ada masalah yang jelas ditemukan';

  @override
  String get analysis_complianceCheckLabel => 'Periksa label';

  @override
  String get analysis_complianceInsufficient => 'Tidak cukup informasi';

  @override
  String get analysis_scoreBasis => 'Rincian skor';

  @override
  String get analysis_scoreBasisHighRiskAdditive => 'Alditives resiko tinggi';

  @override
  String get analysis_scoreBasisCautionAdditive => 'Alamat untuk diamati';

  @override
  String get analysis_scoreBasisAdditiveCount => 'Banyak tambahan';

  @override
  String get analysis_scoreBasisSugarFirst => 'Gula dalam tiga bahan pertama';

  @override
  String get analysis_scoreBasisSaltFirst =>
      'Garam / natrium dalam tiga bahan pertama';

  @override
  String get analysis_scoreBasisFatFirst =>
      'Minyak / lemak dalam tiga bahan pertama';

  @override
  String get analysis_scoreBasisUltraProcessed =>
      'Mengandung perisa, pewarna, dan pengental sekaligus';

  @override
  String get analysis_scoreBasisProcessingHigh => 'Sangat diproses';

  @override
  String get analysis_basisVerified => 'Dasar';

  @override
  String get analysis_basisUnverified => 'Penilaian model';

  @override
  String get analysis_streamWaitingHeader => 'Membaca daftar bahan';

  @override
  String get analysis_streamGenerating => 'Menganalisa bahan satu per satu';

  @override
  String analysis_quotaRemaining(Object count) {
    return '$count analisis kiri hari ini';
  }

  @override
  String get analysis_quotaExceeded =>
      'Batas harian tercapai, tolong coba lagi besok.';

  @override
  String get analysis_rateLimited =>
      'Terlalu banyak permintaan. Silakan coba lagi segera.';

  @override
  String get analysis_cachedHint =>
      'Daftar bahan ini telah dianalisis sebelumnya; hasil yang digunakan kembali';

  @override
  String get analysis_retry => 'Coba lagi';

  @override
  String get analysis_errorGeneric =>
      'Analisis gagal. Silakan coba lagi nanti.';

  @override
  String get analysis_errorTimeout => 'Analisis timeout. Silakan coba lagi.';

  @override
  String get analysis_errorOutput =>
      'Model ini mengembalikan hasil yang tak terduga. Silakan coba lagi.';

  @override
  String get analysis_errorNoIngredients =>
      'Tidak ada bahan yang terdeteksi. Ambil foto atau masukkan secara manual.';

  @override
  String get analysis_errorImageTooLarge =>
      'Gambar ini terlalu besar atau tidak didukung. Silakan kompresi dan coba lagi.';

  @override
  String get analysis_warnings => 'Peringatan';

  @override
  String get analysis_overallAssessment => 'Keseluruhan perakit';

  @override
  String get analysis_personalizedAdvice => 'Saran untukmu.';

  @override
  String get analysis_streamAdvice => 'Menyiapkan saran diet';

  @override
  String get analysis_recommendations => 'Rekomendasi';

  @override
  String get analysis_ingredients => 'Bahan';

  @override
  String get analysis_processing => 'Tingkat Pemrosesan';

  @override
  String get error_sessionExpired => 'Sesi berakhir. Silakan masuk lagi.';

  @override
  String get error_ocrFailed => 'Pengenalan OCR gagal';

  @override
  String get error_analysisFailed => 'Analisis gagal';

  @override
  String get error_networkError =>
      'Galat jaringan. Silakan periksa koneksi Anda.';

  @override
  String get error_unknown => 'Terjadi galat yang tak dikenal';

  @override
  String get error_unauthorized =>
      'Anda tidak memiliki izin untuk tindakan ini';

  @override
  String get error_fetchHistoryFailed => 'Gagal memuat riwayat';

  @override
  String get error_deleteFailed => 'Hapus gagal';

  @override
  String get error_accountDeleteFailed => 'Penghapusan akun gagal';

  @override
  String get error_subscriptionFailed =>
      'Gagal mendapatkan status berlangganan';

  @override
  String get error_syncSubscriptionFailed =>
      'Gagal menyelaraskan status berlangganan';

  @override
  String get error_notConfigured => 'Backend API tidak dikonfigurasi';

  @override
  String get error_analysisResultFailed => 'Gagal mendapatkan hasil analisis';

  @override
  String get home_startAnalysis => 'Mulai analisis';

  @override
  String get home_history => 'Riwayat';

  @override
  String get home_profile => 'Profil';

  @override
  String get home_tagline => 'Pindai bahan, mendapatkan wawasan kesehatan';

  @override
  String get home_permissionTest => 'Uji Izin';

  @override
  String get home_analysisTab => 'Pindai';

  @override
  String get home_historyTab => 'Riwayat';

  @override
  String get guest_trial =>
      'Coba satu analisis gratis sebagai tamu. Hasil tidak disimpan.';

  @override
  String get guest_mealUpload =>
      'Setelah dikonfirmasi, foto makanan akan dikirim ke Qwen. Hindari foto yang memuat informasi pribadi.';

  @override
  String get camera_loginPrompt =>
      'Uji coba gratis sudah digunakan. Masuk untuk melanjutkan.';

  @override
  String get camera_loginRegister => 'Masuk / Buat akun';

  @override
  String get camera_proExclusive => 'Khusus Pro';

  @override
  String get camera_proDescription =>
      'Ingredien analisis adalah fitur Pro, termasuk pemindaian foto, upload album, dan masukan manual. Anda masih dapat menggunakan sejarah, profil, dan fitur lainnya.';

  @override
  String get camera_later => 'Nanti';

  @override
  String get camera_upgradePro => 'Tingkatkan ke Pro';

  @override
  String get camera_cropTitle => 'Pilih area bahan';

  @override
  String get camera_confirm => 'Konfirmasi';

  @override
  String get camera_ocrFailedMessage =>
      'Tak bisa mengekstrak teks bahan dari gambar ini. Coba foto lebih jelas dari daftar bahan, atau masukkan bahan secara manual.';

  @override
  String get camera_ocrError => 'Pengenalan OCR gagal';

  @override
  String get camera_manualInputError =>
      'Silakan masukkan setidaknya satu bahan';

  @override
  String get camera_manualInputTitle => 'Masukan Ingredien Manual';

  @override
  String get camera_imagePrefix => 'Gambar:';

  @override
  String get camera_productName => 'Nama Produk (opsional)';

  @override
  String get camera_ingredientsLabel => 'Bahan';

  @override
  String get camera_ingredientsHint =>
      'mise, tepung, gula, minyak sayuran, garam, rasa';

  @override
  String get camera_continueAnalysis => 'Lanjutkan Analisis';

  @override
  String get camera_error => 'Galat';

  @override
  String get camera_preparing => 'Menyiapkan analisis';

  @override
  String get camera_whatYouGet => 'Apa yang Anda Dapatkan';

  @override
  String get camera_healthScoreTitle => 'Nilai Kesehatan & Assembly';

  @override
  String get camera_healthScoreDesc =>
      'Lihat apakah makanan ini layak perhatian Anda sebelum memutuskan untuk membeli.';

  @override
  String get camera_ingredientAnalysisTitle => 'Analisis bahan';

  @override
  String get camera_ingredientAnalysisDesc =>
      'Bukan hanya mengidentifikasi nama, tapi menjelaskan setiap bahan sebenarnya peran.';

  @override
  String get camera_healthReminderTitle => 'Alerts Terpadu';

  @override
  String get camera_healthReminderDesc =>
      'Lebih banyak tips untuk pengguna yang mengelola gula, berat badan, atau kondisi kronis.';

  @override
  String get camera_proActive =>
      'Pro aktif, Analisa Foto dan teks tidak terkunci.';

  @override
  String get camera_proLocked =>
      'Pro tidak diaktifkan. Fitur analisis terkunci.';

  @override
  String get camera_upgrade => 'Tingkatkan';

  @override
  String get camera_takePhotoDesc =>
      'Buka pratinjau kamera untuk menangkap daftar bahan secara langsung.';

  @override
  String get camera_recommended => 'Foto daftar bahan';

  @override
  String get camera_fromGallery => 'Galeri';

  @override
  String get camera_galleryDesc =>
      'Unggah gambar paket yang sudah ada untuk mengenali dan analisis.';

  @override
  String get camera_manualInputDesc =>
      'Masukkan nama produk dan teks bahan secara manual ketika tidak ada gambar yang jelas tersedia.';

  @override
  String get camera_manualInputButton => 'Input manual';

  @override
  String get camera_photoTipsTitle =>
      'Bagaimana mendapatkan foto yang lebih jelas';

  @override
  String get camera_mealTips =>
      'Anda dapat memotret beberapa piring bersama-sama dan menyesuaikan masing-masing bagian setelah itu.';

  @override
  String get camera_mealNote =>
      'Bahan minyak dan tersembunyi sulit untuk dilihat, kisaran kalori adalah perkiraan.';

  @override
  String get camera_packageTips =>
      'Ratakan paket dan menghadap kamera langsung ke label. Hindari silau dan masukkan seluruh daftar bahan.';

  @override
  String get camera_packageNote =>
      'Periksa dan edit bahan-bahan sebelum meninjau pemrosesan, label catatan dan nasihat diet.';

  @override
  String get login_subtitleSignUp => 'Buat akun yang hendak dijalankan';

  @override
  String get login_subtitleSignIn =>
      'Masuk untuk menyimpan dan melihat kembali analisis.';

  @override
  String get login_emailLogin => 'Masuk dengan Email';

  @override
  String get login_emailLabel => 'Email';

  @override
  String get login_emailHint => 'name@example.com';

  @override
  String get login_emailRequired => 'Silakan masukkan email Anda';

  @override
  String get login_emailInvalid => 'Silakan masukkan surel yang valid';

  @override
  String get login_passwordLabel => 'Kata sandi';

  @override
  String get login_passwordHint => 'Setidaknya 6 karakter';

  @override
  String get login_passwordRequired => 'Silakan masukkan kata sandi Anda';

  @override
  String get login_passwordMinLength =>
      'Kata sandi harus paling tidak 6 karakter';

  @override
  String get login_confirmPasswordLabel => 'Konfirmasi Sandi';

  @override
  String get login_confirmPasswordHint => 'Masukkan kembali kata sandi Anda';

  @override
  String get login_confirmPasswordRequired =>
      'Mohon konfirmasi kata sandi anda';

  @override
  String get login_passwordsNotMatch => 'Sandi tidak cocok';

  @override
  String get login_forgotPassword => 'Lupa Password?';

  @override
  String get login_forgotPasswordTitle => 'Atur Ulang Sandi';

  @override
  String get login_forgotPasswordLabel => 'Email';

  @override
  String get login_forgotPasswordHint => 'Masukkan surel Anda yang terdaftar';

  @override
  String get login_forgotPasswordSend => 'Kirim Ulang Surel';

  @override
  String get login_forgotPasswordInvalidEmail =>
      'Silakan masukkan alamat surel yang valid';

  @override
  String get login_signUpButton => 'Buat akun';

  @override
  String get login_signInButton => 'Masuk';

  @override
  String get login_toggleSignUp => 'Tidak punya akun?';

  @override
  String get login_toggleSignIn => 'Sudah punya akun?';

  @override
  String get login_agreementSignUp =>
      'Dengan mendaftar, Anda setuju dengan kami';

  @override
  String get login_agreementSignIn =>
      'Dengan melanjutkan, Anda setuju dengan kami';

  @override
  String get login_termsOfService => 'Ketentuan layanan';

  @override
  String get login_privacyPolicy => 'Kebijakan privasi';

  @override
  String get login_and => 'dan';

  @override
  String get login_icp => '鲁ICP备2026019011号-2A';

  @override
  String get login_googleFailed => 'Tanda Google gagal, silakan coba lagi';

  @override
  String get login_appleFailed => 'Tanda Apple gagal, silakan coba lagi';

  @override
  String get analysis_scoreExcellent => 'Sangat baik';

  @override
  String get analysis_scoreGood => 'Baik';

  @override
  String get analysis_scoreFair => 'Cukup';

  @override
  String get analysis_scorePoor => 'Perlu perhatian';

  @override
  String get analysis_processingLight => 'Sedikit diproses';

  @override
  String get analysis_processingMedium => 'Diproses sedang';

  @override
  String get analysis_processingHigh => 'Banyak diproses';

  @override
  String get analysis_processingUnknown => 'Tak dikenal';

  @override
  String get analysis_ingredientHigh => 'Risiko tinggi';

  @override
  String get analysis_ingredientSafe => 'Aman';

  @override
  String get analysis_ingredientCaution => 'Perhatian';

  @override
  String get analysis_ingredientAdditive => 'Bahan tambahan';

  @override
  String get analysis_ingredientNormal => 'Normal';

  @override
  String get analysis_unknownFood => 'Makanan tidak diketahui';

  @override
  String get analysis_pendingModel => 'Respon model yang tertunda';

  @override
  String get analysis_processingLabel => 'Proses';

  @override
  String get analysis_resultTitle => 'Hasil analisis';

  @override
  String get analysis_ingredientSection => 'Analisis bahan';

  @override
  String get analysis_fieldFunction => 'Fungsi';

  @override
  String get analysis_fieldNutrition => 'Nutrisi';

  @override
  String get analysis_fieldComplianceProcessing => 'Kompalan / Pemroses';

  @override
  String get analysis_fieldRisk => 'Risiko';

  @override
  String get analysis_fieldAdvice => 'Saran';

  @override
  String get analysis_expandAll => 'Tampilkan Semua Bahan';

  @override
  String get analysis_collapseAll => 'Lipat Ingrediens';

  @override
  String analysis_itemsRemaining(Object count) {
    return '$count lebih bahan tersembunyi';
  }

  @override
  String get analysis_generatingDetails =>
      'Analisis bahan pekat sedang dihasilkan, silakan tunggu.';

  @override
  String get analysis_noDetails => 'Belum ada informasi bahan rinci.';

  @override
  String get analysis_detailFailed => 'Analisis rinci gagal';

  @override
  String get analysis_detailGenerating => 'Menawarkan analisis rinci';

  @override
  String get analysis_detailError => 'Galat penyegaran hasil terrinci';

  @override
  String get analysis_detailFailedMessage =>
      'Model tidak mengembalikan hasil terstruktur yang dapat digunakan. Harap kembali memulai analisis.';

  @override
  String get analysis_detailGeneratingMessage =>
      'Hasil awal tersedia. Analisis detail sedang disuplemen. Anda dapat menunggu atau menyegarkan secara manual.';

  @override
  String get analysis_detailErrorMessage =>
      'Penyegaran terbaru tidak berhasil, tapi hasil yang ditampilkan tidak terpengaruh. Coba lagi nanti.';

  @override
  String get analysis_generating => 'Menjangkitkan';

  @override
  String get analysis_refetch => 'Hasil pengambilan ulang';

  @override
  String get analysis_refreshDetails => 'Rincian Refresh';

  @override
  String get analysis_extraInfo => 'Info Tambahan';

  @override
  String get analysis_extraDesc =>
      'Analisa klaim tambahan dan status penyegaran ditampilkan di sini.';

  @override
  String get analysis_disclaimer => 'Discoverer';

  @override
  String get analysis_disclaimerContent =>
      'Analisa ini dihasilkan oleh model AI dari daftar bahan dan sumber publik.\nIklan informasi makanan mereferensikan GB 2760-2024 dan sumber publik.\nPersetujuan regulasi ditentukan oleh regulator dan label produk.\nKonsultasikan dokter atau Dietitian untuk masalah kesehatan tertentu.';

  @override
  String get analysis_reportClaimTitle => 'Analisis Klaim';

  @override
  String get analysis_reportPollTitle => 'Status Polling';

  @override
  String get analysis_reportPollError => 'Kesalahan penyegaran terakhir';

  @override
  String get analysis_reportDetailTitle => 'Status Analisis Terrinci';

  @override
  String get analysis_reportDetailError => 'Analisis bahan detail gagal';

  @override
  String get analysis_labelCompliance => 'Pujian';

  @override
  String get analysis_labelProcessing => 'Proses';

  @override
  String get history_sourceImage => 'Pindai Gambar';

  @override
  String get history_sourceManual => 'Input manual';

  @override
  String get history_sourceDefault => 'Analisis Ingredien';

  @override
  String get history_all => 'Semua';

  @override
  String get history_meals => 'Kalori';

  @override
  String get history_adjusted => 'Porsi diubah';

  @override
  String get history_title => 'Riwayat Analisis';

  @override
  String get history_description =>
      'Sentuh untuk rincian, tarik ke refresh atau swipe kiri untuk menghapus.';

  @override
  String history_metricTotal(Object count) {
    return 'Total $count';
  }

  @override
  String history_metricHealthy(Object count) {
    return 'Sehat $count';
  }

  @override
  String history_metricAttention(Object count) {
    return 'Perhatian $count';
  }

  @override
  String get history_emptyTitle => 'Belum ada riwayat analisis';

  @override
  String get history_emptyDesc =>
      'Ambil foto atau bahan untuk menyelamatkan hasil pertama Anda.';

  @override
  String get history_deleteTitle => 'Konfirmasi Hapus';

  @override
  String get history_deleteContent =>
      'Anda yakin ingin menghapus catatan analisis ini?';

  @override
  String get history_delete => 'Hapus';

  @override
  String get history_deleteSuccess => 'Dihapus dengan sukses';

  @override
  String get history_unnamedProduct => 'Produk Tanpa Nama';

  @override
  String history_ingredientCount(Object count) {
    return '$count bahan';
  }

  @override
  String get duel_loginPrompt => 'Masuk untuk berduel';

  @override
  String get duel_loginDesc =>
      'Kumpulkan kartu, tantang detektif lain, dan lihat hasil duel.';

  @override
  String get camera_ocrUnavailable =>
      'Pengakuan teks tidak tersedia. Coba lagi nanti atau masukkan bahan secara manual.';

  @override
  String get history_loginPrompt => 'Masuk untuk melihat sejarah analisis';

  @override
  String get history_loginDesc =>
      'Masuk untuk meninjau kalori, menyesuaikan bagian dan meninjau ulang bahan analisis.';

  @override
  String get history_loginButton => 'Masuk / Buat akun';

  @override
  String get history_syncing => 'Menyelaraskan sejarah...';

  @override
  String history_previewIngredients(Object count) {
    return 'Terdeteksi $count bahan. Tap untuk melihat analisis rinci.';
  }

  @override
  String get history_previewDefault =>
      'Lihat analisis bahan lengkap dan tips pribadi.';

  @override
  String get subscription_purchaseCancelled => 'Pembelian dibatalkan';

  @override
  String get subscription_purchaseFailed =>
      'Pembelian gagal, silakan coba lagi nanti';

  @override
  String get subscription_purchaseError => 'Pembelian gagal';

  @override
  String get subscription_restoreSuccess => 'Pembelian dipulihkan';

  @override
  String get subscription_restoreNotFound =>
      'Tak ada pembelian yang ditemukan untuk dikembalikan';

  @override
  String get subscription_restoreFailed =>
      'Restore gagal, silakan coba lagi nanti';

  @override
  String get subscription_restoreError => 'Restore gagal';

  @override
  String get subscription_planAnnual => 'Tahunan';

  @override
  String get subscription_planAnnualDesc =>
      'Analisis foto tak terbatas, unggah album, dan masukan manual selama setahun penuh, dengan tips kesehatan pribadi';

  @override
  String get subscription_planQuarterly => 'Triwulanan';

  @override
  String get subscription_planQuarterlyDesc =>
      'Analisis foto tak terbatas, unggah album, dan masukan manual selama tiga bulan';

  @override
  String get subscription_planMonthly => 'Bulanan';

  @override
  String get subscription_planMonthlyDesc =>
      'Analisis foto, unggah album, dan masukan manual';

  @override
  String get subscription_planDurationYear => '1 tahun';

  @override
  String get subscription_planDurationQuarter => '3 bulan';

  @override
  String get subscription_planDurationMonth => '1 bulan';

  @override
  String get subscription_bestValue => 'Nilai Terbaik';

  @override
  String get subscription_unitDay => 'hari';

  @override
  String get subscription_unitWeek => 'minggu';

  @override
  String get subscription_unitMonth => 'bulan';

  @override
  String get subscription_unitYear => 'tahun';

  @override
  String get subscription_trialPrefix => 'Sidang gratis';

  @override
  String get subscription_title => 'Tingkatkan ke Pro';

  @override
  String get subscription_loadError => 'Tak bisa memuat opsi berlangganan';

  @override
  String get subscription_retryHint => 'Silahkan coba lagi nanti.';

  @override
  String get subscription_infoTitle => 'Info Berlangganan';

  @override
  String get subscription_infoContent =>
      'Berlangganan untuk membuka kunci: analisis foto, analisa album upload, masukan bahan manual.\nPembayaran akan dikenakan biaya ke akun iTunes Anda. Berlangganan auto- pembaharuan dalam waktu 24 jam sebelum periode saat ini berakhir. Kelola atau batalkan pembaruan otomatis dalam pengaturan akun iTune Anda.';

  @override
  String get subscription_termsOfService => 'Ketentuan layanan';

  @override
  String get subscription_privacyPolicy => 'Kebijakan privasi';

  @override
  String get subscription_restorePurchases => 'Kembalikan Pembelian';

  @override
  String subscription_trialRenewal(Object price, Object trialInfo) {
    return '$trialInfo, lalu pembaharuan di $price.';
  }

  @override
  String get subscription_subscribeNow => 'Berlangganan Sekarang';

  @override
  String get profile_defaultUserName => 'Pengguna';

  @override
  String get profile_loggedInUser => 'Ditandatangani di';

  @override
  String get profile_emailBound => 'Verifikasi';

  @override
  String get profile_supabaseAccount => 'Rekening penyusun';

  @override
  String get profile_healthProfileEnabled =>
      'Analisis akan mencakup tips personalisasi berdasarkan data kesehatan Anda.';

  @override
  String get profile_healthProfileDisabled =>
      'Lengkap profil kesehatan Anda untuk penilaian yang lebih akurat gula, garam, dan tambahan untuk kebutuhan Anda.';

  @override
  String get profile_editHealthInfo => 'Edit data kesehatan';

  @override
  String get profile_addHealthInfo => 'Tambah Info Kesehatan';

  @override
  String get profile_healthInfoTitle => 'Informasi Kesehatan';

  @override
  String get profile_healthInfoSubtitle =>
      'Data ini langsung berdampak pada peringatan diet dan peringatan risiko dari model.';

  @override
  String get profile_statsTitle => 'Stat Penggunaan';

  @override
  String get profile_statsSubtitle =>
      'Berdasarkan catatan analisis yang diselaraskan ke akun ini.';

  @override
  String get profile_analysisCount => 'Analisis';

  @override
  String get profile_healthyFood => 'Sehat';

  @override
  String get profile_attentionFood => 'Perlu perhatian';

  @override
  String get profile_accountSection => 'Layanan & Akun';

  @override
  String get profile_accountSectionDesc =>
      'Kelola akun, lihat panduan, dan pahami penggunaan data.';

  @override
  String get profile_helpDesc =>
      'Unggah foto, lihat riwayat, dan pelajari hasil analisis.';

  @override
  String get profile_privacyPolicyDesc =>
      'Bagaimana kita menangani data kesehatan, gambar, dan hasil analisis';

  @override
  String get profile_icpRecord => 'Registrasi ICP';

  @override
  String get profile_deleteAccountDesc =>
      'Hapus permanen akun dan semua riwayat analisis';

  @override
  String get profile_signOutDesc => 'Keluar dan lanjutkan sebagai tamu';

  @override
  String get profile_pro => 'Ingredient Detective Pro';

  @override
  String get profile_upgradePro => 'Tingkatkan ke Pro';

  @override
  String get profile_proActive => 'Aktif';

  @override
  String get profile_proInactive => 'Tidak aktif';

  @override
  String get profile_proEnabledDesc =>
      'Gambar Aktif unggah dan analisa teks tidak terkunci';

  @override
  String get profile_proDisabledDesc =>
      'Berlangganan tidak aktif untuk membuka kunci kamera, galeri, dan analisis input manual';

  @override
  String get profile_checkingStatus => 'Memeriksa status berlangganan...';

  @override
  String get profile_signOutTitle => 'Keluar';

  @override
  String get profile_signOutContent =>
      'Anda perlu masuk lagi untuk melihat riwayat. Keluar?';

  @override
  String get profile_cancel => 'Batal';

  @override
  String get profile_signOutConfirm => 'Keluar';

  @override
  String get profile_deleteAccountTitle => 'Hapus akun';

  @override
  String get profile_deleteAccountContent =>
      'Rekening Anda, semua riwayat analisis, dan info kesehatan akan dihapus permanen dan tidak dapat dipulihkan.';

  @override
  String get profile_deleteAccountConfirm => 'Hapus akun';

  @override
  String get profile_finalConfirmTitle => 'Konfirmasi Akhir';

  @override
  String get profile_finalConfirmContent =>
      'Aksi ini tidak dapat dikembalikan. Konfirmasi akan segera menghapus akun Anda dan semua data.';

  @override
  String get profile_thinkAgain => 'Pikirkan lagi';

  @override
  String get profile_accountDeleted => 'Akun dihapus';

  @override
  String get profile_deleteFailed => 'Hapus gagal:';

  @override
  String get profile_healthDialogTitle => 'Info & Kesehatan Pribadi';

  @override
  String get profile_nickname => 'Nama panggilan';

  @override
  String get profile_gender => 'Jenis kelamin';

  @override
  String get profile_height => 'Tinggi (cm)';

  @override
  String get profile_weight => 'Berat (kg)';

  @override
  String get profile_healthHistory => 'Riwayat Kesehatan';

  @override
  String get profile_healthHistoryHint =>
      'E.GY, hipertensi, glukosa intoleransi, penyakit ginjal (opsional)';

  @override
  String get profile_healthNote =>
      'Analisis menggunakan data ini untuk tips personalized, seperti tinggi-gula atau tinggi-garam bahan peringatan.';

  @override
  String get profile_healthConsent =>
      'Saya setuju untuk mengirim data kesehatan di atas ke layanan AI pihak ketiga hanya untuk analisis ini.';

  @override
  String get profile_healthConsentRequired =>
      'Silakan baca dan setujui pemberitahuan data kesehatan terlebih dahulu.';

  @override
  String get profile_save => 'Simpan';

  @override
  String get profile_ok => 'OK';

  @override
  String get profile_male => 'Pria';

  @override
  String get profile_female => 'Wanita';

  @override
  String get profile_otherGender => 'Lainnya';

  @override
  String get profile_noDisclose => 'Tidak ingin menjawab';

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
  String get profile_noHealthData =>
      'Tambahkan info kesehatan untuk peringatan diet pribadi dalam hasil analisis Anda.';

  @override
  String get profile_helpTitle => 'Bantuan';

  @override
  String get profile_helpStep1 =>
      '1. Mengunggah gambar paket makanan atau secara manual memasukkan bahan pada halaman Analisis.';

  @override
  String get profile_helpStep2 =>
      '2 Sistem mengambil teks bahan, kemudian model melakukannya dengan analisis item.';

  @override
  String get profile_helpStep3 =>
      'Jika Anda menambahkan info kesehatan, hasilnya akan mencakup peringatan diet pribadi.';

  @override
  String get profile_helpStep4 =>
      '4, setiap analisa otomatis disimpan dalam sejarah akunmu.';

  @override
  String get profile_loginPromptTitle => 'Masuk untuk Fitur Penuh';

  @override
  String get profile_loginPromptDesc =>
      'Masuk untuk melihat sejarah analisis, mengelola profil kesehatan Anda, dan mendapatkan personalisasi peringatan diet.';

  @override
  String get profile_loginButton => 'Masuk / Buat akun';

  @override
  String get ocr_review_title => 'Ingreasi Ulasan';

  @override
  String ocr_review_description(Object count) {
    return 'Di bawah ini adalah hasil OCR. Anda dapat mengedit atau menambahkan konten sebelum memulai analisis.\nOCR mengidentifikasi $count bahan.';
  }

  @override
  String get ocr_review_enterContent => 'Silakan masukkan isi bahan';

  @override
  String get ocr_review_productName => 'Nama Produk (opsional)';

  @override
  String get ocr_review_productNameHint => 'mis., Flavored Yogurt';

  @override
  String get ocr_review_ingredients => 'Bahan';

  @override
  String get ocr_review_ingredientsHint =>
      'mise, tepung gandum, gula, minyak sayuran, garam, rasa';

  @override
  String get ocr_review_delimiterHint =>
      'Tip: bahan-bahan terpisah dengan koma, semicoon, atau istirahat garis. Informasi nutrition (protein, lemak, dll) juga dapat disimpan untuk analisis yang lebih lengkap.';

  @override
  String get ocr_review_proOnly => 'Hanya Anggota Pro';

  @override
  String get ocr_review_later => 'Nanti';

  @override
  String get ocr_review_upgradePro => 'Tingkatkan ke Pro';

  @override
  String get ocr_review_back => 'Kembali';

  @override
  String get ocr_review_analyzing => 'Menganalisa Apprehenization';

  @override
  String get ocr_review_startAnalysis => 'Mulai analisis';

  @override
  String get ocr_review_analysisFailed => 'Analisis gagal:';

  @override
  String get login_forgotPasswordUnavailable =>
      'Lupa Password? · support@ingredient-detective.com';

  @override
  String get common_ok => 'OK';

  @override
  String get common_close => 'Tutup';

  @override
  String get common_view => 'Lihat';

  @override
  String get common_remove => 'Hapus';

  @override
  String get common_undo => 'Urungkan';

  @override
  String get common_failed => 'Silakan coba lagi nanti.';

  @override
  String get common_loadFailed => 'Tak bisa dimuat. Silakan coba lagi.';

  @override
  String get home_feedback => 'Masukan';

  @override
  String get home_duels => 'Duel';

  @override
  String get home_duelTitle => 'Duel detektif';

  @override
  String get camera_unavailable => 'Tidak ada kamera yang tersedia.';

  @override
  String get camera_initFailure => 'Tidak bisa menyalakan kamera.';

  @override
  String get camera_takeFailure => 'Tidak bisa mengambil foto.';

  @override
  String get camera_pickFailure => 'Tak bisa memilih foto.';

  @override
  String get camera_frameMeal => 'Pasangkan seluruh makanan dalam bingkai.';

  @override
  String get camera_frameLabel => 'Fit daftar bahan lengkap dalam bingkai.';

  @override
  String get camera_capture => 'Ambil foto';

  @override
  String get camera_angle =>
      'Foto seluruh piring dari atas pada sudut dalam cahaya yang baik.';

  @override
  String get camera_center => 'Pusat daftar bahan dan tetap fokus semua teks.';

  @override
  String get camera_switch => 'Ganti kamera';

  @override
  String get camera_quotaLoading => 'Memeriksa batas sehari-hari';

  @override
  String get camera_quick => 'Analisis cepat';

  @override
  String get camera_meal => 'Kalori';

  @override
  String get camera_label => 'Komposisi';

  @override
  String get camera_question => 'Berapa kalorinya?';

  @override
  String get camera_selectLabel => 'Pilih foto label';

  @override
  String get camera_nutrients =>
      'Foto seluruh isi piring untuk memperkirakan kalori, protein, lemak, dan karbohidrat.';

  @override
  String get camera_clearLabel =>
      'Pilih gambar yang jelas dari seluruh daftar bahan.';

  @override
  String get camera_selectPhoto => 'Pilih foto';

  @override
  String get camera_takeMeal => 'Foto makanan';

  @override
  String get camera_mealCost =>
      'Jika makanan dikenali, satu kuota analisis akan terpakai.';

  @override
  String get camera_cardRule =>
      'Kartu duel hanya dapat dibuat dari hasil analisis foto.';

  @override
  String get meal_breakfast => 'Sarapan';

  @override
  String get meal_lunch => 'Makan siang';

  @override
  String get meal_dinner => 'Makan malam';

  @override
  String get meal_snack => 'Camilan';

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
  String get meal_unchanged => 'Sama seperti makanan asli';

  @override
  String meal_more(Object amount) {
    return '$amount lebih banyak dari porsi awal';
  }

  @override
  String meal_less(Object amount) {
    return '$amount lebih sedikit dari porsi awal';
  }

  @override
  String get meal_recheck => 'Periksa ukuran makanan dan porsi.';

  @override
  String meal_tip(Object food, Object nutrient) {
    return 'Untuk menyesuaikan $nutrient, mulailah dari sumber utamanya, yaitu $food.';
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
  String get meal_future => 'Waktu makan tidak bisa di masa depan.';

  @override
  String get meal_timeAuto =>
      'Mengubah waktu pembaruan tipe makanan. Anda masih dapat memilihnya secara manual.';

  @override
  String get meal_time => 'Waktu makan';

  @override
  String get meal_prev => 'Hari sebelumnya';

  @override
  String get meal_next => 'Hari berikutnya';

  @override
  String meal_today(Object count) {
    return 'Hari ini · Jumlah makan: $count';
  }

  @override
  String meal_day(Object count) {
    return 'Asupan harian · Jumlah makan: $count';
  }

  @override
  String meal_estimate(Object value) {
    return '≈ $value kcal';
  }

  @override
  String meal_range(Object range) {
    return 'Kisaran perkiraan: $range kcal';
  }

  @override
  String get meal_selectionTime =>
      'Waktu foto tidak tersedia. Menggunakan waktu seleksi.';

  @override
  String get meal_photoTime => 'Menggunakan waktu foto itu diambil.';

  @override
  String get meal_badPhoto =>
      'Tak bisa membaca foto. Pilih suatu gambar JPEG atau PNG.';

  @override
  String get meal_noFood =>
      'Tidak ada makanan yang terdeteksi, cobalah foto makan yang lebih jelas.';

  @override
  String get meal_quota =>
      'Batas harian tercapai. Coba besok atau titik penebusan untuk analisa lebih lanjut.';

  @override
  String get meal_invalid =>
      'Tidak ada estimasi terpercaya. Cobalah mengambil foto dari sudut lain.';

  @override
  String get meal_failed =>
      'Perkiraan tidak tersedia. Periksa koneksi Anda dan coba lagi.';

  @override
  String get meal_confirm => 'Konfirmasi foto makanan';

  @override
  String get meal_title => 'Perkiraan kalori';

  @override
  String get meal_review => 'Perkirakan kalori makanan ini';

  @override
  String get meal_uploadNotice =>
      'Setelah dikonfirmasi, foto makanan dan data kesehatan yang Anda setujui untuk dibagikan akan dikirim ke Qwen. Server kami menyimpan hasil perkiraan, tetapi tidak menyimpan foto. Hindari foto yang memuat data pribadi.';

  @override
  String get meal_cost =>
      'Jika makanan dikenali, satu kuota analisis akan terpakai.';

  @override
  String get meal_busy => 'Mengenali makanan…';

  @override
  String get meal_send => 'Unggah dan hitung';

  @override
  String get meal_again => 'Hitung ulang';

  @override
  String get meal_reselect => 'Pilih foto lain';

  @override
  String get meal_weight => 'Jumlah yang dimakan';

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
  String get meal_advice => 'Saran pola makan';

  @override
  String get meal_include => 'Sertakan dalam asupan harian';

  @override
  String get meal_includeHint =>
      'Menghitung kalori dan nutrisi menggunakan bagian saat ini.';

  @override
  String get meal_excludeHint =>
      'Simpan estimasi tanpa menambahkannya ke total.';

  @override
  String get meal_scale => 'Skala makanan yang tersisa dari porsi asli mereka';

  @override
  String get meal_half => 'Setengah';

  @override
  String get meal_one => 'Satu porsi';

  @override
  String get meal_two => 'Dua porsi';

  @override
  String get meal_items => 'Rincian makanan';

  @override
  String get meal_edit => 'Ketuk makanan untuk mengubah beratnya.';

  @override
  String get meal_autoSave =>
      'Ketuk makanan untuk mengubah beratnya. Perubahan disimpan otomatis tanpa memakai kuota analisis tambahan.';

  @override
  String get meal_saveFailed => 'Gagal menyimpan. Ketuk untuk mencoba lagi.';

  @override
  String get meal_restore => 'Pulihkan porsi awal';

  @override
  String get meal_editWeight => 'Ubah berat';

  @override
  String meal_removed(Object food) {
    return 'Dibuang $food';
  }

  @override
  String get meal_disclaimer =>
      'Foto tidak dapat menunjukkan bagian yang tepat, minyak atau saus kalori dan nutrisi adalah perkiraan, bukan saran medis.';

  @override
  String get meal_back => 'Kembali ke riwayat';

  @override
  String get meal_new => 'Makanan lain';

  @override
  String get history_today => 'Hari ini';

  @override
  String get history_daily => 'Per hari';

  @override
  String get history_recent => 'Terbaru';

  @override
  String get history_excluded => 'Terkecuali dari asupan';

  @override
  String history_counted(Object value) {
    return '✓ ≈ $value kcal';
  }

  @override
  String history_moved(Object date) {
    return 'Pindah ke $date';
  }

  @override
  String get history_emptyDay => 'Tidak ada catatan yang cocok untuk hari ini';

  @override
  String get duel_alreadyMinted => 'Analisis ini sudah memiliki kartu.';

  @override
  String get duel_unverifiedError =>
      'Kartu dari masukan manual tidak dapat didaftarkan.';

  @override
  String get duel_full =>
      'Tidak ada slot bebas. menarik kartu atau poin penebusan untuk sebuah slot.';

  @override
  String get duel_alreadyListed => 'Kartu ini sudah di pasar.';

  @override
  String get duel_usedError => 'Kartu ini sudah bertarung.';

  @override
  String get duel_defendedError =>
      'Kartu ini telah ditantang dan tidak dapat didaftarkan lagi.';

  @override
  String get duel_limit =>
      'Kuota duel hari ini habis. Coba besok atau tukarkan poin.';

  @override
  String get duel_own => 'Anda tidak dapat menantang kartu Anda sendiri.';

  @override
  String get duel_insufficient => 'Poin tidak cukup';

  @override
  String get duel_maxError => 'Tingkat maksimum tercapai.';

  @override
  String get duel_closed => 'Tutup senternya, coba kartu lainnya.';

  @override
  String get duel_missing => 'Tidak ada bahan yang tersedia untuk kartu ini.';

  @override
  String get duel_points => 'Poin detektif';

  @override
  String duel_record(Object draws, Object losses, Object wins) {
    return 'Menang $wins · Kalah $losses · Seri $draws';
  }

  @override
  String get duel_redeem => 'Tukar';

  @override
  String get duel_analyses => 'Analisis hari ini';

  @override
  String get duel_today => 'Duel hari ini';

  @override
  String get duel_slots => 'Slot pasar';

  @override
  String get duel_cards => 'Kartu saya';

  @override
  String get duel_market => 'Pasar';

  @override
  String get duel_reports => 'Hasil';

  @override
  String get duel_empty => 'Belum ada kartu';

  @override
  String get duel_emptyHint => 'Pilih foto label › Mulai analisis › Buat kartu';

  @override
  String get duel_listed => 'Terpasang';

  @override
  String get duel_unverified => 'Koleksi saja';

  @override
  String get duel_challenged => 'Sudah ditantang';

  @override
  String get duel_list => 'Pasang';

  @override
  String get duel_listings => 'Penawaran saya';

  @override
  String get duel_keep => 'Seorang juara bertahan tetap di pasar.';

  @override
  String get duel_flipHint =>
      'Hanya bagian belakang kartu yang terlihat sampai kartu dibuka.';

  @override
  String get duel_marketEmpty => 'Tidak ada kartu tersedia';

  @override
  String get duel_wait =>
      'Daftar kartu dan menunggu detektif lain untuk menantang Anda.';

  @override
  String duel_challenges(Object count) {
    return 'Tantangan: $count';
  }

  @override
  String duel_counts(Object additives, Object ingredients) {
    return 'Bahan $ingredients · Aditif $additives';
  }

  @override
  String get duel_yours => 'Daftar Anda';

  @override
  String get duel_withdraw => 'Tarik';

  @override
  String get duel_challenge => 'Tantang';

  @override
  String get duel_noResults => 'Belum ada hasil';

  @override
  String get duel_start =>
      'Pilih kartu dari pasar, bandingkan skor kesehatan atau bahaya, lalu buka kartu untuk melihat hasilnya.';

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
  String get duel_health => 'Kesehatan';

  @override
  String get duel_harm => 'Risiko';

  @override
  String duel_earned(Object points) {
    return '+$points poin';
  }

  @override
  String get duel_listQuestion => 'Pasang di pasar?';

  @override
  String duel_listConfirm(Object card) {
    return 'Hanya bagian belakang $card yang terlihat. Kartu tetap di pasar jika menang dan ditarik jika kalah atau seri. Maksimal 3 tantangan.';
  }

  @override
  String get duel_publish => 'Pasang';

  @override
  String get duel_waiting => 'Terdaftar dan menunggu tantangan.';

  @override
  String get duel_listFailed => 'Tidak dapat daftar kartu. Coba lagi.';

  @override
  String get duel_withdrawn => 'Mengundurkan diri.';

  @override
  String get duel_withdrawFailed => 'Tidak bisa menarik kartu.';

  @override
  String get duel_noVerified =>
      'Tidak ada kartu yang diverifikasi yang tersedia untuk dimainkan.';

  @override
  String get duel_failed => 'Tantangan gagal. Coba lagi.';

  @override
  String get duel_flip => 'Duel kartu';

  @override
  String get duel_opponent => 'Lawan';

  @override
  String get duel_select => 'Pilih kartu';

  @override
  String get duel_dimension => 'Pilih skor';

  @override
  String get duel_healthMode => 'Kesehatan';

  @override
  String get duel_harmMode => 'Risiko';

  @override
  String get duel_higherHealth => 'Skor kesehatan tertinggi menang';

  @override
  String get duel_higherHarm => 'Skor risiko tertinggi menang';

  @override
  String get duel_mine => 'Skor saya';

  @override
  String get duel_play => 'Balik kartu · 1 duel';

  @override
  String get duel_rules =>
      'Kartu lawan tersembunyi hingga server menentukan hasil. Setiap kartu hanya dapat menyerang sekali. Kartu yang menang saat bertahan tetap di pasar.';

  @override
  String get duel_draw => 'Seri';

  @override
  String get duel_attackWin => 'Tantangan menang';

  @override
  String get duel_defenseWin => 'Pertahanan berhasil';

  @override
  String get duel_attackLoss => 'Tantangan kalah';

  @override
  String get duel_defenseLoss => 'Pertahanan gagal';

  @override
  String get duel_youAttack => 'Seranganmu.';

  @override
  String get duel_theyAttack => 'Serangan mereka.';

  @override
  String get duel_youDefend => 'Pembelaanmu.';

  @override
  String get duel_theyDefend => 'Pertahanan mereka.';

  @override
  String get duel_fixed =>
      'Nilai tetap ketika kartu dibuat. Server memutuskan hasil.';

  @override
  String duel_redeemTitle(Object item) {
    return 'Tukar dengan $item?';
  }

  @override
  String duel_price(Object cost) {
    return '$cost poin';
  }

  @override
  String get duel_accept => 'Konfirmasi penukaran';

  @override
  String duel_redeemed(Object item) {
    return 'Ditukar · $item';
  }

  @override
  String get duel_redeemFailed => 'Pertukaran gagal, coba lagi.';

  @override
  String get duel_earnMore => 'Menangkan duel lagi untuk mendapat poin.';

  @override
  String get duel_expires =>
      'Dapatkan poin dari duel. Kuota tambahan berlaku sampai akhir hari.';

  @override
  String get duel_max => 'Maksimum';

  @override
  String get duel_pending => 'Menukarkan poin…';

  @override
  String get duel_ingredientCount => 'Bahan';

  @override
  String get duel_additives => 'Aditif';

  @override
  String get duel_highRisk => 'Risiko tinggi';

  @override
  String get duel_caution => 'Perhatian';

  @override
  String get duel_verification => 'Verifikasi';

  @override
  String get duel_verified => 'Terverifikasi';

  @override
  String get duel_collection => 'Koleksi saja';

  @override
  String get duel_attack => 'Serangan';

  @override
  String get duel_used => 'Terpakai';

  @override
  String get duel_available => '1 kali';

  @override
  String get duel_defense => 'Pertahanan';

  @override
  String get duel_canList => 'Dapat terdaftar sekali';

  @override
  String get duel_ingredients => 'Daftar bahan lengkap';

  @override
  String duel_frozen(Object version) {
    return 'Nilai kartu tetap pada pembuatan (versi $version). Aturan baru tidak akan mengubah kartu ini.';
  }

  @override
  String get duel_legendary => 'Legendaris';

  @override
  String get duel_epic => 'Epik';

  @override
  String get duel_rare => 'Langka';

  @override
  String get duel_common => 'Biasa';

  @override
  String get duel_detective => 'Detektif';

  @override
  String get duel_reset => 'Diatur ulang besok';

  @override
  String get duel_simple => 'Sangat sedikit bahan';

  @override
  String get duel_clean => 'Tidak ada risiko mencolok';

  @override
  String get duel_reveal => 'Flip untuk mengungkapkan skor.';

  @override
  String get duel_created => 'Ditambahkan ke koleksi · Duel › Kartu saya';

  @override
  String get duel_manual =>
      'Gunakan foto bukan masukan manual untuk membuat kartu.';

  @override
  String get duel_noData => 'Tidak ada bahan yang tersedia untuk analisis ini.';

  @override
  String get duel_mintFailed => 'Tidak dapat membuat kartu. Coba lagi.';

  @override
  String get duel_manualHint =>
      'Entri manual tidak dapat menjadi kartu. Analisa foto dan buat sebuah kartu di bagian bawah hasil.';

  @override
  String get duel_added => 'Ditambahkan ke koleksi';

  @override
  String get duel_create => 'Buat kartu dari analisis ini';

  @override
  String get duel_listHint => 'Duel › Kartu saya › Pasang';

  @override
  String get duel_canTrade => 'Duel › Pasang';

  @override
  String get duel_cardHint =>
      'Hanya petunjuk di punggungnya yang terlihat di pasar.';

  @override
  String get duel_mint => 'Buat kartu';

  @override
  String get auth_invalid => 'Email atau kata sandi tidak benar.';

  @override
  String get auth_registered =>
      'Email sudah terdaftar. Masuk sebagai gantinya.';

  @override
  String get auth_unavailable => 'Layanan tidak tersedia. Coba lagi nanti.';

  @override
  String get profile_version => 'Versi saat ini';

  @override
  String get profile_update => 'Periksa pemutakhiran';

  @override
  String get profile_appStore => 'Mutakhirkan aplikasi dari App Store.';

  @override
  String get profile_upToDate => 'Aplikasi Anda up to date.';

  @override
  String get profile_checking => 'Memeriksa pemutakhiran _ BAR _';

  @override
  String get update_downloadError => 'Unduh gagal';

  @override
  String get update_browser =>
      'Buka halaman unduh di peramban Anda sebagai gantinya.';

  @override
  String get update_retry => 'Unduh gagal. Periksa koneksi Anda dan coba lagi.';

  @override
  String get update_open => 'Buka halaman pengunduhan';

  @override
  String get update_permission => 'Diperlukan izin instalasi';

  @override
  String get update_installHelp =>
      'Ijinkan aplikasi ini untuk memasang pemutakhiran di pengaturan sistem dan coba lagi.';

  @override
  String get update_busy => 'Mengunduh pemutakhiran';

  @override
  String get update_available => 'Mutakhirkan tersedia';

  @override
  String get update_changes =>
      'Pemutakhiran ini meliputi perbaikan dan perbaikan bug.';

  @override
  String get update_distributor =>
      'Ini update dari Pgyer menggantikan versi saat ini dan menjaga sejarah analisis Anda.';

  @override
  String get update_now => 'Mutakhirkan sekarang';

  @override
  String get permission_camera => 'Akses kamera diperlukan';

  @override
  String get permission_photos => 'Perlu akses foto';

  @override
  String get permission_cameraPurpose =>
      'Gunakan kamera untuk memotret makanan atau daftar bahan yang akan dianalisis.';

  @override
  String get permission_photosPurpose =>
      'Pilih foto makanan atau daftar bahan untuk dianalisis.';

  @override
  String get permission_hint =>
      'Ijinkan akses aplikasi ini pada pengaturan perangkat Anda, kemudian kembali dan coba lagi.';

  @override
  String get permission_closeApp => 'Tutup aplikasi';
}
