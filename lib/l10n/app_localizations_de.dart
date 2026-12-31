// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get common_cancel => 'Abbrechen';

  @override
  String get common_confirm => 'Bestätigen';

  @override
  String get common_back => 'Zurück';

  @override
  String get common_save => 'Speichern';

  @override
  String get common_loading => 'Beladung...';

  @override
  String get common_error => 'Irgendetwas ging schief';

  @override
  String get common_retry => 'Erneut versuchen';

  @override
  String get home_title => 'Ingredient Detective';

  @override
  String get home_scanButton => 'Scannen';

  @override
  String get home_inputButton => 'Manuelle Eingabe';

  @override
  String get profile_language => 'Sprache';

  @override
  String get profile_signOut => 'Abmelden';

  @override
  String get profile_healthProfile => 'Gesundheitsprofil';

  @override
  String get profile_editProfile => 'Gesundheitsdaten bearbeiten';

  @override
  String get profile_subscription => 'Zeichnung';

  @override
  String get profile_help => 'Hilfe';

  @override
  String get profile_privacyPolicy => 'Datenschutzerklärung';

  @override
  String get profile_deleteAccount => 'Konto löschen';

  @override
  String get analysis_score => 'Gesundheitswert';

  @override
  String get analysis_compliance => 'Etikettenkontrolle';

  @override
  String get analysis_complianceNoObviousIssue =>
      'Keine offensichtlichen Probleme gefunden';

  @override
  String get analysis_complianceCheckLabel => 'Überprüfen Sie das Etikett';

  @override
  String get analysis_complianceInsufficient => 'Nicht genügend Informationen';

  @override
  String get analysis_scoreBasis => 'Bewertung im Detail';

  @override
  String get analysis_scoreBasisHighRiskAdditive => 'Hochriskante Zusatzstoffe';

  @override
  String get analysis_scoreBasisCautionAdditive => 'Additive zum Beobachten';

  @override
  String get analysis_scoreBasisAdditiveCount => 'Viele Zusatzstoffe';

  @override
  String get analysis_scoreBasisSugarFirst =>
      'Zucker in den ersten drei Zutaten';

  @override
  String get analysis_scoreBasisSaltFirst =>
      'Salz/Natrium in den ersten drei Zutaten';

  @override
  String get analysis_scoreBasisFatFirst =>
      'Öl/Fett in den ersten drei Zutaten';

  @override
  String get analysis_scoreBasisUltraProcessed =>
      'Aromen, Farbstoffe und Verdickungsmittel enthalten';

  @override
  String get analysis_scoreBasisProcessingHigh => 'Hochverarbeitet';

  @override
  String get analysis_basisVerified => 'Basisbasis';

  @override
  String get analysis_basisUnverified => 'Musterurteil';

  @override
  String get analysis_streamWaitingHeader => 'Lesen Sie die Zutatenliste...';

  @override
  String get analysis_streamGenerating =>
      'Analyse der Zutaten eins nach dem anderen...';

  @override
  String analysis_quotaRemaining(Object count) {
    return '$count Analysen heute verlassen';
  }

  @override
  String get analysis_quotaExceeded =>
      'Das Tageslimit ist erreicht. Bitte versuchen Sie es morgen noch einmal.';

  @override
  String get analysis_rateLimited =>
      'Zu viele Anfragen. Bitte versuchen Sie es gleich noch einmal.';

  @override
  String get analysis_cachedHint =>
      'Diese Zutatenliste wurde vorher analysiert; die Ergebnisse werden wiederverwendet';

  @override
  String get analysis_retry => 'Erneut versuchen';

  @override
  String get analysis_errorGeneric =>
      'Die Analyse scheiterte. Bitte versuchen Sie es später noch einmal.';

  @override
  String get analysis_errorTimeout =>
      'Die Analyse ist ausgefallen. Bitte versuchen Sie es noch einmal.';

  @override
  String get analysis_errorOutput =>
      'Das Modell lieferte ein unerwartetes Ergebnis. Bitte versuchen Sie es erneut.';

  @override
  String get analysis_errorNoIngredients =>
      'Es wurden keine Zutaten festgestellt. Nehmen Sie das Foto oder geben Sie es manuell ein.';

  @override
  String get analysis_errorImageTooLarge =>
      'Das Bild ist zu groß oder nicht unterstützt. Bitte komprimieren Sie es und wiederholen Sie es.';

  @override
  String get analysis_warnings => 'Warnhinweise';

  @override
  String get analysis_overallAssessment => 'Gesamtbewertung';

  @override
  String get analysis_personalizedAdvice => 'Beratung für Sie';

  @override
  String get analysis_streamAdvice => 'Vorbereitung der Ernährungsberatung...';

  @override
  String get analysis_recommendations => 'Empfehlungen';

  @override
  String get analysis_ingredients => 'Zutaten';

  @override
  String get analysis_processing => 'Verarbeitungsstufe';

  @override
  String get error_sessionExpired =>
      'Die Sitzung ist abgelaufen. Bitte melden Sie sich erneut an.';

  @override
  String get error_ocrFailed => 'OCR-Anerkennung fehlgeschlagen';

  @override
  String get error_analysisFailed => 'Analyse fehlgeschlagen';

  @override
  String get error_networkError =>
      'Netzwerkfehler. Bitte überprüfen Sie Ihre Verbindung.';

  @override
  String get error_unknown => 'Ein unbekannter Fehler ist aufgetreten';

  @override
  String get error_unauthorized => 'Sie haben keine Erlaubnis für diese Aktion';

  @override
  String get error_fetchHistoryFailed => 'Fehler beim Laden der Geschichte';

  @override
  String get error_deleteFailed => 'Löschen fehlgeschlagen';

  @override
  String get error_accountDeleteFailed => 'Löschung des Kontos fehlgeschlagen';

  @override
  String get error_subscriptionFailed => 'Abonnierungsstatus nicht erhalten';

  @override
  String get error_syncSubscriptionFailed =>
      'Status des Synchronisierens des Abonnements fehlgeschlagen';

  @override
  String get error_notConfigured => 'Backend API nicht konfiguriert';

  @override
  String get error_analysisResultFailed =>
      'Fehlgeschlagen, um Analyseergebnis zu erhalten';

  @override
  String get home_startAnalysis => 'Analyse starten';

  @override
  String get home_history => 'Verlauf';

  @override
  String get home_profile => 'Profil';

  @override
  String get home_tagline =>
      'Scannen Sie Zutaten, erhalten Sie Gesundheitsinformationen';

  @override
  String get home_permissionTest => 'Genehmigungsprüfung';

  @override
  String get home_analysisTab => 'Scannen';

  @override
  String get home_historyTab => 'Verlauf';

  @override
  String get guest_trial =>
      'Als Gast einmal kostenlos analysieren. Das Ergebnis wird nicht gespeichert.';

  @override
  String get guest_mealUpload =>
      'Nach Bestätigung wird das Foto deiner Mahlzeit an Qwen gesendet. Vermeide Fotos mit persönlichen Daten.';

  @override
  String get camera_loginPrompt =>
      'Gratisanalyse genutzt. Für weitere Analysen anmelden.';

  @override
  String get camera_loginRegister => 'Anmelden / Konto erstellen';

  @override
  String get camera_proExclusive => 'Pro Exklusiv';

  @override
  String get camera_proDescription =>
      'Inhaltsstoffanalyse ist eine Pro-Funktion, einschließlich Foto-Scan, Album-Upload und manuelle Eingabe.';

  @override
  String get camera_later => 'Später';

  @override
  String get camera_upgradePro => 'Upgrade auf Pro';

  @override
  String get camera_cropTitle => 'Inhaltsstoffbereich auswählen';

  @override
  String get camera_confirm => 'Bestätigen';

  @override
  String get camera_ocrFailedMessage =>
      'Konnte keinen Inhaltsstofftext aus diesem Bild extrahieren, versuchen Sie ein klareres Foto der Zutatenliste oder geben Sie die Zutaten manuell ein.';

  @override
  String get camera_ocrError => 'OCR-Anerkennung fehlgeschlagen';

  @override
  String get camera_manualInputError =>
      'Bitte geben Sie mindestens eine Zutat ein';

  @override
  String get camera_manualInputTitle => 'Manuelle Inhaltsstoffe';

  @override
  String get camera_imagePrefix => 'Bild:';

  @override
  String get camera_productName => 'Produktbezeichnung (fakultativ)';

  @override
  String get camera_ingredientsLabel => 'Zutaten';

  @override
  String get camera_ingredientsHint =>
      'z. B. Mehl, Zucker, Pflanzenöl, Salz, Aromastoffe';

  @override
  String get camera_continueAnalysis => 'Fortsetzung der Analyse';

  @override
  String get camera_error => 'Fehler';

  @override
  String get camera_preparing => 'Vorbereitung der Analyse';

  @override
  String get camera_whatYouGet => 'Was du bekommst';

  @override
  String get camera_healthScoreTitle => 'Gesundheitswert und Bewertung';

  @override
  String get camera_healthScoreDesc =>
      'Sehen Sie, ob dieses Essen Ihre Aufmerksamkeit wert ist, bevor Sie sich entscheiden zu kaufen.';

  @override
  String get camera_ingredientAnalysisTitle => 'Zutatenanalyse';

  @override
  String get camera_ingredientAnalysisDesc =>
      'Nicht nur Namen zu identifizieren, sondern auch die tatsächliche Rolle jeder Zutat zu erklären.';

  @override
  String get camera_healthReminderTitle => 'Gesundheitsintegrierte Alarme';

  @override
  String get camera_healthReminderDesc =>
      'Gezieltere Tipps für Benutzer, die Zucker, Gewicht oder chronische Erkrankungen verwalten.';

  @override
  String get camera_proActive =>
      'Pro ist aktiv. Foto- und Textanalyse freigeschaltet.';

  @override
  String get camera_proLocked => 'Die Analysefunktionen sind gesperrt.';

  @override
  String get camera_upgrade => 'Upgrade';

  @override
  String get camera_takePhotoDesc =>
      'Öffnen Sie die Kameravorschau, um die Zutatenliste direkt zu erfassen.';

  @override
  String get camera_recommended => 'Zutatenliste fotografieren';

  @override
  String get camera_fromGallery => 'Galerie';

  @override
  String get camera_galleryDesc =>
      'Laden Sie vorhandene Paketbilder zur Erkennung und Analyse hoch.';

  @override
  String get camera_manualInputDesc =>
      'Geben Sie den Produktnamen und Inhaltsstofftext manuell ein, wenn kein klares Bild verfügbar ist.';

  @override
  String get camera_manualInputButton => 'Manuelle Eingabe';

  @override
  String get camera_photoTipsTitle => 'Wie man ein klareres Foto bekommt';

  @override
  String get camera_mealTips =>
      'Fügen Sie die ganze Platte in den Rahmen. Sie können mehrere Gerichte zusammen fotografieren und jede Portion danach anpassen.';

  @override
  String get camera_mealNote =>
      'Öl und versteckte Zutaten sind schwer zu sehen. Der Kalorienbereich ist eine Schätzung.';

  @override
  String get camera_packageTips =>
      'Die Verpackung flach halten und der Kamera direkt am Etikett gegenüberstehen. Blenden Sie nicht und fügen Sie die gesamte Zutatenliste hinzu.';

  @override
  String get camera_packageNote =>
      'Überprüfen und bearbeiten Sie die Zutaten, bevor Sie die Verarbeitung, Etikettennotizen und Ernährungshinweise überprüfen.';

  @override
  String get login_subtitleSignUp => 'Erstellen Sie ein Konto, um zu beginnen';

  @override
  String get login_subtitleSignIn =>
      'Melde dich an, um Analysen zu speichern und erneut anzusehen.';

  @override
  String get login_emailLogin => 'Melden Sie sich mit E-Mail an';

  @override
  String get login_emailLabel => 'E-Mail';

  @override
  String get login_emailHint => 'name@example.com';

  @override
  String get login_emailRequired => 'Bitte geben Sie Ihre E-Mail ein';

  @override
  String get login_emailInvalid => 'Bitte geben Sie eine gültige E-Mail ein';

  @override
  String get login_passwordLabel => 'Passwort';

  @override
  String get login_passwordHint => 'Mindestens 6 Zeichen';

  @override
  String get login_passwordRequired => 'Bitte geben Sie Ihr Passwort ein';

  @override
  String get login_passwordMinLength =>
      'Das Passwort muss mindestens 6 Zeichen umfassen';

  @override
  String get login_confirmPasswordLabel => 'Password bestätigen';

  @override
  String get login_confirmPasswordHint => 'Geben Sie Ihr Passwort erneut ein';

  @override
  String get login_confirmPasswordRequired =>
      'Bitte bestätigen Sie Ihr Passwort';

  @override
  String get login_passwordsNotMatch => 'Passwörter passen nicht zusammen';

  @override
  String get login_forgotPassword => 'Passwort vergessen?';

  @override
  String get login_forgotPasswordTitle => 'Passwort zurücksetzen';

  @override
  String get login_forgotPasswordLabel => 'E-Mail';

  @override
  String get login_forgotPasswordHint =>
      'Geben Sie Ihre registrierte E-Mail ein';

  @override
  String get login_forgotPasswordSend => 'Senden Sie E-Mail zurücksetzen';

  @override
  String get login_forgotPasswordInvalidEmail =>
      'Bitte geben Sie eine gültige E-Mail-Adresse ein';

  @override
  String get login_signUpButton => 'Konto erstellen';

  @override
  String get login_signInButton => 'Anmelden';

  @override
  String get login_toggleSignUp => 'Haben Sie kein Konto? Melden Sie sich an';

  @override
  String get login_toggleSignIn => 'Haben Sie schon ein Konto?';

  @override
  String get login_agreementSignUp =>
      'Indem Sie sich anmelden, stimmen Sie unserem';

  @override
  String get login_agreementSignIn =>
      'Indem Sie fortfahren, stimmen Sie unserem zu';

  @override
  String get login_termsOfService => 'Nutzungsbedingungen';

  @override
  String get login_privacyPolicy => 'Datenschutzerklärung';

  @override
  String get login_and => 'und';

  @override
  String get login_icp => '鲁ICP备2026019011号-2A';

  @override
  String get login_googleFailed =>
      'Google-Anmeldung fehlgeschlagen, bitte versuchen Sie es erneut';

  @override
  String get login_appleFailed =>
      'Apple-Anmeldung fehlgeschlagen, bitte versuchen Sie es erneut';

  @override
  String get analysis_scoreExcellent => 'Ausgezeichnet';

  @override
  String get analysis_scoreGood => 'Gut';

  @override
  String get analysis_scoreFair => 'Mittelmäßig';

  @override
  String get analysis_scorePoor => 'Beachten';

  @override
  String get analysis_processingLight => 'Wenig verarbeitet';

  @override
  String get analysis_processingMedium => 'Mäßig verarbeitet';

  @override
  String get analysis_processingHigh => 'Stark verarbeitet';

  @override
  String get analysis_processingUnknown => 'Unbekannt';

  @override
  String get analysis_ingredientHigh => 'Hohes Risiko';

  @override
  String get analysis_ingredientSafe => 'Unbedenklich';

  @override
  String get analysis_ingredientCaution => 'Vorsicht';

  @override
  String get analysis_ingredientAdditive => 'Zusatzstoff';

  @override
  String get analysis_ingredientNormal => 'Normal';

  @override
  String get analysis_unknownFood => 'Unbekanntes Lebensmittel';

  @override
  String get analysis_pendingModel => 'Ausstehendes Antwortmodell';

  @override
  String get analysis_processingLabel => 'Verarbeitung';

  @override
  String get analysis_resultTitle => 'Analyseergebnis';

  @override
  String get analysis_ingredientSection => 'Zutatenanalyse';

  @override
  String get analysis_fieldFunction => 'Funktion';

  @override
  String get analysis_fieldNutrition => 'Ernährung';

  @override
  String get analysis_fieldComplianceProcessing => 'Compliance/Verarbeitung';

  @override
  String get analysis_fieldRisk => 'Risiko';

  @override
  String get analysis_fieldAdvice => 'Hinweis';

  @override
  String get analysis_expandAll => 'Alle Zutaten anzeigen';

  @override
  String get analysis_collapseAll => 'Kollapsbestandteile';

  @override
  String analysis_itemsRemaining(Object count) {
    return '$count weitere versteckte Zutaten';
  }

  @override
  String get analysis_generatingDetails =>
      'Detaillierte Zutatenanalyse wird generiert, bitte warten Sie.';

  @override
  String get analysis_noDetails =>
      'Noch keine detaillierten Zutateninformationen.';

  @override
  String get analysis_detailFailed => 'Detaillierte Analyse gescheitert';

  @override
  String get analysis_detailGenerating => 'Ergänzende detaillierte Analyse';

  @override
  String get analysis_detailError =>
      'Detaillierter Ergebnisaktualisierungsfehler';

  @override
  String get analysis_detailFailedMessage =>
      'Das Modell lieferte keine brauchbaren strukturierten Ergebnisse.';

  @override
  String get analysis_detailGeneratingMessage =>
      'Vorläufige Ergebnisse liegen vor. Detaillierte Analysen werden ergänzt. Sie können manuell warten oder auffrischen.';

  @override
  String get analysis_detailErrorMessage =>
      'Die letzte Aktualisierung war erfolglos, aber die angezeigten Ergebnisse sind nicht betroffen. Versuchen Sie es später noch einmal.';

  @override
  String get analysis_generating => 'Erzeugung';

  @override
  String get analysis_refetch => 'Re-fetch Ergebnisse';

  @override
  String get analysis_refreshDetails => 'Details aktualisieren';

  @override
  String get analysis_extraInfo => 'Zusätzliche Informationen';

  @override
  String get analysis_extraDesc =>
      'Zusätzliche Schadensanalyse und Aktualisierungsstatus hier gezeigt.';

  @override
  String get analysis_disclaimer => 'Haftungsausschluss';

  @override
  String get analysis_disclaimerContent =>
      'Diese Analyse wird durch ein KI-Modell aus der Zutatenliste und öffentlichen Quellen generiert, es dient nur als Referenz und ist keine medizinische oder juristische Beratung.\nInformationen zu Lebensmittelzusatzstoffen GB 2760-2024 und öffentliche Quellen.\nDie Einhaltung der Vorschriften wird von den Aufsichtsbehörden und dem Produktlabel bestimmt.\nKonsultieren Sie einen Arzt oder Ernährungsberater für bestimmte gesundheitliche Bedenken.';

  @override
  String get analysis_reportClaimTitle => 'Analyse der Produktangaben';

  @override
  String get analysis_reportPollTitle => 'Abfragestatus';

  @override
  String get analysis_reportPollError => 'Letzter Aktualisierungsfehler';

  @override
  String get analysis_reportDetailTitle => 'Detaillierter Analysestatus';

  @override
  String get analysis_reportDetailError =>
      'Detaillierte Inhaltsstoffanalyse fehlgeschlagen';

  @override
  String get analysis_labelCompliance => 'Einhaltung der Vorschriften';

  @override
  String get analysis_labelProcessing => 'Verarbeitung';

  @override
  String get history_sourceImage => 'Bildscanner';

  @override
  String get history_sourceManual => 'Manuelle Eingabe';

  @override
  String get history_sourceDefault => 'Zutatenanalyse';

  @override
  String get history_all => 'alle';

  @override
  String get history_meals => 'Kalorien';

  @override
  String get history_adjusted => 'Portion angepasst';

  @override
  String get history_title => 'Analysegeschichte';

  @override
  String get history_description =>
      'Tippen Sie auf Details, ziehen Sie zum Aktualisieren oder wischen Sie nach links, um es zu löschen.';

  @override
  String history_metricTotal(Object count) {
    return 'Insgesamt $count';
  }

  @override
  String history_metricHealthy(Object count) {
    return 'Gesund $count';
  }

  @override
  String history_metricAttention(Object count) {
    return 'Achtung $count';
  }

  @override
  String get history_emptyTitle => 'Noch keine Analysehistorie';

  @override
  String get history_emptyDesc =>
      'Nehmen Sie eine Mahlzeit oder ein Zutatenfoto, um Ihr erstes Ergebnis zu speichern.';

  @override
  String get history_deleteTitle => 'Bestätigen Delete';

  @override
  String get history_deleteContent =>
      'Sind Sie sicher, dass Sie diesen Analysedatensatz löschen möchten?';

  @override
  String get history_delete => 'Löschen';

  @override
  String get history_deleteSuccess => 'Erfolgreich gelöscht';

  @override
  String get history_unnamedProduct => 'Unbenanntes Produkt';

  @override
  String history_ingredientCount(Object count) {
    return '$count Zutaten';
  }

  @override
  String get duel_loginPrompt => 'Für Duelle anmelden';

  @override
  String get duel_loginDesc =>
      'Sammle Karten, fordere andere Detektive heraus und sieh dir die Ergebnisse an.';

  @override
  String get camera_ocrUnavailable =>
      'Texterkennung ist nicht verfügbar. Versuchen Sie es später noch einmal oder geben Sie Zutaten manuell ein.';

  @override
  String get history_loginPrompt =>
      'Melden Sie sich an, um die Analysehistorie anzuzeigen';

  @override
  String get history_loginDesc =>
      'Melden Sie sich an, um Kalorien zu überprüfen, Portionen anzupassen und Inhaltsstoffanalysen erneut zu besuchen.';

  @override
  String get history_loginButton => 'Anmelden / Konto erstellen';

  @override
  String get history_syncing => 'Geschichte synchronisieren...';

  @override
  String history_previewIngredients(Object count) {
    return 'Entdeckte $count Zutaten. Tippen Sie auf, um eine detaillierte Analyse zu sehen.';
  }

  @override
  String get history_previewDefault =>
      'Sehen Sie sich die vollständige Zutatenanalyse und personalisierte Tipps an.';

  @override
  String get subscription_purchaseCancelled => 'Kauf storniert';

  @override
  String get subscription_purchaseFailed =>
      'Kauf fehlgeschlagen, bitte versuchen Sie es später noch einmal';

  @override
  String get subscription_purchaseError => 'Fehlgeschlagener Kauf';

  @override
  String get subscription_restoreSuccess => 'Käufe wiederhergestellt';

  @override
  String get subscription_restoreNotFound =>
      'Keine Käufe gefunden, um wiederherzustellen';

  @override
  String get subscription_restoreFailed =>
      'Wiederherstellung fehlgeschlagen, bitte versuchen Sie es später erneut';

  @override
  String get subscription_restoreError => 'Wiederherstellung fehlgeschlagen';

  @override
  String get subscription_planAnnual => 'Jährlich';

  @override
  String get subscription_planAnnualDesc =>
      'Unbegrenzte Fotoanalyse, Album-Upload und manuelle Eingabe für ein ganzes Jahr mit personalisierten Gesundheitstipps';

  @override
  String get subscription_planQuarterly => 'Vierteljährlich';

  @override
  String get subscription_planQuarterlyDesc =>
      'Unbegrenzte Fotoanalyse, Album-Upload und manuelle Eingabe für drei Monate';

  @override
  String get subscription_planMonthly => 'Monatlich';

  @override
  String get subscription_planMonthlyDesc =>
      'Unbegrenzte Fotoanalyse, Album-Upload und manuelle Eingabe';

  @override
  String get subscription_planDurationYear => '1 Jahr';

  @override
  String get subscription_planDurationQuarter => '3 Monate';

  @override
  String get subscription_planDurationMonth => '1 Monat';

  @override
  String get subscription_bestValue => 'Bester Wert';

  @override
  String get subscription_unitDay => 'Tag';

  @override
  String get subscription_unitWeek => 'Woche';

  @override
  String get subscription_unitMonth => 'Monat';

  @override
  String get subscription_unitYear => 'Jahr';

  @override
  String get subscription_trialPrefix => 'Kostenloses Verfahren';

  @override
  String get subscription_title => 'Upgrade auf Pro';

  @override
  String get subscription_loadError => 'Konnte keine Abonnementoptionen laden';

  @override
  String get subscription_retryHint =>
      'Bitte versuchen Sie es später noch einmal';

  @override
  String get subscription_infoTitle => 'Abonnement-Info';

  @override
  String get subscription_infoContent =>
      'Abonnieren Sie zum Entsperren: Fotoanalyse, Album-Upload-Analyse, manuelle Zutateneingabe.\nDie Zahlung wird Ihrem iTunes-Konto in Rechnung gestellt. Autoverlängerungen innerhalb von 24 Stunden vor Ablauf des aktuellen Zeitraums. Verwalten oder stornieren Sie die automatische Verlängerung in Ihren iTunes-Kontoeinstellungen.';

  @override
  String get subscription_termsOfService => 'Nutzungsbedingungen';

  @override
  String get subscription_privacyPolicy => 'Datenschutzerklärung';

  @override
  String get subscription_restorePurchases => 'Käufe wiederherstellen';

  @override
  String subscription_trialRenewal(Object price, Object trialInfo) {
    return '$trialInfo, dann erneuert um $price. Stornieren Sie jederzeit.';
  }

  @override
  String get subscription_subscribeNow => 'Jetzt abonnieren';

  @override
  String get profile_defaultUserName => 'Nutzer';

  @override
  String get profile_loggedInUser => 'Unterzeichnet';

  @override
  String get profile_emailBound => 'Geprüft';

  @override
  String get profile_supabaseAccount => 'Supabase-Konto';

  @override
  String get profile_healthProfileEnabled =>
      'Gesundheitsprofil aktiv. Die Analyse enthält personalisierte Tipps auf der Grundlage Ihrer Gesundheitsdaten.';

  @override
  String get profile_healthProfileDisabled =>
      'Vervollständigen Sie Ihr Gesundheitsprofil für eine genauere Beurteilung von Zucker, Salz und Zusatzstoffen für Ihre Bedürfnisse.';

  @override
  String get profile_editHealthInfo => 'Gesundheitsdaten bearbeiten';

  @override
  String get profile_addHealthInfo => 'Gesundheit Infos hinzufügen';

  @override
  String get profile_healthInfoTitle => 'Gesundheitsinformationen';

  @override
  String get profile_healthInfoSubtitle =>
      'Diese Daten wirken sich direkt auf Ernährungswarnungen und Risikowarnungen des Modells aus.';

  @override
  String get profile_statsTitle => 'Nutzungsstatistiken';

  @override
  String get profile_statsSubtitle =>
      'Basierend auf Analysedatensätzen, die mit diesem Konto synchronisiert wurden.';

  @override
  String get profile_analysisCount => 'Analysen';

  @override
  String get profile_healthyFood => 'Gesund';

  @override
  String get profile_attentionFood => 'Uhrzeit';

  @override
  String get profile_accountSection => 'Konto & Dienstleistungen';

  @override
  String get profile_accountSectionDesc =>
      'Verwalten Sie Ihr Konto, sehen Sie sich Leitfäden an und verstehen Sie die Datennutzung.';

  @override
  String get profile_helpDesc => 'Upload, Erkennung, Analyse und History Guide';

  @override
  String get profile_privacyPolicyDesc =>
      'Wie wir mit Gesundheitsdaten, Bildern und Analyseergebnissen umgehen';

  @override
  String get profile_icpRecord => 'ICP-Datensatz';

  @override
  String get profile_deleteAccountDesc =>
      'Konto und alle Analysehistorien dauerhaft löschen';

  @override
  String get profile_signOutDesc => 'Abmelden und als Gast fortfahren';

  @override
  String get profile_pro => 'Ingredient Detective Pro';

  @override
  String get profile_upgradePro => 'Upgrade auf Pro';

  @override
  String get profile_proActive => 'Aktiv';

  @override
  String get profile_proInactive => 'inaktiv';

  @override
  String get profile_proEnabledDesc =>
      'Aktiv — Bild-Upload und Textanalyse freigeschaltet';

  @override
  String get profile_proDisabledDesc =>
      'Inaktiv - Abonnieren Sie die Entsperrkamera, Galerie und manuelle Eingabeanalyse';

  @override
  String get profile_checkingStatus => 'Prüfung des Abonnementstatus...';

  @override
  String get profile_signOutTitle => 'Abmelden';

  @override
  String get profile_signOutContent =>
      'Um deinen Verlauf zu sehen, musst du dich wieder anmelden. Abmelden?';

  @override
  String get profile_cancel => 'Abbrechen';

  @override
  String get profile_signOutConfirm => 'Abmelden';

  @override
  String get profile_deleteAccountTitle => 'Konto löschen';

  @override
  String get profile_deleteAccountContent =>
      'Ihr Konto, alle Analysehistorien und Gesundheitsinformationen werden dauerhaft gelöscht und können nicht wiederhergestellt werden.';

  @override
  String get profile_deleteAccountConfirm => 'Konto löschen';

  @override
  String get profile_finalConfirmTitle => 'Endgültige Bestätigung';

  @override
  String get profile_finalConfirmContent =>
      'Diese Aktion ist irreversibel.Die Bestätigung wird Ihr Konto und alle Daten sofort löschen.';

  @override
  String get profile_thinkAgain => 'Denken Sie noch einmal nach';

  @override
  String get profile_accountDeleted => 'Konto gelöscht';

  @override
  String get profile_deleteFailed => 'Löschen fehlgeschlagen:';

  @override
  String get profile_healthDialogTitle =>
      'Persönliche & Gesundheitsinformationen';

  @override
  String get profile_nickname => 'Spitzname';

  @override
  String get profile_gender => 'Geschlecht';

  @override
  String get profile_height => 'Höhe (cm)';

  @override
  String get profile_weight => 'Gewicht (kg)';

  @override
  String get profile_healthHistory => 'Gesundheitsgeschichte';

  @override
  String get profile_healthHistoryHint =>
      'Bluthochdruck, Glukoseunverträglichkeit, Nierenerkrankung (fakultativ)';

  @override
  String get profile_healthNote =>
      'Die Analyse verwendet diese Daten für personalisierte Tipps, wie z. B. Warnhinweise für zuckerreiche oder salzreiche Inhaltsstoffe.';

  @override
  String get profile_healthConsent =>
      'Ich bin damit einverstanden, dass die obigen Gesundheitsdaten ausschließlich für diese Analyse an einen externen KI-Dienst gesendet werden.';

  @override
  String get profile_healthConsentRequired =>
      'Bitte lesen und stimmen Sie zuerst dem Gesundheitsdatenhinweis zu.';

  @override
  String get profile_save => 'Speichern';

  @override
  String get profile_ok => 'OK';

  @override
  String get profile_male => 'Männlich';

  @override
  String get profile_female => 'Weiblich';

  @override
  String get profile_otherGender => 'Divers';

  @override
  String get profile_noDisclose => 'Keine Angabe';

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
    return 'Geschichte: $v';
  }

  @override
  String get profile_noHealthData =>
      'Fügen Sie Gesundheitsinformationen für personalisierte Ernährungswarnungen in Ihren Analyseergebnissen hinzu.';

  @override
  String get profile_helpTitle => 'Hilfe';

  @override
  String get profile_helpStep1 =>
      '1. Laden Sie ein Bild der Lebensmittelverpackung hoch oder geben Sie auf der Analyseseite manuell Zutaten ein.';

  @override
  String get profile_helpStep2 =>
      '2. Das System extrahiert Inhaltsstofftext, dann führt das Modell eine Einzelpunktanalyse durch.';

  @override
  String get profile_helpStep3 =>
      '3. Wenn Sie Gesundheitsinformationen hinzugefügt haben, werden die Ergebnisse personalisierte Ernährungswarnungen enthalten.';

  @override
  String get profile_helpStep4 =>
      '4. Jede Analyse wird automatisch in die Historie Ihres Kontos gespeichert.';

  @override
  String get profile_loginPromptTitle => 'Melden Sie sich für Full Features an';

  @override
  String get profile_loginPromptDesc =>
      'Melden Sie sich an, um den Analyseverlauf anzuzeigen, Ihr Gesundheitsprofil zu verwalten und personalisierte Ernährungswarnungen zu erhalten.';

  @override
  String get profile_loginButton => 'Anmelden / Konto erstellen';

  @override
  String get ocr_review_title => 'Inhaltsstoffe überprüfen';

  @override
  String ocr_review_description(Object count) {
    return 'Unten sehen Sie das OCR-Ergebnis. Sie können Inhalte bearbeiten oder hinzufügen, bevor Sie mit der Analyse beginnen.\nOCR identifizierte $count Zutaten.';
  }

  @override
  String get ocr_review_enterContent =>
      'Bitte geben Sie Inhaltsstoffinhalte ein';

  @override
  String get ocr_review_productName => 'Produktbezeichnung (fakultativ)';

  @override
  String get ocr_review_productNameHint => 'z. B. Aroma-Joghurt';

  @override
  String get ocr_review_ingredients => 'Zutaten';

  @override
  String get ocr_review_ingredientsHint =>
      'z. B. Weizenmehl, Zucker, Pflanzenöl, Salz, Aromastoffe';

  @override
  String get ocr_review_delimiterHint =>
      'Tipp: Separate Zutaten mit Kommas, Semikolons oder Linienumbrüchen. Nährwertinformationen (Protein, Fett usw.) können auch für eine vollständigere Analyse aufbewahrt werden.';

  @override
  String get ocr_review_proOnly => 'Nur Pro Mitglieder';

  @override
  String get ocr_review_later => 'Später';

  @override
  String get ocr_review_upgradePro => 'Upgrade auf Pro';

  @override
  String get ocr_review_back => 'Zurück';

  @override
  String get ocr_review_analyzing => 'Analysieren...';

  @override
  String get ocr_review_startAnalysis => 'Analyse starten';

  @override
  String get ocr_review_analysisFailed => 'Analyse fehlgeschlagen:';

  @override
  String get login_forgotPasswordUnavailable =>
      'Self-Service Passwort Reset ist noch nicht verfügbar. Bitte kontaktieren Sie support@ingredient-detective.com von Ihrer registrierten E-Mail.';

  @override
  String get common_ok => 'OK';

  @override
  String get common_close => 'Schließen';

  @override
  String get common_view => 'Ansehen';

  @override
  String get common_remove => 'Entfernen';

  @override
  String get common_undo => 'Rückgängig';

  @override
  String get common_failed => 'Bitte versuchen Sie es später noch einmal.';

  @override
  String get common_loadFailed =>
      'Konnte nicht laden. Bitte versuchen Sie es noch einmal.';

  @override
  String get home_feedback => 'Feedback';

  @override
  String get home_duels => 'Duelle';

  @override
  String get home_duelTitle => 'Detektivduelle';

  @override
  String get camera_unavailable => 'Keine Kamera verfügbar.';

  @override
  String get camera_initFailure => 'Die Kamera konnte nicht starten.';

  @override
  String get camera_takeFailure => 'Ich konnte kein Foto machen.';

  @override
  String get camera_pickFailure => 'Ich konnte das Foto nicht auswählen.';

  @override
  String get camera_frameMeal => 'Passen Sie die ganze Mahlzeit in den Rahmen.';

  @override
  String get camera_frameLabel =>
      'Passen Sie die vollständige Zutatenliste in den Frame.';

  @override
  String get camera_capture => 'Machen Sie ein Foto';

  @override
  String get camera_angle =>
      'Fotografieren Sie die gesamte Platte von oben in einem Winkel bei gutem Licht.';

  @override
  String get camera_center =>
      'Zentrieren Sie die Zutatenliste und halten Sie den gesamten Text im Fokus.';

  @override
  String get camera_switch => 'Kamera wechseln';

  @override
  String get camera_quotaLoading => 'Tägliches Limit überprüfen...';

  @override
  String get camera_quick => 'Schnellanalyse';

  @override
  String get camera_meal => 'Kalorien';

  @override
  String get camera_label => 'Zutaten';

  @override
  String get camera_question => 'Wie viele Kalorien?';

  @override
  String get camera_selectLabel => 'Foto der Zutatenliste wählen';

  @override
  String get camera_nutrients =>
      'Fotografiere den ganzen Teller, um Kalorien, Eiweiß, Fett und Kohlenhydrate zu schätzen.';

  @override
  String get camera_clearLabel =>
      'Wählen Sie ein klares Bild der gesamten Zutatenliste.';

  @override
  String get camera_selectPhoto => 'Foto wählen';

  @override
  String get camera_takeMeal => 'Essen fotografieren';

  @override
  String get camera_mealCost =>
      'Bei erfolgreicher Erkennung wird eine Analyse abgezogen.';

  @override
  String get camera_cardRule =>
      'Duellkarten können nur aus Fotoanalysen erstellt werden.';

  @override
  String get meal_breakfast => 'Frühstück';

  @override
  String get meal_lunch => 'Mittagessen';

  @override
  String get meal_dinner => 'Abendessen';

  @override
  String get meal_snack => 'Snack';

  @override
  String get meal_energy => 'Kalorien';

  @override
  String get meal_carbs => 'Kohlenhydrate';

  @override
  String get meal_fat => 'Fett';

  @override
  String get meal_protein => 'Eiweiß';

  @override
  String get meal_grams => 'g';

  @override
  String get meal_kcal => 'kcal';

  @override
  String get meal_unchanged =>
      'Etwa das gleiche wie die ursprüngliche Mahlzeit';

  @override
  String meal_more(Object amount) {
    return '$amount mehr als ursprünglich';
  }

  @override
  String meal_less(Object amount) {
    return '$amount weniger als ursprünglich';
  }

  @override
  String get meal_recheck => 'Überprüfen Sie die Essens- und Portionsgrößen.';

  @override
  String meal_tip(Object food, Object nutrient) {
    return 'Um den Wert für $nutrient anzupassen, beginne mit der größten Quelle, $food.';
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
  String get meal_editTime => 'Essenszeit ändern';

  @override
  String get meal_future => 'Essenszeit kann nicht in der Zukunft sein.';

  @override
  String get meal_timeAuto =>
      'Wenn Sie die Zeit ändern, wird der Mahlzeitentyp aktualisiert. Sie können ihn trotzdem manuell auswählen.';

  @override
  String get meal_time => 'Essenszeit';

  @override
  String get meal_prev => 'Vortag';

  @override
  String get meal_next => 'Nächster Tag';

  @override
  String meal_today(Object count) {
    return 'Heute · Erfasste Mahlzeiten: $count';
  }

  @override
  String meal_day(Object count) {
    return 'Tagesbilanz · Mahlzeiten: $count';
  }

  @override
  String meal_estimate(Object value) {
    return '≈ $value kcal';
  }

  @override
  String meal_range(Object range) {
    return 'Geschätzter Bereich: $range kcal';
  }

  @override
  String get meal_selectionTime =>
      'Fotozeit nicht verfügbar. Mit der Auswahlzeit.';

  @override
  String get meal_photoTime =>
      'Mit der Zeit, in der das Foto aufgenommen wurde.';

  @override
  String get meal_badPhoto =>
      'Kann das Foto nicht lesen. Wählen Sie ein JPEG- oder PNG-Bild aus.';

  @override
  String get meal_noFood =>
      'Keine Nahrung entdeckt. Probieren Sie ein klareres Mahlzeit Foto.';

  @override
  String get meal_quota =>
      'Tägliches Limit erreicht. Versuchen Sie es morgen oder tauschen Sie Punkte für weitere Analysen ein.';

  @override
  String get meal_invalid =>
      'Keine zuverlässige Schätzung. Versuchen Sie, ein Foto aus einem anderen Blickwinkel zu machen.';

  @override
  String get meal_failed =>
      'Schätzung nicht verfügbar. Überprüfen Sie Ihre Verbindung und versuchen Sie es erneut.';

  @override
  String get meal_confirm => 'Foto der Mahlzeit bestätigen';

  @override
  String get meal_title => 'Kalorienschätzung';

  @override
  String get meal_review => 'Kalorien dieser Mahlzeit schätzen';

  @override
  String get meal_uploadNotice =>
      'Nach der Bestätigung werden das Foto und die von dir freigegebenen Gesundheitsdaten an Qwen gesendet. Unser Server speichert die Schätzung, aber nicht das Foto. Vermeide Fotos mit persönlichen Daten.';

  @override
  String get meal_cost =>
      'Bei erfolgreicher Erkennung wird eine Analyse abgezogen.';

  @override
  String get meal_busy => 'Lebensmittel werden erkannt…';

  @override
  String get meal_send => 'Hochladen und schätzen';

  @override
  String get meal_again => 'Neu schätzen';

  @override
  String get meal_reselect => 'Anderes Foto wählen';

  @override
  String get meal_weight => 'Verzehrte Menge';

  @override
  String get meal_weightHint => '0.1–10000 g';

  @override
  String get meal_unsaved => 'Ungespeicherte Änderungen';

  @override
  String get meal_discard => 'Verwerfen';

  @override
  String meal_saved(Object date, Object type) {
    return '✓ $date · $type';
  }

  @override
  String get meal_advice => 'Ernährungstipps';

  @override
  String get meal_include => 'Zur Tagesbilanz zählen';

  @override
  String get meal_includeHint =>
      'Zählen Sie Kalorien und Nährstoffe mit aktuellen Portionen.';

  @override
  String get meal_excludeHint =>
      'Speichern Sie die Schätzung, ohne sie zu den Gesamtwerten hinzuzufügen.';

  @override
  String get meal_scale =>
      'Skalieren Sie die verbleibenden Lebensmittel aus ihren ursprünglichen Portionen';

  @override
  String get meal_half => 'Halb';

  @override
  String get meal_one => 'Einfach';

  @override
  String get meal_two => 'Doppelt';

  @override
  String get meal_items => 'Lebensmittel';

  @override
  String get meal_edit =>
      'Tippe auf ein Lebensmittel, um sein Gewicht zu ändern.';

  @override
  String get meal_autoSave =>
      'Tippe auf ein Lebensmittel, um sein Gewicht zu ändern. Änderungen werden automatisch gespeichert und verbrauchen keine weitere Analyse.';

  @override
  String get meal_saveFailed =>
      'Speichern fehlgeschlagen. Tippe zum Wiederholen.';

  @override
  String get meal_restore => 'Mahlzeit zurücksetzen';

  @override
  String get meal_editWeight => 'Gewicht ändern';

  @override
  String meal_removed(Object food) {
    return 'Entfernt $food';
  }

  @override
  String get meal_disclaimer =>
      'Auf Fotos können keine exakten Portionen, Öl oder Saucen gezeigt werden. Kalorien und Nährstoffe sind Schätzungen, kein medizinischer Rat.';

  @override
  String get meal_back => 'Zum Verlauf';

  @override
  String get meal_new => 'Weitere Mahlzeit';

  @override
  String get history_today => 'Heute';

  @override
  String get history_daily => 'Tagesansicht';

  @override
  String get history_recent => 'Zuletzt';

  @override
  String get history_excluded => 'Ausgenommen vom Ansaugen';

  @override
  String history_counted(Object value) {
    return '✓ ≈ $value kcal';
  }

  @override
  String history_moved(Object date) {
    return 'Umzug ins Jahr $date';
  }

  @override
  String get history_emptyDay => 'Keine Matching Records für diesen Tag';

  @override
  String get duel_alreadyMinted => 'Diese Analyse hat bereits eine Karte.';

  @override
  String get duel_unverifiedError =>
      'Karten aus manuellen Einträgen können nicht aufgelistet werden.';

  @override
  String get duel_full =>
      'Keine freien Slots: Eine Karte abheben oder Punkte für einen Slot einlösen.';

  @override
  String get duel_alreadyListed => 'Diese Karte ist bereits auf dem Markt.';

  @override
  String get duel_usedError => 'Diese Karte hat bereits gekämpft.';

  @override
  String get duel_defendedError =>
      'Diese Karte wurde bereits angefochten und kann nicht erneut aufgeführt werden.';

  @override
  String get duel_limit =>
      'Keine Duelle mehr für heute. Versuche es morgen oder löse Punkte ein.';

  @override
  String get duel_own => 'Sie können Ihre eigene Karte nicht anfechten.';

  @override
  String get duel_insufficient => 'Nicht genug Punkte';

  @override
  String get duel_maxError => 'Maximaler erreichter Wert.';

  @override
  String get duel_closed =>
      'Listing geschlossen. Versuchen Sie eine andere Karte.';

  @override
  String get duel_missing => 'Für diese Karte sind keine Zutaten verfügbar.';

  @override
  String get duel_points => 'Detektivpunkte';

  @override
  String duel_record(Object draws, Object losses, Object wins) {
    return 'Sieg $wins · Niederlage $losses · Remis $draws';
  }

  @override
  String get duel_redeem => 'Einlösen';

  @override
  String get duel_analyses => 'Analysen heute';

  @override
  String get duel_today => 'Duelle heute';

  @override
  String get duel_slots => 'Marktplätze';

  @override
  String get duel_cards => 'Meine Karten';

  @override
  String get duel_market => 'Markt';

  @override
  String get duel_reports => 'Ergebnisse';

  @override
  String get duel_empty => 'Noch keine Karten';

  @override
  String get duel_emptyHint =>
      'Foto der Zutatenliste wählen › Analyse starten › Erstellen';

  @override
  String get duel_listed => 'Angeboten';

  @override
  String get duel_unverified => 'Nur Sammlung';

  @override
  String get duel_challenged => 'Bereits herausgefordert';

  @override
  String get duel_list => 'Anbieten';

  @override
  String get duel_listings => 'Meine Angebote';

  @override
  String get duel_keep => 'Ein gewinnender Verteidiger bleibt auf dem Markt.';

  @override
  String get duel_flipHint =>
      'Vor dem Aufdecken sind nur die Kartenrückseiten zu sehen.';

  @override
  String get duel_marketEmpty => 'Keine Karten verfügbar';

  @override
  String get duel_wait =>
      'Listen Sie eine Karte auf und warten Sie, bis andere Detektive Sie herausfordern.';

  @override
  String duel_challenges(Object count) {
    return 'Herausforderungen: $count';
  }

  @override
  String duel_counts(Object additives, Object ingredients) {
    return 'Zutaten $ingredients · Zusätze $additives';
  }

  @override
  String get duel_yours => 'Ihre Auflistung';

  @override
  String get duel_withdraw => 'Zurückziehen';

  @override
  String get duel_challenge => 'Fordern';

  @override
  String get duel_noResults => 'Noch keine Ergebnisse';

  @override
  String get duel_start =>
      'Wählen Sie eine Karte vom Markt, vergleichen Sie Gesundheit oder Schaden und drehen Sie um, um das Ergebnis zu sehen.';

  @override
  String get duel_drawShort => 'Remis';

  @override
  String get duel_win => 'Sieg';

  @override
  String get duel_loss => 'Niederlage';

  @override
  String get duel_attacked => 'Mein Angriff';

  @override
  String get duel_defended => 'Meine Abwehr';

  @override
  String get duel_health => 'Gesundheit';

  @override
  String get duel_harm => 'Schaden';

  @override
  String duel_earned(Object points) {
    return '+$points Punkte';
  }

  @override
  String get duel_listQuestion => 'Auf dem Markt anbieten?';

  @override
  String duel_listConfirm(Object card) {
    return '$card verdeckt anbieten. Bei einem Sieg bleibt sie, bei Niederlage oder Gleichstand wird sie entfernt. Maximal 3 Duelle.';
  }

  @override
  String get duel_publish => 'Anbieten';

  @override
  String get duel_waiting => 'Aufgelistet und auf eine Challenge warten.';

  @override
  String get duel_listFailed =>
      'Konnte die Karte nicht auflisten. Versuchen Sie es noch einmal.';

  @override
  String get duel_withdrawn => 'Auflistung zurückgezogen.';

  @override
  String get duel_withdrawFailed => 'Konnte die Karte nicht abheben.';

  @override
  String get duel_noVerified =>
      'Keine verifizierten Karten zum Spielen verfügbar.';

  @override
  String get duel_failed =>
      'Die Herausforderung ist fehlgeschlagen. Versuchen Sie es noch einmal.';

  @override
  String get duel_flip => 'Kartenduell';

  @override
  String get duel_opponent => 'Gegner';

  @override
  String get duel_select => 'Karte wählen';

  @override
  String get duel_dimension => 'Wertung wählen';

  @override
  String get duel_healthMode => 'Gesundheit';

  @override
  String get duel_harmMode => 'Schaden';

  @override
  String get duel_higherHealth => 'Höherer Gesundheitswert gewinnt';

  @override
  String get duel_higherHarm => 'Höherer Schadenswert gewinnt';

  @override
  String get duel_mine => 'Mein Wert';

  @override
  String get duel_play => 'Aufdecken · 1 Duell';

  @override
  String get duel_rules =>
      'Die gegnerische Karte bleibt bis zur Entscheidung des Servers verdeckt. Jede Karte kann einmal angreifen. Bei erfolgreicher Verteidigung bleibt sie auf dem Markt.';

  @override
  String get duel_draw => 'Remis';

  @override
  String get duel_attackWin => 'Angriff gewonnen';

  @override
  String get duel_defenseWin => 'Erfolgreich verteidigt';

  @override
  String get duel_attackLoss => 'Angriff verloren';

  @override
  String get duel_defenseLoss => 'Verteidigung verloren';

  @override
  String get duel_youAttack => 'Dein Angriff';

  @override
  String get duel_theyAttack => 'Ihre Attacke';

  @override
  String get duel_youDefend => 'Deine Verteidigung';

  @override
  String get duel_theyDefend => 'Ihre Verteidigung';

  @override
  String get duel_fixed =>
      'Die Werte werden beim Erstellen der Karten festgelegt. Der Server entscheidet über das Ergebnis.';

  @override
  String duel_redeemTitle(Object item) {
    return '$item einlösen?';
  }

  @override
  String duel_price(Object cost) {
    return '$cost Punkte';
  }

  @override
  String get duel_accept => 'Einlösen bestätigen';

  @override
  String duel_redeemed(Object item) {
    return 'Eingelöst · $item';
  }

  @override
  String get duel_redeemFailed =>
      'Der Austausch ist fehlgeschlagen. Versuchen Sie es noch einmal.';

  @override
  String get duel_earnMore => 'Gewinne weitere Duelle, um Punkte zu sammeln.';

  @override
  String get duel_expires =>
      'Verdiene Punkte in Duellen. Eingelöste Extras gelten bis zum Tagesende.';

  @override
  String get duel_max => 'Höchstwert';

  @override
  String get duel_pending => 'Wird eingelöst…';

  @override
  String get duel_ingredientCount => 'Zutaten';

  @override
  String get duel_additives => 'Zusätze';

  @override
  String get duel_highRisk => 'Hohes Risiko';

  @override
  String get duel_caution => 'Vorsicht';

  @override
  String get duel_verification => 'Überprüfung';

  @override
  String get duel_verified => 'Geprüft';

  @override
  String get duel_collection => 'Nur Sammlung';

  @override
  String get duel_attack => 'Angriff';

  @override
  String get duel_used => 'Benutzt';

  @override
  String get duel_available => '1 Einsatz';

  @override
  String get duel_defense => 'Verteidigung';

  @override
  String get duel_canList => 'Kann einmal aufgeführt werden';

  @override
  String get duel_ingredients => 'Vollständige Zutatenliste';

  @override
  String duel_frozen(Object version) {
    return 'Die Kartenergebnisse werden bei der Erstellung festgelegt (Version $version). Neue Regeln ändern diese Karte nicht.';
  }

  @override
  String get duel_legendary => 'Legendär';

  @override
  String get duel_epic => 'Episch';

  @override
  String get duel_rare => 'Selten';

  @override
  String get duel_common => 'Gewöhnlich';

  @override
  String get duel_detective => 'Detektiv';

  @override
  String get duel_reset => 'Wird morgen zurückgesetzt';

  @override
  String get duel_simple => 'Sehr wenige Zutaten';

  @override
  String get duel_clean => 'Keine auffälligen Risiken';

  @override
  String get duel_reveal => 'Flip, um die Partituren zu enthüllen.';

  @override
  String get duel_created => 'Zur Sammlung hinzugefügt · Duelle › Meine Karten';

  @override
  String get duel_manual =>
      'Verwenden Sie ein Foto anstelle von manuellen Eingaben, um eine Karte zu erstellen.';

  @override
  String get duel_noData =>
      'Für diese Analyse stehen keine Inhaltsstoffe zur Verfügung.';

  @override
  String get duel_mintFailed =>
      'Ich konnte die Karte nicht erstellen. Versuchen Sie es noch einmal.';

  @override
  String get duel_manualHint =>
      'Manuelle Eingaben können nicht zu Karten werden. Analysieren Sie ein Foto und erstellen Sie eine Karte am Ende der Ergebnisse.';

  @override
  String get duel_added => 'Zur Sammlung hinzugefügt';

  @override
  String get duel_create => 'Aus dieser Analyse eine Karte erstellen';

  @override
  String get duel_listHint => 'Duelle › Meine Karten › Anbieten';

  @override
  String get duel_canTrade => 'Duelle › Anbieten';

  @override
  String get duel_cardHint =>
      'Die Karte behält diese Punktzahl. Nur Hinweise auf der Rückseite sind auf dem Markt sichtbar.';

  @override
  String get duel_mint => 'Erstellen';

  @override
  String get auth_invalid => 'Falsche E-Mail oder Passwort.';

  @override
  String get auth_registered =>
      'E-Mail bereits registriert. Melden Sie sich stattdessen an.';

  @override
  String get auth_unavailable =>
      'Service nicht verfügbar. Versuchen Sie es später noch einmal.';

  @override
  String get profile_version => 'Aktuelle Fassung';

  @override
  String get profile_update => 'Überprüfen Sie auf Updates';

  @override
  String get profile_appStore => 'Aktualisieren Sie die App aus dem App Store.';

  @override
  String get profile_upToDate => 'Ihre App ist auf dem neuesten Stand.';

  @override
  String get profile_checking => 'Nach Updates suchen...';

  @override
  String get update_downloadError => 'Download fehlgeschlagen';

  @override
  String get update_browser =>
      'Öffnen Sie stattdessen die Download-Seite in Ihrem Browser.';

  @override
  String get update_retry =>
      'Download fehlgeschlagen. Überprüfen Sie Ihre Verbindung und versuchen Sie es erneut.';

  @override
  String get update_open => 'Offene Downloadseite';

  @override
  String get update_permission => 'Installationsgenehmigung erforderlich';

  @override
  String get update_installHelp =>
      'Lassen Sie diese App Updates in den Systemeinstellungen installieren und versuchen Sie es erneut.';

  @override
  String get update_busy => 'Download Update';

  @override
  String get update_available => 'Update verfügbar';

  @override
  String get update_changes =>
      'Dieses Update enthält Verbesserungen und Bugfixes.';

  @override
  String get update_distributor =>
      'Dieses Update von Pgyer ersetzt die aktuelle Version und behält Ihren Analyseverlauf.';

  @override
  String get update_now => 'Update jetzt';

  @override
  String get permission_camera => 'Kamerazugriff erforderlich';

  @override
  String get permission_photos => 'Fotozugang erforderlich';

  @override
  String get permission_cameraPurpose =>
      'Fotografiere Mahlzeiten oder Zutatenlisten mit der Kamera, um sie zu analysieren.';

  @override
  String get permission_photosPurpose =>
      'Wähle Fotos von Mahlzeiten oder Zutatenlisten zur Analyse aus.';

  @override
  String get permission_hint =>
      'Erlauben Sie den Zugriff auf diese App in Ihren Geräteeinstellungen, kehren Sie dann zurück und versuchen Sie es erneut.';

  @override
  String get permission_closeApp => 'App schließen';
}
