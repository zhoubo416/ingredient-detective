// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get common_cancel => 'Anuluj';

  @override
  String get common_confirm => 'Potwierdź';

  @override
  String get common_back => 'Wstecz';

  @override
  String get common_save => 'Zapisz';

  @override
  String get common_loading => 'Ładowanie...';

  @override
  String get common_error => 'Coś poszło nie tak.';

  @override
  String get common_retry => 'Spróbuj ponownie';

  @override
  String get home_title => 'Ingredient Detective';

  @override
  String get home_scanButton => 'Skanuj';

  @override
  String get home_inputButton => 'Wpisz ręcznie';

  @override
  String get profile_language => 'Język';

  @override
  String get profile_signOut => 'Wyloguj się';

  @override
  String get profile_healthProfile => 'Profil zdrowotny';

  @override
  String get profile_editProfile => 'Edytuj dane zdrowotne';

  @override
  String get profile_subscription => 'Subskrypcja';

  @override
  String get profile_help => 'Pomoc';

  @override
  String get profile_privacyPolicy => 'Polityka prywatności';

  @override
  String get profile_deleteAccount => 'Usuń konto';

  @override
  String get analysis_score => 'Ocena zdrowotna';

  @override
  String get analysis_compliance => 'Sprawdzanie etykiety';

  @override
  String get analysis_complianceNoObviousIssue =>
      'Nie znaleziono oczywistych problemów';

  @override
  String get analysis_complianceCheckLabel => 'Sprawdź etykietę';

  @override
  String get analysis_complianceInsufficient =>
      'Brak wystarczających informacji';

  @override
  String get analysis_scoreBasis => 'Szczegóły oceny';

  @override
  String get analysis_scoreBasisHighRiskAdditive => 'Dodatki wysokiego ryzyka';

  @override
  String get analysis_scoreBasisCautionAdditive => 'Dodatki do oglądania';

  @override
  String get analysis_scoreBasisAdditiveCount => 'Wiele dodatków';

  @override
  String get analysis_scoreBasisSugarFirst =>
      'Cukier w pierwszych trzech składnikach';

  @override
  String get analysis_scoreBasisSaltFirst =>
      'Sól / sód w pierwszych trzech składnikach';

  @override
  String get analysis_scoreBasisFatFirst =>
      'Olej / tłuszcz w pierwszych trzech składnikach';

  @override
  String get analysis_scoreBasisUltraProcessed =>
      'Zawiera aromaty, barwniki i zagęstniki';

  @override
  String get analysis_scoreBasisProcessingHigh => 'Wysoko przetworzony';

  @override
  String get analysis_basisVerified => 'Podstawa';

  @override
  String get analysis_basisUnverified => 'Wzór wyroku';

  @override
  String get analysis_streamWaitingHeader => 'Czytanie listy składników';

  @override
  String get analysis_streamGenerating => 'Analiza składników jeden po drugim';

  @override
  String analysis_quotaRemaining(Object count) {
    return 'Pozostały dziś $count analizy';
  }

  @override
  String get analysis_quotaExceeded => 'Proszę spróbować ponownie jutro.';

  @override
  String get analysis_rateLimited => 'Proszę spróbować jeszcze raz.';

  @override
  String get analysis_cachedHint =>
      'Lista składników została przeanalizowana wcześniej; wyniki są ponownie wykorzystane';

  @override
  String get analysis_retry => 'Spróbuj ponownie';

  @override
  String get analysis_errorGeneric =>
      'Analiza nie powiodła się. Proszę spróbować ponownie później.';

  @override
  String get analysis_errorTimeout => 'Proszę spróbować jeszcze raz.';

  @override
  String get analysis_errorOutput =>
      'Model zwrócił niespodziewany wynik. Proszę spróbować ponownie.';

  @override
  String get analysis_errorNoIngredients =>
      'Nie wykryto żadnych składników. Odtworzyć zdjęcie lub wprowadzić je ręcznie.';

  @override
  String get analysis_errorImageTooLarge =>
      'Obraz jest zbyt duży lub nieobsługiwany. Proszę go skompresować i spróbować ponownie.';

  @override
  String get analysis_warnings => 'Ostrzeżenia';

  @override
  String get analysis_overallAssessment => 'Ocena ogólna';

  @override
  String get analysis_personalizedAdvice => 'Doradztwo dla ciebie';

  @override
  String get analysis_streamAdvice => 'Przygotowanie zaleceń dietetycznych';

  @override
  String get analysis_recommendations => 'Zalecenia';

  @override
  String get analysis_ingredients => 'Składniki';

  @override
  String get analysis_processing => 'Poziom przetwarzania';

  @override
  String get error_sessionExpired => 'Sesja wygasła.';

  @override
  String get error_ocrFailed => 'Uznawanie OCR nie powiodło się';

  @override
  String get error_analysisFailed => 'Analiza nie powiodła się';

  @override
  String get error_networkError =>
      'Błąd sieciowy. Proszę sprawdzić połączenie.';

  @override
  String get error_unknown => 'Wystąpił nieznany błąd';

  @override
  String get error_unauthorized => 'Nie masz pozwolenia na tę akcję.';

  @override
  String get error_fetchHistoryFailed => 'Nie udało się wczytać historii';

  @override
  String get error_deleteFailed => 'Usuń nieudany';

  @override
  String get error_accountDeleteFailed => 'Usuwanie konta nie powiodło się';

  @override
  String get error_subscriptionFailed =>
      'Nie udało się uzyskać statusu subskrypcji';

  @override
  String get error_syncSubscriptionFailed =>
      'Nie udało się zsynchronizować statusu subskrypcji';

  @override
  String get error_notConfigured => 'API nie skonfigurowane';

  @override
  String get error_analysisResultFailed =>
      'Nie udało się uzyskać wyniku analizy';

  @override
  String get home_startAnalysis => 'Rozpocznij analizę';

  @override
  String get home_history => 'Historia';

  @override
  String get home_profile => 'Profil';

  @override
  String get home_tagline =>
      'Skanuj składniki, uzyskaj spostrzeżenia zdrowotne';

  @override
  String get home_permissionTest => 'Próba pozwolenia';

  @override
  String get home_analysisTab => 'Skanuj';

  @override
  String get home_historyTab => 'Historia';

  @override
  String get guest_trial =>
      'Wypróbuj jedną darmową analizę bez konta. Wynik nie zostanie zapisany.';

  @override
  String get guest_mealUpload =>
      'Po potwierdzeniu zdjęcie posiłku trafi do Qwen. Unikaj zdjęć z danymi osobowymi.';

  @override
  String get camera_loginPrompt =>
      'Bezpłatna próba wykorzystana. Zaloguj się, aby kontynuować.';

  @override
  String get camera_loginRegister => 'Zaloguj się / Utwórz konto';

  @override
  String get camera_proExclusive => 'Pro Exclusion';

  @override
  String get camera_proDescription =>
      'Analiza składników jest funkcją Pro, w tym skanowanie zdjęć, wysyłanie albumu i ręczne wejście. Możesz nadal korzystać z historii, profilu i innych funkcji.';

  @override
  String get camera_later => 'Później.';

  @override
  String get camera_upgradePro => 'Przejdź na Pro';

  @override
  String get camera_cropTitle => 'Wybierz obszar składowy';

  @override
  String get camera_confirm => 'Potwierdź';

  @override
  String get camera_ocrFailedMessage =>
      'Nie można wyodrębnić tekstu składnika z tego obrazu. Spróbuj jaśniejsze zdjęcie listy składników, lub wprowadzić składniki ręcznie.';

  @override
  String get camera_ocrError => 'Uznawanie OCR nie powiodło się';

  @override
  String get camera_manualInputError =>
      'Proszę podać co najmniej jeden składnik';

  @override
  String get camera_manualInputTitle => 'Ręczny wkład składnika';

  @override
  String get camera_imagePrefix => 'Obrazek:';

  @override
  String get camera_productName => 'Nazwa produktu (nieobowiązkowo)';

  @override
  String get camera_ingredientsLabel => 'Składniki';

  @override
  String get camera_ingredientsHint =>
      'np. mąka, cukier, olej roślinny, sól, smaki';

  @override
  String get camera_continueAnalysis => 'Kontynuuj analizę';

  @override
  String get camera_error => 'Błąd';

  @override
  String get camera_preparing => 'Przygotowanie analizy';

  @override
  String get camera_whatYouGet => 'Co dostajesz';

  @override
  String get camera_healthScoreTitle => 'Ocena stanu zdrowia i ocena';

  @override
  String get camera_healthScoreDesc =>
      'Zobacz, czy to jedzenie jest warte uwagi przed podjęciem decyzji o zakupie.';

  @override
  String get camera_ingredientAnalysisTitle => 'Analiza składników';

  @override
  String get camera_ingredientAnalysisDesc =>
      'Nie tylko identyfikuje nazwiska, ale wyjaśnia rzeczywistą rolę każdego składnika.';

  @override
  String get camera_healthReminderTitle =>
      'Wpisy zintegrowane z ochroną zdrowia';

  @override
  String get camera_healthReminderDesc =>
      'Bardziej ukierunkowane wskazówki dla użytkowników zarządzania cukru, wagi lub przewlekłych warunków.';

  @override
  String get camera_proActive =>
      'Pro jest aktywny. Analiza zdjęć i tekstu odblokowana.';

  @override
  String get camera_proLocked =>
      'Pro nie aktywowany. Funkcje analizy są zablokowane.';

  @override
  String get camera_upgrade => 'Ulepszenie';

  @override
  String get camera_takePhotoDesc =>
      'Otwórz podgląd kamery, aby bezpośrednio uchwycić listę składników.';

  @override
  String get camera_recommended => 'Zrób zdjęcie składu';

  @override
  String get camera_fromGallery => 'Galeria';

  @override
  String get camera_galleryDesc =>
      'Prześlij istniejące obrazy pakietów do rozpoznawania i analizy.';

  @override
  String get camera_manualInputDesc =>
      'Wprowadź nazwę produktu i tekst składowy ręcznie, gdy nie jest dostępny jasny obraz.';

  @override
  String get camera_manualInputButton => 'Wpisz ręcznie';

  @override
  String get camera_photoTipsTitle => 'Jak uzyskać jaśniejsze zdjęcie';

  @override
  String get camera_mealTips =>
      'Dopasuj całą płytkę w ramce. Możesz sfotografować kilka naczyń razem i dostosować każdą część później.';

  @override
  String get camera_mealNote =>
      'Olejek i ukryte składniki są trudno zobaczyć. Zakres kalorii jest oszacowaniem.';

  @override
  String get camera_packageTips =>
      'Pochyl opakowanie i twarzą do kamery prosto na etykiecie. Unikaj oślepiania i włącz całą listę składników.';

  @override
  String get camera_packageNote =>
      'Sprawdzić i edytować składniki przed przeglądem przetwarzania, etykiet i porad dietetycznych.';

  @override
  String get login_subtitleSignUp => 'Utwórz konto do rozpoczęcia';

  @override
  String get login_subtitleSignIn =>
      'Zaloguj się, aby zapisywać i przeglądać analizy.';

  @override
  String get login_emailLogin => 'Zaloguj się e- mailem';

  @override
  String get login_emailLabel => 'E-mail';

  @override
  String get login_emailHint => 'name@example.com';

  @override
  String get login_emailRequired => 'Proszę wpisać swój e-mail';

  @override
  String get login_emailInvalid => 'Proszę podać poprawny adres e-mail';

  @override
  String get login_passwordLabel => 'Hasło';

  @override
  String get login_passwordHint => 'Co najmniej 6 znaków';

  @override
  String get login_passwordRequired => 'Proszę wprowadzić hasło';

  @override
  String get login_passwordMinLength => 'Hasło musi mieć co najmniej 6 znaków';

  @override
  String get login_confirmPasswordLabel => 'Potwierdź hasło';

  @override
  String get login_confirmPasswordHint => 'Wpisz ponownie swoje hasło';

  @override
  String get login_confirmPasswordRequired => 'Proszę potwierdzić swoje hasło';

  @override
  String get login_passwordsNotMatch => 'Hasła nie pasują';

  @override
  String get login_forgotPassword => 'Zapomniałeś hasła?';

  @override
  String get login_forgotPasswordTitle => 'Zmień hasło';

  @override
  String get login_forgotPasswordLabel => 'E-mail';

  @override
  String get login_forgotPasswordHint => 'Wpisz swój zarejestrowany e-mail';

  @override
  String get login_forgotPasswordSend => 'Wyślij e-mail';

  @override
  String get login_forgotPasswordInvalidEmail =>
      'Proszę podać poprawny adres e-mail';

  @override
  String get login_signUpButton => 'Utwórz konto';

  @override
  String get login_signInButton => 'Zaloguj się';

  @override
  String get login_toggleSignUp => 'Nie masz konta?';

  @override
  String get login_toggleSignIn => 'Masz już konto? Zarejestruj się';

  @override
  String get login_agreementSignUp => 'Zapisując się, zgadzasz się na nasze';

  @override
  String get login_agreementSignIn => 'Kontynuując, zgadzasz się na nasze';

  @override
  String get login_termsOfService => 'Regulamin';

  @override
  String get login_privacyPolicy => 'Polityka prywatności';

  @override
  String get login_and => 'oraz';

  @override
  String get login_icp => '鲁ICP备2026019011号-2A';

  @override
  String get login_googleFailed =>
      'Zaloguj się w Google nie powiodło się, spróbuj ponownie';

  @override
  String get login_appleFailed =>
      'Zaloguj się Apple nie powiodło się, spróbuj ponownie';

  @override
  String get analysis_scoreExcellent => 'Bardzo dobry';

  @override
  String get analysis_scoreGood => 'Dobry';

  @override
  String get analysis_scoreFair => 'Przeciętny';

  @override
  String get analysis_scorePoor => 'Uwaga';

  @override
  String get analysis_processingLight => 'Nisko przetworzony';

  @override
  String get analysis_processingMedium => 'Średnio przetworzony';

  @override
  String get analysis_processingHigh => 'Wysoko przetworzony';

  @override
  String get analysis_processingUnknown => 'Nieznany';

  @override
  String get analysis_ingredientHigh => 'Wysokie ryzyko';

  @override
  String get analysis_ingredientSafe => 'Bezpieczne';

  @override
  String get analysis_ingredientCaution => 'Uwaga';

  @override
  String get analysis_ingredientAdditive => 'Dodatek';

  @override
  String get analysis_ingredientNormal => 'Zwykłe';

  @override
  String get analysis_unknownFood => 'Nieznana żywność';

  @override
  String get analysis_pendingModel => 'W oczekiwaniu na odpowiedź modelu';

  @override
  String get analysis_processingLabel => 'Przetwarzanie';

  @override
  String get analysis_resultTitle => 'Wynik analizy';

  @override
  String get analysis_ingredientSection => 'Analiza składników';

  @override
  String get analysis_fieldFunction => 'Funkcja';

  @override
  String get analysis_fieldNutrition => 'Żywienie';

  @override
  String get analysis_fieldComplianceProcessing => 'Zgodność / przetwarzanie';

  @override
  String get analysis_fieldRisk => 'Ryzyko';

  @override
  String get analysis_fieldAdvice => 'Porada';

  @override
  String get analysis_expandAll => 'Pokaż wszystkie składniki';

  @override
  String get analysis_collapseAll => 'Składniki upadku';

  @override
  String analysis_itemsRemaining(Object count) {
    return '$count więcej składników ukrytych';
  }

  @override
  String get analysis_generatingDetails =>
      'Wygenerowano szczegółową analizę składników, proszę czekać.';

  @override
  String get analysis_noDetails =>
      'Brak szczegółowych informacji o składnikach.';

  @override
  String get analysis_detailFailed => 'Szczegółowa analiza nie powiodła się';

  @override
  String get analysis_detailGenerating => 'Uzupełnienie szczegółowej analizy';

  @override
  String get analysis_detailError => 'Szczegółowy błąd odświeżania wyników';

  @override
  String get analysis_detailFailedMessage =>
      'Model nie zwrócił użytecznych wyników strukturalnych. Proszę ponownie zainicjować analizę.';

  @override
  String get analysis_detailGeneratingMessage =>
      'Wstępne wyniki są dostępne. Szczegółowa analiza jest uzupełniana. Można czekać lub odświeżać ręcznie.';

  @override
  String get analysis_detailErrorMessage =>
      'Najnowsze odświeżenie nie powiodło się, ale wyświetlane wyniki są niezmienione. Spróbuj ponownie później.';

  @override
  String get analysis_generating => 'Generowanie';

  @override
  String get analysis_refetch => 'Ponownie pobrać wyniki';

  @override
  String get analysis_refreshDetails => 'Odśwież szczegóły';

  @override
  String get analysis_extraInfo => 'Informacje dodatkowe';

  @override
  String get analysis_extraDesc =>
      'Pokazana tutaj dodatkowa analiza wniosków i status odświeżania.';

  @override
  String get analysis_disclaimer => 'Zastrzeżenie';

  @override
  String get analysis_disclaimerContent =>
      'Analiza ta jest generowana przez model AI z listy składników i źródeł publicznych. Jest to wyłącznie do celów odniesienia i nie jest porady medycznej lub prawnej.\nOdniesienia do informacji o dodatkach do żywności GB 2760-2024 i źródeł publicznych.\nZgodność regulacyjną określają organy regulacyjne i etykieta produktu.\nSkonsultuj się z lekarzem lub dietetykiem w odniesieniu do szczególnych problemów zdrowotnych.';

  @override
  String get analysis_reportClaimTitle => 'Analiza roszczeń';

  @override
  String get analysis_reportPollTitle => 'Stan ankietowania';

  @override
  String get analysis_reportPollError => 'Ostatni błąd odświeżania';

  @override
  String get analysis_reportDetailTitle => 'Szczegółowy stan analizy';

  @override
  String get analysis_reportDetailError =>
      'Szczegółowa analiza składników nie powiodła się';

  @override
  String get analysis_labelCompliance => 'Zgodność';

  @override
  String get analysis_labelProcessing => 'Przetwarzanie';

  @override
  String get history_sourceImage => 'Przeskanuj obrazek';

  @override
  String get history_sourceManual => 'Wpisz ręcznie';

  @override
  String get history_sourceDefault => 'Analiza składników';

  @override
  String get history_all => 'Wszystkie';

  @override
  String get history_meals => 'Kalorie';

  @override
  String get history_adjusted => 'Zmieniona porcja';

  @override
  String get history_title => 'Historia analizy';

  @override
  String get history_description =>
      'Dotknij szczegółów, odświeżaj lub przesuwaj w lewo, aby usunąć.';

  @override
  String history_metricTotal(Object count) {
    return 'Razem $count';
  }

  @override
  String history_metricHealthy(Object count) {
    return 'Zdrowy $count';
  }

  @override
  String history_metricAttention(Object count) {
    return 'Uwaga $count';
  }

  @override
  String get history_emptyTitle => 'Brak historii analizy';

  @override
  String get history_emptyDesc =>
      'Weź posiłek lub składnik zdjęcie, aby zapisać swój pierwszy wynik.';

  @override
  String get history_deleteTitle => 'Potwierdź usunięcie';

  @override
  String get history_deleteContent =>
      'Jesteś pewien, że chcesz usunąć ten zapis z analizy?';

  @override
  String get history_delete => 'Usuń';

  @override
  String get history_deleteSuccess => 'Usunięty pomyślnie';

  @override
  String get history_unnamedProduct => 'Nienazwany produkt';

  @override
  String history_ingredientCount(Object count) {
    return '$count składniki';
  }

  @override
  String get duel_loginPrompt => 'Zaloguj się, aby wziąć udział w pojedynku';

  @override
  String get duel_loginDesc =>
      'Zbieraj karty, wyzywaj innych detektywów na pojedynki i sprawdzaj wyniki.';

  @override
  String get camera_ocrUnavailable =>
      'Rozpoznawanie tekstu jest niedostępne. Spróbuj ponownie później lub wprowadzić składniki ręcznie.';

  @override
  String get history_loginPrompt =>
      'Zaloguj się, aby zobaczyć historię analizy';

  @override
  String get history_loginDesc =>
      'Zaloguj się, aby przejrzeć kalorie, dostosować porcje i ponownie odwiedzić analizy składników.';

  @override
  String get history_loginButton => 'Zaloguj się / Utwórz konto';

  @override
  String get history_syncing => 'Synchronizacja historii...';

  @override
  String history_previewIngredients(Object count) {
    return 'Wykryto $count składniki. Dotknij, aby zobaczyć szczegółową analizę.';
  }

  @override
  String get history_previewDefault =>
      'Zobacz pełną analizę składników i spersonalizowane wskazówki.';

  @override
  String get subscription_purchaseCancelled => 'Zakup anulowany';

  @override
  String get subscription_purchaseFailed =>
      'Zakup nie powiódł się, proszę spróbować ponownie później';

  @override
  String get subscription_purchaseError => 'Zakup nie powiódł się';

  @override
  String get subscription_restoreSuccess => 'Odnowione zakupy';

  @override
  String get subscription_restoreNotFound =>
      'Nie znaleziono żadnych zakupów, które mogłyby przywrócić';

  @override
  String get subscription_restoreFailed =>
      'Przywracanie nie powiodło się, proszę spróbować ponownie później';

  @override
  String get subscription_restoreError => 'Przywracanie nie powiodło się';

  @override
  String get subscription_planAnnual => 'Rocznie';

  @override
  String get subscription_planAnnualDesc =>
      'Nieograniczona analiza zdjęć, pobieranie albumu i ręczne wejście na cały rok, z spersonalizowanymi wskazówkami zdrowotnymi';

  @override
  String get subscription_planQuarterly => 'Kwartalny';

  @override
  String get subscription_planQuarterlyDesc =>
      'Nieograniczona analiza zdjęć, pobieranie albumu i ręczne wejście przez trzy miesiące';

  @override
  String get subscription_planMonthly => 'Miesięcznie';

  @override
  String get subscription_planMonthlyDesc =>
      'Nieograniczona analiza zdjęć, wysyłanie albumu i ręczne wejście';

  @override
  String get subscription_planDurationYear => '1 rok';

  @override
  String get subscription_planDurationQuarter => '3 miesiące';

  @override
  String get subscription_planDurationMonth => '1 miesiąc';

  @override
  String get subscription_bestValue => 'Najlepsza wartość';

  @override
  String get subscription_unitDay => 'dzień';

  @override
  String get subscription_unitWeek => 'tydzień';

  @override
  String get subscription_unitMonth => 'miesiąc';

  @override
  String get subscription_unitYear => 'rok';

  @override
  String get subscription_trialPrefix => 'Bezpłatny proces';

  @override
  String get subscription_title => 'Przejdź na Pro';

  @override
  String get subscription_loadError => 'Nie można wczytać opcji subskrypcji';

  @override
  String get subscription_retryHint => 'Proszę spróbować później.';

  @override
  String get subscription_infoTitle => 'Informacje o subskrypcji';

  @override
  String get subscription_infoContent =>
      'Subscribe to odblokować: analizę zdjęć, analizę przesyłania albumu, ręczne wejście składnika.\nPłatność zostanie pobrana na Twoje konto iTunes. Subskrypcja auto- renews w ciągu 24 godzin przed zakończeniem bieżącego okresu. Zarządzaj lub odwołaj auto- odnawianie konta iTunes w ustawieniach konta.';

  @override
  String get subscription_termsOfService => 'Regulamin';

  @override
  String get subscription_privacyPolicy => 'Polityka prywatności';

  @override
  String get subscription_restorePurchases => 'Przywracanie zakupów';

  @override
  String subscription_trialRenewal(Object price, Object trialInfo) {
    return '$trialInfo, potem na $price, odwołaj w każdej chwili.';
  }

  @override
  String get subscription_subscribeNow => 'Subskrybuj teraz';

  @override
  String get profile_defaultUserName => 'Użytkownik';

  @override
  String get profile_loggedInUser => 'Podpisano';

  @override
  String get profile_emailBound => 'Zweryfikowane';

  @override
  String get profile_supabaseAccount => 'Konto supabase';

  @override
  String get profile_healthProfileEnabled =>
      'Aktywny profil zdrowia. Analiza będzie zawierać spersonalizowane wskazówki oparte na danych zdrowotnych.';

  @override
  String get profile_healthProfileDisabled =>
      'Wypełnij profil zdrowia, aby uzyskać dokładniejszą ocenę cukru, soli i dodatków dla potrzeb.';

  @override
  String get profile_editHealthInfo => 'Edytuj dane zdrowotne';

  @override
  String get profile_addHealthInfo => 'Dodaj informacje o zdrowiu';

  @override
  String get profile_healthInfoTitle => 'Informacje zdrowotne';

  @override
  String get profile_healthInfoSubtitle =>
      'Dane te mają bezpośredni wpływ na ostrzeżenia żywieniowe i ostrzeżenia o ryzyku pochodzące z modelu.';

  @override
  String get profile_statsTitle => 'Stan użytkowy';

  @override
  String get profile_statsSubtitle =>
      'Bazując na danych z analizy, które zostały zsynchronizowane z tym kontem.';

  @override
  String get profile_analysisCount => 'Analizy';

  @override
  String get profile_healthyFood => 'Zdrowe';

  @override
  String get profile_attentionFood => 'Oglądaj';

  @override
  String get profile_accountSection => 'Konto i usługi';

  @override
  String get profile_accountSectionDesc =>
      'Zarządzaj kontem, przeglądaj przewodniki i zrozum wykorzystanie danych.';

  @override
  String get profile_helpDesc =>
      'Wysyłanie, rozpoznawanie, analiza i przewodnik historii';

  @override
  String get profile_privacyPolicyDesc =>
      'Jak zajmujemy się danymi zdrowotnymi, obrazami i wynikami analizy';

  @override
  String get profile_icpRecord => 'Rejestr ICP';

  @override
  String get profile_deleteAccountDesc =>
      'Na stałe usuń konto i całą historię analiz';

  @override
  String get profile_signOutDesc => 'Wyloguj się i kontynuuj jako gość';

  @override
  String get profile_pro => 'Ingredient Detective Pro';

  @override
  String get profile_upgradePro => 'Przejdź na Pro';

  @override
  String get profile_proActive => 'Aktywne';

  @override
  String get profile_proInactive => 'Nieaktywne';

  @override
  String get profile_proEnabledDesc =>
      'Aktywne przesyłanie obrazu i analiza tekstu odblokowane';

  @override
  String get profile_proDisabledDesc =>
      'Nieaktywne subskrybowanie do odblokowania kamery, galerii i ręcznej analizy wejścia';

  @override
  String get profile_checkingStatus => 'Sprawdzanie statusu subskrypcji...';

  @override
  String get profile_signOutTitle => 'Wyloguj się';

  @override
  String get profile_signOutContent =>
      'Aby zobaczyć historię, trzeba będzie zalogować się ponownie. Wylogować się?';

  @override
  String get profile_cancel => 'Anuluj';

  @override
  String get profile_signOutConfirm => 'Wyloguj się';

  @override
  String get profile_deleteAccountTitle => 'Usuń konto';

  @override
  String get profile_deleteAccountContent =>
      'Twoje konto, historia analizy i informacje zdrowotne zostaną trwale usunięte i nie mogą zostać odzyskane. Potwierdzić?';

  @override
  String get profile_deleteAccountConfirm => 'Usuń konto';

  @override
  String get profile_finalConfirmTitle => 'Ostateczne potwierdzenie';

  @override
  String get profile_finalConfirmContent =>
      'To działanie jest nieodwracalne. Potwierdzenie natychmiast usunie konto i wszystkie dane.';

  @override
  String get profile_thinkAgain => 'Pomyśl jeszcze raz.';

  @override
  String get profile_accountDeleted => 'Konto usunięte';

  @override
  String get profile_deleteFailed => 'Usuń nieudany:';

  @override
  String get profile_healthDialogTitle => 'Informacje osobiste i zdrowotne';

  @override
  String get profile_nickname => 'Pseudonim';

  @override
  String get profile_gender => 'Płeć';

  @override
  String get profile_height => 'Wysokość (cm)';

  @override
  String get profile_weight => 'Masa ciała (kg)';

  @override
  String get profile_healthHistory => 'Historia zdrowia';

  @override
  String get profile_healthHistoryHint =>
      'Np. nadciśnienie tętnicze, nietolerancja glukozy, choroba nerek (nieobowiązkowo)';

  @override
  String get profile_healthNote =>
      'Analiza wykorzystuje te dane do indywidualnych wskazówek, takich jak wysoki cukier lub wysoki poziom składników soli alertów.';

  @override
  String get profile_healthConsent =>
      'Zgadzam się na przesłanie powyższych danych zdrowotnych do zewnętrznej usługi AI wyłącznie na potrzeby tej analizy.';

  @override
  String get profile_healthConsentRequired =>
      'Proszę najpierw przeczytać i zgodzić się na ogłoszenie o ochronie zdrowia.';

  @override
  String get profile_save => 'Zapisz';

  @override
  String get profile_ok => 'OK';

  @override
  String get profile_male => 'Mężczyzna';

  @override
  String get profile_female => 'Kobieta';

  @override
  String get profile_otherGender => 'Inna';

  @override
  String get profile_noDisclose => 'Wolę nie podawać';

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
    return 'Historia: $v';
  }

  @override
  String get profile_noHealthData =>
      'Dodaj informacje zdrowotne dla indywidualnych alertów dietetycznych w wynikach analizy.';

  @override
  String get profile_helpTitle => 'Pomoc';

  @override
  String get profile_helpStep1 =>
      '1. Wyślij obraz pakietu żywności lub ręcznie wprowadzić składniki na stronie analizy.';

  @override
  String get profile_helpStep2 =>
      '2. System ekstrahuje tekst składowy, a następnie model wykonuje analizę item- by- element.';

  @override
  String get profile_helpStep3 =>
      '3. Jeśli dodałeś informacje zdrowotne, wyniki będą zawierać spersonalizowane ostrzeżenia żywieniowe.';

  @override
  String get profile_helpStep4 =>
      '4. Każda analiza jest automatycznie zapisywana do historii Twojego konta.';

  @override
  String get profile_loginPromptTitle => 'Zaloguj się na pełne funkcje';

  @override
  String get profile_loginPromptDesc =>
      'Zaloguj się, aby zobaczyć historię analizy, zarządzać swoim profilem zdrowia i uzyskać spersonalizowane ostrzeżenia żywieniowe.';

  @override
  String get profile_loginButton => 'Zaloguj się / Utwórz konto';

  @override
  String get ocr_review_title => 'Składniki przeglądu';

  @override
  String ocr_review_description(Object count) {
    return 'Poniżej znajduje się wynik OCR. Możesz edytować lub dodawać zawartość przed rozpoczęciem analizy.\nOCR zidentyfikował $count składniki.';
  }

  @override
  String get ocr_review_enterContent => 'Proszę podać zawartość składnika';

  @override
  String get ocr_review_productName => 'Nazwa produktu (nieobowiązkowo)';

  @override
  String get ocr_review_productNameHint => 'np. jogurt aromatyzowany';

  @override
  String get ocr_review_ingredients => 'Składniki';

  @override
  String get ocr_review_ingredientsHint =>
      'np. mąka pszenna, cukier, olej roślinny, sól, smaki';

  @override
  String get ocr_review_delimiterHint =>
      'Wskazówka: Oddzielne składniki z przecinkami, średnikami, lub pęknięcia linii. Informacje o odżywianiu (białko, tłuszcz, itp.) mogą być również przechowywane dla pełniejszej analizy.';

  @override
  String get ocr_review_proOnly => 'Tylko członkowie Pro';

  @override
  String get ocr_review_later => 'Później.';

  @override
  String get ocr_review_upgradePro => 'Przejdź na Pro';

  @override
  String get ocr_review_back => 'Wstecz';

  @override
  String get ocr_review_analyzing => 'Analizując wyniki';

  @override
  String get ocr_review_startAnalysis => 'Rozpocznij analizę';

  @override
  String get ocr_review_analysisFailed => 'Analiza nie powiodła się:';

  @override
  String get login_forgotPasswordUnavailable =>
      'Zapomniałeś hasła? · support@ingredient-detective.com';

  @override
  String get common_ok => 'OK';

  @override
  String get common_close => 'Zamknij';

  @override
  String get common_view => 'Zobacz';

  @override
  String get common_remove => 'Usuń';

  @override
  String get common_undo => 'Cofnij';

  @override
  String get common_failed => 'Proszę spróbować później.';

  @override
  String get common_loadFailed =>
      'Nie można wczytać. Proszę spróbować ponownie.';

  @override
  String get home_feedback => 'Opinie';

  @override
  String get home_duels => 'Pojedynki';

  @override
  String get home_duelTitle => 'Pojedynki detektywów';

  @override
  String get camera_unavailable => 'Kamera nie jest dostępna.';

  @override
  String get camera_initFailure => 'Nie można uruchomić kamery.';

  @override
  String get camera_takeFailure => 'Nie mogłem zrobić zdjęcia.';

  @override
  String get camera_pickFailure => 'Nie można wybrać zdjęcia.';

  @override
  String get camera_frameMeal => 'Dopasować cały posiłek w kadrze.';

  @override
  String get camera_frameLabel => 'Dopasuj pełną listę składników w ramce.';

  @override
  String get camera_capture => 'Zrób zdjęcie.';

  @override
  String get camera_angle =>
      'Fotografować całą płytę z góry pod kątem w dobrym świetle.';

  @override
  String get camera_center =>
      'Wyśrodkuj listę składników i trzymaj cały tekst w centrum uwagi.';

  @override
  String get camera_switch => 'Zmień aparat';

  @override
  String get camera_quotaLoading => 'Sprawdzanie dziennego limitu';

  @override
  String get camera_quick => 'Szybka analiza';

  @override
  String get camera_meal => 'Kalorie';

  @override
  String get camera_label => 'Skład';

  @override
  String get camera_question => 'Ile to kalorii?';

  @override
  String get camera_selectLabel => 'Wybierz zdjęcie etykiety';

  @override
  String get camera_nutrients =>
      'Zrób zdjęcie całego talerza, aby oszacować kalorie, białko, tłuszcze i węglowodany.';

  @override
  String get camera_clearLabel => 'Wybierz jasny obraz całej listy składników.';

  @override
  String get camera_selectPhoto => 'Wybierz zdjęcie';

  @override
  String get camera_takeMeal => 'Zrób zdjęcie posiłku';

  @override
  String get camera_mealCost => 'Rozpoznanie posiłku zużywa jedną analizę.';

  @override
  String get camera_cardRule =>
      'Karty do pojedynków można tworzyć tylko z analizy zdjęć.';

  @override
  String get meal_breakfast => 'Śniadanie';

  @override
  String get meal_lunch => 'Obiad';

  @override
  String get meal_dinner => 'Kolacja';

  @override
  String get meal_snack => 'Przekąska';

  @override
  String get meal_energy => 'Kalorie';

  @override
  String get meal_carbs => 'Węglowodany';

  @override
  String get meal_fat => 'Tłuszcze';

  @override
  String get meal_protein => 'Białko';

  @override
  String get meal_grams => 'g';

  @override
  String get meal_kcal => 'kcal';

  @override
  String get meal_unchanged => 'Mniej więcej taki sam jak pierwotny posiłek';

  @override
  String meal_more(Object amount) {
    return 'O $amount więcej niż pierwotnie';
  }

  @override
  String meal_less(Object amount) {
    return 'O $amount mniej niż pierwotnie';
  }

  @override
  String get meal_recheck => 'Sprawdź wielkość porcji i żywności.';

  @override
  String meal_tip(Object food, Object nutrient) {
    return 'Aby zmienić ilość składnika „$nutrient”, zacznij od głównego źródła, czyli $food.';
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
  String get meal_editTime => 'Zmień porę posiłku';

  @override
  String get meal_future => 'Czas posiłku nie może być w przyszłości.';

  @override
  String get meal_timeAuto =>
      'Zmiana czasu aktualizuje typ posiłku. Możesz go wybrać ręcznie.';

  @override
  String get meal_time => 'Pora posiłku';

  @override
  String get meal_prev => 'Poprzedni dzień';

  @override
  String get meal_next => 'Następny dzień';

  @override
  String meal_today(Object count) {
    return 'Dzisiaj · Liczba posiłków: $count';
  }

  @override
  String meal_day(Object count) {
    return 'Dzienne spożycie · Posiłki: $count';
  }

  @override
  String meal_estimate(Object value) {
    return '≈ $value kcal';
  }

  @override
  String meal_range(Object range) {
    return 'Szacowany zakres: $range kcal';
  }

  @override
  String get meal_selectionTime =>
      'Czas zdjęcia niedostępny. Korzystanie z czasu wyboru.';

  @override
  String get meal_photoTime => 'Używając czasu, w którym zrobiono zdjęcie.';

  @override
  String get meal_badPhoto =>
      'Nie można odczytać zdjęcia. Wybierz obraz JPEG lub PNG.';

  @override
  String get meal_noFood => 'Nie wykryto jedzenia.';

  @override
  String get meal_quota =>
      'Dzienny limit osiągany. Spróbuj jutro lub wymienić punkty na więcej analiz.';

  @override
  String get meal_invalid => 'Spróbuj zrobić zdjęcie pod innym kątem.';

  @override
  String get meal_failed =>
      'Oszacuj nieosiągalny. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get meal_confirm => 'Potwierdź zdjęcie posiłku';

  @override
  String get meal_title => 'Szacowane kalorie';

  @override
  String get meal_review => 'Oszacuj kaloryczność posiłku';

  @override
  String get meal_uploadNotice =>
      'Po potwierdzeniu zdjęcie posiłku i dane zdrowotne, na udostępnienie których wyrażono zgodę, zostaną wysłane do Qwen. Nasz serwer zapisuje wynik oszacowania, ale nie zdjęcie. Unikaj zdjęć z danymi osobowymi.';

  @override
  String get meal_cost => 'Rozpoznanie posiłku zużywa jedną analizę.';

  @override
  String get meal_busy => 'Rozpoznawanie żywności…';

  @override
  String get meal_send => 'Prześlij i oszacuj';

  @override
  String get meal_again => 'Oszacuj ponownie';

  @override
  String get meal_reselect => 'Wybierz inne zdjęcie';

  @override
  String get meal_weight => 'Zjedzona ilość';

  @override
  String get meal_weightHint => '0.1–10000 g';

  @override
  String get meal_unsaved => 'Niezapisane zmiany';

  @override
  String get meal_discard => 'Odrzuć zmiany';

  @override
  String meal_saved(Object date, Object type) {
    return '✓ $date · $type';
  }

  @override
  String get meal_advice => 'Porady żywieniowe';

  @override
  String get meal_include => 'Wlicz do bilansu dnia';

  @override
  String get meal_includeHint =>
      'Licz kalorie i składniki odżywcze przy użyciu aktualnych porcji.';

  @override
  String get meal_excludeHint =>
      'Zapisz szacunkową wartość bez dodawania jej do sumy.';

  @override
  String get meal_scale =>
      'Scale pozostałych żywności z ich oryginalnych porcji';

  @override
  String get meal_half => 'Pół porcji';

  @override
  String get meal_one => 'Jedna porcja';

  @override
  String get meal_two => 'Dwie porcje';

  @override
  String get meal_items => 'Skład posiłku';

  @override
  String get meal_edit => 'Dotknij produktu, aby zmienić jego masę.';

  @override
  String get meal_autoSave =>
      'Dotknij produktu, aby zmienić masę. Zmiany zapisują się automatycznie bez zużycia kolejnej analizy.';

  @override
  String get meal_saveFailed => 'Nie udało się zapisać. Dotknij, aby ponowić.';

  @override
  String get meal_restore => 'Przywróć pierwotny posiłek';

  @override
  String get meal_editWeight => 'Zmień wagę';

  @override
  String meal_removed(Object food) {
    return 'Usunięty $food';
  }

  @override
  String get meal_disclaimer =>
      'Zdjęcia nie mogą pokazywać dokładnych porcji, oleju lub sosów. Kalorie i składniki odżywcze są szacunkowe, a nie porady medycznej.';

  @override
  String get meal_back => 'Wróć do historii';

  @override
  String get meal_new => 'Kolejny posiłek';

  @override
  String get history_today => 'Dzisiaj';

  @override
  String get history_daily => 'Dziennie';

  @override
  String get history_recent => 'Ostatnie';

  @override
  String get history_excluded => 'Wyłączone z pobrania';

  @override
  String history_counted(Object value) {
    return '✓ ≈ $value kcal';
  }

  @override
  String history_moved(Object date) {
    return 'Przeniesiony do $date r.';
  }

  @override
  String get history_emptyDay => 'Brak pasujących rekordów na ten dzień.';

  @override
  String get duel_alreadyMinted => 'Ta analiza ma już kartę.';

  @override
  String get duel_unverifiedError =>
      'Karty z ręcznych wpisów nie mogą być wymienione.';

  @override
  String get duel_full =>
      'Brak darmowych szczelin. Wycofaj kartę lub wykup punkty dla gniazda.';

  @override
  String get duel_alreadyListed => 'Ta karta jest już na rynku.';

  @override
  String get duel_usedError => 'Ta karta już walczyła.';

  @override
  String get duel_defendedError =>
      'Ta karta została już zakwestionowana i nie może być wymieniony ponownie.';

  @override
  String get duel_limit =>
      'Dzisiejszy limit pojedynków wyczerpany. Spróbuj jutro lub wymień punkty.';

  @override
  String get duel_own => 'Nie możesz kwestionować własnej karty.';

  @override
  String get duel_insufficient => 'Za mało punktów';

  @override
  String get duel_maxError => 'Maksymalny osiągnięty poziom.';

  @override
  String get duel_closed => 'Sprawdź inną kartę.';

  @override
  String get duel_missing => 'Brak dostępnych składników tej karty.';

  @override
  String get duel_points => 'Punkty detektywa';

  @override
  String duel_record(Object draws, Object losses, Object wins) {
    return 'Wygrana $wins · Przegrana $losses · Remis $draws';
  }

  @override
  String get duel_redeem => 'Wymień';

  @override
  String get duel_analyses => 'Analizy dzisiaj';

  @override
  String get duel_today => 'Pojedynki dziś';

  @override
  String get duel_slots => 'Miejsca';

  @override
  String get duel_cards => 'Moje karty';

  @override
  String get duel_market => 'Rynek';

  @override
  String get duel_reports => 'Wyniki';

  @override
  String get duel_empty => 'Brak kart';

  @override
  String get duel_emptyHint =>
      'Wybierz zdjęcie etykiety › Rozpocznij analizę › Utwórz';

  @override
  String get duel_listed => 'Wystawiona';

  @override
  String get duel_unverified => 'Tylko kolekcja';

  @override
  String get duel_challenged => 'Już kwestionowane';

  @override
  String get duel_list => 'Wystaw';

  @override
  String get duel_listings => 'Moje oferty';

  @override
  String get duel_keep => 'Zwycięski obrońca zostaje na rynku.';

  @override
  String get duel_flipHint => 'Do odkrycia kart widać tylko ich rewersy.';

  @override
  String get duel_marketEmpty => 'Brak dostępnych kart';

  @override
  String get duel_wait => 'Wypisz kartę i czekaj, aż inni detektywi cię wyzwą.';

  @override
  String duel_challenges(Object count) {
    return 'Wyzwania: $count';
  }

  @override
  String duel_counts(Object additives, Object ingredients) {
    return 'Składniki $ingredients · Dodatki $additives';
  }

  @override
  String get duel_yours => 'Twoja lista';

  @override
  String get duel_withdraw => 'Wycofaj';

  @override
  String get duel_challenge => 'Wyzwij';

  @override
  String get duel_noResults => 'Brak wyników';

  @override
  String get duel_start =>
      'Wybierz kartę z rynku, porównać zdrowie lub szkody i flip zobaczyć wynik.';

  @override
  String get duel_drawShort => 'Remis';

  @override
  String get duel_win => 'Wygrana';

  @override
  String get duel_loss => 'Przegrana';

  @override
  String get duel_attacked => 'Mój atak';

  @override
  String get duel_defended => 'Moja obrona';

  @override
  String get duel_health => 'Zdrowie';

  @override
  String get duel_harm => 'Szkodliwość';

  @override
  String duel_earned(Object points) {
    return '+$points pkt';
  }

  @override
  String get duel_listQuestion => 'Wystawić na rynku?';

  @override
  String duel_listConfirm(Object card) {
    return 'Wystaw kartę $card rewersem do góry. Po wygranej zostaje, a po przegranej lub remisie znika. Maksymalnie 3 wyzwania.';
  }

  @override
  String get duel_publish => 'Wystaw';

  @override
  String get duel_waiting => 'Wyznaczony i czekający na wyzwanie.';

  @override
  String get duel_listFailed => 'Nie można wypisać karty. Spróbuj ponownie.';

  @override
  String get duel_withdrawn => 'Odwołuję listę.';

  @override
  String get duel_withdrawFailed => 'Nie można pobrać karty. Spróbuj ponownie.';

  @override
  String get duel_noVerified => 'Brak zweryfikowanych kart do gry.';

  @override
  String get duel_failed => 'Wyzwanie nie powiodło się.';

  @override
  String get duel_flip => 'Pojedynek kart';

  @override
  String get duel_opponent => 'Rywal';

  @override
  String get duel_select => 'Wybierz kartę';

  @override
  String get duel_dimension => 'Wybierz kryterium';

  @override
  String get duel_healthMode => 'Zdrowie';

  @override
  String get duel_harmMode => 'Szkodliwość';

  @override
  String get duel_higherHealth => 'Wygrywa wyższy wynik zdrowia';

  @override
  String get duel_higherHarm => 'Wygrywa większa szkodliwość';

  @override
  String get duel_mine => 'Mój wynik';

  @override
  String get duel_play => 'Odkryj karty · 1 pojedynek';

  @override
  String get duel_rules =>
      'Karta przeciwnika jest ukryta do czasu rozstrzygnięcia przez serwer. Każda karta może zaatakować raz. Po wygranej obronie pozostaje na rynku.';

  @override
  String get duel_draw => 'Remis';

  @override
  String get duel_attackWin => 'Wygrany atak';

  @override
  String get duel_defenseWin => 'Udana obrona';

  @override
  String get duel_attackLoss => 'Przegrany atak';

  @override
  String get duel_defenseLoss => 'Nieudana obrona';

  @override
  String get duel_youAttack => 'Twój atak';

  @override
  String get duel_theyAttack => 'Ich atak';

  @override
  String get duel_youDefend => 'Twoja obrona';

  @override
  String get duel_theyDefend => 'Ich obrona';

  @override
  String get duel_fixed =>
      'Wyniki są stałe przy tworzeniu kart. Serwer decyduje o wyniku.';

  @override
  String duel_redeemTitle(Object item) {
    return 'Wymienić na $item?';
  }

  @override
  String duel_price(Object cost) {
    return '$cost pkt';
  }

  @override
  String get duel_accept => 'Potwierdź wymianę';

  @override
  String duel_redeemed(Object item) {
    return 'Wymieniono · $item';
  }

  @override
  String get duel_redeemFailed => 'Wymiana nie powiodła się.';

  @override
  String get duel_earnMore => 'Wygrywaj pojedynki, aby zdobywać punkty.';

  @override
  String get duel_expires =>
      'Zdobywaj punkty w pojedynkach. Dodatkowe limity wygasają z końcem dnia.';

  @override
  String get duel_max => 'Maksymalnie';

  @override
  String get duel_pending => 'Wymiana punktów…';

  @override
  String get duel_ingredientCount => 'Składniki';

  @override
  String get duel_additives => 'Dodatki';

  @override
  String get duel_highRisk => 'Wysokie ryzyko';

  @override
  String get duel_caution => 'Uwaga';

  @override
  String get duel_verification => 'Weryfikacja';

  @override
  String get duel_verified => 'Zweryfikowana';

  @override
  String get duel_collection => 'Tylko kolekcja';

  @override
  String get duel_attack => 'Atak';

  @override
  String get duel_used => 'Użyta';

  @override
  String get duel_available => '1 użycie';

  @override
  String get duel_defense => 'Obrona';

  @override
  String get duel_canList => 'Może być wymienione raz';

  @override
  String get duel_ingredients => 'Pełny wykaz składników';

  @override
  String duel_frozen(Object version) {
    return 'Punkty karciane są ustalane przy tworzeniu (wersja $version). Nowe zasady nie zmienią tej karty.';
  }

  @override
  String get duel_legendary => 'Legendarna';

  @override
  String get duel_epic => 'Epicka';

  @override
  String get duel_rare => 'Rzadka';

  @override
  String get duel_common => 'Zwykła';

  @override
  String get duel_detective => 'Detektyw';

  @override
  String get duel_reset => 'Reset jutro';

  @override
  String get duel_simple => 'Bardzo mało składników';

  @override
  String get duel_clean => 'Brak istotnych zagrożeń';

  @override
  String get duel_reveal => 'Przewróć, aby ujawnić wyniki.';

  @override
  String get duel_created => 'Dodano do kolekcji · Pojedynki › Moje karty';

  @override
  String get duel_manual =>
      'Użyj zdjęcia zamiast manualnego wejścia do tworzenia karty.';

  @override
  String get duel_noData => 'Brak dostępnych składników do tej analizy.';

  @override
  String get duel_mintFailed => 'Nie można utworzyć karty. Spróbuj ponownie.';

  @override
  String get duel_manualHint =>
      'Ręczne wpisy nie mogą stać się kartami. Analizować zdjęcie i tworzyć kartę na dole wyników.';

  @override
  String get duel_added => 'Dodano do kolekcji';

  @override
  String get duel_create => 'Utwórz kartę z tej analizy';

  @override
  String get duel_listHint => 'Pojedynki › Moje karty › Wystaw';

  @override
  String get duel_canTrade => 'Pojedynki › Wystaw';

  @override
  String get duel_cardHint =>
      'Karta utrzymuje ten wynik. Tylko wskazówki na plecach są widoczne na rynku.';

  @override
  String get duel_mint => 'Utwórz';

  @override
  String get auth_invalid => 'Nieprawidłowy e-mail lub hasło.';

  @override
  String get auth_registered =>
      'Email już zarejestrowany. Zaloguj się zamiast tego.';

  @override
  String get auth_unavailable => 'Usługa niedostępna. Spróbuj później.';

  @override
  String get profile_version => 'Bieżąca wersja';

  @override
  String get profile_update => 'Sprawdź aktualizacje';

  @override
  String get profile_appStore => 'Aktualizuj aplikację z App Store.';

  @override
  String get profile_upToDate => 'Twoja aplikacja jest aktualna.';

  @override
  String get profile_checking => 'Sprawdzanie aktualizacji';

  @override
  String get update_downloadError => 'Pobieranie zakończone niepowodzeniem';

  @override
  String get update_browser =>
      'Zamiast tego otwórz stronę pobierania w przeglądarce.';

  @override
  String get update_retry =>
      'Pobieranie nie powiodło się. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get update_open => 'Otwórz stronę pobierania';

  @override
  String get update_permission => 'Wymagane zezwolenie na instalację';

  @override
  String get update_installHelp =>
      'Pozwól tej aplikacji zainstalować aktualizacje w ustawieniach systemowych i spróbuj ponownie.';

  @override
  String get update_busy => 'Pobieranie aktualizacji';

  @override
  String get update_available => 'Aktualizacja dostępna';

  @override
  String get update_changes =>
      'Ta aktualizacja zawiera ulepszenia i poprawki błędów.';

  @override
  String get update_distributor =>
      'Ta aktualizacja z Pgyer zastępuje bieżącą wersję i zachowuje historię analizy.';

  @override
  String get update_now => 'Aktualizuj';

  @override
  String get permission_camera => 'Wymagany dostęp do kamery';

  @override
  String get permission_photos => 'Wymagany dostęp do zdjęć';

  @override
  String get permission_cameraPurpose =>
      'Użyj aparatu, aby zrobić zdjęcie posiłku lub listy składników do analizy.';

  @override
  String get permission_photosPurpose =>
      'Wybierz zdjęcia posiłków lub list składników do analizy.';

  @override
  String get permission_hint =>
      'Umożliw dostęp do tej aplikacji w ustawieniach urządzenia, a następnie wróć i spróbuj ponownie.';

  @override
  String get permission_closeApp => 'Zamknij aplikację';
}
