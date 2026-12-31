// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get common_cancel => 'Annuleren';

  @override
  String get common_confirm => 'Bevestigen';

  @override
  String get common_back => 'Terug';

  @override
  String get common_save => 'Opslaan';

  @override
  String get common_loading => 'Laden..';

  @override
  String get common_error => 'Er is iets misgegaan.';

  @override
  String get common_retry => 'Opnieuw';

  @override
  String get home_title => 'Ingredient Detective';

  @override
  String get home_scanButton => 'Scannen';

  @override
  String get home_inputButton => 'Zelf invoeren';

  @override
  String get profile_language => 'Taal';

  @override
  String get profile_signOut => 'Uitloggen';

  @override
  String get profile_healthProfile => 'Gezondheidsprofiel';

  @override
  String get profile_editProfile => 'Gezondheidsgegevens bewerken';

  @override
  String get profile_subscription => 'Abonnement';

  @override
  String get profile_help => 'Help';

  @override
  String get profile_privacyPolicy => 'Privacybeleid';

  @override
  String get profile_deleteAccount => 'Account verwijderen';

  @override
  String get analysis_score => 'Gezondheidsscore';

  @override
  String get analysis_compliance => 'Labelcontrole';

  @override
  String get analysis_complianceNoObviousIssue =>
      'Geen voor de hand liggende problemen gevonden';

  @override
  String get analysis_complianceCheckLabel => 'Controleer het label';

  @override
  String get analysis_complianceInsufficient => 'Niet genoeg informatie';

  @override
  String get analysis_scoreBasis => 'Score uitgelegd';

  @override
  String get analysis_scoreBasisHighRiskAdditive =>
      'Toevoegingsmiddelen met een hoog risico';

  @override
  String get analysis_scoreBasisCautionAdditive =>
      'Additieven om naar te kijken';

  @override
  String get analysis_scoreBasisAdditiveCount => 'Veel additieven';

  @override
  String get analysis_scoreBasisSugarFirst =>
      'Suiker in de eerste drie ingrediënten';

  @override
  String get analysis_scoreBasisSaltFirst =>
      'Zout/natrium in de eerste drie bestanddelen';

  @override
  String get analysis_scoreBasisFatFirst =>
      'Olie/vet in de eerste drie ingrediënten';

  @override
  String get analysis_scoreBasisUltraProcessed =>
      'Bevat aroma’s, kleurstoffen en verdikkingsmiddelen';

  @override
  String get analysis_scoreBasisProcessingHigh => 'Zeer goed verwerkt';

  @override
  String get analysis_basisVerified => 'Grondslag';

  @override
  String get analysis_basisUnverified => 'Modeloordeel';

  @override
  String get analysis_streamWaitingHeader => 'De ingrediëntenlijst lezen...';

  @override
  String get analysis_streamGenerating =>
      'Een voor een de ingrediënten analyseren...';

  @override
  String analysis_quotaRemaining(Object count) {
    return 'Vandaag zijn er nog $count analyses over';
  }

  @override
  String get analysis_quotaExceeded =>
      'Dagelijkse limiet bereikt. Probeer het morgen opnieuw.';

  @override
  String get analysis_rateLimited =>
      'Te veel verzoeken. Probeer het binnenkort opnieuw.';

  @override
  String get analysis_cachedHint =>
      'Deze lijst van ingrediënten is eerder geanalyseerd; resultaten worden hergebruikt';

  @override
  String get analysis_retry => 'Opnieuw';

  @override
  String get analysis_errorGeneric =>
      'Analyse mislukt. Probeer het later opnieuw.';

  @override
  String get analysis_errorTimeout =>
      'Analyse is uitgeschakeld, probeer het opnieuw.';

  @override
  String get analysis_errorOutput =>
      'Het model gaf een onverwacht resultaat terug. Probeer het opnieuw.';

  @override
  String get analysis_errorNoIngredients =>
      'Er werden geen ingrediënten gevonden. Neem de foto of voer ze handmatig in.';

  @override
  String get analysis_errorImageTooLarge =>
      'De afbeelding is te groot of niet ondersteund. Comprimeer het en probeer het opnieuw.';

  @override
  String get analysis_warnings => 'Waarschuwingen';

  @override
  String get analysis_overallAssessment => 'Algemene evaluatie';

  @override
  String get analysis_personalizedAdvice => 'Advies voor u';

  @override
  String get analysis_streamAdvice => 'Voorbereiden van dieetadvies...';

  @override
  String get analysis_recommendations => 'Aanbevelingen';

  @override
  String get analysis_ingredients => 'Ingredienten';

  @override
  String get analysis_processing => 'Verwerkingsniveau';

  @override
  String get error_sessionExpired => 'Sessie verlopen. Meld u opnieuw aan.';

  @override
  String get error_ocrFailed => 'OCR-herkenning mislukt';

  @override
  String get error_analysisFailed => 'Analyse mislukt';

  @override
  String get error_networkError => 'Netwerkfout. Controleer uw verbinding.';

  @override
  String get error_unknown => 'Er is een onbekende fout opgetreden';

  @override
  String get error_unauthorized => 'U heeft geen toestemming voor deze actie';

  @override
  String get error_fetchHistoryFailed => 'Laden van geschiedenis is mislukt';

  @override
  String get error_deleteFailed => 'Verwijderen is mislukt';

  @override
  String get error_accountDeleteFailed => 'Verwijderen van rekening is mislukt';

  @override
  String get error_subscriptionFailed =>
      'Ophalen van abonnementsstatus mislukt';

  @override
  String get error_syncSubscriptionFailed =>
      'Synchroniseren van abonnementsstatus is mislukt';

  @override
  String get error_notConfigured => 'Backend API is niet geconfigureerd';

  @override
  String get error_analysisResultFailed =>
      'Kon analyseresultaat niet verkrijgen';

  @override
  String get home_startAnalysis => 'Analyse starten';

  @override
  String get home_history => 'Geschiedenis';

  @override
  String get home_profile => 'Profiel';

  @override
  String get home_tagline => 'Scan ingrediënten, krijg gezondheidsinzichten';

  @override
  String get home_permissionTest => 'Toestemmingstest';

  @override
  String get home_analysisTab => 'Scannen';

  @override
  String get home_historyTab => 'Geschiedenis';

  @override
  String get guest_trial =>
      'Probeer als gast één gratis analyse. Het resultaat wordt niet opgeslagen.';

  @override
  String get guest_mealUpload =>
      'Na bevestiging gaat de foto van je maaltijd naar Qwen. Vermijd foto’s met persoonsgegevens.';

  @override
  String get camera_loginPrompt =>
      'Gratis analyse gebruikt. Log in om verder te gaan.';

  @override
  String get camera_loginRegister => 'Inloggen / Account maken';

  @override
  String get camera_proExclusive => 'Exclusief voor Pro';

  @override
  String get camera_proDescription =>
      'Ingrediënt analyse is een Pro-functie, inclusief fotoscan, album upload, en handmatige input. U kunt nog steeds gebruik maken van geschiedenis, profiel, en andere functies.';

  @override
  String get camera_later => 'Later';

  @override
  String get camera_upgradePro => 'Upgraden naar Pro';

  @override
  String get camera_cropTitle => 'Kies het gebied van het ingrediënt';

  @override
  String get camera_confirm => 'Bevestigen';

  @override
  String get camera_ocrFailedMessage =>
      'Kon ingrediënttekst niet uit deze afbeelding halen. Probeer een duidelijkere foto van de ingrediëntenlijst, of voer ingrediënten handmatig in.';

  @override
  String get camera_ocrError => 'OCR-herkenning mislukt';

  @override
  String get camera_manualInputError => 'Voer ten minste één ingrediënt in';

  @override
  String get camera_manualInputTitle => 'Handmatige Ingrediënteninvoer';

  @override
  String get camera_imagePrefix => 'Afbeelding:';

  @override
  String get camera_productName => 'Naam van het product (facultatief)';

  @override
  String get camera_ingredientsLabel => 'Ingrediënten';

  @override
  String get camera_ingredientsHint =>
      'bv. meel, suiker, plantaardige olie, zout, smaakstoffen';

  @override
  String get camera_continueAnalysis => 'Analyse voortzetten';

  @override
  String get camera_error => 'Fout';

  @override
  String get camera_preparing => 'Analyse voorbereiden';

  @override
  String get camera_whatYouGet => 'Wat krijg je?';

  @override
  String get camera_healthScoreTitle => 'Gezondheidsscore & beoordeling';

  @override
  String get camera_healthScoreDesc =>
      'Kijk of dit eten de moeite waard is voordat je besluit om te kopen.';

  @override
  String get camera_ingredientAnalysisTitle => 'Ingrediëntenanalyse';

  @override
  String get camera_ingredientAnalysisDesc =>
      'Niet alleen namen identificeren, maar de werkelijke rol van elk ingrediënt verklaren.';

  @override
  String get camera_healthReminderTitle =>
      'Integreerde gezondheidswaarschuwingen';

  @override
  String get camera_healthReminderDesc =>
      'Meer gerichte tips voor gebruikers die suiker, gewicht of chronische aandoeningen beheren.';

  @override
  String get camera_proActive =>
      'Pro is actief. Foto- en tekstanalyse ontgrendeld.';

  @override
  String get camera_proLocked => 'De analysefuncties zijn vergrendeld.';

  @override
  String get camera_upgrade => 'Upgrade';

  @override
  String get camera_takePhotoDesc =>
      'Cameravoorbeeld openen om de lijst met ingrediënten direct vast te leggen.';

  @override
  String get camera_recommended => 'Ingrediënten fotograferen';

  @override
  String get camera_fromGallery => 'Fotobibliotheek';

  @override
  String get camera_galleryDesc =>
      'Upload bestaande pakketafbeeldingen voor herkenning en analyse.';

  @override
  String get camera_manualInputDesc =>
      'Voer productnaam en ingrediënttekst handmatig in als er geen duidelijke afbeelding beschikbaar is.';

  @override
  String get camera_manualInputButton => 'Zelf invoeren';

  @override
  String get camera_photoTipsTitle => 'Hoe een duidelijkere foto te krijgen';

  @override
  String get camera_mealTips =>
      'Pas de hele plaat in het frame. U kunt meerdere gerechten samen fotograferen en elk gedeelte achteraf aanpassen.';

  @override
  String get camera_mealNote =>
      'Olie en verborgen ingrediënten zijn moeilijk te zien. Het caloriebereik is een schatting.';

  @override
  String get camera_packageTips =>
      'Vlak de verpakking en gezicht van de camera recht op het etiket. Vermijd verblinding en voeg de hele ingrediëntenlijst.';

  @override
  String get camera_packageNote =>
      'Controleer en bewerk de ingrediënten voordat u de verwerking, labelnotities en voedingsadvies bekijkt.';

  @override
  String get login_subtitleSignUp => 'Een account aanmaken om te beginnen';

  @override
  String get login_subtitleSignIn =>
      'Log in om je analyses op te slaan en terug te kijken.';

  @override
  String get login_emailLogin => 'Aanmelden met e-mail';

  @override
  String get login_emailLabel => 'E-mail';

  @override
  String get login_emailHint => 'name@example.com';

  @override
  String get login_emailRequired => 'Voer uw e-mail in';

  @override
  String get login_emailInvalid => 'Voer een geldige e-mail in';

  @override
  String get login_passwordLabel => 'Wachtwoord';

  @override
  String get login_passwordHint => 'Ten minste 6 tekens';

  @override
  String get login_passwordRequired => 'Voer uw wachtwoord in';

  @override
  String get login_passwordMinLength =>
      'Wachtwoord moet minstens 6 tekens zijn';

  @override
  String get login_confirmPasswordLabel => 'Wachtwoord bevestigen';

  @override
  String get login_confirmPasswordHint => 'Uw wachtwoord opnieuw invoeren';

  @override
  String get login_confirmPasswordRequired => 'Bevestig uw wachtwoord';

  @override
  String get login_passwordsNotMatch => 'Wachtwoorden komen niet overeen';

  @override
  String get login_forgotPassword => 'Wachtwoord vergeten?';

  @override
  String get login_forgotPasswordTitle => 'Wachtwoord resetten';

  @override
  String get login_forgotPasswordLabel => 'E-mail';

  @override
  String get login_forgotPasswordHint => 'Voer uw geregistreerde e-mail in';

  @override
  String get login_forgotPasswordSend => 'E-mail versturen';

  @override
  String get login_forgotPasswordInvalidEmail =>
      'Vul een geldig e-mailadres in';

  @override
  String get login_signUpButton => 'Account maken';

  @override
  String get login_signInButton => 'Inloggen';

  @override
  String get login_toggleSignUp => 'Heb je geen account?';

  @override
  String get login_toggleSignIn => 'Heb je al een account?';

  @override
  String get login_agreementSignUp =>
      'Door je aan te melden, ga je akkoord met onze';

  @override
  String get login_agreementSignIn =>
      'Door verder te gaan, gaat u akkoord met onze';

  @override
  String get login_termsOfService => 'Gebruiksvoorwaarden';

  @override
  String get login_privacyPolicy => 'Privacybeleid';

  @override
  String get login_and => 'en';

  @override
  String get login_icp => '鲁ICP备2026019011号-2A';

  @override
  String get login_googleFailed =>
      'Google-aanmelden mislukt, probeer het opnieuw';

  @override
  String get login_appleFailed =>
      'Apple aanmelden mislukt, probeer het opnieuw';

  @override
  String get analysis_scoreExcellent => 'Uitstekend';

  @override
  String get analysis_scoreGood => 'Goed';

  @override
  String get analysis_scoreFair => 'Redelijk';

  @override
  String get analysis_scorePoor => 'Let op';

  @override
  String get analysis_processingLight => 'Licht bewerkt';

  @override
  String get analysis_processingMedium => 'Matig bewerkt';

  @override
  String get analysis_processingHigh => 'Sterk bewerkt';

  @override
  String get analysis_processingUnknown => 'Onbekend';

  @override
  String get analysis_ingredientHigh => 'Hoog risico';

  @override
  String get analysis_ingredientSafe => 'Veilig';

  @override
  String get analysis_ingredientCaution => 'Let op';

  @override
  String get analysis_ingredientAdditive => 'Toevoegingsmiddel';

  @override
  String get analysis_ingredientNormal => 'Normaal';

  @override
  String get analysis_unknownFood => 'Onbekend voedsel';

  @override
  String get analysis_pendingModel => 'In afwachting van modelrespons';

  @override
  String get analysis_processingLabel => 'Verwerking';

  @override
  String get analysis_resultTitle => 'Resultaat';

  @override
  String get analysis_ingredientSection => 'Ingrediëntenanalyse';

  @override
  String get analysis_fieldFunction => 'Functie';

  @override
  String get analysis_fieldNutrition => 'Voeding';

  @override
  String get analysis_fieldComplianceProcessing => 'Naleving/Verwerking';

  @override
  String get analysis_fieldRisk => 'Risico';

  @override
  String get analysis_fieldAdvice => 'Advies';

  @override
  String get analysis_expandAll => 'Alle ingrediënten tonen';

  @override
  String get analysis_collapseAll => 'Ingrediënten invouwen';

  @override
  String analysis_itemsRemaining(Object count) {
    return '$count meer ingrediënten verborgen';
  }

  @override
  String get analysis_generatingDetails =>
      'Gedetailleerde ingrediëntanalyse wordt gegenereerd, wacht even.';

  @override
  String get analysis_noDetails =>
      'Nog geen gedetailleerde informatie over het ingrediënt.';

  @override
  String get analysis_detailFailed => 'Gedetailleerde analyse mislukt';

  @override
  String get analysis_detailGenerating =>
      'Aanvulling van de gedetailleerde analyse';

  @override
  String get analysis_detailError => 'Gedetailleerde resultaatverversingsfout';

  @override
  String get analysis_detailFailedMessage =>
      'Het model gaf geen bruikbare gestructureerde resultaten terug. Begin opnieuw met de analyse.';

  @override
  String get analysis_detailGeneratingMessage =>
      'Voorlopige resultaten zijn beschikbaar. Gedetailleerde analyse wordt aangevuld. U kunt handmatig wachten of vernieuwen.';

  @override
  String get analysis_detailErrorMessage =>
      'De laatste update is mislukt, maar de weergegeven resultaten zijn onaangetast gebleven. Probeer het later nog eens.';

  @override
  String get analysis_generating => 'Genereren';

  @override
  String get analysis_refetch => 'Resultaten opnieuw opvragen';

  @override
  String get analysis_refreshDetails => 'Details vernieuwen';

  @override
  String get analysis_extraInfo => 'Aanvullende informatie';

  @override
  String get analysis_extraDesc =>
      'Aanvullende claims analyse en refresh status getoond hier.';

  @override
  String get analysis_disclaimer => 'Verklaring van afwijzing';

  @override
  String get analysis_disclaimerContent =>
      'Deze analyse wordt gegenereerd door een AI-model uit de ingrediëntenlijst en publieke bronnen. Het is alleen bedoeld als referentie en is geen medisch of juridisch advies.\nVerwijzingen naar levensmiddelenadditieven GB 2760-2024 en publieke bronnen.\nDe naleving van de regelgeving wordt bepaald door regelgevers en het productetiket.\nRaadpleeg een arts of diëtist voor specifieke gezondheidsproblemen.';

  @override
  String get analysis_reportClaimTitle => 'Claimanalyse';

  @override
  String get analysis_reportPollTitle => 'Besprekingsstatus';

  @override
  String get analysis_reportPollError => 'Fout bij laatste verversen';

  @override
  String get analysis_reportDetailTitle => 'Gedetailleerde analysestatus';

  @override
  String get analysis_reportDetailError =>
      'Gedetailleerde analyse van ingrediënten is mislukt';

  @override
  String get analysis_labelCompliance => 'Naleving';

  @override
  String get analysis_labelProcessing => 'Verwerking';

  @override
  String get history_sourceImage => 'Afbeelding scannen';

  @override
  String get history_sourceManual => 'Zelf invoeren';

  @override
  String get history_sourceDefault => 'Ingrediëntanalyse';

  @override
  String get history_all => 'Alles';

  @override
  String get history_meals => 'Calorieën';

  @override
  String get history_adjusted => 'Portie aangepast';

  @override
  String get history_title => 'Analysegeschiedenis';

  @override
  String get history_description =>
      'Tik op voor details, trek om te vernieuwen of swipe links te verwijderen.';

  @override
  String history_metricTotal(Object count) {
    return 'Totaal $count';
  }

  @override
  String history_metricHealthy(Object count) {
    return 'Gezond $count';
  }

  @override
  String history_metricAttention(Object count) {
    return 'Attentie $count';
  }

  @override
  String get history_emptyTitle => 'Nog geen analysegeschiedenis';

  @override
  String get history_emptyDesc =>
      'Neem een maaltijd of ingrediënt foto om uw eerste resultaat op te slaan.';

  @override
  String get history_deleteTitle => 'Verwijderen bevestigen';

  @override
  String get history_deleteContent =>
      'Weet u zeker dat u deze analyserecord wilt verwijderen?';

  @override
  String get history_delete => 'Verwijderen';

  @override
  String get history_deleteSuccess => 'Verwijderd met succes';

  @override
  String get history_unnamedProduct => 'Naamloos product';

  @override
  String history_ingredientCount(Object count) {
    return '$count ingrediënten';
  }

  @override
  String get duel_loginPrompt => 'Log in voor duels';

  @override
  String get duel_loginDesc =>
      'Verzamel kaarten, daag andere detectives uit en bekijk je resultaten.';

  @override
  String get camera_ocrUnavailable =>
      'Tekstherkenning is niet beschikbaar. Probeer het later opnieuw of voer ingrediënten handmatig in.';

  @override
  String get history_loginPrompt =>
      'Aanmelden om analysegeschiedenis te bekijken';

  @override
  String get history_loginDesc =>
      'Meld u aan om calorieën te beoordelen, porties aan te passen en de analyses van ingrediënten opnieuw te bekijken.';

  @override
  String get history_loginButton => 'Inloggen / Account maken';

  @override
  String get history_syncing => 'Geschiedenis synchroniseren...';

  @override
  String history_previewIngredients(Object count) {
    return 'Gedetecteerd $count ingrediënten. Tik om gedetailleerde analyse te zien.';
  }

  @override
  String get history_previewDefault =>
      'Bekijk complete ingrediëntanalyse en gepersonaliseerde tips.';

  @override
  String get subscription_purchaseCancelled => 'Geannuleerde aankoop';

  @override
  String get subscription_purchaseFailed =>
      'Aankoop mislukt, probeer het later opnieuw';

  @override
  String get subscription_purchaseError => 'Aankoop mislukt';

  @override
  String get subscription_restoreSuccess => 'Aankopen hersteld';

  @override
  String get subscription_restoreNotFound =>
      'Geen aankopen gevonden om te herstellen';

  @override
  String get subscription_restoreFailed =>
      'Herstellen mislukt, probeer het later opnieuw';

  @override
  String get subscription_restoreError => 'Herstellen mislukt';

  @override
  String get subscription_planAnnual => 'Jaarlijks';

  @override
  String get subscription_planAnnualDesc =>
      'Onbeperkt foto analyse, album uploaden en handmatige input voor een volledig jaar, met gepersonaliseerde gezondheidstips';

  @override
  String get subscription_planQuarterly => 'Driemaandelijks';

  @override
  String get subscription_planQuarterlyDesc =>
      'Onbeperkt fotoanalyse, album uploaden en handmatige invoer gedurende drie maanden';

  @override
  String get subscription_planMonthly => 'Maandelijks';

  @override
  String get subscription_planMonthlyDesc =>
      'Onbeperkt fotoanalyse, album uploaden en handmatige invoer';

  @override
  String get subscription_planDurationYear => '1 jaar';

  @override
  String get subscription_planDurationQuarter => '3 maanden';

  @override
  String get subscription_planDurationMonth => '1 maand';

  @override
  String get subscription_bestValue => 'Beste waarde';

  @override
  String get subscription_unitDay => 'dag';

  @override
  String get subscription_unitWeek => 'week';

  @override
  String get subscription_unitMonth => 'maand';

  @override
  String get subscription_unitYear => 'jaar';

  @override
  String get subscription_trialPrefix => 'Gratis proef';

  @override
  String get subscription_title => 'Upgraden naar Pro';

  @override
  String get subscription_loadError => 'Kon abonnementsopties niet laden';

  @override
  String get subscription_retryHint => 'Probeer het later opnieuw';

  @override
  String get subscription_infoTitle => 'Abonnementsinformatie';

  @override
  String get subscription_infoContent =>
      'Schrijf je in om te ontgrendelen: fotoanalyse, album-upload analyse, handmatige ingrediënteninvoer.\nBetaling zal in rekening gebracht worden op uw iTunes-account. Abonnement automatisch vernieuwd binnen 24 uur voordat de huidige periode eindigt. Beheer of annuleer automatische verlenging in uw iTunnes-accountinstellingen.';

  @override
  String get subscription_termsOfService => 'Gebruiksvoorwaarden';

  @override
  String get subscription_privacyPolicy => 'Privacybeleid';

  @override
  String get subscription_restorePurchases => 'Aankopen herstellen';

  @override
  String subscription_trialRenewal(Object price, Object trialInfo) {
    return '$trialInfo, dan vernieuwt op $price. Annuleren op elk moment.';
  }

  @override
  String get subscription_subscribeNow => 'Nu abonneren';

  @override
  String get profile_defaultUserName => 'Gebruiker';

  @override
  String get profile_loggedInUser => 'Ondertekend in';

  @override
  String get profile_emailBound => 'Geverifieerd';

  @override
  String get profile_supabaseAccount => 'Supabase-account';

  @override
  String get profile_healthProfileEnabled =>
      'Gezondheidsprofiel actief. Analyse omvat gepersonaliseerde tips op basis van uw gezondheidsgegevens.';

  @override
  String get profile_healthProfileDisabled =>
      'Voltooi uw gezondheidsprofiel voor een nauwkeurigere beoordeling van suiker, zout en additieven voor uw behoeften.';

  @override
  String get profile_editHealthInfo => 'Gezondheidsgegevens bewerken';

  @override
  String get profile_addHealthInfo => 'Gezondheidsinformatie toevoegen';

  @override
  String get profile_healthInfoTitle => 'Informatie over de gezondheid';

  @override
  String get profile_healthInfoSubtitle =>
      'Deze gegevens zijn rechtstreeks van invloed op dieetwaarschuwingen en risicowaarschuwingen van het model.';

  @override
  String get profile_statsTitle => 'Gebruiksstatistieken';

  @override
  String get profile_statsSubtitle =>
      'Gebaseerd op analyse gegevens gesynchroniseerd naar deze account.';

  @override
  String get profile_analysisCount => 'Analyses';

  @override
  String get profile_healthyFood => 'Gezond';

  @override
  String get profile_attentionFood => 'Kijk.';

  @override
  String get profile_accountSection => 'Account & diensten';

  @override
  String get profile_accountSectionDesc =>
      'Beheer uw account, bekijk handleidingen en begrijp het gebruik van gegevens.';

  @override
  String get profile_helpDesc =>
      'Uploaden, herkennen, analyseren en geschiedenisgids';

  @override
  String get profile_privacyPolicyDesc =>
      'Hoe we omgaan met gezondheidsgegevens, afbeeldingen en analyseresultaten';

  @override
  String get profile_icpRecord => 'ISP-record';

  @override
  String get profile_deleteAccountDesc =>
      'account en alle analysegeschiedenis permanent verwijderen';

  @override
  String get profile_signOutDesc => 'Uitloggen en verdergaan als gast';

  @override
  String get profile_pro => 'Ingredient Detective Pro';

  @override
  String get profile_upgradePro => 'Upgraden naar Pro';

  @override
  String get profile_proActive => 'Actief';

  @override
  String get profile_proInactive => 'Inactief';

  @override
  String get profile_proEnabledDesc =>
      'Actief bestand uploaden en tekstanalyse ontgrendeld';

  @override
  String get profile_proDisabledDesc =>
      'Inactieve . abonneren op ontgrendelen camera, galerie en handmatige invoer analyse';

  @override
  String get profile_checkingStatus =>
      'Abonnementsstatus wordt gecontroleerd...';

  @override
  String get profile_signOutTitle => 'Uitloggen';

  @override
  String get profile_signOutContent =>
      'Je moet opnieuw inloggen om je geschiedenis te bekijken. Uitloggen?';

  @override
  String get profile_cancel => 'Annuleren';

  @override
  String get profile_signOutConfirm => 'Uitloggen';

  @override
  String get profile_deleteAccountTitle => 'Account verwijderen';

  @override
  String get profile_deleteAccountContent =>
      'Uw account, alle analysegeschiedenis en gezondheidsinformatie worden permanent verwijderd en kunnen niet worden hersteld. Bevestigd?';

  @override
  String get profile_deleteAccountConfirm => 'Account verwijderen';

  @override
  String get profile_finalConfirmTitle => 'Eindbevestiging';

  @override
  String get profile_finalConfirmContent =>
      'Deze actie is onomkeerbaar. Bevestigen zal onmiddellijk uw account en alle gegevens verwijderen.';

  @override
  String get profile_thinkAgain => 'Denk nog eens na.';

  @override
  String get profile_accountDeleted => 'Account verwijderd';

  @override
  String get profile_deleteFailed => 'Verwijderen mislukt:';

  @override
  String get profile_healthDialogTitle =>
      'Persoonlijke en gezondheidsinformatie';

  @override
  String get profile_nickname => 'Bijnaam';

  @override
  String get profile_gender => 'Geslacht';

  @override
  String get profile_height => 'Hoogte (cm)';

  @override
  String get profile_weight => 'Gewicht (kg)';

  @override
  String get profile_healthHistory => 'Gezondheidsgeschiedenis';

  @override
  String get profile_healthHistoryHint =>
      'Bijvoorbeeld hypertensie, glucose-intolerantie, nierziekte (facultatief)';

  @override
  String get profile_healthNote =>
      'Analyse maakt gebruik van deze gegevens voor gepersonaliseerde tips, zoals hoge-suiker of hoog-zout ingrediënt waarschuwingen.';

  @override
  String get profile_healthConsent =>
      'Ik ga ermee akkoord dat de bovenstaande gezondheidsgegevens alleen voor deze analyse naar een externe AI-dienst worden gestuurd.';

  @override
  String get profile_healthConsentRequired =>
      'Lees en ga akkoord met de gezondheidsgegevens kennisgeving eerst.';

  @override
  String get profile_save => 'Opslaan';

  @override
  String get profile_ok => 'OK';

  @override
  String get profile_male => 'Man';

  @override
  String get profile_female => 'Vrouw';

  @override
  String get profile_otherGender => 'Anders';

  @override
  String get profile_noDisclose => 'Zeg ik liever niet';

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
    return 'Geschiedenis: $v';
  }

  @override
  String get profile_noHealthData =>
      'Voeg gezondheidsinformatie toe voor gepersonaliseerde dieetwaarschuwingen in uw analyseresultaten.';

  @override
  String get profile_helpTitle => 'Hulp';

  @override
  String get profile_helpStep1 =>
      '1. Upload een afbeelding van het voedselpakket of voer handmatig ingrediënten in op de analyse pagina.';

  @override
  String get profile_helpStep2 =>
      '2. Het systeem haalt ingrediënt tekst, dan voert het model item-by-item analyse.';

  @override
  String get profile_helpStep3 =>
      '3. Als u gezondheid info hebt toegevoegd, zullen de resultaten zijn gepersonaliseerde dieet waarschuwingen.';

  @override
  String get profile_helpStep4 =>
      '4. Elke analyse wordt automatisch opgeslagen in de geschiedenis van uw account.';

  @override
  String get profile_loginPromptTitle => 'Aanmelden voor volledige functies';

  @override
  String get profile_loginPromptDesc =>
      'Meld u aan om de analysegeschiedenis te bekijken, uw gezondheidsprofiel te beheren en gepersonaliseerde dieetwaarschuwingen te krijgen.';

  @override
  String get profile_loginButton => 'Inloggen / Account maken';

  @override
  String get ocr_review_title => 'Evaluatie van ingrediënten';

  @override
  String ocr_review_description(Object count) {
    return 'Hieronder staat het OCR-resultaat. U kunt inhoud bewerken of toevoegen voordat u de analyse start.\nOCR identificeerde $count ingrediënten.';
  }

  @override
  String get ocr_review_enterContent => 'Vul de inhoud van het ingrediënt in';

  @override
  String get ocr_review_productName => 'Naam van het product (facultatief)';

  @override
  String get ocr_review_productNameHint => 'b.v. Yoghurt op smaak';

  @override
  String get ocr_review_ingredients => 'Ingrediënten';

  @override
  String get ocr_review_ingredientsHint =>
      'bv. tarwemeel, suiker, plantaardige olie, zout, smaakstoffen';

  @override
  String get ocr_review_delimiterHint =>
      'Tip: Afzonderlijke ingrediënten met komma\'s, puntkomma\'s of lijnpauzes. Voedingsinformatie (eiwit, vet, enz.) kan ook bewaard worden voor een completere analyse.';

  @override
  String get ocr_review_proOnly => 'Alleen voor de leden';

  @override
  String get ocr_review_later => 'Later';

  @override
  String get ocr_review_upgradePro => 'Upgraden naar Pro';

  @override
  String get ocr_review_back => 'Terug';

  @override
  String get ocr_review_analyzing => 'Analyseren...';

  @override
  String get ocr_review_startAnalysis => 'Analyse starten';

  @override
  String get ocr_review_analysisFailed => 'Analyse mislukt:';

  @override
  String get login_forgotPasswordUnavailable =>
      'Zelfbedieningswachtwoord resetten is nog niet beschikbaar. Neem contact op met support@ingredient-detective.com van uw geregistreerde e-mail.';

  @override
  String get common_ok => 'OK';

  @override
  String get common_close => 'Sluiten';

  @override
  String get common_view => 'Bekijken';

  @override
  String get common_remove => 'Verwijderen';

  @override
  String get common_undo => 'Ongedaan maken';

  @override
  String get common_failed => 'Probeer het later nog eens.';

  @override
  String get common_loadFailed => 'Kon niet laden. Probeer het opnieuw.';

  @override
  String get home_feedback => 'Feedback';

  @override
  String get home_duels => 'Duels';

  @override
  String get home_duelTitle => 'Detectiveduels';

  @override
  String get camera_unavailable => 'Geen camera beschikbaar.';

  @override
  String get camera_initFailure => 'Kon de camera niet starten.';

  @override
  String get camera_takeFailure => 'Kon geen foto maken.';

  @override
  String get camera_pickFailure => 'Kon de foto niet selecteren.';

  @override
  String get camera_frameMeal => 'Pas de hele maaltijd in het frame.';

  @override
  String get camera_frameLabel =>
      'Past op de volledige ingrediëntenlijst in het frame.';

  @override
  String get camera_capture => 'Maak een foto';

  @override
  String get camera_angle =>
      'Fotografeer de hele plaat van bovenaf onder een hoek in goed licht.';

  @override
  String get camera_center =>
      'Plaats de lijst met ingrediënten en houd alle tekst in focus.';

  @override
  String get camera_switch => 'Camera wisselen';

  @override
  String get camera_quotaLoading => 'Dagelijkse limiet wordt gecontroleerd...';

  @override
  String get camera_quick => 'Snelle analyse';

  @override
  String get camera_meal => 'Calorieën';

  @override
  String get camera_label => 'Ingrediënten';

  @override
  String get camera_question => 'Hoeveel calorieën?';

  @override
  String get camera_selectLabel => 'Kies een foto van het etiket';

  @override
  String get camera_nutrients =>
      'Fotografeer het hele bord om calorieën, eiwitten, vetten en koolhydraten te schatten.';

  @override
  String get camera_clearLabel =>
      'Kies een duidelijke afbeelding van de gehele ingrediëntenlijst.';

  @override
  String get camera_selectPhoto => 'Foto kiezen';

  @override
  String get camera_takeMeal => 'Maak een foto';

  @override
  String get camera_mealCost =>
      'Bij succesvolle herkenning wordt één analyse afgeschreven.';

  @override
  String get camera_cardRule =>
      'Alleen fotoanalyses kunnen duelkaarten opleveren.';

  @override
  String get meal_breakfast => 'Ontbijt';

  @override
  String get meal_lunch => 'Lunch';

  @override
  String get meal_dinner => 'Avondeten';

  @override
  String get meal_snack => 'Tussendoortje';

  @override
  String get meal_energy => 'Calorieën';

  @override
  String get meal_carbs => 'Koolhydraten';

  @override
  String get meal_fat => 'Vetten';

  @override
  String get meal_protein => 'Eiwitten';

  @override
  String get meal_grams => 'g';

  @override
  String get meal_kcal => 'kcal';

  @override
  String get meal_unchanged => 'Ongeveer hetzelfde als de originele maaltijd';

  @override
  String meal_more(Object amount) {
    return '$amount meer dan de oorspronkelijke maaltijd';
  }

  @override
  String meal_less(Object amount) {
    return '$amount minder dan de oorspronkelijke maaltijd';
  }

  @override
  String get meal_recheck => 'Controleer het eten en porties maten.';

  @override
  String meal_tip(Object food, Object nutrient) {
    return 'Om de hoeveelheid $nutrient aan te passen, begin je bij de belangrijkste bron, $food.';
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
  String get meal_editTime => 'Tijd aanpassen';

  @override
  String get meal_future => 'Maaltijd kan niet in de toekomst zijn.';

  @override
  String get meal_timeAuto =>
      'Het wijzigen van de tijd updates het maaltijdtype. U kunt nog steeds handmatig selecteren.';

  @override
  String get meal_time => 'Etenstijd';

  @override
  String get meal_prev => 'Vorige dag';

  @override
  String get meal_next => 'Volgende dag';

  @override
  String meal_today(Object count) {
    return 'Vandaag · Getelde maaltijden: $count';
  }

  @override
  String meal_day(Object count) {
    return 'Dagelijkse inname · Maaltijden: $count';
  }

  @override
  String meal_estimate(Object value) {
    return '≈ $value kcal';
  }

  @override
  String meal_range(Object range) {
    return 'Geschat bereik: $range kcal';
  }

  @override
  String get meal_selectionTime =>
      'Fototijd is niet beschikbaar. Gebruik de selectietijd.';

  @override
  String get meal_photoTime =>
      'Gebruik makend van de tijd dat de foto werd genomen.';

  @override
  String get meal_badPhoto =>
      'Kan de foto niet lezen. Selecteer een JPEG of PNG-afbeelding.';

  @override
  String get meal_noFood => 'Probeer een duidelijkere maaltijdfoto.';

  @override
  String get meal_quota =>
      'Dagelijkse limiet bereikt. Probeer morgen of inwisselpunten voor meer analyses.';

  @override
  String get meal_invalid =>
      'Probeer een foto te maken vanuit een andere hoek.';

  @override
  String get meal_failed =>
      'Schatting niet beschikbaar. Controleer uw verbinding en probeer het opnieuw.';

  @override
  String get meal_confirm => 'Foto van maaltijd bevestigen';

  @override
  String get meal_title => 'Calorieën schatten';

  @override
  String get meal_review => 'Calorieën van deze maaltijd schatten';

  @override
  String get meal_uploadNotice =>
      'Na bevestiging worden de foto van je maaltijd en de gezondheidsgegevens die je hebt goedgekeurd voor delen naar Qwen gestuurd. Onze server bewaart de schatting, maar niet de foto. Vermijd foto’s met persoonlijke gegevens.';

  @override
  String get meal_cost =>
      'Bij succesvolle herkenning wordt één analyse afgeschreven.';

  @override
  String get meal_busy => 'Voeding herkennen…';

  @override
  String get meal_send => 'Uploaden en schatten';

  @override
  String get meal_again => 'Opnieuw schatten';

  @override
  String get meal_reselect => 'Andere foto kiezen';

  @override
  String get meal_weight => 'Gegeten hoeveelheid';

  @override
  String get meal_weightHint => '0.1–10000 g';

  @override
  String get meal_unsaved => 'Niet opgeslagen wijzigingen';

  @override
  String get meal_discard => 'Wijzigingen negeren';

  @override
  String meal_saved(Object date, Object type) {
    return '✓ $date · $type';
  }

  @override
  String get meal_advice => 'Voedingstips';

  @override
  String get meal_include => 'Meetellen voor vandaag';

  @override
  String get meal_includeHint =>
      'Tel calorieën en voedingsstoffen met behulp van de huidige porties.';

  @override
  String get meal_excludeHint =>
      'Bewaar de schatting zonder het toe te voegen aan totalen.';

  @override
  String get meal_scale =>
      'Schaal resterende voedingsmiddelen uit hun oorspronkelijke porties';

  @override
  String get meal_half => 'Half';

  @override
  String get meal_one => 'Normaal';

  @override
  String get meal_two => 'Dubbel';

  @override
  String get meal_items => 'Voedingsmiddelen';

  @override
  String get meal_edit => 'Tik op een product om het gewicht aan te passen.';

  @override
  String get meal_autoSave =>
      'Tik op een product om het gewicht te wijzigen. Wijzigingen worden automatisch opgeslagen zonder extra analyse.';

  @override
  String get meal_saveFailed =>
      'Opslaan mislukt. Tik om het opnieuw te proberen.';

  @override
  String get meal_restore => 'Maaltijd herstellen';

  @override
  String get meal_editWeight => 'Gewicht wijzigen';

  @override
  String meal_removed(Object food) {
    return 'Verwijderd $food';
  }

  @override
  String get meal_disclaimer =>
      'Foto\'s kunnen geen exacte porties, olie of sauzen tonen. Calorieën en voedingsstoffen zijn schattingen, niet medisch advies.';

  @override
  String get meal_back => 'Terug naar overzicht';

  @override
  String get meal_new => 'Andere maaltijd';

  @override
  String get history_today => 'Vandaag';

  @override
  String get history_daily => 'Per dag';

  @override
  String get history_recent => 'Recent';

  @override
  String get history_excluded => 'Uitgesloten van de inname';

  @override
  String history_counted(Object value) {
    return '✓ ≈ $value kcal';
  }

  @override
  String history_moved(Object date) {
    return 'Verplaatst naar $date';
  }

  @override
  String get history_emptyDay => 'Geen bijpassende records voor deze dag';

  @override
  String get duel_alreadyMinted => 'Deze analyse heeft al een kaart.';

  @override
  String get duel_unverifiedError =>
      'Kaarten van handmatige ingangen kunnen niet worden vermeld.';

  @override
  String get duel_full =>
      'Geen gratis slots. Trek een kaart of inwisselpunten voor een slot.';

  @override
  String get duel_alreadyListed => 'Deze kaart is al op de markt.';

  @override
  String get duel_usedError => 'Deze kaart heeft al gevochten.';

  @override
  String get duel_defendedError =>
      'Deze kaart is al uitgedaagd en kan niet meer worden vermeld.';

  @override
  String get duel_limit =>
      'Geen duels meer vandaag. Probeer het morgen of wissel punten in.';

  @override
  String get duel_own => 'Je kunt je eigen kaart niet uitdagen.';

  @override
  String get duel_insufficient => 'Onvoldoende punten';

  @override
  String get duel_maxError => 'Maximumniveau bereikt.';

  @override
  String get duel_closed => 'Kijk of er nog een kaart is.';

  @override
  String get duel_missing => 'Geen ingrediënten beschikbaar voor deze kaart.';

  @override
  String get duel_points => 'Detectivepunten';

  @override
  String duel_record(Object draws, Object losses, Object wins) {
    return 'Winst $wins · Verlies $losses · Gelijkspel $draws';
  }

  @override
  String get duel_redeem => 'Inwisselen';

  @override
  String get duel_analyses => 'Analyses vandaag';

  @override
  String get duel_today => 'Duels vandaag';

  @override
  String get duel_slots => 'Plekken';

  @override
  String get duel_cards => 'Mijn kaarten';

  @override
  String get duel_market => 'Markt';

  @override
  String get duel_reports => 'Uitslagen';

  @override
  String get duel_empty => 'Nog geen kaarten';

  @override
  String get duel_emptyHint =>
      'Kies een foto van het etiket › Analyse starten › Maak kaart';

  @override
  String get duel_listed => 'Geplaatst';

  @override
  String get duel_unverified => 'Alleen verzamelen';

  @override
  String get duel_challenged => 'Reeds aangevochten';

  @override
  String get duel_list => 'Plaatsen';

  @override
  String get duel_listings => 'Mijn aanbod';

  @override
  String get duel_keep => 'Een winnende verdediger blijft op de markt.';

  @override
  String get duel_flipHint =>
      'Tot de onthulling zie je alleen de achterkant van de kaarten.';

  @override
  String get duel_marketEmpty => 'Geen kaarten beschikbaar';

  @override
  String get duel_wait =>
      'Geef een kaart en wacht tot andere rechercheurs je uitdagen.';

  @override
  String duel_challenges(Object count) {
    return 'Uitdagingen: $count';
  }

  @override
  String duel_counts(Object additives, Object ingredients) {
    return 'Ingrediënten $ingredients · Toevoegingen $additives';
  }

  @override
  String get duel_yours => 'Uw vermelding';

  @override
  String get duel_withdraw => 'Intrekken';

  @override
  String get duel_challenge => 'Uitdagen';

  @override
  String get duel_noResults => 'Nog geen uitslagen';

  @override
  String get duel_start =>
      'Kies een kaart uit de markt, vergelijk gezondheid of schade en flip om het resultaat te zien.';

  @override
  String get duel_drawShort => 'Gelijkspel';

  @override
  String get duel_win => 'Winst';

  @override
  String get duel_loss => 'Verlies';

  @override
  String get duel_attacked => 'Mijn aanval';

  @override
  String get duel_defended => 'Mijn verdediging';

  @override
  String get duel_health => 'Gezondheid';

  @override
  String get duel_harm => 'Schade';

  @override
  String duel_earned(Object points) {
    return '+$points punten';
  }

  @override
  String get duel_listQuestion => 'Op de markt plaatsen?';

  @override
  String duel_listConfirm(Object card) {
    return 'Plaats $card met alleen de achterkant zichtbaar. Bij winst blijft de kaart staan, bij verlies of gelijkspel verdwijnt hij. Maximaal 3 duels.';
  }

  @override
  String get duel_publish => 'Plaatsen';

  @override
  String get duel_waiting => 'Op de lijst en wachtend op een uitdaging.';

  @override
  String get duel_listFailed => 'Kon de kaart niet tonen. Probeer het opnieuw.';

  @override
  String get duel_withdrawn => 'Lijst ingetrokken.';

  @override
  String get duel_withdrawFailed =>
      'Kon de kaart niet intrekken. Probeer het opnieuw.';

  @override
  String get duel_noVerified =>
      'Geen geverifieerde kaarten beschikbaar om te spelen.';

  @override
  String get duel_failed => 'Uitdaging mislukt.';

  @override
  String get duel_flip => 'Kaartduel';

  @override
  String get duel_opponent => 'Tegenstander';

  @override
  String get duel_select => 'Kies je kaart';

  @override
  String get duel_dimension => 'Kies een score';

  @override
  String get duel_healthMode => 'Gezondheid';

  @override
  String get duel_harmMode => 'Schade';

  @override
  String get duel_higherHealth => 'Hoogste gezondheid wint';

  @override
  String get duel_higherHarm => 'Hoogste schade wint';

  @override
  String get duel_mine => 'Mijn score';

  @override
  String get duel_play => 'Kaarten omdraaien · 1 duel';

  @override
  String get duel_rules =>
      'De kaart van je tegenstander blijft verborgen tot de server de uitslag bepaalt. Elke kaart kan één keer aanvallen. Na een gewonnen verdediging blijft de kaart op de markt.';

  @override
  String get duel_draw => 'Gelijkspel';

  @override
  String get duel_attackWin => 'Aanval gewonnen';

  @override
  String get duel_defenseWin => 'Verdediging gewonnen';

  @override
  String get duel_attackLoss => 'Aanval verloren';

  @override
  String get duel_defenseLoss => 'Verdediging verloren';

  @override
  String get duel_youAttack => 'Jouw aanval';

  @override
  String get duel_theyAttack => 'Hun aanval.';

  @override
  String get duel_youDefend => 'Uw verdediging';

  @override
  String get duel_theyDefend => 'Hun verdediging.';

  @override
  String get duel_fixed =>
      'De scores worden vastgesteld bij het aanmaken van kaarten. De server bepaalt het resultaat.';

  @override
  String duel_redeemTitle(Object item) {
    return '$item inwisselen?';
  }

  @override
  String duel_price(Object cost) {
    return '$cost punten';
  }

  @override
  String get duel_accept => 'Inwisselen bevestigen';

  @override
  String duel_redeemed(Object item) {
    return 'Ingewisseld · $item';
  }

  @override
  String get duel_redeemFailed => 'De uitwisseling is mislukt.';

  @override
  String get duel_earnMore => 'Win meer duels om punten te verdienen.';

  @override
  String get duel_expires =>
      'Verdien punten in duels. Ingewisselde extra’s zijn geldig tot het einde van de dag.';

  @override
  String get duel_max => 'Maximum';

  @override
  String get duel_pending => 'Inwisselen…';

  @override
  String get duel_ingredientCount => 'Ingrediënten';

  @override
  String get duel_additives => 'Toevoegingen';

  @override
  String get duel_highRisk => 'Hoog risico';

  @override
  String get duel_caution => 'Let op';

  @override
  String get duel_verification => 'Verificatie';

  @override
  String get duel_verified => 'Geverifieerd';

  @override
  String get duel_collection => 'Alleen verzamelen';

  @override
  String get duel_attack => 'Aanval';

  @override
  String get duel_used => 'Gebruikt';

  @override
  String get duel_available => '1 keer';

  @override
  String get duel_defense => 'Verdediging';

  @override
  String get duel_canList => 'Kan een keer worden vermeld';

  @override
  String get duel_ingredients => 'Volledige lijst van ingrediënten';

  @override
  String duel_frozen(Object version) {
    return 'Kaartscores worden vastgesteld bij het aanmaken (versie $version). Nieuwe regels zullen deze kaart niet veranderen.';
  }

  @override
  String get duel_legendary => 'Legendarisch';

  @override
  String get duel_epic => 'Episch';

  @override
  String get duel_rare => 'Zeldzaam';

  @override
  String get duel_common => 'Gewoon';

  @override
  String get duel_detective => 'Detective';

  @override
  String get duel_reset => 'Morgen opnieuw ingesteld';

  @override
  String get duel_simple => 'Zeer weinig ingrediënten';

  @override
  String get duel_clean => 'Geen opvallende risico’s';

  @override
  String get duel_reveal => 'Flip om de scores te onthullen.';

  @override
  String get duel_created =>
      'Aan verzameling toegevoegd · Duels › Mijn kaarten';

  @override
  String get duel_manual =>
      'Gebruik een foto in plaats van handmatige invoer om een kaart aan te maken.';

  @override
  String get duel_noData => 'Geen ingrediënten beschikbaar voor deze analyse.';

  @override
  String get duel_mintFailed =>
      'Kon de kaart niet aanmaken. Probeer het opnieuw.';

  @override
  String get duel_manualHint =>
      'Handmatige ingangen kunnen geen kaarten worden. Analyseer een foto en maak een kaart onderaan de resultaten.';

  @override
  String get duel_added => 'Aan verzameling toegevoegd';

  @override
  String get duel_create => 'Maak een kaart van deze analyse';

  @override
  String get duel_listHint => 'Duels › Mijn kaarten › Plaatsen';

  @override
  String get duel_canTrade => 'Duels › Plaatsen';

  @override
  String get duel_cardHint =>
      'De kaart houdt deze score bij. Alleen aanwijzingen op de rug zijn zichtbaar op de markt.';

  @override
  String get duel_mint => 'Maak kaart';

  @override
  String get auth_invalid => 'Onjuiste e-mail of wachtwoord.';

  @override
  String get auth_registered =>
      'E-mail is al geregistreerd. Meld je in plaats daarvan aan.';

  @override
  String get auth_unavailable =>
      'Service niet beschikbaar. Probeer het later nog eens.';

  @override
  String get profile_version => 'Huidige versie';

  @override
  String get profile_update => 'Controleren op updates';

  @override
  String get profile_appStore => 'Update de app uit de App Store.';

  @override
  String get profile_upToDate => 'Uw app is up-to-date.';

  @override
  String get profile_checking => 'Controleren op updates...';

  @override
  String get update_downloadError => 'Downloaden is mislukt';

  @override
  String get update_browser => 'Open de downloadpagina in uw browser.';

  @override
  String get update_retry =>
      'Downloaden is mislukt. Controleer uw verbinding en probeer het opnieuw.';

  @override
  String get update_open => 'Downloadpagina openen';

  @override
  String get update_permission => 'Toestemming voor installatie vereist';

  @override
  String get update_installHelp =>
      'Laat deze app updates installeren in systeeminstellingen en probeer het opnieuw.';

  @override
  String get update_busy => 'Update downloaden';

  @override
  String get update_available => 'Update beschikbaar';

  @override
  String get update_changes => 'Deze update bevat verbeteringen en bug fixes.';

  @override
  String get update_distributor =>
      'Deze update van Pgyer vervangt de huidige versie en houdt uw analysegeschiedenis.';

  @override
  String get update_now => 'Nu bijwerken';

  @override
  String get permission_camera => 'Cameratoegang vereist';

  @override
  String get permission_photos => 'Fototoegang vereist';

  @override
  String get permission_cameraPurpose =>
      'Gebruik de camera om maaltijden of ingrediëntenlijsten te fotograferen voor analyse.';

  @override
  String get permission_photosPurpose =>
      'Kies foto’s van maaltijden of ingrediëntenlijsten voor analyse.';

  @override
  String get permission_hint =>
      'Laat toegang toe voor deze app in uw apparaatinstellingen, keer dan terug en probeer het opnieuw.';

  @override
  String get permission_closeApp => 'App sluiten';
}
