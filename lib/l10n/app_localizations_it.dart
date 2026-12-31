// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get common_cancel => 'Annulla';

  @override
  String get common_confirm => 'Conferma';

  @override
  String get common_back => 'Indietro';

  @override
  String get common_save => 'Salva';

  @override
  String get common_loading => 'Caricamento...';

  @override
  String get common_error => 'Qualcosa non va.';

  @override
  String get common_retry => 'Riprova';

  @override
  String get home_title => 'Ingredient Detective';

  @override
  String get home_scanButton => 'Scansiona';

  @override
  String get home_inputButton => 'Inserisci a mano';

  @override
  String get profile_language => 'Lingua';

  @override
  String get profile_signOut => 'Esci';

  @override
  String get profile_healthProfile => 'Profilo di salute';

  @override
  String get profile_editProfile => 'Modifica dati sanitari';

  @override
  String get profile_subscription => 'Abbonamento';

  @override
  String get profile_help => 'Aiuto';

  @override
  String get profile_privacyPolicy => 'Informativa sulla privacy';

  @override
  String get profile_deleteAccount => 'Elimina account';

  @override
  String get analysis_score => 'Punteggio salute';

  @override
  String get analysis_compliance => 'Controllo dell\'etichetta';

  @override
  String get analysis_complianceNoObviousIssue =>
      'Nessun problema evidente trovato';

  @override
  String get analysis_complianceCheckLabel => 'Controllare l\'etichetta';

  @override
  String get analysis_complianceInsufficient => 'Non abbastanza informazioni';

  @override
  String get analysis_scoreBasis => 'Dettagli del punteggio';

  @override
  String get analysis_scoreBasisHighRiskAdditive => 'Additivi ad alto rischio';

  @override
  String get analysis_scoreBasisCautionAdditive => 'Additivi da guardare';

  @override
  String get analysis_scoreBasisAdditiveCount => 'Molti additivi';

  @override
  String get analysis_scoreBasisSugarFirst =>
      'Zucchero nei primi tre ingredienti';

  @override
  String get analysis_scoreBasisSaltFirst =>
      'Sale/sodio nei primi tre ingredienti';

  @override
  String get analysis_scoreBasisFatFirst =>
      'Olio/grasso nei primi tre ingredienti';

  @override
  String get analysis_scoreBasisUltraProcessed =>
      'Contiene aromi, coloranti e addensanti';

  @override
  String get analysis_scoreBasisProcessingHigh => 'Altamente elaborato';

  @override
  String get analysis_basisVerified => 'Baside';

  @override
  String get analysis_basisUnverified => 'Giudizio del modello';

  @override
  String get analysis_streamWaitingHeader =>
      'Leggere la lista degli ingredienti...';

  @override
  String get analysis_streamGenerating =>
      'Analizzando gli ingredienti uno per uno...';

  @override
  String analysis_quotaRemaining(Object count) {
    return '$count analisi lasciate oggi';
  }

  @override
  String get analysis_quotaExceeded =>
      'Limite giornaliero raggiunto. Si prega di riprovare domani.';

  @override
  String get analysis_rateLimited =>
      'Troppe richieste. Si prega di riprovare a breve.';

  @override
  String get analysis_cachedHint =>
      'Questa lista degli ingredienti è stata analizzata prima; i risultati sono riutilizzati';

  @override
  String get analysis_retry => 'Riprova';

  @override
  String get analysis_errorGeneric =>
      'Analisi fallita. Si prega di riprovare più tardi.';

  @override
  String get analysis_errorTimeout =>
      'Analisi tempestiva. Si prega di riprovare.';

  @override
  String get analysis_errorOutput =>
      'Il modello ha restituito un risultato inaspettato. Si prega di riprovare.';

  @override
  String get analysis_errorNoIngredients =>
      'Non sono stati rilevati ingredienti. Recuperare la foto o immetterli manualmente.';

  @override
  String get analysis_errorImageTooLarge =>
      'L\'immagine è troppo grande o non supportato. Si prega di comprimerlo e riprovare.';

  @override
  String get analysis_warnings => 'Avvertenze';

  @override
  String get analysis_overallAssessment => 'Valutazione complessiva';

  @override
  String get analysis_personalizedAdvice => 'Consigli per voi';

  @override
  String get analysis_streamAdvice => 'Preparare consigli dietetici...';

  @override
  String get analysis_recommendations => 'Raccomandazioni';

  @override
  String get analysis_ingredients => 'Gli ingredienti';

  @override
  String get analysis_processing => 'Livello di elaborazione';

  @override
  String get error_sessionExpired =>
      'Sessione scaduta. Si prega di firmare nuovamente.';

  @override
  String get error_ocrFailed => 'OCR riconoscimento fallito';

  @override
  String get error_analysisFailed => 'Analisi fallita';

  @override
  String get error_networkError =>
      'Errore di rete. Si prega di controllare la connessione.';

  @override
  String get error_unknown => 'Un errore sconosciuto si è verificato';

  @override
  String get error_unauthorized => 'Non hai il permesso per questa azione';

  @override
  String get error_fetchHistoryFailed => 'Non ha caricato la storia';

  @override
  String get error_deleteFailed => 'Eliminare il mancato';

  @override
  String get error_accountDeleteFailed => 'Cancellazione dell\'account';

  @override
  String get error_subscriptionFailed =>
      'Non riuscito a ottenere lo stato dell\'abbonamento';

  @override
  String get error_syncSubscriptionFailed =>
      'Non sincronizzare lo stato dell\'abbonamento';

  @override
  String get error_notConfigured => 'Backend API non configurato';

  @override
  String get error_analysisResultFailed =>
      'Non riuscita a ottenere risultati di analisi';

  @override
  String get home_startAnalysis => 'Avvia analisi';

  @override
  String get home_history => 'Cronologia';

  @override
  String get home_profile => 'Profilo';

  @override
  String get home_tagline =>
      'Scansione degli ingredienti, ottenere informazioni sulla salute';

  @override
  String get home_permissionTest => 'Test di autorizzazione';

  @override
  String get home_analysisTab => 'Scansiona';

  @override
  String get home_historyTab => 'Cronologia';

  @override
  String get guest_trial =>
      'Prova un’analisi gratuita come ospite. Il risultato non verrà salvato.';

  @override
  String get guest_mealUpload =>
      'Dopo la conferma, la foto del pasto verrà inviata a Qwen. Evita foto con dati personali.';

  @override
  String get camera_loginPrompt =>
      'Prova gratuita utilizzata. Accedi per continuare.';

  @override
  String get camera_loginRegister => 'Accedi / Crea account';

  @override
  String get camera_proExclusive => 'Esclusiva';

  @override
  String get camera_proDescription =>
      'L\'analisi ingrediente è una funzione Pro, inclusa la scansione fotografica, l\'upload dell\'album e l\'ingresso manuale.';

  @override
  String get camera_later => 'Più tardi.';

  @override
  String get camera_upgradePro => 'Passa a Pro';

  @override
  String get camera_cropTitle => 'Seleziona l\'area degli ingredienti';

  @override
  String get camera_confirm => 'Conferma';

  @override
  String get camera_ocrFailedMessage =>
      'Non è possibile estrarre il testo dell\'ingrediente da questa immagine. Prova una foto più chiara della lista degli ingredienti, o inserisci gli ingredienti manualmente.';

  @override
  String get camera_ocrError => 'OCR riconoscimento fallito';

  @override
  String get camera_manualInputError =>
      'Si prega di inserire almeno un ingrediente';

  @override
  String get camera_manualInputTitle => 'Input manuale ingrediente';

  @override
  String get camera_imagePrefix => 'Immagine:';

  @override
  String get camera_productName => 'Nome del prodotto (opzionale)';

  @override
  String get camera_ingredientsLabel => 'Ingredienti';

  @override
  String get camera_ingredientsHint =>
      'ad esempio, farina, zucchero, olio vegetale, sale, aroma';

  @override
  String get camera_continueAnalysis => 'Continua l\'analisi';

  @override
  String get camera_error => 'Errore';

  @override
  String get camera_preparing => 'Preparazione dell\'analisi';

  @override
  String get camera_whatYouGet => 'Che cosa si ottiene';

  @override
  String get camera_healthScoreTitle => 'Valutazione della salute';

  @override
  String get camera_healthScoreDesc =>
      'Vedi se questo cibo vale la tua attenzione prima di decidere di acquistare.';

  @override
  String get camera_ingredientAnalysisTitle => 'Analisi degli ingredienti';

  @override
  String get camera_ingredientAnalysisDesc =>
      'Non solo identificare i nomi, ma spiegare il ruolo reale di ogni ingrediente.';

  @override
  String get camera_healthReminderTitle => 'Avvisi per la salute';

  @override
  String get camera_healthReminderDesc =>
      'Suggerimenti più mirati per gli utenti che gestiscono lo zucchero, il peso o le condizioni croniche.';

  @override
  String get camera_proActive =>
      'Pro è attivo. Foto e analisi di testo sbloccato.';

  @override
  String get camera_proLocked =>
      'Pro non attivato. Le funzioni di analisi sono bloccate.';

  @override
  String get camera_upgrade => 'Aggiornamento';

  @override
  String get camera_takePhotoDesc =>
      'Anteprima fotocamera aperta per catturare l\'elenco degli ingredienti direttamente.';

  @override
  String get camera_recommended => 'Fotografa gli ingredienti';

  @override
  String get camera_fromGallery => 'Galleria';

  @override
  String get camera_galleryDesc =>
      'Carica immagini di pacchetti esistenti per il riconoscimento e l\'analisi.';

  @override
  String get camera_manualInputDesc =>
      'Inserisci il nome del prodotto e il testo dell\'ingrediente manualmente quando non è disponibile alcuna immagine chiara.';

  @override
  String get camera_manualInputButton => 'Inserisci a mano';

  @override
  String get camera_photoTipsTitle => 'Come ottenere una foto più chiara';

  @override
  String get camera_mealTips =>
      'Montare l\'intera piastra nella cornice. È possibile fotografare diversi piatti insieme e regolare ogni porzione dopo.';

  @override
  String get camera_mealNote =>
      'Olio e ingredienti nascosti sono difficili da vedere. La gamma calorica è una stima.';

  @override
  String get camera_packageTips =>
      'Appiattire il pacchetto e affrontare la fotocamera direttamente all\'etichetta. Evitare l\'abbagliamento e includere l\'intera lista degli ingredienti.';

  @override
  String get camera_packageNote =>
      'Controllare e modificare gli ingredienti prima di rivedere l\'elaborazione, le note dell\'etichetta e la consulenza alimentare.';

  @override
  String get login_subtitleSignUp => 'Creare un account per iniziare';

  @override
  String get login_subtitleSignIn =>
      'Accedi per salvare e rivedere le tue analisi.';

  @override
  String get login_emailLogin => 'Accedi con Email';

  @override
  String get login_emailLabel => 'E-mail';

  @override
  String get login_emailHint => 'name@example.com';

  @override
  String get login_emailRequired => 'Inserisci la tua email';

  @override
  String get login_emailInvalid => 'Si prega di inserire una email valida';

  @override
  String get login_passwordLabel => 'Password';

  @override
  String get login_passwordHint => 'Almeno 6 caratteri';

  @override
  String get login_passwordRequired => 'Inserisci la tua password';

  @override
  String get login_passwordMinLength =>
      'La password deve essere almeno 6 caratteri';

  @override
  String get login_confirmPasswordLabel => 'Confermare la password';

  @override
  String get login_confirmPasswordHint => 'Reinserire la password';

  @override
  String get login_confirmPasswordRequired =>
      'Si prega di confermare la password';

  @override
  String get login_passwordsNotMatch => 'Le password non corrispondono';

  @override
  String get login_forgotPassword => 'Password dimenticata?';

  @override
  String get login_forgotPasswordTitle => 'Reimpostare la password';

  @override
  String get login_forgotPasswordLabel => 'E-mail';

  @override
  String get login_forgotPasswordHint => 'Inserisci la tua email registrata';

  @override
  String get login_forgotPasswordSend => 'Inviare Reset Email';

  @override
  String get login_forgotPasswordInvalidEmail =>
      'Inserisci un indirizzo email valido';

  @override
  String get login_signUpButton => 'Crea account';

  @override
  String get login_signInButton => 'Accedi';

  @override
  String get login_toggleSignUp => 'Non hai un account? Registrati';

  @override
  String get login_toggleSignIn => 'Hai già un account?';

  @override
  String get login_agreementSignUp => 'Con l\'iscrizione, accetti il nostro';

  @override
  String get login_agreementSignIn => 'Continuando, accetti il nostro';

  @override
  String get login_termsOfService => 'Termini di servizio';

  @override
  String get login_privacyPolicy => 'Informativa sulla privacy';

  @override
  String get login_and => 'e';

  @override
  String get login_icp => '鲁ICP备2026019011号-2A';

  @override
  String get login_googleFailed =>
      'Google segno in fallito, si prega di riprovare';

  @override
  String get login_appleFailed =>
      'Segnale di mele in fallito, si prega di riprovare';

  @override
  String get analysis_scoreExcellent => 'Ottimo';

  @override
  String get analysis_scoreGood => 'Buono';

  @override
  String get analysis_scoreFair => 'Discreto';

  @override
  String get analysis_scorePoor => 'Attenzione';

  @override
  String get analysis_processingLight => 'Poco lavorato';

  @override
  String get analysis_processingMedium => 'Moderatamente lavorato';

  @override
  String get analysis_processingHigh => 'Molto lavorato';

  @override
  String get analysis_processingUnknown => 'Sconosciuto';

  @override
  String get analysis_ingredientHigh => 'Rischio alto';

  @override
  String get analysis_ingredientSafe => 'Sicuro';

  @override
  String get analysis_ingredientCaution => 'Attenzione';

  @override
  String get analysis_ingredientAdditive => 'Additivo';

  @override
  String get analysis_ingredientNormal => 'Normale';

  @override
  String get analysis_unknownFood => 'Cibo sconosciuto';

  @override
  String get analysis_pendingModel => 'Risposta del modello in attesa';

  @override
  String get analysis_processingLabel => 'Lavorazione';

  @override
  String get analysis_resultTitle => 'Risultato analisi';

  @override
  String get analysis_ingredientSection => 'Analisi degli ingredienti';

  @override
  String get analysis_fieldFunction => 'Funzione';

  @override
  String get analysis_fieldNutrition => 'Nutrizione';

  @override
  String get analysis_fieldComplianceProcessing => 'Compliance/Procedimento';

  @override
  String get analysis_fieldRisk => 'Rischio';

  @override
  String get analysis_fieldAdvice => 'Consiglio';

  @override
  String get analysis_expandAll => 'Mostra tutti gli ingredienti';

  @override
  String get analysis_collapseAll => 'Ingredienti di ricaduta';

  @override
  String analysis_itemsRemaining(Object count) {
    return '$count più ingredienti nascosti';
  }

  @override
  String get analysis_generatingDetails =>
      'L\'analisi dettagliata degli ingredienti viene generata, si prega di attendere.';

  @override
  String get analysis_noDetails =>
      'Non sono ancora informazioni dettagliate sugli ingredienti.';

  @override
  String get analysis_detailFailed => 'Analisi dettagliata fallita';

  @override
  String get analysis_detailGenerating =>
      'Integrazione dell\'analisi dettagliata';

  @override
  String get analysis_detailError =>
      'Errore di aggiornamento del risultato dettagliato';

  @override
  String get analysis_detailFailedMessage =>
      'Il modello non ha restituito risultati strutturati utilizzabili. Si prega di riavviare l\'analisi.';

  @override
  String get analysis_detailGeneratingMessage =>
      'I risultati preliminari sono disponibili. L\'analisi dettagliata è in fase di integrazione. Si può aspettare o rinfrescare manualmente.';

  @override
  String get analysis_detailErrorMessage =>
      'L\'ultimo aggiornamento non ha avuto successo, ma i risultati visualizzati sono inalterati.';

  @override
  String get analysis_generating => 'Generazione';

  @override
  String get analysis_refetch => 'Risultati di recupero';

  @override
  String get analysis_refreshDetails => 'Dettagli di aggiornamento';

  @override
  String get analysis_extraInfo => 'Informazioni aggiuntive';

  @override
  String get analysis_extraDesc =>
      'Ulteriori reclami analisi e stato di aggiornamento mostrato qui.';

  @override
  String get analysis_disclaimer => 'Avvertenza';

  @override
  String get analysis_disclaimerContent =>
      'Questa analisi è generata da un modello AI dall\'elenco degli ingredienti e dalle fonti pubbliche. È solo per riferimento e non è consulenza medica o giuridica.\nInformazioni additive alimentari riferimenti GB 2760-2024 e fonti pubbliche.\nLa conformità regolamentare è determinata dai regolatori e dall\'etichetta del prodotto.\nConsultare un medico o dietista per specifiche preoccupazioni di salute.';

  @override
  String get analysis_reportClaimTitle => 'Analisi dei reclami';

  @override
  String get analysis_reportPollTitle => 'Stato di inquinamento';

  @override
  String get analysis_reportPollError => 'Ultimo errore di aggiornamento';

  @override
  String get analysis_reportDetailTitle => 'Stato di analisi dettagliata';

  @override
  String get analysis_reportDetailError =>
      'Analisi dettagliata degli ingredienti fallita';

  @override
  String get analysis_labelCompliance => 'Conformità';

  @override
  String get analysis_labelProcessing => 'Lavorazione';

  @override
  String get history_sourceImage => 'Scansione immagine';

  @override
  String get history_sourceManual => 'Inserisci a mano';

  @override
  String get history_sourceDefault => 'Analisi ingrediente';

  @override
  String get history_all => 'Tutti';

  @override
  String get history_meals => 'Calorie';

  @override
  String get history_adjusted => 'Porzione modificata';

  @override
  String get history_title => 'Analisi della storia';

  @override
  String get history_description =>
      'Toccare per i dettagli, tirare per rinfrescare o scorrere a sinistra per eliminare.';

  @override
  String history_metricTotal(Object count) {
    return 'Totale $count';
  }

  @override
  String history_metricHealthy(Object count) {
    return 'Salute $count';
  }

  @override
  String history_metricAttention(Object count) {
    return 'Attenzione $count';
  }

  @override
  String get history_emptyTitle => 'Nessuna cronologia delle analisi';

  @override
  String get history_emptyDesc =>
      'Prendere una foto pasto o ingrediente per salvare il vostro primo risultato.';

  @override
  String get history_deleteTitle => 'Conferma Cancella';

  @override
  String get history_deleteContent =>
      'Sei sicuro di voler eliminare questo record di analisi?';

  @override
  String get history_delete => 'Elimina';

  @override
  String get history_deleteSuccess => 'Eliminato con successo';

  @override
  String get history_unnamedProduct => 'Prodotto senza nome';

  @override
  String history_ingredientCount(Object count) {
    return '$count ingredienti';
  }

  @override
  String get duel_loginPrompt => 'Accedi per partecipare ai duelli';

  @override
  String get duel_loginDesc =>
      'Colleziona carte, sfida altri detective e consulta i risultati.';

  @override
  String get camera_ocrUnavailable =>
      'Il riconoscimento del testo non è disponibile.Riprova più tardi o inserisci gli ingredienti manualmente.';

  @override
  String get history_loginPrompt =>
      'Accedi per visualizzare la cronologia delle analisi';

  @override
  String get history_loginDesc =>
      'Iscriviti per rivedere le calorie, regolare le porzioni e rivisitare le analisi degli ingredienti.';

  @override
  String get history_loginButton => 'Accedi / Crea account';

  @override
  String get history_syncing => 'Sincronizzazione della storia...';

  @override
  String history_previewIngredients(Object count) {
    return 'Detetto $count ingredienti. Toccare per vedere l\'analisi dettagliata.';
  }

  @override
  String get history_previewDefault =>
      'Visualizza l\'analisi completa degli ingredienti e consigli personalizzati.';

  @override
  String get subscription_purchaseCancelled => 'Acquisto annullato';

  @override
  String get subscription_purchaseFailed =>
      'Acquisto fallito, si prega di riprovare più tardi';

  @override
  String get subscription_purchaseError => 'Acquisto fallito';

  @override
  String get subscription_restoreSuccess => 'Acquisti ripristinati';

  @override
  String get subscription_restoreNotFound =>
      'Nessun acquisto trovato per ripristinare';

  @override
  String get subscription_restoreFailed =>
      'Ripristino fallito, si prega di riprovare più tardi';

  @override
  String get subscription_restoreError => 'Ripristino fallito';

  @override
  String get subscription_planAnnual => 'Annuale';

  @override
  String get subscription_planAnnualDesc =>
      'Analisi foto illimitata, caricamento degli album e input manuale per un anno intero, con consigli di salute personalizzati';

  @override
  String get subscription_planQuarterly => 'Trimestrale';

  @override
  String get subscription_planQuarterlyDesc =>
      'Analisi foto illimitata, caricamento degli album e input manuale per tre mesi';

  @override
  String get subscription_planMonthly => 'Mensile';

  @override
  String get subscription_planMonthlyDesc =>
      'Analisi foto illimitata, caricamento degli album e input manuale';

  @override
  String get subscription_planDurationYear => '1 anno';

  @override
  String get subscription_planDurationQuarter => '3 mesi';

  @override
  String get subscription_planDurationMonth => '1 mese';

  @override
  String get subscription_bestValue => 'Miglior rapporto qualità-prezzo';

  @override
  String get subscription_unitDay => 'giorno';

  @override
  String get subscription_unitWeek => 'settimana';

  @override
  String get subscription_unitMonth => 'mese';

  @override
  String get subscription_unitYear => 'anno';

  @override
  String get subscription_trialPrefix => 'Prove libere';

  @override
  String get subscription_title => 'Passa a Pro';

  @override
  String get subscription_loadError =>
      'Non è possibile caricare le opzioni di abbonamento';

  @override
  String get subscription_retryHint => 'Riprova più tardi.';

  @override
  String get subscription_infoTitle => 'Informazioni sull\'abbonamento';

  @override
  String get subscription_infoContent =>
      'Iscriviti per sbloccare: analisi fotografica, analisi di caricamento degli album, input manuale dell\'ingrediente.\nIl pagamento verrà addebitato sul tuo account iTunes. Abbonamento auto-renews entro 24 ore prima della fine del periodo corrente. Gestisci o annulla il rinnovo automatico nelle impostazioni dell\'account iTunes.';

  @override
  String get subscription_termsOfService => 'Termini di servizio';

  @override
  String get subscription_privacyPolicy => 'Informativa sulla privacy';

  @override
  String get subscription_restorePurchases => 'Ripristinare gli acquisti';

  @override
  String subscription_trialRenewal(Object price, Object trialInfo) {
    return '$trialInfo, poi rinnova al $price. Annulla in qualsiasi momento.';
  }

  @override
  String get subscription_subscribeNow => 'Iscriviti ora';

  @override
  String get profile_defaultUserName => 'Utente';

  @override
  String get profile_loggedInUser => 'Firmato';

  @override
  String get profile_emailBound => 'Verificato';

  @override
  String get profile_supabaseAccount => 'account supabase';

  @override
  String get profile_healthProfileEnabled =>
      'L\'analisi includerà consigli personalizzati in base ai dati sulla salute.';

  @override
  String get profile_healthProfileDisabled =>
      'Completa il tuo profilo sanitario per una valutazione più accurata dello zucchero, del sale e degli additivi per le tue esigenze.';

  @override
  String get profile_editHealthInfo => 'Modifica dati sanitari';

  @override
  String get profile_addHealthInfo => 'Aggiungi informazioni sulla salute';

  @override
  String get profile_healthInfoTitle => 'Informazioni sulla salute';

  @override
  String get profile_healthInfoSubtitle =>
      'Questi dati influenzano direttamente gli avvisi dietetici e le avvertenze di rischio dal modello.';

  @override
  String get profile_statsTitle => 'Stats di utilizzo';

  @override
  String get profile_statsSubtitle =>
      'Sulla base dei record di analisi sincronizzati con questo account.';

  @override
  String get profile_analysisCount => 'Analisi';

  @override
  String get profile_healthyFood => 'Salute';

  @override
  String get profile_attentionFood => 'Guarda';

  @override
  String get profile_accountSection => 'Account & Servizi';

  @override
  String get profile_accountSectionDesc =>
      'Gestire il tuo account, visualizzare le guide e comprendere l\'utilizzo dei dati.';

  @override
  String get profile_helpDesc =>
      'Guida di carico, riconoscimento, analisi e storia';

  @override
  String get profile_privacyPolicyDesc =>
      'Come gestiamo dati sanitari, immagini e risultati di analisi';

  @override
  String get profile_icpRecord => 'Registrazione ICP';

  @override
  String get profile_deleteAccountDesc =>
      'Eliminare permanentemente l\'account e tutta la cronologia delle analisi';

  @override
  String get profile_signOutDesc => 'Esci e continua come ospite';

  @override
  String get profile_pro => 'Ingredient Detective Pro';

  @override
  String get profile_upgradePro => 'Passa a Pro';

  @override
  String get profile_proActive => 'Attivo';

  @override
  String get profile_proInactive => 'Inattivo';

  @override
  String get profile_proEnabledDesc =>
      'Attivo — Caricamento delle immagini e analisi del testo sbloccato';

  @override
  String get profile_proDisabledDesc =>
      'Inattiva — abbonarsi a sbloccare la fotocamera, la galleria e l\'analisi manuale di input';

  @override
  String get profile_checkingStatus =>
      'Controllare lo stato dell\'abbonamento...';

  @override
  String get profile_signOutTitle => 'Esci';

  @override
  String get profile_signOutContent =>
      'Dovrai accedere di nuovo per vedere la cronologia. Uscire?';

  @override
  String get profile_cancel => 'Annulla';

  @override
  String get profile_signOutConfirm => 'Esci';

  @override
  String get profile_deleteAccountTitle => 'Elimina account';

  @override
  String get profile_deleteAccountContent =>
      'Il tuo account, tutta la cronologia delle analisi e le informazioni sulla salute verranno cancellate in modo permanente e non possono essere recuperate.';

  @override
  String get profile_deleteAccountConfirm => 'Elimina account';

  @override
  String get profile_finalConfirmTitle => 'Conferma finale';

  @override
  String get profile_finalConfirmContent =>
      'Questa azione è irreversibile. La conferma cancellerà immediatamente il tuo account e tutti i dati.';

  @override
  String get profile_thinkAgain => 'Ripensa ancora.';

  @override
  String get profile_accountDeleted => 'Account cancellato';

  @override
  String get profile_deleteFailed => 'Eliminare fallito:';

  @override
  String get profile_healthDialogTitle => 'Informazioni personali e sanitarie';

  @override
  String get profile_nickname => 'Cognome';

  @override
  String get profile_gender => 'Genere';

  @override
  String get profile_height => 'Altezza (cm)';

  @override
  String get profile_weight => 'Peso (kg)';

  @override
  String get profile_healthHistory => 'Storia della salute';

  @override
  String get profile_healthHistoryHint =>
      'Ad esempio, ipertensione, intolleranza al glucosio, malattia renale (opzionale)';

  @override
  String get profile_healthNote =>
      'L\'analisi utilizza questi dati per consigli personalizzati, come ad esempio avvisi di alto-zucchero o ingrediente ad alto livello.';

  @override
  String get profile_healthConsent =>
      'Acconsento all’invio dei dati sanitari indicati sopra a un servizio di IA di terze parti solo per questa analisi.';

  @override
  String get profile_healthConsentRequired =>
      'Si prega di leggere e accettare l\'informativa sulla salute prima.';

  @override
  String get profile_save => 'Salva';

  @override
  String get profile_ok => 'OK';

  @override
  String get profile_male => 'Uomo';

  @override
  String get profile_female => 'Donna';

  @override
  String get profile_otherGender => 'Altro';

  @override
  String get profile_noDisclose => 'Preferisco non dirlo';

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
    return 'Storia: $v';
  }

  @override
  String get profile_noHealthData =>
      'Aggiungi informazioni sulla salute per avvisi dietetici personalizzati nei risultati dell\'analisi.';

  @override
  String get profile_helpTitle => 'Aiuto';

  @override
  String get profile_helpStep1 =>
      '1. Caricare un\'immagine del pacchetto alimentare o inserire manualmente gli ingredienti nella pagina Analisi.';

  @override
  String get profile_helpStep2 =>
      '2. Il sistema estrae il testo ingrediente, quindi il modello esegue l\'analisi item-by-item.';

  @override
  String get profile_helpStep3 =>
      '3. Se hai aggiunto informazioni sulla salute, i risultati includono avvisi dietetici personalizzati.';

  @override
  String get profile_helpStep4 =>
      '4. Ogni analisi è auto-salvata alla storia del tuo account.';

  @override
  String get profile_loginPromptTitle => 'Accedi per le funzionalità complete';

  @override
  String get profile_loginPromptDesc =>
      'Accedi per visualizzare la cronologia delle analisi, gestire il tuo profilo sanitario e ottenere avvisi dietetici personalizzati.';

  @override
  String get profile_loginButton => 'Accedi / Crea account';

  @override
  String get ocr_review_title => 'Recensione Ingredienti';

  @override
  String ocr_review_description(Object count) {
    return 'Di seguito è riportato il risultato OCR. È possibile modificare o aggiungere contenuti prima di iniziare l\'analisi.\nOCR ha identificato $count ingredienti.';
  }

  @override
  String get ocr_review_enterContent =>
      'Si prega di inserire il contenuto del ingrediente';

  @override
  String get ocr_review_productName => 'Nome del prodotto (opzionale)';

  @override
  String get ocr_review_productNameHint => 'ad esempio, Yogurt aromatizzato';

  @override
  String get ocr_review_ingredients => 'Ingredienti';

  @override
  String get ocr_review_ingredientsHint =>
      'ad esempio, farina di frumento, zucchero, olio vegetale, sale, aroma';

  @override
  String get ocr_review_delimiterHint =>
      'Suggerimento: ingredienti separati con virgole, semicoloni o interruzioni di linea. Informazioni nutrizionali (proteina, grasso, ecc.) possono anche essere mantenuti per un\'analisi più completa.';

  @override
  String get ocr_review_proOnly => 'Solo i membri pro';

  @override
  String get ocr_review_later => 'Più tardi.';

  @override
  String get ocr_review_upgradePro => 'Passa a Pro';

  @override
  String get ocr_review_back => 'Indietro';

  @override
  String get ocr_review_analyzing => 'Analizzando...';

  @override
  String get ocr_review_startAnalysis => 'Avvia analisi';

  @override
  String get ocr_review_analysisFailed => 'Analisi fallita:';

  @override
  String get login_forgotPasswordUnavailable =>
      'Non è ancora disponibile il ripristino della password self-service. Contatta support@ingredient-detective.com dalla tua email registrata.';

  @override
  String get common_ok => 'OK';

  @override
  String get common_close => 'Chiudi';

  @override
  String get common_view => 'Vedi';

  @override
  String get common_remove => 'Rimuovi';

  @override
  String get common_undo => 'Annulla';

  @override
  String get common_failed => 'Per favore riprovate più tardi.';

  @override
  String get common_loadFailed => 'Non si può caricare, per favore riprovare.';

  @override
  String get home_feedback => 'Feedback';

  @override
  String get home_duels => 'Duelli';

  @override
  String get home_duelTitle => 'Duelli tra detective';

  @override
  String get camera_unavailable => 'Nessuna telecamera disponibile.';

  @override
  String get camera_initFailure => 'Non poteva avviare la telecamera.';

  @override
  String get camera_takeFailure => 'Non poteva scattare una foto.';

  @override
  String get camera_pickFailure => 'Non è possibile selezionare la foto.';

  @override
  String get camera_frameMeal => 'Inserire l\'intero pasto nella cornice.';

  @override
  String get camera_frameLabel =>
      'Montare l\'elenco completo degli ingredienti nella cornice.';

  @override
  String get camera_capture => 'Fai una foto';

  @override
  String get camera_angle =>
      'Fotografare l\'intero piatto dall\'alto ad un angolo in buona luce.';

  @override
  String get camera_center =>
      'Centro la lista degli ingredienti e mantenere tutto il testo incentrato.';

  @override
  String get camera_switch => 'Cambia fotocamera';

  @override
  String get camera_quotaLoading => 'Controllare il limite giornaliero...';

  @override
  String get camera_quick => 'Analisi rapida';

  @override
  String get camera_meal => 'Calorie';

  @override
  String get camera_label => 'Ingredienti';

  @override
  String get camera_question => 'Quante calorie contiene?';

  @override
  String get camera_selectLabel => 'Scegli una foto dell’etichetta';

  @override
  String get camera_nutrients =>
      'Fotografa il piatto intero per stimare calorie, proteine, grassi e carboidrati.';

  @override
  String get camera_clearLabel =>
      'Scegli un\'immagine chiara dell\'intera lista degli ingredienti.';

  @override
  String get camera_selectPhoto => 'Scegli foto';

  @override
  String get camera_takeMeal => 'Fotografa il pasto';

  @override
  String get camera_mealCost =>
      'Se il pasto viene riconosciuto, verrà scalata un’analisi.';

  @override
  String get camera_cardRule =>
      'Puoi creare carte da duello solo dalle analisi di foto.';

  @override
  String get meal_breakfast => 'Colazione';

  @override
  String get meal_lunch => 'Pranzo';

  @override
  String get meal_dinner => 'Cena';

  @override
  String get meal_snack => 'Spuntino';

  @override
  String get meal_energy => 'Calorie';

  @override
  String get meal_carbs => 'Carboidrati';

  @override
  String get meal_fat => 'Grassi';

  @override
  String get meal_protein => 'Proteine';

  @override
  String get meal_grams => 'g';

  @override
  String get meal_kcal => 'kcal';

  @override
  String get meal_unchanged => 'Sulla stessa cosa del pasto originale';

  @override
  String meal_more(Object amount) {
    return '$amount in più rispetto al pasto originale';
  }

  @override
  String meal_less(Object amount) {
    return '$amount in meno rispetto al pasto originale';
  }

  @override
  String get meal_recheck =>
      'Controllare il cibo e le dimensioni delle porzioni.';

  @override
  String meal_tip(Object food, Object nutrient) {
    return 'Per modificare il valore di $nutrient, inizia dalla fonte principale, $food.';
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
  String get meal_editTime => 'Modifica orario';

  @override
  String get meal_future => 'Il tempo dei pasti non può essere in futuro.';

  @override
  String get meal_timeAuto =>
      'Cambiare il tempo aggiorna il tipo di pasto. È ancora possibile selezionarlo manualmente.';

  @override
  String get meal_time => 'Ora del pasto';

  @override
  String get meal_prev => 'Giorno precedente';

  @override
  String get meal_next => 'Giorno successivo';

  @override
  String meal_today(Object count) {
    return 'Oggi · Pasti registrati: $count';
  }

  @override
  String meal_day(Object count) {
    return 'Apporto giornaliero · Pasti: $count';
  }

  @override
  String meal_estimate(Object value) {
    return '≈ $value kcal';
  }

  @override
  String meal_range(Object range) {
    return 'Intervallo stimato: $range kcal';
  }

  @override
  String get meal_selectionTime =>
      'Tempo di foto non disponibile. Utilizzando il tempo di selezione.';

  @override
  String get meal_photoTime => 'Usando il tempo che la foto è stata scattata.';

  @override
  String get meal_badPhoto =>
      'Non è possibile leggere la foto. Selezionare un\'immagine JPEG o PNG.';

  @override
  String get meal_noFood =>
      'Niente cibo rilevato. Prova una foto pasto più chiara.';

  @override
  String get meal_quota =>
      'Limite giornaliero raggiunto. Prova domani o riscatta punti per ulteriori analisi.';

  @override
  String get meal_invalid =>
      'Nessuna stima affidabile. Prova a scattare una foto da un altro angolo.';

  @override
  String get meal_failed =>
      'Stima non disponibile. Controllare la connessione e riprovare.';

  @override
  String get meal_confirm => 'Conferma la foto del pasto';

  @override
  String get meal_title => 'Stima delle calorie';

  @override
  String get meal_review => 'Stima le calorie di questo pasto';

  @override
  String get meal_uploadNotice =>
      'Dopo la conferma, la foto e i dati sanitari di cui hai autorizzato la condivisione verranno inviati a Qwen. Il nostro server salva la stima ma non la foto. Evita immagini con dati personali.';

  @override
  String get meal_cost =>
      'Se il pasto viene riconosciuto, verrà scalata un’analisi.';

  @override
  String get meal_busy => 'Identificazione degli alimenti…';

  @override
  String get meal_send => 'Carica e stima';

  @override
  String get meal_again => 'Ricalcola';

  @override
  String get meal_reselect => 'Scegli un’altra foto';

  @override
  String get meal_weight => 'Quantità consumata';

  @override
  String get meal_weightHint => '0.1–10000 g';

  @override
  String get meal_unsaved => 'Modifiche non salvate';

  @override
  String get meal_discard => 'Scarta modifiche';

  @override
  String meal_saved(Object date, Object type) {
    return '✓ $date · $type';
  }

  @override
  String get meal_advice => 'Consigli alimentari';

  @override
  String get meal_include => 'Includi nel totale giornaliero';

  @override
  String get meal_includeHint =>
      'Contare calorie e nutrienti utilizzando porzioni attuali.';

  @override
  String get meal_excludeHint =>
      'Salvare il preventivo senza aggiungerlo ai totali.';

  @override
  String get meal_scale =>
      'Scale alimenti rimanenti dalle loro porzioni originali';

  @override
  String get meal_half => 'Metà';

  @override
  String get meal_one => 'Una porzione';

  @override
  String get meal_two => 'Doppia';

  @override
  String get meal_items => 'Dettagli alimenti';

  @override
  String get meal_edit => 'Tocca un alimento per modificarne il peso.';

  @override
  String get meal_autoSave =>
      'Tocca un alimento per modificarne il peso. Le modifiche vengono salvate automaticamente senza consumare altre analisi.';

  @override
  String get meal_saveFailed =>
      'Salvataggio non riuscito. Tocca per riprovare.';

  @override
  String get meal_restore => 'Ripristina pasto originale';

  @override
  String get meal_editWeight => 'Modifica peso';

  @override
  String meal_removed(Object food) {
    return 'Rimozione $food';
  }

  @override
  String get meal_disclaimer =>
      'Le foto non possono mostrare porzioni esatte, olio o salse. Calorie e nutrienti sono stime, non consigli medici.';

  @override
  String get meal_back => 'Torna alla cronologia';

  @override
  String get meal_new => 'Altro pasto';

  @override
  String get history_today => 'Oggi';

  @override
  String get history_daily => 'Per giorno';

  @override
  String get history_recent => 'Recenti';

  @override
  String get history_excluded => 'Escluso dall\'assunzione';

  @override
  String history_counted(Object value) {
    return '✓ ≈ $value kcal';
  }

  @override
  String history_moved(Object date) {
    return 'Trasferito al $date';
  }

  @override
  String get history_emptyDay =>
      'Nessun record di corrispondenza per questo giorno';

  @override
  String get duel_alreadyMinted => 'Questa analisi ha già una carta.';

  @override
  String get duel_unverifiedError =>
      'Le schede delle voci manuali non possono essere elencate.';

  @override
  String get duel_full =>
      'Senza slot gratis. Ritirare una carta o riscattare punti per una slot.';

  @override
  String get duel_alreadyListed => 'Questa carta è già sul mercato.';

  @override
  String get duel_usedError => 'Questa carta ha già combattuto.';

  @override
  String get duel_defendedError =>
      'Questa scheda è già stata contestata e non può essere elencata di nuovo.';

  @override
  String get duel_limit =>
      'Hai esaurito i duelli di oggi. Riprova domani o usa i punti.';

  @override
  String get duel_own => 'Non puoi sfidare la tua carta.';

  @override
  String get duel_insufficient => 'Punti insufficienti';

  @override
  String get duel_maxError => 'Livello massimo raggiunto.';

  @override
  String get duel_closed => 'Elencando chiuso, prova un\'altra carta.';

  @override
  String get duel_missing => 'Nessun ingrediente disponibile per questa carta.';

  @override
  String get duel_points => 'Punti detective';

  @override
  String duel_record(Object draws, Object losses, Object wins) {
    return 'Vittoria $wins · Sconfitta $losses · Pareggio $draws';
  }

  @override
  String get duel_redeem => 'Riscatta';

  @override
  String get duel_analyses => 'Analisi di oggi';

  @override
  String get duel_today => 'Duelli di oggi';

  @override
  String get duel_slots => 'Spazi';

  @override
  String get duel_cards => 'Le mie carte';

  @override
  String get duel_market => 'Mercato';

  @override
  String get duel_reports => 'Risultati';

  @override
  String get duel_empty => 'Nessuna carta';

  @override
  String get duel_emptyHint =>
      'Scegli una foto dell’etichetta › Avvia analisi › Crea carta';

  @override
  String get duel_listed => 'Pubblicata';

  @override
  String get duel_unverified => 'Solo raccolta';

  @override
  String get duel_challenged => 'Già sfidato';

  @override
  String get duel_list => 'Pubblica';

  @override
  String get duel_listings => 'Le mie offerte';

  @override
  String get duel_keep => 'Un difensore vincente rimane sul mercato.';

  @override
  String get duel_flipHint =>
      'Prima che le carte vengano scoperte è visibile solo il retro.';

  @override
  String get duel_marketEmpty => 'Nessuna carta disponibile';

  @override
  String get duel_wait =>
      'Elenca una carta e aspetta che altri detective ti sfidano.';

  @override
  String duel_challenges(Object count) {
    return 'Sfide: $count';
  }

  @override
  String duel_counts(Object additives, Object ingredients) {
    return 'Ingredienti $ingredients · Additivi $additives';
  }

  @override
  String get duel_yours => 'Il tuo annuncio';

  @override
  String get duel_withdraw => 'Ritira';

  @override
  String get duel_challenge => 'Sfida';

  @override
  String get duel_noResults => 'Nessun risultato';

  @override
  String get duel_start =>
      'Scegliere una carta dal mercato, confrontare la salute o il danno e capovolgere per vedere il risultato.';

  @override
  String get duel_drawShort => 'Pareggio';

  @override
  String get duel_win => 'Vittoria';

  @override
  String get duel_loss => 'Sconfitta';

  @override
  String get duel_attacked => 'In attacco';

  @override
  String get duel_defended => 'In difesa';

  @override
  String get duel_health => 'Salute';

  @override
  String get duel_harm => 'Danno';

  @override
  String duel_earned(Object points) {
    return '+$points punti';
  }

  @override
  String get duel_listQuestion => 'Pubblicare sul mercato?';

  @override
  String duel_listConfirm(Object card) {
    return 'Pubblica $card a faccia in giù. Se vince resta, se perde o pareggia viene ritirata. Massimo 3 sfide.';
  }

  @override
  String get duel_publish => 'Pubblica';

  @override
  String get duel_waiting => 'Elencato e in attesa di una sfida.';

  @override
  String get duel_listFailed => 'Non posso elencare la carta.';

  @override
  String get duel_withdrawn => 'Elencando ritirato.';

  @override
  String get duel_withdrawFailed => 'Non poteva ritirare la carta.';

  @override
  String get duel_noVerified =>
      'Non sono disponibili carte verificate per giocare.';

  @override
  String get duel_failed => 'Sfida fallita, prova di nuovo.';

  @override
  String get duel_flip => 'Duello di carte';

  @override
  String get duel_opponent => 'Avversario';

  @override
  String get duel_select => 'Scegli la carta';

  @override
  String get duel_dimension => 'Scegli il criterio';

  @override
  String get duel_healthMode => 'Salute';

  @override
  String get duel_harmMode => 'Danno';

  @override
  String get duel_higherHealth => 'Vince la salute più alta';

  @override
  String get duel_higherHarm => 'Vince il danno più alto';

  @override
  String get duel_mine => 'Il mio valore';

  @override
  String get duel_play => 'Gira le carte · 1 duello';

  @override
  String get duel_rules =>
      'La carta avversaria resta nascosta fino alla decisione del server. Ogni carta può attaccare una volta e rimane sul mercato se vince in difesa.';

  @override
  String get duel_draw => 'Pareggio';

  @override
  String get duel_attackWin => 'Sfida vinta';

  @override
  String get duel_defenseWin => 'Difesa riuscita';

  @override
  String get duel_attackLoss => 'Sfida persa';

  @override
  String get duel_defenseLoss => 'Difesa fallita';

  @override
  String get duel_youAttack => 'Il tuo attacco';

  @override
  String get duel_theyAttack => 'Il loro attacco';

  @override
  String get duel_youDefend => 'La tua difesa';

  @override
  String get duel_theyDefend => 'La loro difesa';

  @override
  String get duel_fixed =>
      'I punteggi sono fissati quando vengono create le carte. Il server decide il risultato.';

  @override
  String duel_redeemTitle(Object item) {
    return 'Riscattare $item?';
  }

  @override
  String duel_price(Object cost) {
    return '$cost punti';
  }

  @override
  String get duel_accept => 'Conferma lo scambio';

  @override
  String duel_redeemed(Object item) {
    return 'Riscatto completato · $item';
  }

  @override
  String get duel_redeemFailed => 'Scambio fallito.';

  @override
  String get duel_earnMore => 'Vinci altri duelli per ottenere punti.';

  @override
  String get duel_expires =>
      'Guadagna punti nei duelli. I bonus riscattati scadono a fine giornata.';

  @override
  String get duel_max => 'Massimo';

  @override
  String get duel_pending => 'Riscatto in corso…';

  @override
  String get duel_ingredientCount => 'Ingredienti';

  @override
  String get duel_additives => 'Additivi';

  @override
  String get duel_highRisk => 'Rischio alto';

  @override
  String get duel_caution => 'Attenzione';

  @override
  String get duel_verification => 'Verifica';

  @override
  String get duel_verified => 'Verificata';

  @override
  String get duel_collection => 'Solo raccolta';

  @override
  String get duel_attack => 'Attacco';

  @override
  String get duel_used => 'Usata';

  @override
  String get duel_available => '1 uso';

  @override
  String get duel_defense => 'Difesa';

  @override
  String get duel_canList => 'Può essere elencato una volta';

  @override
  String get duel_ingredients => 'Elenco degli ingredienti completi';

  @override
  String duel_frozen(Object version) {
    return 'I punteggi delle carte sono fissati alla creazione (versione $version). Le nuove regole non cambieranno questa carta.';
  }

  @override
  String get duel_legendary => 'Leggendaria';

  @override
  String get duel_epic => 'Epica';

  @override
  String get duel_rare => 'Rara';

  @override
  String get duel_common => 'Comune';

  @override
  String get duel_detective => 'Detective';

  @override
  String get duel_reset => 'Si azzera domani';

  @override
  String get duel_simple => 'Pochissimi ingredienti';

  @override
  String get duel_clean => 'Nessun rischio evidente';

  @override
  String get duel_reveal => 'Flip per rivelare i punteggi.';

  @override
  String get duel_created => 'Aggiunta alla raccolta · Duelli › Le mie carte';

  @override
  String get duel_manual =>
      'Utilizzare una foto invece di input manuale per creare una scheda.';

  @override
  String get duel_noData =>
      'Nessun ingrediente disponibile per questa analisi.';

  @override
  String get duel_mintFailed => 'Non è possibile creare la carta.';

  @override
  String get duel_manualHint =>
      'Le voci manuali non possono diventare carte. Analizzare una foto e creare una carta nella parte inferiore dei risultati.';

  @override
  String get duel_added => 'Aggiunta alla raccolta';

  @override
  String get duel_create => 'Trasforma l’analisi in una carta';

  @override
  String get duel_listHint => 'Duelli › Le mie carte › Pubblica';

  @override
  String get duel_canTrade => 'Duelli › Pubblica';

  @override
  String get duel_cardHint =>
      'La carta mantiene questo punteggio, solo gli indizi sulla schiena sono visibili sul mercato.';

  @override
  String get duel_mint => 'Crea carta';

  @override
  String get auth_invalid => 'E-mail o password non corretti.';

  @override
  String get auth_registered => 'E-mail già registrata. Accedi invece.';

  @override
  String get auth_unavailable => 'Servizio non disponibile. Riprova più tardi.';

  @override
  String get profile_version => 'Versione attuale';

  @override
  String get profile_update => 'Controllare gli aggiornamenti';

  @override
  String get profile_appStore => 'Aggiorna l\'app dall\'App Store.';

  @override
  String get profile_upToDate => 'La tua app è aggiornata.';

  @override
  String get profile_checking => 'Controllare gli aggiornamenti...';

  @override
  String get update_downloadError => 'Download non riuscito';

  @override
  String get update_browser =>
      'Apri invece la pagina di download nel tuo browser.';

  @override
  String get update_retry => 'Controllare la connessione e riprovare.';

  @override
  String get update_open => 'Apri la pagina di download';

  @override
  String get update_permission => 'Permesso di installazione richiesto';

  @override
  String get update_installHelp =>
      'Consenti a questa applicazione di installare gli aggiornamenti nelle impostazioni del sistema e riprovare.';

  @override
  String get update_busy => 'Scarica l\'aggiornamento';

  @override
  String get update_available => 'Aggiornamento disponibile';

  @override
  String get update_changes =>
      'Questo aggiornamento include miglioramenti e correzioni di bug.';

  @override
  String get update_distributor =>
      'Questo aggiornamento da Pgyer sostituisce la versione corrente e mantiene la cronologia delle analisi.';

  @override
  String get update_now => 'Aggiorna ora';

  @override
  String get permission_camera => 'Accesso telecamera richiesto';

  @override
  String get permission_photos => 'Accesso alla foto richiesto';

  @override
  String get permission_cameraPurpose =>
      'Usa la fotocamera per fotografare i pasti o gli elenchi degli ingredienti da analizzare.';

  @override
  String get permission_photosPurpose =>
      'Seleziona foto di pasti o elenchi di ingredienti da analizzare.';

  @override
  String get permission_hint =>
      'Consentire l\'accesso per questa applicazione nelle impostazioni del dispositivo, quindi tornare e riprovare.';

  @override
  String get permission_closeApp => 'Chiudi app';
}
