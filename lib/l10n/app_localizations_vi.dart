// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get common_cancel => 'Hủy';

  @override
  String get common_confirm => 'Xác nhận';

  @override
  String get common_back => 'Quay lại';

  @override
  String get common_save => 'Lưu';

  @override
  String get common_loading => 'Đang nạp...';

  @override
  String get common_error => 'Có gì đó không ổn.';

  @override
  String get common_retry => 'Thử lại';

  @override
  String get home_title => 'Ingredient Detective';

  @override
  String get home_scanButton => 'Quét';

  @override
  String get home_inputButton => 'Nhập tay';

  @override
  String get profile_language => 'Ngôn ngữ';

  @override
  String get profile_signOut => 'Đăng xuất';

  @override
  String get profile_healthProfile => 'Hồ sơ sức khỏe';

  @override
  String get profile_editProfile => 'Sửa thông tin sức khỏe';

  @override
  String get profile_subscription => 'Đăng ký';

  @override
  String get profile_help => 'Trợ giúp';

  @override
  String get profile_privacyPolicy => 'Chính sách riêng tư';

  @override
  String get profile_deleteAccount => 'Xóa tài khoản';

  @override
  String get analysis_score => 'Điểm sức khỏe';

  @override
  String get analysis_compliance => 'Kiểm tra nhãn';

  @override
  String get analysis_complianceNoObviousIssue =>
      'Không tìm thấy vấn đề rõ ràng';

  @override
  String get analysis_complianceCheckLabel => 'Kiểm tra nhãn';

  @override
  String get analysis_complianceInsufficient => 'Không đủ thông tin';

  @override
  String get analysis_scoreBasis => 'Chi tiết điểm';

  @override
  String get analysis_scoreBasisHighRiskAdditive => 'Phụ có rủi ro cao';

  @override
  String get analysis_scoreBasisCautionAdditive => 'Thêm vào để xem';

  @override
  String get analysis_scoreBasisAdditiveCount => 'Nhiều điều bổ sung';

  @override
  String get analysis_scoreBasisSugarFirst =>
      'Đường trong 3 nguyên liệu đầu tiên';

  @override
  String get analysis_scoreBasisSaltFirst =>
      'Muối/sodium trong ba nguyên liệu đầu tiên';

  @override
  String get analysis_scoreBasisFatFirst =>
      'Chất béo/ dầu trong ba nguyên liệu đầu tiên';

  @override
  String get analysis_scoreBasisUltraProcessed =>
      'Có cả hương liệu, chất tạo màu và chất làm đặc';

  @override
  String get analysis_scoreBasisProcessingHigh => 'Xử lý cao';

  @override
  String get analysis_basisVerified => 'Cơ bản';

  @override
  String get analysis_basisUnverified => 'Xử lý mô hình';

  @override
  String get analysis_streamWaitingHeader => 'Đang đọc danh sách thành phần...';

  @override
  String get analysis_streamGenerating =>
      'Phân tích thành phần từng người một...';

  @override
  String analysis_quotaRemaining(Object count) {
    return '$count phân tích còn lại ngày nay';
  }

  @override
  String get analysis_quotaExceeded =>
      'Đã tới giới hạn hàng ngày. Xin hãy thử lại vào ngày mai.';

  @override
  String get analysis_rateLimited =>
      'Quá nhiều yêu cầu. Xin hãy thử lại lần nữa.';

  @override
  String get analysis_cachedHint =>
      'Danh sách thành phần này đã được phân tích trước đó; kết quả được sử dụng lại';

  @override
  String get analysis_retry => 'Thử lại';

  @override
  String get analysis_errorGeneric => 'Việc phân tích bị lỗi. Hãy thử lại sau.';

  @override
  String get analysis_errorTimeout => 'Đã hết giờ phân tích, xin hãy thử lại.';

  @override
  String get analysis_errorOutput =>
      'Người mẫu đã trả lại một kết quả bất ngờ.';

  @override
  String get analysis_errorNoIngredients =>
      'Không phát hiện nguyên liệu nào, chụp ảnh lại hoặc nhập vào chúng bằng tay.';

  @override
  String get analysis_errorImageTooLarge =>
      'Ảnh quá lớn hoặc không được hỗ trợ. Xin hãy nén và thử lại.';

  @override
  String get analysis_warnings => 'Cảnh báo';

  @override
  String get analysis_overallAssessment => 'Sự khen ngợi bao quát';

  @override
  String get analysis_personalizedAdvice => 'Lời khuyên cho anh.';

  @override
  String get analysis_streamAdvice =>
      'Chuẩn bị cho một lời khuyên về chế độ ăn uống...';

  @override
  String get analysis_recommendations => 'Khuyến nghị';

  @override
  String get analysis_ingredients => 'Thành phần';

  @override
  String get analysis_processing => 'Đang xử lý cấp';

  @override
  String get error_sessionExpired =>
      'Phiên chạy đã hết hạn. Xin hãy ký vào đây lần nữa.';

  @override
  String get error_ocrFailed => 'Nhận dạng kí tự không thành công';

  @override
  String get error_analysisFailed => 'Việc phân tích thất bại';

  @override
  String get error_networkError => 'Lỗi mạng. Xin kiểm tra lại kết nối.';

  @override
  String get error_unknown => 'Name';

  @override
  String get error_unauthorized => 'Bạn không có quyền cho hành động này';

  @override
  String get error_fetchHistoryFailed => 'Lỗi nạp lịch sử';

  @override
  String get error_deleteFailed => 'Xoá lỗi';

  @override
  String get error_accountDeleteFailed => 'Việc xoá tài khoản bị lỗi';

  @override
  String get error_subscriptionFailed => 'Không thể lấy trạng thái đăng ký';

  @override
  String get error_syncSubscriptionFailed =>
      'Gặp lỗi khi đồng bộ hoá trạng thái đăng ký';

  @override
  String get error_notConfigured => 'Comment';

  @override
  String get error_analysisResultFailed => 'Không thể phân tích kết quả';

  @override
  String get home_startAnalysis => 'Bắt đầu phân tích';

  @override
  String get home_history => 'Lịch sử';

  @override
  String get home_profile => 'Hồ sơ';

  @override
  String get home_tagline => 'Quét thành phần, nhận được thấu hiểu sức khỏe';

  @override
  String get home_permissionTest => 'Thử ra quyền hạn';

  @override
  String get home_analysisTab => 'Quét';

  @override
  String get home_historyTab => 'Lịch sử';

  @override
  String get guest_trial =>
      'Dùng thử miễn phí một lần không cần tài khoản. Kết quả sẽ không được lưu.';

  @override
  String get guest_mealUpload =>
      'Sau khi xác nhận, ảnh bữa ăn sẽ được gửi đến Qwen. Tránh ảnh chứa thông tin cá nhân.';

  @override
  String get camera_loginPrompt =>
      'Đã dùng hết lượt miễn phí. Đăng nhập để tiếp tục.';

  @override
  String get camera_loginRegister => 'Đăng nhập / Tạo tài khoản';

  @override
  String get camera_proExclusive => 'Được bao gồm';

  @override
  String get camera_proDescription =>
      'Phân tích thành phần là một tính năng Pro, bao gồm scan ảnh chụp, tải lên tập ảnh và nhập bằng tay. Bạn vẫn có thể sử dụng lịch sử, hồ sơ và các tính năng khác.';

  @override
  String get camera_later => 'Sau này';

  @override
  String get camera_upgradePro => 'Nâng cấp lên Pro';

  @override
  String get camera_cropTitle => 'Chọn vùng thành phần';

  @override
  String get camera_confirm => 'Xác nhận';

  @override
  String get camera_ocrFailedMessage =>
      'Không thể lấy đoạn thành phần từ ảnh này. Hãy thử chụp rõ hơn danh sách thành phần, hoặc nhập nguyên liệu bằng tay.';

  @override
  String get camera_ocrError => 'Nhận dạng kí tự không thành công';

  @override
  String get camera_manualInputError => 'Xin hãy nhập ít nhất một thành phần';

  @override
  String get camera_manualInputTitle => 'Nhập thành phần thủ công';

  @override
  String get camera_imagePrefix => 'Ảnh:';

  @override
  String get camera_productName => 'Tên sản phẩm (tùy chọn)';

  @override
  String get camera_ingredientsLabel => 'Thành phần';

  @override
  String get camera_ingredientsHint =>
      'e.g., bột mì, đường, dầu thực vật, muối, hương vị';

  @override
  String get camera_continueAnalysis => 'Tiếp tục phân tích';

  @override
  String get camera_error => 'Lỗi';

  @override
  String get camera_preparing => 'Đang chuẩn bị phân tích';

  @override
  String get camera_whatYouGet => 'Những gì bạn nhận được';

  @override
  String get camera_healthScoreTitle => '& Khả năng hỗ trợ sức khỏe';

  @override
  String get camera_healthScoreDesc =>
      'Để xem thức ăn này có đáng cho bạn chú ý trước khi quyết định mua không.';

  @override
  String get camera_ingredientAnalysisTitle => 'Phân tích thành phần';

  @override
  String get camera_ingredientAnalysisDesc =>
      'Không chỉ là việc xác định tên, mà còn giải thích vai trò thực sự của mỗi thành phần.';

  @override
  String get camera_healthReminderTitle => 'Cảnh báo sức khỏe tích hợp';

  @override
  String get camera_healthReminderDesc =>
      'Thêm nhiều tiền boa cho người dùng quản lý đường, cân nặng hoặc điều kiện mãn tính.';

  @override
  String get camera_proActive => 'Ảnh chụp và phân tích văn bản được mở khóa.';

  @override
  String get camera_proLocked => 'Các tính năng phân tích bị khóa.';

  @override
  String get camera_upgrade => 'Nâng cấp';

  @override
  String get camera_takePhotoDesc =>
      'Mở ô xem thử máy ảnh để lấy danh sách thành phần trực tiếp.';

  @override
  String get camera_recommended => 'Chụp danh sách thành phần';

  @override
  String get camera_fromGallery => 'Thư viện';

  @override
  String get camera_galleryDesc =>
      'Tải lên các hình ảnh gói hiện có để nhận diện và phân tích.';

  @override
  String get camera_manualInputDesc =>
      'Hãy nhập tên sản phẩm và thành phần văn bản tự động khi không có ảnh rõ ràng.';

  @override
  String get camera_manualInputButton => 'Nhập tay';

  @override
  String get camera_photoTipsTitle =>
      'Làm thế nào để có được một bức ảnh rõ ràng hơn';

  @override
  String get camera_mealTips =>
      'Bạn có thể chụp vài món và điều chỉnh mỗi phần sau đó.';

  @override
  String get camera_mealNote =>
      'Lượng dầu và các thành phần ẩn rất khó để thấy.';

  @override
  String get camera_packageTips =>
      'Làm phẳng gói và đối mặt với máy ảnh ngay tại nhãn, tránh nhìn chằm chằm và liệt kê cả danh sách thành phần.';

  @override
  String get camera_packageNote =>
      'Kiểm tra và chỉnh sửa thành phần trước khi xem lại quá trình xử lý, ghi chú và lời khuyên về chế độ ăn uống.';

  @override
  String get login_subtitleSignUp => 'Tạo một tài khoản để khởi chạy';

  @override
  String get login_subtitleSignIn =>
      'Đăng nhập để lưu và xem lại kết quả phân tích.';

  @override
  String get login_emailLogin => 'Ký với email';

  @override
  String get login_emailLabel => 'Email';

  @override
  String get login_emailHint => 'name@example.com';

  @override
  String get login_emailRequired => 'Xin hãy nhập email của bạn';

  @override
  String get login_emailInvalid => 'Hãy nhập một email hợp lệ';

  @override
  String get login_passwordLabel => 'Mật khẩu';

  @override
  String get login_passwordHint => 'Ít nhất 6 ký tự';

  @override
  String get login_passwordRequired => 'Xin hãy nhập mật khẩu của bạn';

  @override
  String get login_passwordMinLength => 'Mật khẩu phải là ít nhất 6 ký tự';

  @override
  String get login_confirmPasswordLabel => '& Xác nhận mật khẩu';

  @override
  String get login_confirmPasswordHint => 'Nhập lại mật khẩu của bạn';

  @override
  String get login_confirmPasswordRequired =>
      'Xin hãy xác nhận mật khẩu của bạn';

  @override
  String get login_passwordsNotMatch => 'Mật khẩu không trùng';

  @override
  String get login_forgotPassword => 'Quên mật khẩu à?';

  @override
  String get login_forgotPasswordTitle => 'Đặt lại mật khẩu';

  @override
  String get login_forgotPasswordLabel => 'Email';

  @override
  String get login_forgotPasswordHint => 'Nhập email đã đăng ký của bạn';

  @override
  String get login_forgotPasswordSend => 'Gởi thư điện tử đặt lại';

  @override
  String get login_forgotPasswordInvalidEmail =>
      'Hãy nhập một địa chỉ email hợp lệ';

  @override
  String get login_signUpButton => 'Tạo tài khoản';

  @override
  String get login_signInButton => 'Đăng nhập';

  @override
  String get login_toggleSignUp => 'Không có tài khoản à?';

  @override
  String get login_toggleSignIn => 'Đã có tài khoản chưa?';

  @override
  String get login_agreementSignUp =>
      'Bằng cách đăng ký, anh đồng ý với chúng tôi.';

  @override
  String get login_agreementSignIn =>
      'Bằng cách tiếp tục, bạn đồng ý với chúng tôi';

  @override
  String get login_termsOfService => 'Điều khoản sử dụng';

  @override
  String get login_privacyPolicy => 'Chính sách riêng tư';

  @override
  String get login_and => 'và';

  @override
  String get login_icp => '鲁ICP备2026019011号-2A';

  @override
  String get login_googleFailed => 'Comment';

  @override
  String get login_appleFailed => 'Xin hãy thử lại lần nữa';

  @override
  String get analysis_scoreExcellent => 'Rất tốt';

  @override
  String get analysis_scoreGood => 'Tốt';

  @override
  String get analysis_scoreFair => 'Trung bình';

  @override
  String get analysis_scorePoor => 'Cần lưu ý';

  @override
  String get analysis_processingLight => 'Ít chế biến';

  @override
  String get analysis_processingMedium => 'Chế biến vừa phải';

  @override
  String get analysis_processingHigh => 'Chế biến nhiều';

  @override
  String get analysis_processingUnknown => 'Không rõ';

  @override
  String get analysis_ingredientHigh => 'Rủi ro cao';

  @override
  String get analysis_ingredientSafe => 'An toàn';

  @override
  String get analysis_ingredientCaution => 'Lưu ý';

  @override
  String get analysis_ingredientAdditive => 'Phụ gia';

  @override
  String get analysis_ingredientNormal => 'Bình thường';

  @override
  String get analysis_unknownFood => 'Thức ăn không xác định';

  @override
  String get analysis_pendingModel => 'Câu trả lời của mô hình xếp hàng';

  @override
  String get analysis_processingLabel => 'Đang xử lý';

  @override
  String get analysis_resultTitle => 'Kết quả phân tích';

  @override
  String get analysis_ingredientSection => 'Phân tích thành phần';

  @override
  String get analysis_fieldFunction => 'Công dụng';

  @override
  String get analysis_fieldNutrition => 'Chất dinh dưỡng';

  @override
  String get analysis_fieldComplianceProcessing => 'Thỏa thuận/ Bảo vệ';

  @override
  String get analysis_fieldRisk => 'Rủi ro';

  @override
  String get analysis_fieldAdvice => 'Lời khuyên';

  @override
  String get analysis_expandAll => 'Hiển thị tất cả các thành phần';

  @override
  String get analysis_collapseAll => 'Co lại các thành phần';

  @override
  String analysis_itemsRemaining(Object count) {
    return '$count nguyên liệu ẩn';
  }

  @override
  String get analysis_generatingDetails =>
      'Phân tích thành phần chi tiết đang được tạo ra, hãy đợi.';

  @override
  String get analysis_noDetails => 'Chưa có thông tin chi tiết về thành phần.';

  @override
  String get analysis_detailFailed => 'Việc phân tích chi tiết thất bại';

  @override
  String get analysis_detailGenerating => 'Đang bổ sung phân tích chi tiết';

  @override
  String get analysis_detailError => 'Lỗi cập nhật kết quả chi tiết';

  @override
  String get analysis_detailFailedMessage =>
      'Mô hình không trả lại kết quả có cấu trúc, xin hãy khởi động lại bản phân tích.';

  @override
  String get analysis_detailGeneratingMessage =>
      'Kết quả sơ bộ sẵn sàng. Việc phân tích chi tiết đang được bổ sung. Bạn có thể đợi hoặc tự làm lại.';

  @override
  String get analysis_detailErrorMessage =>
      'Sự cập nhật mới nhất không thành công, nhưng kết quả hiển thị thì không bị ảnh hưởng. Hãy thử lại sau.';

  @override
  String get analysis_generating => 'Đang tạo ra';

  @override
  String get analysis_refetch => 'Kết quả bổ sung lại';

  @override
  String get analysis_refreshDetails => 'Chi tiết cập nhật';

  @override
  String get analysis_extraInfo => 'Thông tin bổ trợ';

  @override
  String get analysis_extraDesc =>
      'Ở đây có phân tích và cập nhật trạng thái yêu cầu thêm.';

  @override
  String get analysis_disclaimer => 'Không nhận diện';

  @override
  String get analysis_disclaimerContent =>
      'Phân tích này được tạo ra bởi một mô hình AI từ danh sách thành phần và các nguồn công cộng. Nó chỉ để tham khảo và không phải là lời khuyên về y học hay pháp lý.\nCác thông tin bổ sung thực phẩm liên quan đến GB 2760-24 và các nguồn công cộng.\nSự tuân thủ chính thức được xác định bằng cách điều chỉnh và nhãn hiệu sản phẩm.\nThăm một bác sĩ hoặc một bác sĩ về chế độ ăn uống vì những vấn đề cụ thể về sức khỏe.';

  @override
  String get analysis_reportClaimTitle => 'Xác nhận phân tích';

  @override
  String get analysis_reportPollTitle => 'Trạng thái ô uế';

  @override
  String get analysis_reportPollError => 'Lỗi cập nhật cuối';

  @override
  String get analysis_reportDetailTitle => 'Trạng thái phân tích chi tiết';

  @override
  String get analysis_reportDetailError =>
      'Việc phân tích thành phần chi tiết thất bại';

  @override
  String get analysis_labelCompliance => 'Độ tương thích';

  @override
  String get analysis_labelProcessing => 'Đang xử lý';

  @override
  String get history_sourceImage => 'Quét ảnh';

  @override
  String get history_sourceManual => 'Nhập tay';

  @override
  String get history_sourceDefault => 'Phân tích thành phần';

  @override
  String get history_all => 'Tất cả';

  @override
  String get history_meals => 'Calo';

  @override
  String get history_adjusted => 'Đã sửa khẩu phần';

  @override
  String get history_title => 'Lịch sử phân tích';

  @override
  String get history_description =>
      'Gõ để biết thêm chi tiết, kéo để cập nhật hoặc kéo trái để xoá.';

  @override
  String history_metricTotal(Object count) {
    return 'Tổng cộng $count';
  }

  @override
  String history_metricHealthy(Object count) {
    return 'Sức khỏe $count';
  }

  @override
  String history_metricAttention(Object count) {
    return 'Chú ý năm $count';
  }

  @override
  String get history_emptyTitle => 'Chưa phân tích lịch sử';

  @override
  String get history_emptyDesc =>
      'Hãy dùng một bữa ăn hoặc một thành phần để lưu lại kết quả đầu tiên của bạn.';

  @override
  String get history_deleteTitle => 'Xác nhận Xoá';

  @override
  String get history_deleteContent =>
      'Bạn có chắc muốn xoá hồ sơ phân tích này không?';

  @override
  String get history_delete => 'Xóa';

  @override
  String get history_deleteSuccess => 'Đã xoá thành công';

  @override
  String get history_unnamedProduct => 'Sản phẩm không tên';

  @override
  String history_ingredientCount(Object count) {
    return 'Thành phần $count';
  }

  @override
  String get duel_loginPrompt => 'Đăng nhập để đấu thẻ';

  @override
  String get duel_loginDesc =>
      'Sưu tầm thẻ, thách đấu các thám tử khác và xem kết quả.';

  @override
  String get camera_ocrUnavailable =>
      'Không có khả năng nhận dạng văn bản. Hãy thử lại sau hoặc nhập thành phần bằng tay.';

  @override
  String get history_loginPrompt => 'Ký vào để xem phân tích lịch sử';

  @override
  String get history_loginDesc =>
      'Ký vào để xem xét năng lượng, điều chỉnh các phần và xem xét lại phân tích thành phần.';

  @override
  String get history_loginButton => 'Đăng nhập / Tạo tài khoản';

  @override
  String get history_syncing => 'Đang đồng bộ lịch sử...';

  @override
  String history_previewIngredients(Object count) {
    return 'Phát hiện $count nguyên liệu.';
  }

  @override
  String get history_previewDefault =>
      'Xem phân tích thành phần hoàn chỉnh và lời khuyên cá nhân.';

  @override
  String get subscription_purchaseCancelled => 'Comment';

  @override
  String get subscription_purchaseFailed =>
      'Purchase thất bại, xin hãy thử lại sau.';

  @override
  String get subscription_purchaseError => 'Lỗi Purchase';

  @override
  String get subscription_restoreSuccess => 'Mua sắm được';

  @override
  String get subscription_restoreNotFound =>
      'Không tìm thấy mua hàng để phục hồi';

  @override
  String get subscription_restoreFailed =>
      'Phục hồi thất bại, xin hãy thử lại sau';

  @override
  String get subscription_restoreError => 'Việc phục hồi bị lỗi';

  @override
  String get subscription_planAnnual => 'Hằng năm';

  @override
  String get subscription_planAnnualDesc =>
      'Phân tích ảnh không giới hạn, tải lên tập ảnh và nhập bằng tay trong một năm, với các mẹo sức khỏe cá nhân';

  @override
  String get subscription_planQuarterly => 'Bốn phần';

  @override
  String get subscription_planQuarterlyDesc =>
      'Phân tích ảnh không giới hạn, tải lên tập ảnh và nhập bằng tay trong ba tháng';

  @override
  String get subscription_planMonthly => 'Hàng tháng';

  @override
  String get subscription_planMonthlyDesc =>
      'Phân tích ảnh không giới hạn, tải lên tập ảnh và nhập bằng tay';

  @override
  String get subscription_planDurationYear => '1 năm';

  @override
  String get subscription_planDurationQuarter => '3 tháng';

  @override
  String get subscription_planDurationMonth => '1 tháng';

  @override
  String get subscription_bestValue => 'Giá trị tốt nhất';

  @override
  String get subscription_unitDay => 'ngày';

  @override
  String get subscription_unitWeek => 'tuần';

  @override
  String get subscription_unitMonth => 'tháng';

  @override
  String get subscription_unitYear => 'năm';

  @override
  String get subscription_trialPrefix => 'Thử ra tự do';

  @override
  String get subscription_title => 'Nâng cấp lên Pro';

  @override
  String get subscription_loadError => 'Không thể nạp các tùy chọn đăng ký';

  @override
  String get subscription_retryHint => 'Xin vui lòng gọi lại sau.';

  @override
  String get subscription_infoTitle => 'Thông tin gửi';

  @override
  String get subscription_infoContent =>
      'Đăng ký để mở: phân tích ảnh, tải lên tập ảnh, nhập thành phần bằng tay.\nChi trả sẽ được tính vào tài khoản iTunes của bạn. Phần mềm tự động cập nhật trong vòng 24 giờ trước khi giai đoạn hiện thời kết thúc. Quản lý hoặc hủy bỏ các thiết lập tự động mới trong tài khoản của bạn.';

  @override
  String get subscription_termsOfService => 'Điều khoản sử dụng';

  @override
  String get subscription_privacyPolicy => 'Chính sách riêng tư';

  @override
  String get subscription_restorePurchases => 'Mua lại tiệm bánh mì';

  @override
  String subscription_trialRenewal(Object price, Object trialInfo) {
    return '$trialInfo, sau đó làm lại ở $price.';
  }

  @override
  String get subscription_subscribeNow => 'Đăng ký ngay';

  @override
  String get profile_defaultUserName => 'Người dùng';

  @override
  String get profile_loggedInUser => 'Đăng ký vào';

  @override
  String get profile_emailBound => 'Đã tạo';

  @override
  String get profile_supabaseAccount => 'Tài khoản Supaase';

  @override
  String get profile_healthProfileEnabled =>
      'Phân tích sức khỏe sẽ bao gồm tiền boa cá nhân dựa trên dữ liệu sức khỏe của bạn.';

  @override
  String get profile_healthProfileDisabled =>
      'Hãy hoàn thành hồ sơ sức khỏe của bạn để đánh giá chính xác hơn về đường, muối và gia tăng nhu cầu của bạn.';

  @override
  String get profile_editHealthInfo => 'Sửa thông tin sức khỏe';

  @override
  String get profile_addHealthInfo => 'Thêm thông tin về sức khỏe';

  @override
  String get profile_healthInfoTitle => 'Thông tin về sức khỏe';

  @override
  String get profile_healthInfoSubtitle =>
      'Dữ liệu này trực tiếp tác động đến cảnh báo ăn kiêng và cảnh báo rủi ro từ mô hình.';

  @override
  String get profile_statsTitle => 'Comment';

  @override
  String get profile_statsSubtitle =>
      'Dựa trên hồ sơ phân tích được đồng bộ với tài khoản này.';

  @override
  String get profile_analysisCount => 'Phân tích';

  @override
  String get profile_healthyFood => 'Khỏe mạnh';

  @override
  String get profile_attentionFood => 'Xem';

  @override
  String get profile_accountSection => 'Dịch vụ & tài khoản';

  @override
  String get profile_accountSectionDesc =>
      'Quản lý tài khoản, xem hướng dẫn, và hiểu cách sử dụng dữ liệu.';

  @override
  String get profile_helpDesc =>
      'Tải lên, công nhận, phân tích và hướng dẫn sử';

  @override
  String get profile_privacyPolicyDesc =>
      'Làm thế nào chúng tôi xử lý dữ liệu sức khỏe, hình ảnh và phân tích kết quả';

  @override
  String get profile_icpRecord => 'Mục ghi ICP';

  @override
  String get profile_deleteAccountDesc =>
      'Xóa tài khoản và mọi lịch sử phân tích';

  @override
  String get profile_signOutDesc => 'Đăng xuất và tiếp tục với tư cách khách';

  @override
  String get profile_pro => 'Ingredient Detective Pro';

  @override
  String get profile_upgradePro => 'Nâng cấp lên Pro';

  @override
  String get profile_proActive => 'Hoạt động';

  @override
  String get profile_proInactive => 'Bị động';

  @override
  String get profile_proEnabledDesc =>
      'Hoạt động — việc tải ảnh lên và phân tích văn bản chưa mở khóa';

  @override
  String get profile_proDisabledDesc =>
      'Không hoạt động — Đăng ký để mở khóa máy ảnh, phòng trưng bày và phân tích dữ liệu thủ công';

  @override
  String get profile_checkingStatus => 'Đang kiểm tra tình trạng đăng ký...';

  @override
  String get profile_signOutTitle => 'Đăng xuất';

  @override
  String get profile_signOutContent =>
      'Bạn cần đăng nhập lại để xem lịch sử. Đăng xuất?';

  @override
  String get profile_cancel => 'Hủy';

  @override
  String get profile_signOutConfirm => 'Đăng xuất';

  @override
  String get profile_deleteAccountTitle => 'Xóa tài khoản';

  @override
  String get profile_deleteAccountContent =>
      'Tài khoản của anh, tất cả lịch sử phân tích, và thông tin về sức khỏe sẽ bị xóa vĩnh viễn và không thể phục hồi.';

  @override
  String get profile_deleteAccountConfirm => 'Xóa tài khoản';

  @override
  String get profile_finalConfirmTitle => 'Xác nhận cuối cùng';

  @override
  String get profile_finalConfirmContent =>
      'Hành động này không thể đảo ngược. Xác nhận sẽ xoá ngay tài khoản của bạn và tất cả dữ liệu.';

  @override
  String get profile_thinkAgain => 'Nghĩ lại đi.';

  @override
  String get profile_accountDeleted => 'Tài khoản đã xoá';

  @override
  String get profile_deleteFailed => 'Xoá lỗi:';

  @override
  String get profile_healthDialogTitle => 'Thông tin về sức khỏe cá nhân';

  @override
  String get profile_nickname => 'Biệt danh';

  @override
  String get profile_gender => 'Giới tính';

  @override
  String get profile_height => 'Cao (cm)';

  @override
  String get profile_weight => 'Cân nặng (kg)';

  @override
  String get profile_healthHistory => 'Lịch sử sức khỏe';

  @override
  String get profile_healthHistoryHint =>
      'E.g., tăng huyết áp, không dung nạp đường huyết, bệnh thận (tùy chọn)';

  @override
  String get profile_healthNote =>
      'Phân tích sử dụng dữ liệu này cho các mẹo cá nhân, chẳng hạn như báo động chất lượng cao hoặc chất lượng cao.';

  @override
  String get profile_healthConsent =>
      'Tôi đồng ý gửi thông tin sức khỏe trên cho dịch vụ AI của bên thứ ba chỉ để thực hiện phân tích này.';

  @override
  String get profile_healthConsentRequired =>
      'Xin vui lòng đọc và đồng ý với dữ liệu sức khỏe trước.';

  @override
  String get profile_save => 'Lưu';

  @override
  String get profile_ok => 'OK';

  @override
  String get profile_male => 'Nam';

  @override
  String get profile_female => 'Nữ';

  @override
  String get profile_otherGender => 'Khác';

  @override
  String get profile_noDisclose => 'Không tiết lộ';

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
    return 'Lịch sử: $v';
  }

  @override
  String get profile_noHealthData =>
      'Thêm thông tin sức khỏe cho các báo động ăn kiêng cá nhân trong kết quả phân tích của bạn.';

  @override
  String get profile_helpTitle => 'Trợ giúp';

  @override
  String get profile_helpStep1 =>
      '1. Tải ảnh gói thực phẩm lên trang phân tích hoặc nhập thành phần bằng tay.';

  @override
  String get profile_helpStep2 =>
      '2. Hệ thống trích xuất văn bản thành phần, sau đó mô hình thực hiện phân tích vật dụng từng chi tiết một.';

  @override
  String get profile_helpStep3 =>
      '3. Nếu bạn thêm thông tin sức khỏe, kết quả sẽ bao gồm cảnh báo ăn kiêng cá nhân.';

  @override
  String get profile_helpStep4 =>
      'Mỗi phân tích được lưu lại tự động trong lịch sử tài khoản của anh.';

  @override
  String get profile_loginPromptTitle => 'Ký nhận đầy đủ các đặc điểm';

  @override
  String get profile_loginPromptDesc =>
      'Ký vào để xem lịch sử phân tích, quản lý hồ sơ sức khỏe của bạn, và nhận được cảnh báo ăn kiêng cá nhân.';

  @override
  String get profile_loginButton => 'Đăng nhập / Tạo tài khoản';

  @override
  String get ocr_review_title => 'Xem lại những điểm bất lợi';

  @override
  String ocr_review_description(Object count) {
    return 'Dưới đây là kết quả nhận dạng kí tự. Bạn có thể chỉnh sửa hoặc thêm nội dung trước khi bắt đầu phân tích.\nNhận dạng các thành phần $count.';
  }

  @override
  String get ocr_review_enterContent => 'Xin hãy nhập thành phần';

  @override
  String get ocr_review_productName => 'Tên sản phẩm (tùy chọn)';

  @override
  String get ocr_review_productNameHint => 'Ví dụ: Sữa chua có hương vị';

  @override
  String get ocr_review_ingredients => 'Thành phần';

  @override
  String get ocr_review_ingredientsHint =>
      'e.g., bột mì, đường, dầu rau quả, muối, hương vị';

  @override
  String get ocr_review_delimiterHint =>
      'Gợi ý: Các thành phần riêng với dấu phẩy, dấu chấm phẩy, hoặc đoạn ngắt. Thông tin dinh dưỡng (protein, chất béo, v. v.) cũng có thể được lưu giữ để phân tích đầy đủ hơn.';

  @override
  String get ocr_review_proOnly => 'Chỉ thành viên';

  @override
  String get ocr_review_later => 'Sau này';

  @override
  String get ocr_review_upgradePro => 'Nâng cấp lên Pro';

  @override
  String get ocr_review_back => 'Quay lại';

  @override
  String get ocr_review_analyzing => 'Phân tích...';

  @override
  String get ocr_review_startAnalysis => 'Bắt đầu phân tích';

  @override
  String get ocr_review_analysisFailed => 'Việc phân tích thất bại:';

  @override
  String get login_forgotPasswordUnavailable =>
      'Quên mật khẩu à? · support@ingredient-detective.com';

  @override
  String get common_ok => 'OK';

  @override
  String get common_close => 'Đóng';

  @override
  String get common_view => 'Xem';

  @override
  String get common_remove => 'Bỏ';

  @override
  String get common_undo => 'Hoàn tác';

  @override
  String get common_failed => 'Vui lòng gọi lại sau.';

  @override
  String get common_loadFailed => 'Không thể tải. Xin hãy thử lại.';

  @override
  String get home_feedback => 'Góp ý';

  @override
  String get home_duels => 'Đấu thẻ';

  @override
  String get home_duelTitle => 'Thám tử đối đầu';

  @override
  String get camera_unavailable => 'Không có máy ảnh.';

  @override
  String get camera_initFailure => 'Không thể khởi chạy máy ảnh.';

  @override
  String get camera_takeFailure => 'Không thể chụp ảnh.';

  @override
  String get camera_pickFailure => 'Không thể chọn ảnh chụp.';

  @override
  String get camera_frameMeal => 'Xếp cả bữa ăn vào khung hình.';

  @override
  String get camera_frameLabel =>
      'Khớp nguyên liệu thành phần trong khung hình.';

  @override
  String get camera_capture => 'Chụp ảnh đi.';

  @override
  String get camera_angle =>
      'Chụp ảnh toàn bộ đĩa từ trên cao với một góc sáng tốt.';

  @override
  String get camera_center =>
      'Tập trung danh sách thành phần và tập trung tất cả các văn bản.';

  @override
  String get camera_switch => 'Đổi camera';

  @override
  String get camera_quotaLoading => 'Kiểm tra giới hạn hàng ngày...';

  @override
  String get camera_quick => 'Phân tích nhanh';

  @override
  String get camera_meal => 'Calo';

  @override
  String get camera_label => 'Thành phần';

  @override
  String get camera_question => 'Bữa này bao nhiêu calo?';

  @override
  String get camera_selectLabel => 'Chọn ảnh nhãn sản phẩm';

  @override
  String get camera_nutrients =>
      'Chụp toàn bộ đĩa để ước tính calo, chất đạm, chất béo và carbohydrate.';

  @override
  String get camera_clearLabel =>
      'Chọn một ảnh rõ ràng của danh sách thành phần.';

  @override
  String get camera_selectPhoto => 'Chọn ảnh';

  @override
  String get camera_takeMeal => 'Chụp bữa ăn';

  @override
  String get camera_mealCost =>
      'Nhận diện thành công sẽ dùng một lượt phân tích.';

  @override
  String get camera_cardRule =>
      'Chỉ kết quả phân tích ảnh mới có thể tạo thẻ đấu.';

  @override
  String get meal_breakfast => 'Bữa sáng';

  @override
  String get meal_lunch => 'Bữa trưa';

  @override
  String get meal_dinner => 'Bữa tối';

  @override
  String get meal_snack => 'Bữa phụ';

  @override
  String get meal_energy => 'Calo';

  @override
  String get meal_carbs => 'Tinh bột';

  @override
  String get meal_fat => 'Chất béo';

  @override
  String get meal_protein => 'Chất đạm';

  @override
  String get meal_grams => 'g';

  @override
  String get meal_kcal => 'kcal';

  @override
  String get meal_unchanged => 'Cũng giống như bữa ăn ban đầu';

  @override
  String meal_more(Object amount) {
    return 'Tăng $amount so với bữa ăn ban đầu';
  }

  @override
  String meal_less(Object amount) {
    return 'Giảm $amount so với bữa ăn ban đầu';
  }

  @override
  String get meal_recheck => 'Kiểm tra kích cỡ và thức ăn.';

  @override
  String meal_tip(Object food, Object nutrient) {
    return 'Để điều chỉnh $nutrient, hãy bắt đầu từ nguồn chính là $food.';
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
  String get meal_editTime => 'Sửa giờ ăn';

  @override
  String get meal_future => 'Thời gian ăn không thể là trong tương lai.';

  @override
  String get meal_timeAuto =>
      'Thay đổi thời gian cập nhật kiểu bữa ăn. Bạn vẫn có thể chọn bằng tay.';

  @override
  String get meal_time => 'Giờ ăn';

  @override
  String get meal_prev => 'Ngày trước';

  @override
  String get meal_next => 'Ngày sau';

  @override
  String meal_today(Object count) {
    return 'Hôm nay · Số bữa đã tính: $count';
  }

  @override
  String meal_day(Object count) {
    return 'Tổng ngày · Số bữa: $count';
  }

  @override
  String meal_estimate(Object value) {
    return '≈ $value kcal';
  }

  @override
  String meal_range(Object range) {
    return 'Khoảng ước tính: $range kcal';
  }

  @override
  String get meal_selectionTime =>
      'Không có thời gian chụp ảnh nên dùng thời gian chọn.';

  @override
  String get meal_photoTime => 'Dùng thời gian chụp ảnh.';

  @override
  String get meal_badPhoto =>
      'Không thể đọc ảnh chụp. Hãy chọn một ảnh JPEG hay PNG.';

  @override
  String get meal_noFood => 'Không phát hiện thức ăn, thử chụp ảnh rõ hơn đi.';

  @override
  String get meal_quota =>
      'Đã tới giới hạn hàng ngày, hãy thử ngày mai hoặc là chuộc điểm để phân tích thêm.';

  @override
  String get meal_invalid => 'Thử chụp ảnh từ góc độ khác xem.';

  @override
  String get meal_failed =>
      'Ước tính không sẵn sàng. Hãy kiểm tra kết nối rồi thử lại.';

  @override
  String get meal_confirm => 'Xác nhận ảnh bữa ăn';

  @override
  String get meal_title => 'Ước tính calo';

  @override
  String get meal_review => 'Ước tính calo của bữa ăn';

  @override
  String get meal_uploadNotice =>
      'Sau khi xác nhận, ảnh bữa ăn và thông tin sức khỏe mà bạn đồng ý chia sẻ sẽ được gửi đến Qwen. Máy chủ của chúng tôi lưu kết quả ước tính nhưng không lưu ảnh. Tránh dùng ảnh có thông tin cá nhân.';

  @override
  String get meal_cost => 'Nhận diện thành công sẽ dùng một lượt phân tích.';

  @override
  String get meal_busy => 'Đang nhận diện món ăn…';

  @override
  String get meal_send => 'Tải lên và ước tính';

  @override
  String get meal_again => 'Ước tính lại';

  @override
  String get meal_reselect => 'Chọn ảnh khác';

  @override
  String get meal_weight => 'Lượng đã ăn';

  @override
  String get meal_weightHint => '0.1–10000 g';

  @override
  String get meal_unsaved => 'Thay đổi chưa lưu';

  @override
  String get meal_discard => 'Bỏ thay đổi';

  @override
  String meal_saved(Object date, Object type) {
    return '✓ $date · $type';
  }

  @override
  String get meal_advice => 'Lời khuyên dinh dưỡng';

  @override
  String get meal_include => 'Tính vào tổng trong ngày';

  @override
  String get meal_includeHint =>
      'Đếm năng lượng và chất dinh dưỡng sử dụng các phần hiện tại.';

  @override
  String get meal_excludeHint => 'Lưu ước tính mà không cần thêm vào tổng số.';

  @override
  String get meal_scale => 'Phân tích thức ăn còn lại từ các phần ban đầu';

  @override
  String get meal_half => 'Nửa phần';

  @override
  String get meal_one => 'Một phần';

  @override
  String get meal_two => 'Hai phần';

  @override
  String get meal_items => 'Chi tiết món ăn';

  @override
  String get meal_edit => 'Chạm vào món ăn để chỉnh khối lượng.';

  @override
  String get meal_autoSave =>
      'Chạm vào món ăn để chỉnh khối lượng. Thay đổi được lưu tự động và không tốn thêm lượt phân tích.';

  @override
  String get meal_saveFailed => 'Không lưu được. Chạm để thử lại.';

  @override
  String get meal_restore => 'Khôi phục bữa ăn ban đầu';

  @override
  String get meal_editWeight => 'Sửa khối lượng';

  @override
  String meal_removed(Object food) {
    return 'Đã gỡ bỏ $food';
  }

  @override
  String get meal_disclaimer =>
      'Các bức ảnh không thể cho thấy chính xác những phần, dầu hay nước sốt, tính toán và chất dinh dưỡng, chứ không phải lời khuyên về y học.';

  @override
  String get meal_back => 'Về lịch sử';

  @override
  String get meal_new => 'Chụp bữa khác';

  @override
  String get history_today => 'Hôm nay';

  @override
  String get history_daily => 'Theo ngày';

  @override
  String get history_recent => 'Gần đây';

  @override
  String get history_excluded => 'Bị bỏ ra khỏi đầu đọc';

  @override
  String history_counted(Object value) {
    return '✓ ≈ $value kcal';
  }

  @override
  String history_moved(Object date) {
    return 'Được chuyển đến năm $date';
  }

  @override
  String get history_emptyDay => 'Không có hồ sơ trùng ngày hôm nay.';

  @override
  String get duel_alreadyMinted => 'Phân tích này đã có một lá bài.';

  @override
  String get duel_unverifiedError =>
      'Không thể liệt kê các thẻ từ mục nhập thủ công.';

  @override
  String get duel_full => 'Không có khe trống, rút thẻ hay điểm chuộc để vào.';

  @override
  String get duel_alreadyListed => 'Lá bài này đã có trên thị trường rồi.';

  @override
  String get duel_usedError => 'Lá bài này đã chiến đấu rồi.';

  @override
  String get duel_defendedError =>
      'Thẻ này đã được thử thách và không thể được liệt kê lại.';

  @override
  String get duel_limit =>
      'Đã hết lượt đấu hôm nay. Hãy quay lại vào ngày mai hoặc đổi điểm.';

  @override
  String get duel_own => 'Bạn không thể thách thức chính thẻ của mình.';

  @override
  String get duel_insufficient => 'Không đủ điểm';

  @override
  String get duel_maxError => 'Đã đạt mức tối đa.';

  @override
  String get duel_closed => 'Đang lập danh sách, thử thẻ khác.';

  @override
  String get duel_missing => 'Không có thành phần nào cho lá bài này.';

  @override
  String get duel_points => 'Điểm thám tử';

  @override
  String duel_record(Object draws, Object losses, Object wins) {
    return 'Thắng $wins · Thua $losses · Hòa $draws';
  }

  @override
  String get duel_redeem => 'Đổi điểm';

  @override
  String get duel_analyses => 'Phân tích hôm nay';

  @override
  String get duel_today => 'Lượt đấu hôm nay';

  @override
  String get duel_slots => 'Ô trên chợ';

  @override
  String get duel_cards => 'Thẻ của tôi';

  @override
  String get duel_market => 'Chợ';

  @override
  String get duel_reports => 'Kết quả';

  @override
  String get duel_empty => 'Chưa có thẻ';

  @override
  String get duel_emptyHint =>
      'Chọn ảnh nhãn sản phẩm › Bắt đầu phân tích › Tạo thẻ';

  @override
  String get duel_listed => 'Đã đăng';

  @override
  String get duel_unverified => 'Chỉ sưu tầm';

  @override
  String get duel_challenged => 'Đã thách thức';

  @override
  String get duel_list => 'Đăng thẻ';

  @override
  String get duel_listings => 'Thẻ đã đăng';

  @override
  String get duel_keep => 'Một người chiến thắng sẽ ở lại chợ.';

  @override
  String get duel_flipHint => 'Trước khi lật, bạn chỉ thấy mặt sau của thẻ.';

  @override
  String get duel_marketEmpty => 'Không có thẻ để đấu';

  @override
  String get duel_wait =>
      'Hãy liệt kê một lá bài và chờ các thám tử khác đến để thách thức anh.';

  @override
  String duel_challenges(Object count) {
    return 'Thử thách: $count';
  }

  @override
  String duel_counts(Object additives, Object ingredients) {
    return 'Thành phần $ingredients · Phụ gia $additives';
  }

  @override
  String get duel_yours => 'Danh sách';

  @override
  String get duel_withdraw => 'Rút thẻ';

  @override
  String get duel_challenge => 'Thách đấu';

  @override
  String get duel_noResults => 'Chưa có kết quả';

  @override
  String get duel_start =>
      'Chọn một lá bài từ thị trường, so sánh sức khỏe hoặc tổn hại và lật ngược để xem kết quả.';

  @override
  String get duel_drawShort => 'Hòa';

  @override
  String get duel_win => 'Thắng';

  @override
  String get duel_loss => 'Thua';

  @override
  String get duel_attacked => 'Tôi tấn công';

  @override
  String get duel_defended => 'Tôi phòng thủ';

  @override
  String get duel_health => 'Sức khỏe';

  @override
  String get duel_harm => 'Tác hại';

  @override
  String duel_earned(Object points) {
    return '+$points điểm';
  }

  @override
  String get duel_listQuestion => 'Đăng lên chợ?';

  @override
  String duel_listConfirm(Object card) {
    return 'Chỉ mặt sau của $card được hiển thị. Thẻ ở lại khi thắng và bị rút nếu thua hoặc hòa. Tối đa 3 lượt thách đấu.';
  }

  @override
  String get duel_publish => 'Đăng thẻ';

  @override
  String get duel_waiting => 'Đã liệt kê và đang chờ một thử thách.';

  @override
  String get duel_listFailed => 'Không thể liệt kê thẻ. Thử lại đi.';

  @override
  String get duel_withdrawn => 'Danh sách rút lại.';

  @override
  String get duel_withdrawFailed => 'Không thể rút thẻ. Thử lại đi.';

  @override
  String get duel_noVerified => 'Không có thẻ đã xác nhận để chơi.';

  @override
  String get duel_failed => 'Thử lại đi.';

  @override
  String get duel_flip => 'Đấu thẻ';

  @override
  String get duel_opponent => 'Đối thủ';

  @override
  String get duel_select => 'Chọn thẻ';

  @override
  String get duel_dimension => 'Chọn tiêu chí';

  @override
  String get duel_healthMode => 'Sức khỏe';

  @override
  String get duel_harmMode => 'Tác hại';

  @override
  String get duel_higherHealth => 'Điểm sức khỏe cao hơn thắng';

  @override
  String get duel_higherHarm => 'Điểm tác hại cao hơn thắng';

  @override
  String get duel_mine => 'Điểm của tôi';

  @override
  String get duel_play => 'Lật thẻ · 1 lượt đấu';

  @override
  String get duel_rules =>
      'Thẻ đối thủ được ẩn đến khi máy chủ quyết định kết quả. Mỗi thẻ chỉ tấn công một lần. Thẻ thắng khi phòng thủ vẫn ở trên chợ.';

  @override
  String get duel_draw => 'Hòa';

  @override
  String get duel_attackWin => 'Thắng khi tấn công';

  @override
  String get duel_defenseWin => 'Phòng thủ thành công';

  @override
  String get duel_attackLoss => 'Thua khi tấn công';

  @override
  String get duel_defenseLoss => 'Phòng thủ thất bại';

  @override
  String get duel_youAttack => 'Cuộc tấn công của anh';

  @override
  String get duel_theyAttack => 'Cuộc tấn công của chúng';

  @override
  String get duel_youDefend => 'Phòng thủ của anh.';

  @override
  String get duel_theyDefend => 'Họ tự vệ.';

  @override
  String get duel_fixed =>
      'Điểm số cố định khi tạo quân bài. Máy phục vụ quyết định kết quả.';

  @override
  String duel_redeemTitle(Object item) {
    return 'Đổi $item?';
  }

  @override
  String duel_price(Object cost) {
    return '$cost điểm';
  }

  @override
  String get duel_accept => 'Xác nhận đổi';

  @override
  String duel_redeemed(Object item) {
    return 'Đã đổi · $item';
  }

  @override
  String get duel_redeemFailed => 'Việc trao đổi bị lỗi. Hãy thử lại.';

  @override
  String get duel_earnMore => 'Thắng thêm trận đấu để nhận điểm.';

  @override
  String get duel_expires =>
      'Kiếm điểm khi đấu thẻ. Lượt đổi thêm có hiệu lực đến hết ngày.';

  @override
  String get duel_max => 'Tối đa';

  @override
  String get duel_pending => 'Đang đổi điểm…';

  @override
  String get duel_ingredientCount => 'Thành phần';

  @override
  String get duel_additives => 'Phụ gia';

  @override
  String get duel_highRisk => 'Rủi ro cao';

  @override
  String get duel_caution => 'Lưu ý';

  @override
  String get duel_verification => 'Mở đích';

  @override
  String get duel_verified => 'Đã xác minh';

  @override
  String get duel_collection => 'Chỉ sưu tầm';

  @override
  String get duel_attack => 'Tấn công';

  @override
  String get duel_used => 'Đã dùng';

  @override
  String get duel_available => '1 lần';

  @override
  String get duel_defense => 'Phòng thủ';

  @override
  String get duel_canList => 'Có thể liệt kê một lần';

  @override
  String get duel_ingredients => 'Danh sách thành phần đầy đủ';

  @override
  String duel_frozen(Object version) {
    return 'Điểm bài cố định lúc tạo (nghĩa là $version). Các quy tắc mới sẽ không thay đổi thẻ này.';
  }

  @override
  String get duel_legendary => 'Huyền thoại';

  @override
  String get duel_epic => 'Sử thi';

  @override
  String get duel_rare => 'Hiếm';

  @override
  String get duel_common => 'Thường';

  @override
  String get duel_detective => 'Thám tử';

  @override
  String get duel_reset => 'Đặt lại vào ngày mai';

  @override
  String get duel_simple => 'Rất ít thành phần';

  @override
  String get duel_clean => 'Không có rủi ro đáng chú ý';

  @override
  String get duel_reveal => 'Lật ngược để tiết lộ điểm số.';

  @override
  String get duel_created => 'Đã thêm vào bộ sưu tập · Đấu thẻ › Thẻ của tôi';

  @override
  String get duel_manual =>
      'Dùng ảnh chụp thay cho đầu vào thủ công để tạo một thẻ.';

  @override
  String get duel_noData => 'Không có thành phần cho phân tích này.';

  @override
  String get duel_mintFailed => 'Không thể tạo thẻ. Thử lại đi.';

  @override
  String get duel_manualHint =>
      'Mục nhập thủ công không thể trở thành bài. Phân tích ảnh chụp và tạo một thẻ ở cuối kết quả.';

  @override
  String get duel_added => 'Đã thêm vào bộ sưu tập';

  @override
  String get duel_create => 'Tạo thẻ từ kết quả phân tích';

  @override
  String get duel_listHint => 'Đấu thẻ › Thẻ của tôi › Đăng thẻ';

  @override
  String get duel_canTrade => 'Đấu thẻ › Đăng thẻ';

  @override
  String get duel_cardHint =>
      'Lá bài giữ được điểm này, chỉ có manh mối trên lưng nó mới thấy được trên thị trường.';

  @override
  String get duel_mint => 'Tạo thẻ';

  @override
  String get auth_invalid => 'Không đúng email hay mật khẩu.';

  @override
  String get auth_registered => 'Email đã đăng ký.';

  @override
  String get auth_unavailable => 'Dịch vụ không sẵn sàng. Hãy thử lại sau.';

  @override
  String get profile_version => 'Phiên bản hiện thời';

  @override
  String get profile_update => 'Kiểm tra cập nhật';

  @override
  String get profile_appStore => 'Cập nhật ứng dụng từ App Store.';

  @override
  String get profile_upToDate => 'Ứng dụng của bạn đã được cập nhật.';

  @override
  String get profile_checking => 'Đang kiểm tra cập nhật...';

  @override
  String get update_downloadError => 'Tải về thất bại';

  @override
  String get update_browser => 'Mở trang tải về trong trình duyệt của bạn.';

  @override
  String get update_retry =>
      'Tải về thất bại. Hãy kiểm tra kết nối rồi thử lại.';

  @override
  String get update_open => 'Mở trang tải về';

  @override
  String get update_permission => 'Cần thiết quyền cài đặt';

  @override
  String get update_installHelp =>
      'Cho phép ứng dụng này cài đặt cập nhật trong thiết lập hệ thống và thử lại.';

  @override
  String get update_busy => 'Đang tải về';

  @override
  String get update_available => 'Cập nhật sẵn sàng';

  @override
  String get update_changes => 'Cập nhật này bao gồm cải tiến và sửa chữa lỗi.';

  @override
  String get update_distributor =>
      'Cập nhật này từ Pyer thay thế phiên bản hiện thời và giữ lịch sử phân tích của bạn.';

  @override
  String get update_now => 'Cập nhật bây giờ';

  @override
  String get permission_camera => 'Cần thiết truy cập máy ảnh';

  @override
  String get permission_photos => 'Cần thiết truy cập ảnh chụp';

  @override
  String get permission_cameraPurpose =>
      'Dùng camera chụp bữa ăn hoặc danh sách thành phần để phân tích.';

  @override
  String get permission_photosPurpose =>
      'Chọn ảnh bữa ăn hoặc danh sách thành phần để phân tích.';

  @override
  String get permission_hint =>
      'Cho phép truy cập vào ứng dụng này trong thiết lập thiết bị, rồi trở lại và thử lại.';

  @override
  String get permission_closeApp => 'Đóng ứng dụng';
}
