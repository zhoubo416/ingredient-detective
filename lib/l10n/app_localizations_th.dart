// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get common_cancel => 'ยกเลิก';

  @override
  String get common_confirm => 'ยืนยัน';

  @override
  String get common_back => 'กลับ';

  @override
  String get common_save => 'บันทึก';

  @override
  String get common_loading => 'กําลังเรียกใช้...';

  @override
  String get common_error => 'มีบางอย่างผิดปกติ';

  @override
  String get common_retry => 'ลองอีกครั้ง';

  @override
  String get home_title => 'Ingredient Detective';

  @override
  String get home_scanButton => 'สแกน';

  @override
  String get home_inputButton => 'กรอกเอง';

  @override
  String get profile_language => 'ภาษา';

  @override
  String get profile_signOut => 'ออกจากระบบ';

  @override
  String get profile_healthProfile => 'โปรไฟล์สุขภาพ';

  @override
  String get profile_editProfile => 'แก้ไขข้อมูลสุขภาพ';

  @override
  String get profile_subscription => 'การสมัครสมาชิก';

  @override
  String get profile_help => 'ช่วยเหลือ';

  @override
  String get profile_privacyPolicy => 'นโยบายความเป็นส่วนตัว';

  @override
  String get profile_deleteAccount => 'ลบบัญชี';

  @override
  String get analysis_score => 'คะแนนสุขภาพ';

  @override
  String get analysis_compliance => 'ตรวจสอบป้าย';

  @override
  String get analysis_complianceNoObviousIssue => 'ไม่พบปัญหาใด ๆ';

  @override
  String get analysis_complianceCheckLabel => 'ตรวจสอบป้าย';

  @override
  String get analysis_complianceInsufficient => 'ข้อมูลไม่เพียงพอ';

  @override
  String get analysis_scoreBasis => 'รายละเอียดคะแนน';

  @override
  String get analysis_scoreBasisHighRiskAdditive => 'ตัวเติมที่มีความเสี่ยงสูง';

  @override
  String get analysis_scoreBasisCautionAdditive => 'Aditives to see';

  @override
  String get analysis_scoreBasisAdditiveCount => 'สาร สกัด หลาย ชนิด';

  @override
  String get analysis_scoreBasisSugarFirst =>
      'น้ําตาล ใน ส่วน ผสม สาม ประการ แรก';

  @override
  String get analysis_scoreBasisSaltFirst => 'เกลือ/โซเดียมในสามส่วนประกอบแรก';

  @override
  String get analysis_scoreBasisFatFirst =>
      'น้ํามัน/ ไข มัน ในสามส่วนประกอบแรก';

  @override
  String get analysis_scoreBasisUltraProcessed =>
      'มีทั้งสารแต่งกลิ่น สี และสารเพิ่มความข้น';

  @override
  String get analysis_scoreBasisProcessingHigh => 'ประมวลผลสูง';

  @override
  String get analysis_basisVerified => 'พื้นฐาน';

  @override
  String get analysis_basisUnverified => 'การตัดสินใจแบบตัวอย่าง';

  @override
  String get analysis_streamWaitingHeader => 'อ่านรายการส่วนประกอบ...';

  @override
  String get analysis_streamGenerating => 'หมักส่วนผสมทีละอย่าง...';

  @override
  String analysis_quotaRemaining(Object count) {
    return '$count นักวิจัยที่เหลือในปัจจุบัน พ.ศ.';
  }

  @override
  String get analysis_quotaExceeded =>
      'มีข้อจํากัดรายวัน โปรดลองใหม่อีกครั้งในวันพรุ่งนี้';

  @override
  String get analysis_rateLimited => 'ขอมากเกินไป กรุณาลองอีกครั้งในเร็ว ๆ นี้';

  @override
  String get analysis_cachedHint =>
      'รายการส่วนประกอบนี้ได้ถูกวิเคราะห์มาก่อนแล้ว; ผลที่ได้จะถูกใช้ใหม่';

  @override
  String get analysis_retry => 'ลองอีกครั้ง';

  @override
  String get analysis_errorGeneric =>
      'การวิเคราะห์ล้มเหลว โปรดลองใหม่อีกครั้งในภายหลัง';

  @override
  String get analysis_errorTimeout =>
      'การวิเคราะห์หมดเวลาแล้ว กรุณาลองใหม่อีกครั้ง';

  @override
  String get analysis_errorOutput =>
      'รุ่นนี้มีผลที่ไม่คาดคิดกลับมา โปรดลองใหม่อีกครั้ง';

  @override
  String get analysis_errorNoIngredients =>
      'ไม่พบส่วนประกอบ เอาภาพมาคืนหรือใส่เข้าไปเอง';

  @override
  String get analysis_errorImageTooLarge =>
      'ภาพมีขนาดใหญ่เกินไปหรือไม่รองรับ โปรดบีบมันและลองใหม่';

  @override
  String get analysis_warnings => 'คำเตือน';

  @override
  String get analysis_overallAssessment => 'การ ทํา เกิน สิทธิ์';

  @override
  String get analysis_personalizedAdvice => 'คํา แนะ นํา สําหรับ คุณ';

  @override
  String get analysis_streamAdvice => 'เตรียมคําแนะนําเรื่องอาหาร';

  @override
  String get analysis_recommendations => 'ข้อเสนอแนะ';

  @override
  String get analysis_ingredients => 'อินเกรนต์';

  @override
  String get analysis_processing => 'ระดับการประมวลผล';

  @override
  String get error_sessionExpired => 'วาระงานหมดอายุแล้ว กรุณาลงชื่ออีกครั้ง';

  @override
  String get error_ocrFailed => 'การยอมรับของ OCR ล้มเหลว';

  @override
  String get error_analysisFailed => 'การวิเคราะห์ล้มเหลว';

  @override
  String get error_networkError =>
      'เกิดข้อผิดพลาดของเครือข่าย โปรดตรวจสอบการเชื่อมต่อของคุณ';

  @override
  String get error_unknown => 'เกิดข้อผิดพลาดไม่ทราบสาเหตุ';

  @override
  String get error_unauthorized => 'คุณไม่ได้รับอนุญาตให้ทําการกระทํานี้';

  @override
  String get error_fetchHistoryFailed => 'ล้มเหลวในการโหลดประวัติการใช้';

  @override
  String get error_deleteFailed => 'การลบล้มเหลว';

  @override
  String get error_accountDeleteFailed => 'การลบบัญชีล้มเหลว';

  @override
  String get error_subscriptionFailed => 'ล้มเหลวในการรับสถานะการบอกรับ';

  @override
  String get error_syncSubscriptionFailed => 'ล้มเหลวในการปรับสถานะการบอกรับ';

  @override
  String get error_notConfigured => 'โปรแกรมเบื้องหลัง API ไม่ได้ปรับแต่ง';

  @override
  String get error_analysisResultFailed => 'ล้มเหลวในการหาผลการวิเคราะห์';

  @override
  String get home_startAnalysis => 'เริ่มวิเคราะห์';

  @override
  String get home_history => 'ประวัติ';

  @override
  String get home_profile => 'โปรไฟล์';

  @override
  String get home_tagline => 'สแกนส่วนประกอบ หาความเข้าใจด้านสุขภาพ';

  @override
  String get home_permissionTest => 'ทดสอบสิทธิ์ที่อนุญาต';

  @override
  String get home_analysisTab => 'สแกน';

  @override
  String get home_historyTab => 'ประวัติ';

  @override
  String get guest_trial =>
      'ทดลองวิเคราะห์ฟรี 1 ครั้งโดยไม่ต้องเข้าสู่ระบบ ผลจะไม่ถูกบันทึก';

  @override
  String get guest_mealUpload =>
      'เมื่อยืนยัน ระบบจะส่งรูปอาหารไปยัง Qwen โปรดหลีกเลี่ยงรูปที่มีข้อมูลส่วนบุคคล';

  @override
  String get camera_loginPrompt =>
      'ใช้สิทธิ์ทดลองฟรีแล้ว เข้าสู่ระบบเพื่อวิเคราะห์ต่อ';

  @override
  String get camera_loginRegister => 'เข้าสู่ระบบ / สร้างบัญชี';

  @override
  String get camera_proExclusive => 'แบบพิเศษ';

  @override
  String get camera_proDescription =>
      'การ วิเคราะห์ โดย ไม่ รู้ ตัว เป็น ส่วน ประกอบ ของ โปรแกรม รวม ทั้ง การ สแกน ภาพ, การ อัปโหลด อัลบั้ม, และ การ ใส่ ข้อมูล โดย ใช้ คู่มือ.';

  @override
  String get camera_later => 'ทีหลัง';

  @override
  String get camera_upgradePro => 'อัปเกรดเป็น Pro';

  @override
  String get camera_cropTitle => 'เลือกพื้นที่ส่วนประกอบ';

  @override
  String get camera_confirm => 'ยืนยัน';

  @override
  String get camera_ocrFailedMessage =>
      'ไม่สามารถแยกข้อความส่วนประกอบออกจากภาพได้ ลองพิมพ์ภาพที่ชัดขึ้นของรายการส่วนประกอบ หรือใส่ส่วนประกอบด้วยตนเอง';

  @override
  String get camera_ocrError => 'การยอมรับของ OCR ล้มเหลว';

  @override
  String get camera_manualInputError => 'กรุณาใส่ส่วนประกอบอย่างน้อยหนึ่งตัว';

  @override
  String get camera_manualInputTitle => 'การป้อนข้อมูลเอง';

  @override
  String get camera_imagePrefix => 'ภาพ:';

  @override
  String get camera_productName => 'ชื่อตัวพิมพ์เล็ก (ตัวเลือกเพิ่มเติม)';

  @override
  String get camera_ingredientsLabel => 'ส่วนประกอบ';

  @override
  String get camera_ingredientsHint => 'เช่น แป้ง น้ําตาล น้ํามันผัก เกลือ รส';

  @override
  String get camera_continueAnalysis => 'วิเคราะห์ต่อไป';

  @override
  String get camera_error => 'ผิดพลาด';

  @override
  String get camera_preparing => 'เตรียมการวิเคราะห์';

  @override
  String get camera_whatYouGet => 'คุณ ได้ รับ อะไร';

  @override
  String get camera_healthScoreTitle => 'คะแนนสุขภาพและค่าชดเชย';

  @override
  String get camera_healthScoreDesc =>
      'ลอง ดู ว่า อาหาร นี้ คุ้ม ค่า กับ การ เอา ใจ ใส่ หรือ ไม่ ก่อน ตัดสิน ใจ ซื้อ.';

  @override
  String get camera_ingredientAnalysisTitle => 'การวิเคราะห์ส่วนผสม';

  @override
  String get camera_ingredientAnalysisDesc =>
      'ไม่ใช่แค่ระบุชื่อ แต่อธิบาย บทบาทของส่วนประกอบ';

  @override
  String get camera_healthReminderTitle => 'แจ้งเตือนสุขภาพ';

  @override
  String get camera_healthReminderDesc =>
      'ข้อ แนะ สําหรับ ผู้ ใช้ ที่ มี เป้า หมาย มาก กว่า คือ การ จัด การ กับ น้ําตาล, น้ํา หนัก ตัว, หรือ สภาพ การณ์ เรื้อรัง.';

  @override
  String get camera_proActive =>
      'Pro อยู่ในภาวะใช้งาน ภาพถ่ายและการวิเคราะห์ข้อความปลดล็อค';

  @override
  String get camera_proLocked =>
      'โปรแกรมไม่เปิดใช้งาน อุปกรณ์วิเคราะห์ถูกล็อคอยู่';

  @override
  String get camera_upgrade => 'เพิ่มเติม';

  @override
  String get camera_takePhotoDesc =>
      'เปิดภาพตัวอย่างจากกล้องเพื่อจับภาพรายการส่วนประกอบโดยตรง';

  @override
  String get camera_recommended => 'ถ่ายรูปส่วนผสม';

  @override
  String get camera_fromGallery => 'คลังภาพ';

  @override
  String get camera_galleryDesc =>
      'อัปโหลดภาพต่าง ๆ จากแพกเกจที่มีอยู่แล้วเพื่อใช้ในการจดจําและวิเคราะห์';

  @override
  String get camera_manualInputDesc =>
      'ป้อนชื่อผลิตภัณฑ์และข้อความส่วนประกอบด้วยตนเองหากไม่มีภาพที่ชัดเจนอยู่';

  @override
  String get camera_manualInputButton => 'กรอกเอง';

  @override
  String get camera_photoTipsTitle => 'จะถ่ายรูปให้ชัดเจนขึ้นได้ยังไง';

  @override
  String get camera_mealTips =>
      'คุณ สามารถ ถ่าย ภาพ จาน ต่าง ๆ เข้า ด้วย กัน และ ปรับ ปรุง แต่ ละ ส่วน หลัง จาก นั้น.';

  @override
  String get camera_mealNote =>
      'ส่วน ผสม ของ น้ํามัน และ ส่วน ผสม ที่ ซ่อน ไว้ นั้น มอง ยาก.';

  @override
  String get camera_packageTips =>
      'ทํา ให้ แพกเกจ นั้น ราบ ลง และ หัน หน้า ไป ทาง ป้าย ตรง.';

  @override
  String get camera_packageNote =>
      'Check และแก้ไขส่วนประกอบ ก่อนที่จะทําการทบทวนการประมวลผล, บันทึกช่วยจํา และคําแนะนําเรื่องอาหาร';

  @override
  String get login_subtitleSignUp => 'สร้างบัญชีผู้ใช้เพื่อเริ่มใช้งาน';

  @override
  String get login_subtitleSignIn =>
      'เข้าสู่ระบบเพื่อบันทึกและดูผลการวิเคราะห์ย้อนหลัง';

  @override
  String get login_emailLogin => 'เข้าสู่ระบบด้วยอีเมล';

  @override
  String get login_emailLabel => 'อีเมล';

  @override
  String get login_emailHint => 'name@example.com';

  @override
  String get login_emailRequired => 'โปรดป้อนอีเมลของคุณ';

  @override
  String get login_emailInvalid => 'โปรดป้อนอีเมลที่ถูกต้อง';

  @override
  String get login_passwordLabel => 'รหัสผ่าน';

  @override
  String get login_passwordHint => 'มีตัวอักษรอย่างน้อย 6 ตัวอักษร';

  @override
  String get login_passwordRequired => 'โปรดป้อนรหัสผ่านของคุณ';

  @override
  String get login_passwordMinLength => 'รหัสผ่านต้องเป็นอย่างน้อย 6 ตัวอักษร';

  @override
  String get login_confirmPasswordLabel => 'ยืนยันรหัสผ่าน';

  @override
  String get login_confirmPasswordHint => 'ใส่รหัสผ่านของคุณใหม่';

  @override
  String get login_confirmPasswordRequired => 'กรุณายืนยันรหัสผ่านของคุณ';

  @override
  String get login_passwordsNotMatch => 'รหัสผ่านไม่ตรงกัน';

  @override
  String get login_forgotPassword => 'ลืมรหัสผ่าน?';

  @override
  String get login_forgotPasswordTitle => 'ตั้งค่ารหัสผ่านใหม่';

  @override
  String get login_forgotPasswordLabel => 'อีเมล';

  @override
  String get login_forgotPasswordHint => 'ป้อนอีเมลที่ได้ลงทะเบียนไว้';

  @override
  String get login_forgotPasswordSend => 'ส่งอีเมลที่ตั้งค่าใหม่';

  @override
  String get login_forgotPasswordInvalidEmail =>
      'โปรดป้อนที่อยู่อีเมลที่ถูกต้อง';

  @override
  String get login_signUpButton => 'สร้างบัญชี';

  @override
  String get login_signInButton => 'เข้าสู่ระบบ';

  @override
  String get login_toggleSignUp => 'ไม่มีบัญชีเหรอ?';

  @override
  String get login_toggleSignIn => 'มี บัญชี อยู่ แล้ว หรือ?';

  @override
  String get login_agreementSignUp => 'โดยการสมัคร คุณตกลง';

  @override
  String get login_agreementSignIn => 'โดยดําเนินการต่อไป คุณตกลงที่จะ';

  @override
  String get login_termsOfService => 'ข้อกำหนดการใช้งาน';

  @override
  String get login_privacyPolicy => 'นโยบายความเป็นส่วนตัว';

  @override
  String get login_and => 'ถึง';

  @override
  String get login_icp => '鲁ICP备2026019011号-2A';

  @override
  String get login_googleFailed =>
      'ลายเซ็นของกูเกิ้ลล้มเหลว โปรดลองใหม่อีกครั้ง';

  @override
  String get login_appleFailed =>
      'ลายเซ็นของแอปเปิลล้มเหลว โปรดลองใหม่อีกครั้ง';

  @override
  String get analysis_scoreExcellent => 'ดีเยี่ยม';

  @override
  String get analysis_scoreGood => 'ดี';

  @override
  String get analysis_scoreFair => 'ปานกลาง';

  @override
  String get analysis_scorePoor => 'ควรระวัง';

  @override
  String get analysis_processingLight => 'แปรรูปเล็กน้อย';

  @override
  String get analysis_processingMedium => 'แปรรูปปานกลาง';

  @override
  String get analysis_processingHigh => 'แปรรูปสูง';

  @override
  String get analysis_processingUnknown => 'ไม่ทราบ';

  @override
  String get analysis_ingredientHigh => 'เสี่ยงสูง';

  @override
  String get analysis_ingredientSafe => 'ปลอดภัย';

  @override
  String get analysis_ingredientCaution => 'ระวัง';

  @override
  String get analysis_ingredientAdditive => 'วัตถุเจือปนอาหาร';

  @override
  String get analysis_ingredientNormal => 'ปกติ';

  @override
  String get analysis_unknownFood => 'ไม่รู้จักอาหาร';

  @override
  String get analysis_pendingModel => 'การตอบกลับแบบ Pending';

  @override
  String get analysis_processingLabel => 'กําลังประมวลผล';

  @override
  String get analysis_resultTitle => 'ผลการวิเคราะห์';

  @override
  String get analysis_ingredientSection => 'การวิเคราะห์ส่วนผสม';

  @override
  String get analysis_fieldFunction => 'หน้าที่';

  @override
  String get analysis_fieldNutrition => 'คุณสมบัติ';

  @override
  String get analysis_fieldComplianceProcessing => 'การคอมโพเน็นต์/ โปรเซสชัน';

  @override
  String get analysis_fieldRisk => 'ความเสี่ยง';

  @override
  String get analysis_fieldAdvice => 'คำแนะนำ';

  @override
  String get analysis_expandAll => 'แสดงความรู้ทั้งหมด';

  @override
  String get analysis_collapseAll => 'การ หด ตัว';

  @override
  String analysis_itemsRemaining(Object count) {
    return '$count ส่วนประกอบที่ซ่อนอยู่เพิ่มเติม';
  }

  @override
  String get analysis_generatingDetails =>
      'การวิเคราะห์ส่วนประกอบรายละเอียด กําลังถูกสร้างขึ้น โปรดรอสักครู่';

  @override
  String get analysis_noDetails => 'ยังไม่มีรายละเอียดเพิ่มเติม';

  @override
  String get analysis_detailFailed => 'การวิเคราะห์รายละเอียดล้มเหลว';

  @override
  String get analysis_detailGenerating => 'เพิ่มข้อมูลการวิเคราะห์รายละเอียด';

  @override
  String get analysis_detailError => 'รายละเอียดผลลัพธ์การรีเฟรชข้อผิดพลาด';

  @override
  String get analysis_detailFailedMessage =>
      'รุ่นนี้ยังไม่ได้ส่งผลลัพธ์ที่โครงสร้างใช้ได้กลับมา โปรดทําการตรวจสอบใหม่อีกครั้ง';

  @override
  String get analysis_detailGeneratingMessage =>
      'ผล ขั้น พื้น ฐาน มี อยู่ แล้ว.';

  @override
  String get analysis_detailErrorMessage =>
      'ความ สดชื่น ล่า สุด ไม่ ประสบ ผล สําเร็จ แต่ ผล ที่ ได้ รับ นั้น ไม่ ได้ รับ ผล.';

  @override
  String get analysis_generating => 'กําลังสร้าง';

  @override
  String get analysis_refetch => 'ผลการเปลี่ยนชื่อใหม่';

  @override
  String get analysis_refreshDetails => 'ปรับปรุงรายละเอียดใหม่';

  @override
  String get analysis_extraInfo => 'ข้อมูลเพิ่มเติม';

  @override
  String get analysis_extraDesc =>
      'การวิเคราะห์เพิ่มเติมและปรับปรุงสถานะแสดงที่นี่';

  @override
  String get analysis_disclaimer => 'ผู้ปฏิเสธ';

  @override
  String get analysis_disclaimerContent =>
      'สําหรับ การ อ้างอิง เท่า นั้น และ ไม่ ใช่ คํา แนะ นํา ทาง การ แพทย์ หรือ ทาง กฎหมาย.\n2562. ข้อมูลเพิ่มเติมอาหารอ้างอิง GB 2760-2024 และข้อมูลสาธารณะ.\nการ ทํา ตาม คํา สั่ง จะ ถูก กําหนด โดย กฎบัตร และ ฉลาก สินค้า.\nจง ปรึกษา แพทย์ หรือ นัก โภชนาการ เกี่ยว กับ ความ กังวล เรื่อง สุขภาพ บาง อย่าง.';

  @override
  String get analysis_reportClaimTitle => 'โปรแกรมวิเคราะห์สิทธิ์';

  @override
  String get analysis_reportPollTitle => 'สถานะการโพล';

  @override
  String get analysis_reportPollError => 'การเรียกใหม่ล่าสุดผิดพลาด';

  @override
  String get analysis_reportDetailTitle => 'สถานะการวิเคราะห์รายละเอียด';

  @override
  String get analysis_reportDetailError =>
      'การวิเคราะห์ส่วนประกอบรายละเอียดล้มเหลว';

  @override
  String get analysis_labelCompliance => 'ความอิ่มตัว';

  @override
  String get analysis_labelProcessing => 'กําลังประมวลผล';

  @override
  String get history_sourceImage => 'ค้นหารูปภาพ';

  @override
  String get history_sourceManual => 'กรอกเอง';

  @override
  String get history_sourceDefault => 'การวิเคราะห์ความซับซ้อน';

  @override
  String get history_all => 'ทั้งหมด';

  @override
  String get history_meals => 'แคลอรี';

  @override
  String get history_adjusted => 'ปรับปริมาณแล้ว';

  @override
  String get history_title => 'ประวัติวิเคราะห์';

  @override
  String get history_description =>
      'เคาะสําหรับรายละเอียด, ดึงเพื่อรีเฟรชหรือดึงข้อมูลด้านซ้ายเพื่อลบ';

  @override
  String history_metricTotal(Object count) {
    return 'รวม $count';
  }

  @override
  String history_metricHealthy(Object count) {
    return 'สุขภาพ $count';
  }

  @override
  String history_metricAttention(Object count) {
    return '$count โปรดทราบ พ.ศ.';
  }

  @override
  String get history_emptyTitle => 'ยังไม่ได้วิเคราะห์ประวัติ';

  @override
  String get history_emptyDesc =>
      'ลอง ถ่าย อาหาร หรือ ทํา ภาพ ประกอบ เพื่อ เก็บ ผล แรก ของ คุณ ไว้.';

  @override
  String get history_deleteTitle => 'ยืนยันการลบ';

  @override
  String get history_deleteContent =>
      'คุณแน่ใจหรือว่าต้องการจะลบบันทึกการวิเคราะห์นี้?';

  @override
  String get history_delete => 'ลบ';

  @override
  String get history_deleteSuccess => 'ลบเรียบร้อยแล้ว';

  @override
  String get history_unnamedProduct => 'โปรดักต์ที่ยังไม่มีชื่อ';

  @override
  String history_ingredientCount(Object count) {
    return '$count ส่วนประกอบ';
  }

  @override
  String get duel_loginPrompt => 'เข้าสู่ระบบเพื่อดวล';

  @override
  String get duel_loginDesc => 'สะสมการ์ด ท้าดวลนักสืบคนอื่น และดูผลการแข่งขัน';

  @override
  String get camera_ocrUnavailable =>
      'ไม่สามารถใช้ค่าข้อความได้ โปรดลองใหม่หรือใส่ส่วนประกอบด้วยตนเอง';

  @override
  String get history_loginPrompt => 'เข้าสู่ระบบเพื่อดูประวัติการวิเคราะห์';

  @override
  String get history_loginDesc =>
      'ลงชื่อเพื่อทบทวนแคลอรี่ ปรับส่วนและทบทวนส่วนประกอบ';

  @override
  String get history_loginButton => 'เข้าสู่ระบบ / สร้างบัญชี';

  @override
  String get history_syncing => 'กําลังปรับเทียบข้อมูลประวัติ...';

  @override
  String history_previewIngredients(Object count) {
    return 'พบส่วนประกอบ $count. เคาะดูรายละเอียด.';
  }

  @override
  String get history_previewDefault =>
      'ดูการวิเคราะห์ส่วนประกอบที่สมบูรณ์ และเคล็ดลับส่วนบุคคล';

  @override
  String get subscription_purchaseCancelled => 'ถูกยกเลิก';

  @override
  String get subscription_purchaseFailed =>
      'การซื้อล้มเหลว โปรดลองใหม่อีกครั้งในภายหลัง';

  @override
  String get subscription_purchaseError => 'การซื้อล้มเหลว';

  @override
  String get subscription_restoreSuccess => 'การซื้อคืน';

  @override
  String get subscription_restoreNotFound => 'ไม่พบรายการที่จะถูกซื้อคืน';

  @override
  String get subscription_restoreFailed =>
      'การเรียกคืนล้มเหลว โปรดลองใหม่อีกครั้งในภายหลัง';

  @override
  String get subscription_restoreError => 'การเรียกคืนล้มเหลว';

  @override
  String get subscription_planAnnual => 'ปี';

  @override
  String get subscription_planAnnualDesc =>
      'ไม่จํากัดการวิเคราะห์ภาพถ่าย, อัปโหลดอัลบั้ม และป้อนข้อมูลด้วยตนเองสําหรับปีเต็ม มีเคล็ดลับสุขภาพส่วนบุคคล';

  @override
  String get subscription_planQuarterly => 'ควอเตอร์ลีย์';

  @override
  String get subscription_planQuarterlyDesc =>
      'การวิเคราะห์ภาพถ่าย, อัปโหลดอัลบั้ม และป้อนข้อมูลด้วยตนเองเป็นเวลา 3 เดือน';

  @override
  String get subscription_planMonthly => 'เดือน';

  @override
  String get subscription_planMonthlyDesc =>
      'ไม่จํากัดการวิเคราะห์ภาพถ่าย, อัปโหลดอัลบั้ม และป้อนข้อมูลด้วยตนเอง';

  @override
  String get subscription_planDurationYear => '1 ปี';

  @override
  String get subscription_planDurationQuarter => '3 เดือน';

  @override
  String get subscription_planDurationMonth => '1 เดือน';

  @override
  String get subscription_bestValue => 'ค่ามากที่สุด';

  @override
  String get subscription_unitDay => 'วัน';

  @override
  String get subscription_unitWeek => 'สัปดาห์';

  @override
  String get subscription_unitMonth => 'เดือน';

  @override
  String get subscription_unitYear => 'ปี';

  @override
  String get subscription_trialPrefix => 'การทดลองอิสระ';

  @override
  String get subscription_title => 'อัปเกรดเป็น Pro';

  @override
  String get subscription_loadError => 'ไม่สามารถโหลดตัวเลือกการบอกรับ';

  @override
  String get subscription_retryHint => 'กรุณาลองใหม่อีกครั้งในภายหลัง';

  @override
  String get subscription_infoTitle => 'ข้อมูลรายการ';

  @override
  String get subscription_infoContent =>
      'การสมัครสมาชิกเพื่อปลดล็อค: การวิเคราะห์ภาพถ่าย, วิเคราะห์การอัปโหลดอัลบั้ม, ส่วนส่วนประกอบด้วยตนเอง\nเงินที่ต้องจ่ายจะถูกคิดค่าไปยังบัญชีของ iTunes ของคุณ การเปลี่ยนชื่ออัตโนมัติภายใน 24 ชั่วโมง ก่อนที่จะหมดช่วงเวลาปัจจุบัน จัดการหรือยกเลิกการเรียกข้อมูลใหม่ในการตั้งค่าบัญชีผู้ใช้แบบ iTunes ของคุณ';

  @override
  String get subscription_termsOfService => 'ข้อกำหนดการใช้งาน';

  @override
  String get subscription_privacyPolicy => 'นโยบายความเป็นส่วนตัว';

  @override
  String get subscription_restorePurchases => 'เรียกคืนการขอคืนข้อมูล';

  @override
  String subscription_trialRenewal(Object price, Object trialInfo) {
    return '$trialInfo จากนั้นต่อเติมใหม่ที่ $price. ยกเลิกได้ทุกเวลา.';
  }

  @override
  String get subscription_subscribeNow => 'บอกรับเดี๋ยวนี้';

  @override
  String get profile_defaultUserName => 'ผู้ใช้';

  @override
  String get profile_loggedInUser => 'เซ็นกํากับแล้ว';

  @override
  String get profile_emailBound => 'การตรวจสอบสิทธิ์';

  @override
  String get profile_supabaseAccount => 'บัญชีผู้ใช้ spabas';

  @override
  String get profile_healthProfileEnabled =>
      'โปรไฟล์ด้านสุขภาพที่ใช้งานได้ การวิเคราะห์จะรวม เอาเคล็ดลับส่วนบุคคลที่ขึ้นอยู่กับข้อมูลสุขภาพของคุณ';

  @override
  String get profile_healthProfileDisabled =>
      'ทํา หน้า ที่ ของ คุณ ให้ ครบ ถ้วน เพื่อ ประเมิน น้ําตาล, เกลือ, และ สาร ปรุง แต่ง สําหรับ ความ จําเป็น ของ คุณ.';

  @override
  String get profile_editHealthInfo => 'แก้ไขข้อมูลสุขภาพ';

  @override
  String get profile_addHealthInfo => 'เพิ่มข้อมูลสุขภาพ';

  @override
  String get profile_healthInfoTitle => 'ข้อมูลสุขภาพ';

  @override
  String get profile_healthInfoSubtitle =>
      'ข้อมูลนี้ส่งผลกระทบโดยตรงต่อการเตือนเรื่องอาหาร และคําเตือนความเสี่ยงจากโมเดล';

  @override
  String get profile_statsTitle => 'การวางผังใช้งาน';

  @override
  String get profile_statsSubtitle => 'จากผลการวิเคราะห์ตรงกับบัญชีนี้';

  @override
  String get profile_analysisCount => 'วิเคราะห์';

  @override
  String get profile_healthyFood => 'สุขภาพ';

  @override
  String get profile_attentionFood => 'ดู';

  @override
  String get profile_accountSection => 'บริการบัญชีผู้ใช้';

  @override
  String get profile_accountSectionDesc =>
      'จัด การ เรื่อง ราว, ดู มัคคุเทศก์, และ เข้าใจ การ ใช้ ข้อมูล.';

  @override
  String get profile_helpDesc =>
      'อัปโหลด, การจดจํา, การวิเคราะห์, และคู่มือทางประวัติศาสตร์';

  @override
  String get profile_privacyPolicyDesc =>
      'วิธี ที่ เรา จัด การ กับ ข้อมูล ด้าน สุขภาพ, ภาพ, และ ผล การ วิเคราะห์';

  @override
  String get profile_icpRecord => 'บันทึกข้อมูล ICP';

  @override
  String get profile_deleteAccountDesc =>
      'ลบบัญชีผู้ใช้และประวัติการวิเคราะห์ทั้งหมดอย่างถาวร';

  @override
  String get profile_signOutDesc => 'ออกจากระบบและใช้งานต่อในฐานะผู้เยี่ยมชม';

  @override
  String get profile_pro => 'Ingredient Detective Pro';

  @override
  String get profile_upgradePro => 'อัปเกรดเป็น Pro';

  @override
  String get profile_proActive => 'ทํางาน';

  @override
  String get profile_proInactive => 'ไม่ได้ทํางาน';

  @override
  String get profile_proEnabledDesc =>
      'ทํางาน — อัปโหลดและทําการวิเคราะห์ข้อความ';

  @override
  String get profile_proDisabledDesc =>
      'ไม่ ได้ ทํา งาน — การ บอก รับ กล้อง ถ่าย รูป, ห้อง ศิลป์, และ การ วิเคราะห์ การ เข้า ไป ใน ตัว เอง';

  @override
  String get profile_checkingStatus => 'กําลังตรวจสอบสถานะการบอกรับ...';

  @override
  String get profile_signOutTitle => 'ออกจากระบบ';

  @override
  String get profile_signOutContent =>
      'คุณจะต้องเข้าสู่ระบบอีกครั้งเพื่อดูประวัติ ต้องการออกจากระบบหรือไม่';

  @override
  String get profile_cancel => 'ยกเลิก';

  @override
  String get profile_signOutConfirm => 'ออกจากระบบ';

  @override
  String get profile_deleteAccountTitle => 'ลบบัญชี';

  @override
  String get profile_deleteAccountContent =>
      'บัญชีของคุณ ประวัติการวิเคราะห์ทั้งหมด และข้อมูลสุขภาพจะถูกลบออกไปอย่างถาวร และไม่สามารถกู้กลับมาได้ ยืนยันหรือไม่?';

  @override
  String get profile_deleteAccountConfirm => 'ลบบัญชี';

  @override
  String get profile_finalConfirmTitle => 'การยืนยันครั้งสุดท้าย';

  @override
  String get profile_finalConfirmContent =>
      'การกระทํานี้ไม่สามารถย้อนกลับได้ การยืนยันจะลบบัญชีผู้ใช้และข้อมูลทั้งหมดของคุณทันที';

  @override
  String get profile_thinkAgain => 'คิดใหม่สิ';

  @override
  String get profile_accountDeleted => 'ลบบัญชีผู้ใช้แล้ว';

  @override
  String get profile_deleteFailed => 'การลบล้มเหลว:';

  @override
  String get profile_healthDialogTitle => 'ข้อมูลส่วนบุคคลและสุขภาพ';

  @override
  String get profile_nickname => 'ชื่อกล้อง';

  @override
  String get profile_gender => 'เพศ';

  @override
  String get profile_height => 'ความสูง (cm)';

  @override
  String get profile_weight => 'น้ําหนัก (kg)';

  @override
  String get profile_healthHistory => 'ประวัติการสาธารณสุข';

  @override
  String get profile_healthHistoryHint =>
      'E.g., Hyperension, กลูโคส distribution, โรคไต (ทางเลือก)';

  @override
  String get profile_healthNote =>
      'การวิเคราะห์นี้ใช้ข้อมูลนี้ สําหรับเคล็ดลับส่วนบุคคล เช่น การระวังการดื่มสูง หรือ ส่วนประกอบที่มีคุณภาพสูง';

  @override
  String get profile_healthConsent =>
      'ฉันยินยอมให้ส่งข้อมูลสุขภาพข้างต้นไปยังบริการ AI ของบุคคลที่สามเพื่อการวิเคราะห์ครั้งนี้เท่านั้น';

  @override
  String get profile_healthConsentRequired =>
      'โปรด อ่าน และ เห็น ด้วย กับ การ แจ้ง เรื่อง สุขภาพ ก่อน.';

  @override
  String get profile_save => 'บันทึก';

  @override
  String get profile_ok => 'ตกลง';

  @override
  String get profile_male => 'ชาย';

  @override
  String get profile_female => 'หญิง';

  @override
  String get profile_otherGender => 'อื่น ๆ';

  @override
  String get profile_noDisclose => 'ไม่ระบุ';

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
    return 'ประวัติศาสตร์: $v';
  }

  @override
  String get profile_noHealthData =>
      'การ เพิ่ม ข้อมูล ด้าน สุขภาพ เพื่อ เตือน การ รับ ประทาน อาหาร ที่ ได้ รับ ผล การ วิเคราะห์ เป็น ส่วน ตัว.';

  @override
  String get profile_helpTitle => 'ช่วยเหลือ';

  @override
  String get profile_helpStep1 =>
      '1. อัปโหลดภาพจากแพกเกจอาหาร หรือใส่ส่วนประกอบด้วยตนเองบนหน้าวิเคราะห์';

  @override
  String get profile_helpStep2 =>
      '2. ระบบจะแยกข้อความส่วนประกอบออกมา แล้วโมเดลก็จะทําการวิเคราะห์รายการต่อรายการ';

  @override
  String get profile_helpStep3 =>
      '3. ถ้าคุณได้เพิ่มข้อมูลสุขภาพแล้ว ผลจะรวมถึง แจ้งเตือนการตายส่วนตัว';

  @override
  String get profile_helpStep4 =>
      '4. ทุกการวิเคราะห์จะถูกบันทึกอัตโนมัติตามประวัติของคุณ';

  @override
  String get profile_loginPromptTitle => 'เซ็น ชื่อ สําหรับ คุณสมบัติ ครบ ถ้วน';

  @override
  String get profile_loginPromptDesc =>
      'เซ็นต์เพื่อดูประวัติการวิเคราะห์ จัดการประวัติสุขภาพ และได้รับคําเตือนเรื่องอาหารส่วนตัว';

  @override
  String get profile_loginButton => 'เข้าสู่ระบบ / สร้างบัญชี';

  @override
  String get ocr_review_title => 'การ ทบทวน';

  @override
  String ocr_review_description(Object count) {
    return 'ด้านล่างนี้เป็นผลลัพธ์ของ OCR คุณสามารถแก้ไขหรือเพิ่มเนื้อหาได้ ก่อนที่จะเริ่มวิเคราะห์\nOCR ระบุส่วนประกอบ $count';
  }

  @override
  String get ocr_review_enterContent => 'โปรดป้อนเนื้อหาส่วนประกอบ';

  @override
  String get ocr_review_productName => 'ชื่อตัวพิมพ์เล็ก (ตัวเลือกเพิ่มเติม)';

  @override
  String get ocr_review_productNameHint => 'อี.จี., ฟลายโวเรด โยเกิร์ท';

  @override
  String get ocr_review_ingredients => 'ส่วนประกอบ';

  @override
  String get ocr_review_ingredientsHint =>
      'เช่น แป้งข้าวสาลี น้ําตาล น้ํามันผัก เกลือ รส';

  @override
  String get ocr_review_delimiterHint =>
      'ข้อ แนะ: แยก ส่วน ผสม ต่าง ๆ เข้า กับ จุลภาค, กึ่ง คอ ล พอร์ เท อร์, หรือ ขาด สาย. ข้อมูล เกี่ยว กับ สิ่ง แวด ล้อม ( protein, ไขมัน ฯ) อาจ เก็บ ไว้ สําหรับ การ วิเคราะห์ ที่ ครบ ถ้วน กว่า ด้วย.';

  @override
  String get ocr_review_proOnly => 'สมาชิก Pro เท่านั้น';

  @override
  String get ocr_review_later => 'ทีหลัง';

  @override
  String get ocr_review_upgradePro => 'อัปเกรดเป็น Pro';

  @override
  String get ocr_review_back => 'กลับ';

  @override
  String get ocr_review_analyzing => 'อนาล็อก...';

  @override
  String get ocr_review_startAnalysis => 'เริ่มวิเคราะห์';

  @override
  String get ocr_review_analysisFailed => 'การวิเคราะห์ล้มเหลว:';

  @override
  String get login_forgotPasswordUnavailable =>
      'ลืมรหัสผ่าน? · support@ingredient-detective.com';

  @override
  String get common_ok => 'ตกลง';

  @override
  String get common_close => 'ปิด';

  @override
  String get common_view => 'ดู';

  @override
  String get common_remove => 'นำออก';

  @override
  String get common_undo => 'เลิกทำ';

  @override
  String get common_failed => 'กรุณาลองอีกครั้งในภายหลัง';

  @override
  String get common_loadFailed => 'ไม่สามารถโหลดได้ โปรดลองใหม่อีกครั้ง';

  @override
  String get home_feedback => 'ข้อเสนอแนะ';

  @override
  String get home_duels => 'ดวล';

  @override
  String get home_duelTitle => 'ดวลนักสืบ';

  @override
  String get camera_unavailable => 'ไม่มีกล้องอยู่';

  @override
  String get camera_initFailure => 'ไม่สามารถเริ่มการทํางานของกล้องได้';

  @override
  String get camera_takeFailure => 'ไม่สามารถถ่ายภาพได้';

  @override
  String get camera_pickFailure => 'เลือกรูปภาพไม่ได้';

  @override
  String get camera_frameMeal => 'ใส่อาหารเข้าไปในกรอบทั้งหมด';

  @override
  String get camera_frameLabel => 'ตรงกับรายการส่วนประกอบเต็มรูปแบบในกรอบ';

  @override
  String get camera_capture => 'ถ่ายรูปสิ';

  @override
  String get camera_angle => 'ถ่ายภาพทั้งจานจากด้านบนที่มุมในแสงที่ดี';

  @override
  String get camera_center =>
      'ตั้ง รายการ ส่วน ประกอบ และ ให้ ข้อ ความ ทั้ง หมด รวม จุด อยู่ ที่ ข้อ คัมภีร์.';

  @override
  String get camera_switch => 'สลับกล้อง';

  @override
  String get camera_quotaLoading => 'กําลังตรวจสอบข้อจํากัดประจําวัน...';

  @override
  String get camera_quick => 'วิเคราะห์ด่วน';

  @override
  String get camera_meal => 'แคลอรี';

  @override
  String get camera_label => 'ส่วนประกอบ';

  @override
  String get camera_question => 'มื้อนี้กี่แคลอรี';

  @override
  String get camera_selectLabel => 'เลือกรูปฉลาก';

  @override
  String get camera_nutrients =>
      'ถ่ายให้เห็นทั้งจานเพื่อประมาณแคลอรี โปรตีน ไขมัน และคาร์โบไฮเดรต';

  @override
  String get camera_clearLabel => 'เลือกภาพที่ชัดเจนของรายการส่วนประกอบทั้งหมด';

  @override
  String get camera_selectPhoto => 'เลือกรูป';

  @override
  String get camera_takeMeal => 'ถ่ายรูปอาหาร';

  @override
  String get camera_mealCost =>
      'เมื่อตรวจพบอาหารสำเร็จ จะใช้สิทธิ์วิเคราะห์ 1 ครั้ง';

  @override
  String get camera_cardRule => 'สร้างการ์ดดวลได้จากการวิเคราะห์รูปภาพเท่านั้น';

  @override
  String get meal_breakfast => 'เช้า';

  @override
  String get meal_lunch => 'กลางวัน';

  @override
  String get meal_dinner => 'เย็น';

  @override
  String get meal_snack => 'ของว่าง';

  @override
  String get meal_energy => 'แคลอรี';

  @override
  String get meal_carbs => 'คาร์โบไฮเดรต';

  @override
  String get meal_fat => 'ไขมัน';

  @override
  String get meal_protein => 'โปรตีน';

  @override
  String get meal_grams => 'g';

  @override
  String get meal_kcal => 'kcal';

  @override
  String get meal_unchanged => 'ใกล้เคียงกับมื้อเดิม';

  @override
  String meal_more(Object amount) {
    return 'มากกว่ามื้อเดิม $amount';
  }

  @override
  String meal_less(Object amount) {
    return 'น้อยกว่ามื้อเดิม $amount';
  }

  @override
  String get meal_recheck => 'ตรวจสอบรายการอาหารและปริมาณอีกครั้ง';

  @override
  String meal_tip(Object food, Object nutrient) {
    return 'หากต้องการปรับปริมาณ$nutrient ให้เริ่มจากแหล่งหลักคือ $food';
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
  String get meal_editTime => 'แก้ไขเวลา';

  @override
  String get meal_future => 'เลือกเวลาในอนาคตไม่ได้';

  @override
  String get meal_timeAuto =>
      'เมื่อเปลี่ยนเวลา ประเภทมื้ออาหารจะเปลี่ยนตาม คุณยังเลือกเองได้';

  @override
  String get meal_time => 'เวลารับประทาน';

  @override
  String get meal_prev => 'วันก่อนหน้า';

  @override
  String get meal_next => 'วันถัดไป';

  @override
  String meal_today(Object count) {
    return 'วันนี้ · จำนวนมื้อที่นับ: $count';
  }

  @override
  String meal_day(Object count) {
    return 'ปริมาณต่อวัน · จำนวนมื้อ: $count';
  }

  @override
  String meal_estimate(Object value) {
    return '≈ $value kcal';
  }

  @override
  String meal_range(Object range) {
    return 'ช่วงโดยประมาณ: $range kcal';
  }

  @override
  String get meal_selectionTime => 'ไม่มีเวลาถ่ายภาพ จึงใช้เวลาที่เลือกรูป';

  @override
  String get meal_photoTime => 'ใช้เวลาที่ถ่ายภาพ';

  @override
  String get meal_badPhoto => 'อ่านรูปไม่ได้ โปรดเลือกรูป JPEG หรือ PNG';

  @override
  String get meal_noFood => 'ไม่พบอาหาร ลองใช้รูปอาหารที่ชัดขึ้น';

  @override
  String get meal_quota =>
      'ใช้สิทธิ์วิเคราะห์ครบแล้ว ลองอีกครั้งพรุ่งนี้หรือแลกคะแนนเพื่อเพิ่มสิทธิ์';

  @override
  String get meal_invalid =>
      'ไม่สามารถประมาณได้อย่างน่าเชื่อถือ ลองถ่ายจากมุมอื่น';

  @override
  String get meal_failed =>
      'ประมาณค่าไม่ได้ ตรวจสอบการเชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get meal_confirm => 'ยืนยันรูปอาหาร';

  @override
  String get meal_title => 'ประเมินแคลอรี';

  @override
  String get meal_review => 'ประมาณแคลอรีของมื้อนี้';

  @override
  String get meal_uploadNotice =>
      'เมื่อยืนยันแล้ว ระบบจะส่งรูปอาหารและข้อมูลสุขภาพที่คุณยินยอมให้แชร์ไปยัง Qwen เซิร์ฟเวอร์ของเราเก็บผลการประมาณ แต่ไม่เก็บรูป โปรดหลีกเลี่ยงรูปที่มีข้อมูลส่วนบุคคล';

  @override
  String get meal_cost => 'เมื่อตรวจพบอาหารสำเร็จ จะใช้สิทธิ์วิเคราะห์ 1 ครั้ง';

  @override
  String get meal_busy => 'กำลังระบุอาหาร…';

  @override
  String get meal_send => 'อัปโหลดและประเมิน';

  @override
  String get meal_again => 'ประเมินใหม่';

  @override
  String get meal_reselect => 'เลือกรูปอื่น';

  @override
  String get meal_weight => 'ปริมาณที่กิน';

  @override
  String get meal_weightHint => '0.1–10000 g';

  @override
  String get meal_unsaved => 'ยังไม่ได้บันทึก';

  @override
  String get meal_discard => 'ทิ้งการเปลี่ยนแปลง';

  @override
  String meal_saved(Object date, Object type) {
    return '✓ $date · $type';
  }

  @override
  String get meal_advice => 'คำแนะนำด้านอาหาร';

  @override
  String get meal_include => 'รวมในยอดประจำวัน';

  @override
  String get meal_includeHint => 'รวมแคลอรีและสารอาหารตามปริมาณปัจจุบัน';

  @override
  String get meal_excludeHint => 'บันทึกผลโดยไม่รวมในยอดประจำวัน';

  @override
  String get meal_scale => 'ปรับอาหารที่เหลือตามสัดส่วนเดิม';

  @override
  String get meal_half => 'ครึ่งส่วน';

  @override
  String get meal_one => 'หนึ่งส่วน';

  @override
  String get meal_two => 'สองส่วน';

  @override
  String get meal_items => 'รายละเอียดอาหาร';

  @override
  String get meal_edit => 'แตะรายการอาหารเพื่อแก้ไขน้ำหนัก';

  @override
  String get meal_autoSave =>
      'แตะอาหารเพื่อปรับน้ำหนัก ระบบจะบันทึกให้อัตโนมัติโดยไม่ใช้สิทธิ์วิเคราะห์เพิ่ม';

  @override
  String get meal_saveFailed => 'บันทึกไม่สำเร็จ แตะเพื่อลองอีกครั้ง';

  @override
  String get meal_restore => 'คืนค่าอาหารเดิม';

  @override
  String get meal_editWeight => 'แก้น้ำหนัก';

  @override
  String meal_removed(Object food) {
    return 'นำ $food ออกแล้ว';
  }

  @override
  String get meal_disclaimer =>
      'รูปภาพอาจแสดงปริมาณอาหาร น้ำมัน และซอสได้ไม่ครบถ้วน ค่าแคลอรีและสารอาหารเป็นเพียงค่าประมาณ ไม่ใช่คำแนะนำทางการแพทย์';

  @override
  String get meal_back => 'กลับไปที่ประวัติ';

  @override
  String get meal_new => 'ถ่ายมื้ออื่น';

  @override
  String get history_today => 'วันนี้';

  @override
  String get history_daily => 'รายวัน';

  @override
  String get history_recent => 'ล่าสุด';

  @override
  String get history_excluded => 'ถูกแยกออกจากการรับ';

  @override
  String history_counted(Object value) {
    return '✓ ≈ $value kcal';
  }

  @override
  String history_moved(Object date) {
    return 'ย้าย ไป อยู่ ที่ $date';
  }

  @override
  String get history_emptyDay => 'ไม่มีบันทึกที่ตรงกับวันนี้';

  @override
  String get duel_alreadyMinted => 'การวิเคราะห์นี้ มีการ์ดอยู่แล้ว';

  @override
  String get duel_unverifiedError =>
      'ไม่สามารถแสดงรายการการ์ดจากรายการด้วยตนเองได้';

  @override
  String get duel_full =>
      'ไม่มีช่องว่าง ต้องการวาดไพ่หรือจุดเรียกค่าไถ่สําหรับช่อง';

  @override
  String get duel_alreadyListed => 'บัตรใบนี้วางขายแล้ว';

  @override
  String get duel_usedError => 'ไพ่ใบนี้สู้มาแล้ว';

  @override
  String get duel_defendedError =>
      'ไพ่นี้ถูกท้าทายอยู่แล้ว และไม่สามารถรายการได้อีกครั้ง';

  @override
  String get duel_limit =>
      'ใช้สิทธิ์ดวลวันนี้ครบแล้ว ลองอีกครั้งพรุ่งนี้หรือแลกคะแนน';

  @override
  String get duel_own => 'คุณไม่สามารถท้าทายไพ่ของคุณเองได้';

  @override
  String get duel_insufficient => 'คะแนนไม่เพียงพอ';

  @override
  String get duel_maxError => 'มาถึงระดับสูงสุด';

  @override
  String get duel_closed => 'ปิดรายการแล้ว ลองอีกใบสิ';

  @override
  String get duel_missing => 'ไม่มีส่วนประกอบสําหรับไพ่นี้';

  @override
  String get duel_points => 'แต้มนักสืบ';

  @override
  String duel_record(Object draws, Object losses, Object wins) {
    return 'ชนะ $wins · แพ้ $losses · เสมอ $draws';
  }

  @override
  String get duel_redeem => 'แลกแต้ม';

  @override
  String get duel_analyses => 'วิเคราะห์วันนี้';

  @override
  String get duel_today => 'ดวลวันนี้';

  @override
  String get duel_slots => 'ช่องในตลาด';

  @override
  String get duel_cards => 'การ์ดของฉัน';

  @override
  String get duel_market => 'ตลาด';

  @override
  String get duel_reports => 'ผลดวล';

  @override
  String get duel_empty => 'ยังไม่มีการ์ด';

  @override
  String get duel_emptyHint => 'เลือกรูปฉลาก › เริ่มวิเคราะห์ › สร้างการ์ด';

  @override
  String get duel_listed => 'ลงตลาดแล้ว';

  @override
  String get duel_unverified => 'สะสมเท่านั้น';

  @override
  String get duel_challenged => 'ท้าทายแล้ว';

  @override
  String get duel_list => 'ลงตลาด';

  @override
  String get duel_listings => 'รายการของฉัน';

  @override
  String get duel_keep => 'ผู้ป้องกันที่ชนะยังคงอยู่ในตลาด';

  @override
  String get duel_flipHint => 'ก่อนเปิดการ์ดจะเห็นเฉพาะด้านหลัง';

  @override
  String get duel_marketEmpty => 'ไม่มีการ์ดให้ท้าดวล';

  @override
  String get duel_wait => 'เขียนการ์ดและรอนักสืบคนอื่น มาท้าทายคุณ';

  @override
  String duel_challenges(Object count) {
    return 'ข้อ ท้าทาย: $count';
  }

  @override
  String duel_counts(Object additives, Object ingredients) {
    return 'ส่วนประกอบ $ingredients · วัตถุเจือปน $additives';
  }

  @override
  String get duel_yours => 'รายการของคุณ';

  @override
  String get duel_withdraw => 'ถอน';

  @override
  String get duel_challenge => 'ท้าดวล';

  @override
  String get duel_noResults => 'ยังไม่มีผลดวล';

  @override
  String get duel_start =>
      'เลือก บัตร จาก ตลาด เปรียบ เทียบ สุขภาพ หรือ ความ เสีย หาย แล้ว พลิก กลับ เพื่อ เห็น ผล.';

  @override
  String get duel_drawShort => 'เสมอ';

  @override
  String get duel_win => 'ชนะ';

  @override
  String get duel_loss => 'แพ้';

  @override
  String get duel_attacked => 'ฉันโจมตี';

  @override
  String get duel_defended => 'ฉันป้องกัน';

  @override
  String get duel_health => 'สุขภาพ';

  @override
  String get duel_harm => 'อันตราย';

  @override
  String duel_earned(Object points) {
    return '+$points แต้ม';
  }

  @override
  String get duel_listQuestion => 'ลงตลาดไหม';

  @override
  String duel_listConfirm(Object card) {
    return 'เมื่อลงตลาดจะเห็นเฉพาะด้านหลังของ $card หากชนะการ์ดจะอยู่ต่อ หากแพ้หรือเสมอจะถูกถอน รับคำท้าได้สูงสุด 3 ครั้ง';
  }

  @override
  String get duel_publish => 'ลงตลาด';

  @override
  String get duel_waiting => 'ลิสต์และรอคอยความท้าทาย';

  @override
  String get duel_listFailed => 'ไม่สามารถแสดงรายการไพ่ได้ โปรดลองใหม่อีกครั้ง';

  @override
  String get duel_withdrawn => 'ลิสต์การถอนตัว';

  @override
  String get duel_withdrawFailed => 'ไม่สามารถละทิ้งไพ่ได้ โปรดลองใหม่อีกครั้ง';

  @override
  String get duel_noVerified => 'ไม่มีไพ่ตรวจสอบความถูกต้องที่จะเล่นได้';

  @override
  String get duel_failed => 'ความท้าทายล้มเหลว ลองอีกครั้ง';

  @override
  String get duel_flip => 'ดวลการ์ด';

  @override
  String get duel_opponent => 'คู่แข่ง';

  @override
  String get duel_select => 'เลือกการ์ด';

  @override
  String get duel_dimension => 'เลือกเกณฑ์';

  @override
  String get duel_healthMode => 'สุขภาพ';

  @override
  String get duel_harmMode => 'อันตราย';

  @override
  String get duel_higherHealth => 'คะแนนสุขภาพสูงกว่าชนะ';

  @override
  String get duel_higherHarm => 'คะแนนอันตรายสูงกว่าชนะ';

  @override
  String get duel_mine => 'คะแนนของฉัน';

  @override
  String get duel_play => 'พลิกการ์ด · ใช้สิทธิ์ดวล 1 ครั้ง';

  @override
  String get duel_rules =>
      'การ์ดคู่แข่งจะถูกซ่อนจนกว่าเซิร์ฟเวอร์จะตัดสินผล การ์ดแต่ละใบใช้โจมตีได้ครั้งเดียว หากป้องกันชนะจะอยู่ในตลาดต่อ';

  @override
  String get duel_draw => 'เสมอ';

  @override
  String get duel_attackWin => 'ชนะการท้าดวล';

  @override
  String get duel_defenseWin => 'ป้องกันสำเร็จ';

  @override
  String get duel_attackLoss => 'แพ้การท้าดวล';

  @override
  String get duel_defenseLoss => 'ป้องกันไม่สำเร็จ';

  @override
  String get duel_youAttack => 'การจู่โจมของคุณ';

  @override
  String get duel_theyAttack => 'การจู่โจมของพวกเขา';

  @override
  String get duel_youDefend => 'การป้องกันของคุณ';

  @override
  String get duel_theyDefend => 'การป้องกันของพวกเขา';

  @override
  String get duel_fixed =>
      'คะแนนคงที่เมื่อสร้างไพ่ขึ้นมา โดยเซิร์ฟเวอร์จะตัดสินผลลัพธ์';

  @override
  String duel_redeemTitle(Object item) {
    return 'แลก $item ไหม';
  }

  @override
  String duel_price(Object cost) {
    return '$cost แต้ม';
  }

  @override
  String get duel_accept => 'ยืนยันการแลก';

  @override
  String duel_redeemed(Object item) {
    return 'แลกแล้ว · $item';
  }

  @override
  String get duel_redeemFailed => 'การแลกเปลี่ยนล้มเหลว ลองอีกครั้ง';

  @override
  String get duel_earnMore => 'ชนะการดวลเพื่อรับคะแนนเพิ่ม';

  @override
  String get duel_expires =>
      'รับคะแนนจากการดวล สิทธิ์เพิ่มเติมที่แลกจะหมดอายุเมื่อสิ้นวัน';

  @override
  String get duel_max => 'ค่ามากที่สุด';

  @override
  String get duel_pending => 'กำลังแลกคะแนน…';

  @override
  String get duel_ingredientCount => 'ส่วนประกอบ';

  @override
  String get duel_additives => 'วัตถุเจือปน';

  @override
  String get duel_highRisk => 'เสี่ยงสูง';

  @override
  String get duel_caution => 'ระวัง';

  @override
  String get duel_verification => 'การตรวจสอบสิทธิ์';

  @override
  String get duel_verified => 'ยืนยันแล้ว';

  @override
  String get duel_collection => 'สะสมเท่านั้น';

  @override
  String get duel_attack => 'โจมตี';

  @override
  String get duel_used => 'ใช้แล้ว';

  @override
  String get duel_available => 'ใช้ได้ 1 ครั้ง';

  @override
  String get duel_defense => 'ป้องกัน';

  @override
  String get duel_canList => 'สามารถแสดงได้หนึ่งครั้ง';

  @override
  String get duel_ingredients => 'รายการส่วนประกอบเต็มรูปแบบ';

  @override
  String duel_frozen(Object version) {
    return 'คะแนนบัตรคงที่จากการสร้างสรรค์ (กลับหน้า $version). กฎใหม่จะไม่เปลี่ยนไพ่นี้.';
  }

  @override
  String get duel_legendary => 'ตำนาน';

  @override
  String get duel_epic => 'มหากาพย์';

  @override
  String get duel_rare => 'หายาก';

  @override
  String get duel_common => 'ทั่วไป';

  @override
  String get duel_detective => 'นักสืบ';

  @override
  String get duel_reset => 'รีเซ็ตวันพรุ่งนี้';

  @override
  String get duel_simple => 'มีส่วนผสมน้อยมาก';

  @override
  String get duel_clean => 'ไม่พบความเสี่ยงที่เด่นชัด';

  @override
  String get duel_reveal => 'พลิกเพื่อเปิดเผยคะแนน';

  @override
  String get duel_created => 'เพิ่มในคอลเลกชันแล้ว · ดวล › การ์ดของฉัน';

  @override
  String get duel_manual => 'ใช้ภาพถ่ายแทนการป้อนข้อมูลด้วยตนเองในการสร้างไพ่';

  @override
  String get duel_noData => 'ไม่มีส่วนประกอบสําหรับการวิเคราะห์นี้';

  @override
  String get duel_mintFailed => 'ไม่สามารถสร้างไพ่ได้ โปรดลองใหม่อีกครั้ง';

  @override
  String get duel_manualHint =>
      'รายการด้วยตนเองไม่สามารถเป็นไพ่ได้ โปรดวิเคราะห์และสร้างการ์ดที่ด้านล่างของผลลัพธ์';

  @override
  String get duel_added => 'เพิ่มในคอลเลกชันแล้ว';

  @override
  String get duel_create => 'สร้างการ์ดจากผลวิเคราะห์นี้';

  @override
  String get duel_listHint => 'ดวล › การ์ดของฉัน › ลงตลาด';

  @override
  String get duel_canTrade => 'ดวล › ลงตลาด';

  @override
  String get duel_cardHint =>
      'บัตรนี้เก็บคะแนนนี้ไว้ เบาะแสด้านหลังเท่านั้น ที่มองเห็นได้ในตลาด';

  @override
  String get duel_mint => 'สร้างการ์ด';

  @override
  String get auth_invalid => 'อีเมลหรือรหัสผ่านไม่ถูกต้อง';

  @override
  String get auth_registered => 'อีเมล์ลงทะเบียนแล้ว ลงชื่อแทน';

  @override
  String get auth_unavailable => 'ไม่มีบริการ โปรดลองใหม่อีกครั้ง';

  @override
  String get profile_version => 'รุ่นปัจจุบัน';

  @override
  String get profile_update => 'Check สําหรับการปรับปรุง';

  @override
  String get profile_appStore => 'ปรับปรุงแอพจากร้านค้า แอป';

  @override
  String get profile_upToDate => 'แอพของคุณกําลังจะเดท';

  @override
  String get profile_checking => 'กําลังตรวจสอบความคืบหน้า...';

  @override
  String get update_downloadError => 'การดาวน์โหลดล้มเหลว';

  @override
  String get update_browser => 'เปิดหน้าดาวน์โหลดในเบราว์เซอร์ของคุณแทน';

  @override
  String get update_retry =>
      'ดาวน์โหลดล้มเหลว โปรดตรวจสอบการเชื่อมต่อของคุณและลองใหม่อีกครั้ง';

  @override
  String get update_open => 'เปิดหน้าดาวน์โหลด';

  @override
  String get update_permission => 'ต้องการสิทธิ์ในการติดตั้ง';

  @override
  String get update_installHelp =>
      'อนุญาตให้โปรแกรมนี้ติดตั้งการปรับปรุงในระบบ แล้วลองใหม่อีกครั้ง';

  @override
  String get update_busy => 'กําลังดาวน์โหลดข้อมูลล่าสุด';

  @override
  String get update_available => 'ปรับปรุงที่มีอยู่';

  @override
  String get update_changes =>
      'การปรับปรุงนี้รวมถึงการปรับปรุงและแก้ไขข้อผิดพลาดด้วย';

  @override
  String get update_distributor =>
      'การปรับปรุงนี้จาก PGieer แทนรุ่นปัจจุบันและเก็บประวัติการวิเคราะห์ของคุณ';

  @override
  String get update_now => 'ปรับปรุงเดี๋ยวนี้';

  @override
  String get permission_camera => 'ต้องการสิทธิ์ในการใช้งานกล้อง';

  @override
  String get permission_photos => 'ต้องการสิทธิ์ในการใช้งานภาพถ่าย';

  @override
  String get permission_cameraPurpose =>
      'ใช้กล้องถ่ายภาพอาหารหรือรายการส่วนผสมเพื่อวิเคราะห์';

  @override
  String get permission_photosPurpose =>
      'เลือกรูปอาหารหรือรายการส่วนผสมเพื่อวิเคราะห์';

  @override
  String get permission_hint =>
      'อนุญาตให้ใช้งานโปรแกรมนี้ในการตั้งค่าอุปกรณ์ของคุณได้ แล้วกลับมาและลองใหม่อีกครั้ง';

  @override
  String get permission_closeApp => 'ปิดแอป';
}
