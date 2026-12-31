// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get common_cancel => 'Annuler';

  @override
  String get common_confirm => 'Confirmer';

  @override
  String get common_back => 'Retour';

  @override
  String get common_save => 'Enregistrer';

  @override
  String get common_loading => 'Chargement...';

  @override
  String get common_error => 'Quelque chose s\'est mal passé';

  @override
  String get common_retry => 'Réessayer';

  @override
  String get home_title => 'Ingredient Detective';

  @override
  String get home_scanButton => 'Scanner';

  @override
  String get home_inputButton => 'Saisie manuelle';

  @override
  String get profile_language => 'Langue';

  @override
  String get profile_signOut => 'Se déconnecter';

  @override
  String get profile_healthProfile => 'Profil de santé';

  @override
  String get profile_editProfile => 'Modifier les données de santé';

  @override
  String get profile_subscription => 'Abonnement';

  @override
  String get profile_help => 'Aide';

  @override
  String get profile_privacyPolicy => 'Politique de confidentialité';

  @override
  String get profile_deleteAccount => 'Supprimer le compte';

  @override
  String get analysis_score => 'Score santé';

  @override
  String get analysis_compliance => 'Vérification de l\'étiquette';

  @override
  String get analysis_complianceNoObviousIssue =>
      'Aucun problème évident n\'a été relevé';

  @override
  String get analysis_complianceCheckLabel => 'Vérifiez l\'étiquette';

  @override
  String get analysis_complianceInsufficient => 'Pas assez d\'informations';

  @override
  String get analysis_scoreBasis => 'Détail du score';

  @override
  String get analysis_scoreBasisHighRiskAdditive => 'Additifs à haut risque';

  @override
  String get analysis_scoreBasisCautionAdditive => 'Additifs à regarder';

  @override
  String get analysis_scoreBasisAdditiveCount => 'De nombreux additifs';

  @override
  String get analysis_scoreBasisSugarFirst =>
      'Sucre dans les trois premiers ingrédients';

  @override
  String get analysis_scoreBasisSaltFirst =>
      'Sel/sodium dans les trois premiers ingrédients';

  @override
  String get analysis_scoreBasisFatFirst =>
      'Huile/graisse dans les trois premiers ingrédients';

  @override
  String get analysis_scoreBasisUltraProcessed =>
      'Présence d’arômes, de colorants et d’épaississants';

  @override
  String get analysis_scoreBasisProcessingHigh => 'Hautement transformés';

  @override
  String get analysis_basisVerified => 'Base';

  @override
  String get analysis_basisUnverified => 'Arrêt type';

  @override
  String get analysis_streamWaitingHeader => 'Lire la liste des ingrédients...';

  @override
  String get analysis_streamGenerating =>
      'Analyser les ingrédients un par un...';

  @override
  String analysis_quotaRemaining(Object count) {
    return '$count analyses laissées aujourd\'hui';
  }

  @override
  String get analysis_quotaExceeded => 'Veuillez réessayer demain.';

  @override
  String get analysis_rateLimited =>
      'Trop de demandes. Veuillez réessayer rapidement.';

  @override
  String get analysis_cachedHint =>
      'Cette liste d\'ingrédients a déjà été analysée; les résultats sont réutilisés.';

  @override
  String get analysis_retry => 'Réessayer';

  @override
  String get analysis_errorGeneric =>
      'L\'analyse a échoué. Veuillez recommencer plus tard.';

  @override
  String get analysis_errorTimeout =>
      'L\'analyse est terminée. Veuillez réessayer.';

  @override
  String get analysis_errorOutput =>
      'Le modèle a rendu un résultat inattendu. Veuillez réessayer.';

  @override
  String get analysis_errorNoIngredients =>
      'Aucun ingrédient n\'a été détecté. Reprenez la photo ou entrez-la manuellement.';

  @override
  String get analysis_errorImageTooLarge =>
      'L\'image est trop grande ou non supportée. Veuillez la compresser et réessayer.';

  @override
  String get analysis_warnings => 'Avertissements';

  @override
  String get analysis_overallAssessment => 'Évaluation générale';

  @override
  String get analysis_personalizedAdvice => 'Conseils pour vous';

  @override
  String get analysis_streamAdvice => 'Préparer des conseils diététiques...';

  @override
  String get analysis_recommendations => 'Recommandations';

  @override
  String get analysis_ingredients => 'Ingrédients';

  @override
  String get analysis_processing => 'Niveau de traitement';

  @override
  String get error_sessionExpired => 'La séance a expiré.';

  @override
  String get error_ocrFailed => 'La reconnaissance de la ROC a échoué';

  @override
  String get error_analysisFailed => 'L\'analyse a échoué';

  @override
  String get error_networkError =>
      'Erreur réseau. Veuillez vérifier votre connexion.';

  @override
  String get error_unknown => 'Une erreur inconnue s\'est produite';

  @override
  String get error_unauthorized =>
      'Vous n\'avez pas la permission pour cette action';

  @override
  String get error_fetchHistoryFailed => 'Impossible de charger l\'historique';

  @override
  String get error_deleteFailed => 'Supprime l\'échec';

  @override
  String get error_accountDeleteFailed => 'La suppression du compte a échoué';

  @override
  String get error_subscriptionFailed =>
      'Impossible d\'obtenir le statut d\'abonnement';

  @override
  String get error_syncSubscriptionFailed =>
      'Impossible de synchroniser le statut d\'abonnement';

  @override
  String get error_notConfigured => 'API de moteur non configurée';

  @override
  String get error_analysisResultFailed =>
      'Impossible d\'obtenir le résultat de l\'analyse';

  @override
  String get home_startAnalysis => 'Lancer l’analyse';

  @override
  String get home_history => 'Historique';

  @override
  String get home_profile => 'Profil';

  @override
  String get home_tagline =>
      'Scanner les ingrédients, obtenir des informations sur la santé';

  @override
  String get home_permissionTest => 'Essai d\'autorisation';

  @override
  String get home_analysisTab => 'Scanner';

  @override
  String get home_historyTab => 'Historique';

  @override
  String get guest_trial =>
      'Un essai gratuit sans compte. Le résultat ne sera pas enregistré.';

  @override
  String get guest_mealUpload =>
      'Après confirmation, la photo du repas sera envoyée à Qwen. Évitez les photos contenant des données personnelles.';

  @override
  String get camera_loginPrompt =>
      'Essai gratuit utilisé. Connectez-vous pour continuer.';

  @override
  String get camera_loginRegister => 'Se connecter / Créer un compte';

  @override
  String get camera_proExclusive => 'Exclusivité Pro';

  @override
  String get camera_proDescription =>
      'L\'analyse des ingrédients est une fonction Pro, incluant la numérisation photo, le téléchargement d\'albums et l\'entrée manuelle. Vous pouvez toujours utiliser l\'historique, le profil et d\'autres fonctionnalités.';

  @override
  String get camera_later => 'Plus tard';

  @override
  String get camera_upgradePro => 'Passer à Pro';

  @override
  String get camera_cropTitle => 'Sélectionner la zone d\'ingrédient';

  @override
  String get camera_confirm => 'Confirmer';

  @override
  String get camera_ocrFailedMessage =>
      'Impossible d\'extraire le texte de l\'ingrédient de cette image. Essayez une photo plus claire de la liste des ingrédients, ou entrez les ingrédients manuellement.';

  @override
  String get camera_ocrError => 'La reconnaissance de la ROC a échoué';

  @override
  String get camera_manualInputError =>
      'Veuillez saisir au moins un ingrédient';

  @override
  String get camera_manualInputTitle => 'Entrée manuelle de l\'ingrédient';

  @override
  String get camera_imagePrefix => 'Image & #160;:';

  @override
  String get camera_productName => 'Nom du produit (facultatif)';

  @override
  String get camera_ingredientsLabel => 'Ingrédients';

  @override
  String get camera_ingredientsHint =>
      'Par exemple, farine, sucre, huile végétale, sel, aromatisation';

  @override
  String get camera_continueAnalysis => 'Continuer l\'analyse';

  @override
  String get camera_error => 'Erreur';

  @override
  String get camera_preparing => 'Préparation de l\'analyse';

  @override
  String get camera_whatYouGet => 'Ce que vous obtenez';

  @override
  String get camera_healthScoreTitle => 'Score et évaluation de la santé';

  @override
  String get camera_healthScoreDesc =>
      'Voyez si cette nourriture mérite votre attention avant de décider d\'acheter.';

  @override
  String get camera_ingredientAnalysisTitle => 'Analyse des ingrédients';

  @override
  String get camera_ingredientAnalysisDesc =>
      'Non seulement identifier les noms, mais expliquer le rôle réel de chaque ingrédient.';

  @override
  String get camera_healthReminderTitle => 'Alertes intégrées à la santé';

  @override
  String get camera_healthReminderDesc =>
      'Conseils plus ciblés pour les utilisateurs qui gèrent le sucre, le poids ou les maladies chroniques.';

  @override
  String get camera_proActive =>
      'Pro est actif. Photo et analyse de texte déverrouillés.';

  @override
  String get camera_proLocked =>
      'Pro non activé. Les fonctions d\'analyse sont verrouillées.';

  @override
  String get camera_upgrade => 'Mise à jour';

  @override
  String get camera_takePhotoDesc =>
      'Ouvrez l\'aperçu de la caméra pour saisir directement la liste des ingrédients.';

  @override
  String get camera_recommended => 'Photographier les ingrédients';

  @override
  String get camera_fromGallery => 'Photothèque';

  @override
  String get camera_galleryDesc =>
      'Télécharger les images de paquets existantes pour la reconnaissance et l\'analyse.';

  @override
  String get camera_manualInputDesc =>
      'Saisissez manuellement le nom du produit et le texte de l\'ingrédient lorsqu\'aucune image claire n\'est disponible.';

  @override
  String get camera_manualInputButton => 'Saisie manuelle';

  @override
  String get camera_photoTipsTitle => 'Comment obtenir une photo plus claire';

  @override
  String get camera_mealTips =>
      'Placez toute l\'assiette dans le cadre. Vous pouvez photographier plusieurs plats ensemble et ajuster chaque portion après.';

  @override
  String get camera_mealNote =>
      'L\'huile et les ingrédients cachés sont difficiles à voir. La gamme de calories est une estimation.';

  @override
  String get camera_packageTips =>
      'Aplatissez l\'emballage et affrontez la caméra directement sur l\'étiquette. Évitez l\'éblouissement et incluez la liste complète des ingrédients.';

  @override
  String get camera_packageNote =>
      'Vérifiez et modifiez les ingrédients avant de passer en revue la transformation, les notes d\'étiquette et les conseils alimentaires.';

  @override
  String get login_subtitleSignUp => 'Créer un compte pour commencer';

  @override
  String get login_subtitleSignIn =>
      'Connectez-vous pour enregistrer et revoir vos analyses.';

  @override
  String get login_emailLogin => 'Connectez-vous avec le courriel';

  @override
  String get login_emailLabel => 'E-mail';

  @override
  String get login_emailHint => 'name@example.com';

  @override
  String get login_emailRequired => 'Veuillez saisir votre email';

  @override
  String get login_emailInvalid => 'Veuillez saisir un courriel valide';

  @override
  String get login_passwordLabel => 'Mot de passe';

  @override
  String get login_passwordHint => 'Au moins 6 caractères';

  @override
  String get login_passwordRequired => 'Veuillez saisir votre mot de passe';

  @override
  String get login_passwordMinLength =>
      'Le mot de passe doit être au moins 6 caractères';

  @override
  String get login_confirmPasswordLabel => 'Confirmer le mot de passe';

  @override
  String get login_confirmPasswordHint =>
      'Entrez de nouveau votre mot de passe';

  @override
  String get login_confirmPasswordRequired =>
      'Merci de confirmer votre mot de passe';

  @override
  String get login_passwordsNotMatch =>
      'Les mots de passe ne correspondent pas';

  @override
  String get login_forgotPassword => 'Mot de passe oublié ?';

  @override
  String get login_forgotPasswordTitle => 'Réinitialiser le mot de passe';

  @override
  String get login_forgotPasswordLabel => 'E-mail';

  @override
  String get login_forgotPasswordHint => 'Entrez votre email enregistré';

  @override
  String get login_forgotPasswordSend => 'Envoyer Réinitialiser l\'e-mail';

  @override
  String get login_forgotPasswordInvalidEmail =>
      'Veuillez saisir une adresse email valide';

  @override
  String get login_signUpButton => 'Créer un compte';

  @override
  String get login_signInButton => 'Se connecter';

  @override
  String get login_toggleSignUp => 'Vous n\'avez pas de compte? Inscrivez-vous';

  @override
  String get login_toggleSignIn => 'Vous avez déjà un compte? Connectez-vous';

  @override
  String get login_agreementSignUp => 'En vous inscrivant, vous acceptez notre';

  @override
  String get login_agreementSignIn => 'En continuant, vous acceptez notre';

  @override
  String get login_termsOfService => 'Conditions d’utilisation';

  @override
  String get login_privacyPolicy => 'Politique de confidentialité';

  @override
  String get login_and => 'et';

  @override
  String get login_icp => '鲁ICP备2026019011号-2A';

  @override
  String get login_googleFailed =>
      'Google se connecter a échoué, s\'il vous plaît essayer de nouveau';

  @override
  String get login_appleFailed =>
      'Apple signe en échec, s\'il vous plaît essayez encore';

  @override
  String get analysis_scoreExcellent => 'Excellent';

  @override
  String get analysis_scoreGood => 'Bon';

  @override
  String get analysis_scoreFair => 'Moyen';

  @override
  String get analysis_scorePoor => 'À surveiller';

  @override
  String get analysis_processingLight => 'Peu transformé';

  @override
  String get analysis_processingMedium => 'Modérément transformé';

  @override
  String get analysis_processingHigh => 'Très transformé';

  @override
  String get analysis_processingUnknown => 'Inconnu';

  @override
  String get analysis_ingredientHigh => 'Risque élevé';

  @override
  String get analysis_ingredientSafe => 'Sans danger';

  @override
  String get analysis_ingredientCaution => 'Prudence';

  @override
  String get analysis_ingredientAdditive => 'Additif';

  @override
  String get analysis_ingredientNormal => 'Normal';

  @override
  String get analysis_unknownFood => 'Aliments inconnus';

  @override
  String get analysis_pendingModel => 'Réponse du modèle en attente';

  @override
  String get analysis_processingLabel => 'Traitement';

  @override
  String get analysis_resultTitle => 'Résultat de l’analyse';

  @override
  String get analysis_ingredientSection => 'Analyse des ingrédients';

  @override
  String get analysis_fieldFunction => 'Rôle';

  @override
  String get analysis_fieldNutrition => 'Nutrition';

  @override
  String get analysis_fieldComplianceProcessing => 'Conformité/traitement';

  @override
  String get analysis_fieldRisk => 'Risque';

  @override
  String get analysis_fieldAdvice => 'Conseil';

  @override
  String get analysis_expandAll => 'Afficher tous les ingrédients';

  @override
  String get analysis_collapseAll => 'Effacer les ingrédients';

  @override
  String analysis_itemsRemaining(Object count) {
    return '$count autres ingrédients cachés';
  }

  @override
  String get analysis_generatingDetails =>
      'Une analyse détaillée des ingrédients est en cours d\'élaboration, veuillez patienter.';

  @override
  String get analysis_noDetails =>
      'Pas encore d\'information détaillée sur les ingrédients.';

  @override
  String get analysis_detailFailed => 'L\'analyse détaillée a échoué';

  @override
  String get analysis_detailGenerating => 'Complément à l\'analyse détaillée';

  @override
  String get analysis_detailError =>
      'Résultat détaillé erreur de rafraîchissement';

  @override
  String get analysis_detailFailedMessage =>
      'Le modèle n\'a pas rendu de résultats structurés utilisables. Veuillez relancer l\'analyse.';

  @override
  String get analysis_detailGeneratingMessage =>
      'Les résultats préliminaires sont disponibles. L\'analyse détaillée est complétée. Vous pouvez attendre ou rafraîchir manuellement.';

  @override
  String get analysis_detailErrorMessage =>
      'La dernière mise à jour a échoué, mais les résultats affichés ne sont pas touchés. Essayez de nouveau plus tard.';

  @override
  String get analysis_generating => 'Génération';

  @override
  String get analysis_refetch => 'Récupérer les résultats';

  @override
  String get analysis_refreshDetails => 'Rafraîchir les détails';

  @override
  String get analysis_extraInfo => 'Informations supplémentaires';

  @override
  String get analysis_extraDesc =>
      'Analyse supplémentaire des réclamations et mise à jour de l\'état présenté ici.';

  @override
  String get analysis_disclaimer => 'Avertissement';

  @override
  String get analysis_disclaimerContent =>
      'Cette analyse est générée par un modèle d\'IA provenant de la liste des ingrédients et de sources publiques.\nRéférences d\'information sur les additifs alimentaires GB 2760-2024 et sources publiques.\nLa conformité réglementaire est déterminée par les organismes de réglementation et l\'étiquette du produit.\nConsultez un médecin ou un diététiste pour des questions de santé particulières.';

  @override
  String get analysis_reportClaimTitle => 'Analyse des réclamations';

  @override
  String get analysis_reportPollTitle => 'État du scrutin';

  @override
  String get analysis_reportPollError => 'Dernière erreur de mise à jour';

  @override
  String get analysis_reportDetailTitle => 'État de l\'analyse détaillée';

  @override
  String get analysis_reportDetailError =>
      'L\'analyse détaillée des ingrédients a échoué';

  @override
  String get analysis_labelCompliance => 'Conformité';

  @override
  String get analysis_labelProcessing => 'Traitement';

  @override
  String get history_sourceImage => 'Analyse de l\'image';

  @override
  String get history_sourceManual => 'Saisie manuelle';

  @override
  String get history_sourceDefault => 'Analyse des ingrédients';

  @override
  String get history_all => 'Tous';

  @override
  String get history_meals => 'Calories';

  @override
  String get history_adjusted => 'Portion ajustée';

  @override
  String get history_title => 'Historique de l\'analyse';

  @override
  String get history_description =>
      'Appuyez sur pour les détails, tirez pour rafraîchir ou glissez à gauche pour supprimer.';

  @override
  String history_metricTotal(Object count) {
    return 'Total général $count';
  }

  @override
  String history_metricHealthy(Object count) {
    return 'Santé $count';
  }

  @override
  String history_metricAttention(Object count) {
    return 'Attention $count';
  }

  @override
  String get history_emptyTitle => 'Pas encore d\'historique d\'analyse';

  @override
  String get history_emptyDesc =>
      'Prenez un repas ou une photo de l\'ingrédient pour économiser votre premier résultat.';

  @override
  String get history_deleteTitle => 'Confirmer la suppression';

  @override
  String get history_deleteContent =>
      'Voulez-vous vraiment supprimer cet enregistrement d\'analyse ?';

  @override
  String get history_delete => 'Supprimer';

  @override
  String get history_deleteSuccess => 'Supprimé avec succès';

  @override
  String get history_unnamedProduct => 'Produit sans nom';

  @override
  String history_ingredientCount(Object count) {
    return '$count ingrédients';
  }

  @override
  String get duel_loginPrompt => 'Connectez-vous pour participer aux duels';

  @override
  String get duel_loginDesc =>
      'Collectionnez des cartes, défiez d’autres détectives et consultez vos résultats.';

  @override
  String get camera_ocrUnavailable =>
      'La reconnaissance textuelle n\'est pas disponible. Réessayez plus tard ou entrez les ingrédients manuellement.';

  @override
  String get history_loginPrompt =>
      'Connectez-vous pour voir l\'historique de l\'analyse';

  @override
  String get history_loginDesc =>
      'Connectez-vous pour examiner les calories, ajuster les portions et revoir l\'analyse des ingrédients.';

  @override
  String get history_loginButton => 'Se connecter / Créer un compte';

  @override
  String get history_syncing => 'Synchroniser l\'histoire...';

  @override
  String history_previewIngredients(Object count) {
    return 'Détecté $count ingrédients. Appuyez sur pour voir l\'analyse détaillée.';
  }

  @override
  String get history_previewDefault =>
      'Voir l\'analyse complète des ingrédients et des conseils personnalisés.';

  @override
  String get subscription_purchaseCancelled => 'Achat annulé';

  @override
  String get subscription_purchaseFailed =>
      'L\'achat a échoué, s\'il vous plaît réessayer plus tard';

  @override
  String get subscription_purchaseError => 'L\'achat a échoué';

  @override
  String get subscription_restoreSuccess => 'Achats restaurés';

  @override
  String get subscription_restoreNotFound =>
      'Aucun achat trouvé pour restaurer';

  @override
  String get subscription_restoreFailed =>
      'Restaurer a échoué, s\'il vous plaît réessayer plus tard';

  @override
  String get subscription_restoreError => 'La restauration a échoué';

  @override
  String get subscription_planAnnual => 'Tous les ans';

  @override
  String get subscription_planAnnualDesc =>
      'Analyse de photos illimitées, téléchargement d\'albums et entrée manuelle pour une année complète, avec des conseils personnalisés sur la santé';

  @override
  String get subscription_planQuarterly => 'trimestrielles';

  @override
  String get subscription_planQuarterlyDesc =>
      'Analyse de photos illimitée, téléchargement d\'albums et entrée manuelle pendant trois mois';

  @override
  String get subscription_planMonthly => 'Mensuel';

  @override
  String get subscription_planMonthlyDesc =>
      'Analyse de photos illimitée, téléchargement d\'albums et entrée manuelle';

  @override
  String get subscription_planDurationYear => '1 an';

  @override
  String get subscription_planDurationQuarter => '3 mois';

  @override
  String get subscription_planDurationMonth => '1 mois';

  @override
  String get subscription_bestValue => 'Meilleure valeur';

  @override
  String get subscription_unitDay => 'jour';

  @override
  String get subscription_unitWeek => 'semaine';

  @override
  String get subscription_unitMonth => 'mois';

  @override
  String get subscription_unitYear => 'année';

  @override
  String get subscription_trialPrefix => 'Essai gratuit';

  @override
  String get subscription_title => 'Passer à Pro';

  @override
  String get subscription_loadError =>
      'Impossible de charger les options d\'abonnement';

  @override
  String get subscription_retryHint => 'Veuillez réessayer plus tard.';

  @override
  String get subscription_infoTitle => 'Informations sur l\'abonnement';

  @override
  String get subscription_infoContent =>
      'Inscrivez-vous pour déverrouiller : analyse photo, analyse de téléchargement d\'albums, saisie manuelle des ingrédients.\nLe paiement sera facturé à votre compte iTunes. Abonnement auto-renouvelle dans les 24 heures avant la fin de la période en cours. Gérer ou annuler le renouvellement automatique dans les paramètres de votre compte iTunes .';

  @override
  String get subscription_termsOfService => 'Conditions d’utilisation';

  @override
  String get subscription_privacyPolicy => 'Politique de confidentialité';

  @override
  String get subscription_restorePurchases => 'Restaurer les achats';

  @override
  String subscription_trialRenewal(Object price, Object trialInfo) {
    return '$trialInfo, puis renouvelle à $price. Annuler à tout moment.';
  }

  @override
  String get subscription_subscribeNow => 'Abonnez-vous maintenant';

  @override
  String get profile_defaultUserName => 'Utilisateur';

  @override
  String get profile_loggedInUser => 'Signé';

  @override
  String get profile_emailBound => 'Vérifié';

  @override
  String get profile_supabaseAccount => 'Compte Supabase';

  @override
  String get profile_healthProfileEnabled =>
      'Profil de santé actif. L\'analyse comprendra des conseils personnalisés basés sur vos données de santé.';

  @override
  String get profile_healthProfileDisabled =>
      'Complétez votre profil de santé pour une évaluation plus précise du sucre, du sel et des additifs pour vos besoins.';

  @override
  String get profile_editHealthInfo => 'Modifier les données de santé';

  @override
  String get profile_addHealthInfo => 'Ajouter des informations sur la santé';

  @override
  String get profile_healthInfoTitle => 'Information sur la santé';

  @override
  String get profile_healthInfoSubtitle =>
      'Ces données ont une incidence directe sur les alertes alimentaires et les avertissements de risque du modèle.';

  @override
  String get profile_statsTitle => 'Statistiques d\'utilisation';

  @override
  String get profile_statsSubtitle =>
      'Basé sur des enregistrements d\'analyse synchronisés à ce compte.';

  @override
  String get profile_analysisCount => 'Analyses';

  @override
  String get profile_healthyFood => 'Santé';

  @override
  String get profile_attentionFood => 'Regarde.';

  @override
  String get profile_accountSection => 'Compte & Services';

  @override
  String get profile_accountSectionDesc =>
      'Gérez votre compte, visualisez les guides et comprenez l\'utilisation des données.';

  @override
  String get profile_helpDesc =>
      'Envoi, reconnaissance, analyse et guide historique';

  @override
  String get profile_privacyPolicyDesc =>
      'Comment nous traitons les données, images et résultats d\'analyse sur la santé';

  @override
  String get profile_icpRecord => 'Compte rendu du PIC';

  @override
  String get profile_deleteAccountDesc =>
      'Supprimer définitivement le compte et toute l\'historique de l\'analyse';

  @override
  String get profile_signOutDesc =>
      'Se déconnecter et continuer en tant qu’invité';

  @override
  String get profile_pro => 'Ingredient Detective Pro';

  @override
  String get profile_upgradePro => 'Passer à Pro';

  @override
  String get profile_proActive => 'En activité';

  @override
  String get profile_proInactive => 'Inactif';

  @override
  String get profile_proEnabledDesc =>
      'Active — téléchargement d\'image et analyse de texte déverrouillé';

  @override
  String get profile_proDisabledDesc =>
      'Inactif — s\'abonner pour débloquer la caméra, la galerie et l\'analyse manuelle des entrées';

  @override
  String get profile_checkingStatus => 'Vérifier le statut de l\'abonnement...';

  @override
  String get profile_signOutTitle => 'Se déconnecter';

  @override
  String get profile_signOutContent =>
      'Vous devrez vous reconnecter pour consulter votre historique. Vous déconnecter ?';

  @override
  String get profile_cancel => 'Annuler';

  @override
  String get profile_signOutConfirm => 'Se déconnecter';

  @override
  String get profile_deleteAccountTitle => 'Supprimer le compte';

  @override
  String get profile_deleteAccountContent =>
      'Votre compte, tous les antécédents d\'analyse et les informations sur la santé seront définitivement supprimés et ne pourront pas être récupérés.';

  @override
  String get profile_deleteAccountConfirm => 'Supprimer le compte';

  @override
  String get profile_finalConfirmTitle => 'Confirmation finale';

  @override
  String get profile_finalConfirmContent =>
      'Cette action est irréversible. Confirmation supprimera immédiatement votre compte et toutes les données.';

  @override
  String get profile_thinkAgain => 'Réfléchir';

  @override
  String get profile_accountDeleted => 'Compte supprimé';

  @override
  String get profile_deleteFailed => 'Supprimer a échoué :';

  @override
  String get profile_healthDialogTitle => 'Informations personnelles et santé';

  @override
  String get profile_nickname => 'Pseudo';

  @override
  String get profile_gender => 'Genre';

  @override
  String get profile_height => 'Hauteur (cm)';

  @override
  String get profile_weight => 'Poids (kg)';

  @override
  String get profile_healthHistory => 'Historique de la santé';

  @override
  String get profile_healthHistoryHint =>
      'Par exemple, hypertension, intolérance au glucose, maladie rénale (facultatif)';

  @override
  String get profile_healthNote =>
      'L\'analyse utilise ces données pour des conseils personnalisés, comme les alertes à haute teneur en sucre ou en sel.';

  @override
  String get profile_healthConsent =>
      'J’accepte que les données de santé ci-dessus soient envoyées à un service d’IA tiers uniquement pour cette analyse.';

  @override
  String get profile_healthConsentRequired =>
      'Veuillez d\'abord lire et accepter l\'avis de données sur la santé.';

  @override
  String get profile_save => 'Enregistrer';

  @override
  String get profile_ok => 'OK';

  @override
  String get profile_male => 'Homme';

  @override
  String get profile_female => 'Femme';

  @override
  String get profile_otherGender => 'Autre';

  @override
  String get profile_noDisclose => 'Je préfère ne pas répondre';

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
    return 'Histoire: $v';
  }

  @override
  String get profile_noHealthData =>
      'Ajoutez des informations santé pour les alertes alimentaires personnalisées dans vos résultats d\'analyse.';

  @override
  String get profile_helpTitle => 'Aide';

  @override
  String get profile_helpStep1 =>
      '1. Téléchargez une image de l\'emballage alimentaire ou entrez manuellement les ingrédients sur la page Analyse.';

  @override
  String get profile_helpStep2 =>
      '2. Le système extrait le texte de l\'ingrédient, puis le modèle effectue une analyse point par point.';

  @override
  String get profile_helpStep3 =>
      '3. Si vous avez ajouté des informations de santé, les résultats comprendront des alertes alimentaires personnalisées.';

  @override
  String get profile_helpStep4 =>
      '4. Chaque analyse est enregistrée automatiquement dans l\'historique de votre compte.';

  @override
  String get profile_loginPromptTitle =>
      'Connectez-vous pour les fonctionnalités complètes';

  @override
  String get profile_loginPromptDesc =>
      'Connectez-vous pour voir l\'historique de l\'analyse, gérer votre profil de santé et obtenir des alertes alimentaires personnalisées.';

  @override
  String get profile_loginButton => 'Se connecter / Créer un compte';

  @override
  String get ocr_review_title => 'Révision des ingrédients';

  @override
  String ocr_review_description(Object count) {
    return 'Vous trouverez ci-dessous le résultat OCR. Vous pouvez modifier ou ajouter du contenu avant de commencer l\'analyse.\nL\'OCR a identifié $count ingrédients.';
  }

  @override
  String get ocr_review_enterContent =>
      'Veuillez saisir le contenu de l\'ingrédient';

  @override
  String get ocr_review_productName => 'Nom du produit (facultatif)';

  @override
  String get ocr_review_productNameHint => 'Par exemple, le yogourt aromatisé';

  @override
  String get ocr_review_ingredients => 'Ingrédients';

  @override
  String get ocr_review_ingredientsHint =>
      'Par exemple, farine de blé, sucre, huile végétale, sel, aromatisation';

  @override
  String get ocr_review_delimiterHint =>
      'Astuce : Séparer les ingrédients avec des virgules, des semi-colons ou des ruptures de ligne. L\'information nutritionnelle (protéines, graisses, etc.) peut également être conservée pour une analyse plus complète.';

  @override
  String get ocr_review_proOnly => 'Membres pro seulement';

  @override
  String get ocr_review_later => 'Plus tard';

  @override
  String get ocr_review_upgradePro => 'Passer à Pro';

  @override
  String get ocr_review_back => 'Retour';

  @override
  String get ocr_review_analyzing => 'Analyser...';

  @override
  String get ocr_review_startAnalysis => 'Lancer l’analyse';

  @override
  String get ocr_review_analysisFailed => 'L\'analyse a échoué :';

  @override
  String get login_forgotPasswordUnavailable =>
      'La réinitialisation du mot de passe en libre-service n\'est pas encore disponible. Veuillez contacter support@ingredient-detective.com à partir de votre email enregistré.';

  @override
  String get common_ok => 'OK';

  @override
  String get common_close => 'Fermer';

  @override
  String get common_view => 'Voir';

  @override
  String get common_remove => 'Retirer';

  @override
  String get common_undo => 'Annuler';

  @override
  String get common_failed => 'Veuillez réessayer plus tard.';

  @override
  String get common_loadFailed =>
      'Je n\'ai pas pu charger. Veuillez réessayer.';

  @override
  String get home_feedback => 'Avis';

  @override
  String get home_duels => 'Duels';

  @override
  String get home_duelTitle => 'Duels de détectives';

  @override
  String get camera_unavailable => 'Pas de caméra disponible.';

  @override
  String get camera_initFailure => 'Impossible de démarrer la caméra.';

  @override
  String get camera_takeFailure => 'Je n\'ai pas pu prendre de photo.';

  @override
  String get camera_pickFailure => 'Impossible de sélectionner la photo.';

  @override
  String get camera_frameMeal => 'Adaptez tout le repas dans le cadre.';

  @override
  String get camera_frameLabel =>
      'Adaptez la liste complète des ingrédients dans le cadre.';

  @override
  String get camera_capture => 'Prenez une photo';

  @override
  String get camera_angle =>
      'Photographiez toute la plaque d\'en haut sous un angle de bonne lumière.';

  @override
  String get camera_center =>
      'Centrer la liste des ingrédients et garder tout le texte au centre.';

  @override
  String get camera_switch => 'Changer de caméra';

  @override
  String get camera_quotaLoading => 'Vérification de la limite quotidienne...';

  @override
  String get camera_quick => 'Analyse rapide';

  @override
  String get camera_meal => 'Calories';

  @override
  String get camera_label => 'Ingrédients';

  @override
  String get camera_question => 'Combien de calories ?';

  @override
  String get camera_selectLabel => 'Choisir une photo de l’étiquette';

  @override
  String get camera_nutrients =>
      'Photographiez toute l’assiette pour estimer les calories, protéines, lipides et glucides.';

  @override
  String get camera_clearLabel =>
      'Choisissez une image claire de la liste complète des ingrédients.';

  @override
  String get camera_selectPhoto => 'Choisir une photo';

  @override
  String get camera_takeMeal => 'Photographier le repas';

  @override
  String get camera_mealCost =>
      'Si le repas est reconnu, une analyse sera décomptée.';

  @override
  String get camera_cardRule =>
      'Seules les analyses de photos permettent de créer des cartes de duel.';

  @override
  String get meal_breakfast => 'Petit-déjeuner';

  @override
  String get meal_lunch => 'Déjeuner';

  @override
  String get meal_dinner => 'Dîner';

  @override
  String get meal_snack => 'Collation';

  @override
  String get meal_energy => 'Calories';

  @override
  String get meal_carbs => 'Glucides';

  @override
  String get meal_fat => 'Lipides';

  @override
  String get meal_protein => 'Protéines';

  @override
  String get meal_grams => 'g';

  @override
  String get meal_kcal => 'kcal';

  @override
  String get meal_unchanged => 'A peu près la même chose que le repas original';

  @override
  String meal_more(Object amount) {
    return '$amount de plus que le repas initial';
  }

  @override
  String meal_less(Object amount) {
    return '$amount de moins que le repas initial';
  }

  @override
  String get meal_recheck => 'Vérifiez la taille des aliments et des portions.';

  @override
  String meal_tip(Object food, Object nutrient) {
    return 'Pour ajuster votre apport en $nutrient, commencez par la source principale, $food.';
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
  String get meal_editTime => 'Modifier l’heure';

  @override
  String get meal_future => 'L\'heure des repas ne peut pas être à l\'avenir.';

  @override
  String get meal_timeAuto =>
      'Changer le temps met à jour le type de repas. Vous pouvez toujours le sélectionner manuellement.';

  @override
  String get meal_time => 'Heure du repas';

  @override
  String get meal_prev => 'Jour précédent';

  @override
  String get meal_next => 'Jour suivant';

  @override
  String meal_today(Object count) {
    return 'Aujourd’hui · Repas comptés : $count';
  }

  @override
  String meal_day(Object count) {
    return 'Apport quotidien · Repas : $count';
  }

  @override
  String meal_estimate(Object value) {
    return '≈ $value kcal';
  }

  @override
  String meal_range(Object range) {
    return 'Fourchette estimée : $range kcal';
  }

  @override
  String get meal_selectionTime =>
      'Temps de photo non disponible. Utilisation de l\'heure de sélection.';

  @override
  String get meal_photoTime =>
      'En utilisant le temps que la photo a été prise.';

  @override
  String get meal_badPhoto =>
      'Impossible de lire la photo. Sélectionnez une image JPEG ou PNG.';

  @override
  String get meal_noFood =>
      'Pas de nourriture détectée. Essayez une photo de repas plus claire.';

  @override
  String get meal_quota =>
      'Essayez demain ou échangez des points pour plus d\'analyses.';

  @override
  String get meal_invalid =>
      'Pas d\'estimation fiable. Essayez de prendre une photo sous un autre angle.';

  @override
  String get meal_failed =>
      'Estimation non disponible. Vérifiez votre connexion et essayez à nouveau.';

  @override
  String get meal_confirm => 'Confirmer la photo du repas';

  @override
  String get meal_title => 'Estimation des calories';

  @override
  String get meal_review => 'Estimer les calories de ce repas';

  @override
  String get meal_uploadNotice =>
      'Après confirmation, la photo du repas et les données de santé dont vous avez autorisé le partage seront envoyées à Qwen. Notre serveur conserve l’estimation, mais pas la photo. Évitez les photos contenant des informations personnelles.';

  @override
  String get meal_cost =>
      'Si le repas est reconnu, une analyse sera décomptée.';

  @override
  String get meal_busy => 'Identification des aliments…';

  @override
  String get meal_send => 'Envoyer et estimer';

  @override
  String get meal_again => 'Réestimer';

  @override
  String get meal_reselect => 'Choisir une autre photo';

  @override
  String get meal_weight => 'Quantité consommée';

  @override
  String get meal_weightHint => '0.1–10000 g';

  @override
  String get meal_unsaved => 'Modifications non enregistrées';

  @override
  String get meal_discard => 'Ignorer les modifications';

  @override
  String meal_saved(Object date, Object type) {
    return '✓ $date · $type';
  }

  @override
  String get meal_advice => 'Conseils alimentaires';

  @override
  String get meal_include => 'Inclure dans le total du jour';

  @override
  String get meal_includeHint =>
      'Compter les calories et les nutriments en utilisant les portions actuelles.';

  @override
  String get meal_excludeHint =>
      'Enregistrer l\'estimation sans l\'ajouter aux totaux.';

  @override
  String get meal_scale =>
      'Écheller les autres aliments à partir de leurs portions originales';

  @override
  String get meal_half => 'Demi-portion';

  @override
  String get meal_one => 'Une portion';

  @override
  String get meal_two => 'Double';

  @override
  String get meal_items => 'Détail des aliments';

  @override
  String get meal_edit => 'Touchez un aliment pour modifier son poids.';

  @override
  String get meal_autoSave =>
      'Touchez un aliment pour ajuster son poids. Les modifications sont enregistrées automatiquement sans décompter d’autre analyse.';

  @override
  String get meal_saveFailed =>
      'Échec de l’enregistrement. Touchez pour réessayer.';

  @override
  String get meal_restore => 'Rétablir le repas initial';

  @override
  String get meal_editWeight => 'Modifier le poids';

  @override
  String meal_removed(Object food) {
    return 'Supprimé $food';
  }

  @override
  String get meal_disclaimer =>
      'Les photos ne peuvent pas montrer des portions exactes, de l\'huile ou des sauces. Les calories et les nutriments sont des estimations, et non des conseils médicaux.';

  @override
  String get meal_back => 'Retour à l’historique';

  @override
  String get meal_new => 'Autre repas';

  @override
  String get history_today => 'Aujourd’hui';

  @override
  String get history_daily => 'Par jour';

  @override
  String get history_recent => 'Récents';

  @override
  String get history_excluded => 'Exclus de l\'apport';

  @override
  String history_counted(Object value) {
    return '✓ ≈ $value kcal';
  }

  @override
  String history_moved(Object date) {
    return 'Transféré à $date';
  }

  @override
  String get history_emptyDay =>
      'Pas d\'enregistrements correspondants pour cette journée';

  @override
  String get duel_alreadyMinted => 'Cette analyse a déjà une carte.';

  @override
  String get duel_unverifiedError =>
      'Les cartes des entrées manuelles ne peuvent pas être listées.';

  @override
  String get duel_full =>
      'Pas de fentes gratuites. Retirez une carte ou échangez des points pour une fente.';

  @override
  String get duel_alreadyListed => 'Cette carte est déjà sur le marché.';

  @override
  String get duel_usedError => 'Cette carte s\'est déjà battue.';

  @override
  String get duel_defendedError =>
      'Cette carte a déjà été contestée et ne peut être répertoriée.';

  @override
  String get duel_limit =>
      'Aucun duel restant aujourd’hui. Revenez demain ou échangez des points.';

  @override
  String get duel_own => 'Vous ne pouvez pas contester votre propre carte.';

  @override
  String get duel_insufficient => 'Points insuffisants';

  @override
  String get duel_maxError => 'Niveau maximum atteint.';

  @override
  String get duel_closed => 'Essaie une autre carte.';

  @override
  String get duel_missing => 'Aucun ingrédient disponible pour cette carte.';

  @override
  String get duel_points => 'Points de détective';

  @override
  String duel_record(Object draws, Object losses, Object wins) {
    return 'Victoire $wins · Défaite $losses · Égalité $draws';
  }

  @override
  String get duel_redeem => 'Échanger';

  @override
  String get duel_analyses => 'Analyses du jour';

  @override
  String get duel_today => 'Duels du jour';

  @override
  String get duel_slots => 'Places';

  @override
  String get duel_cards => 'Mes cartes';

  @override
  String get duel_market => 'Marché';

  @override
  String get duel_reports => 'Résultats';

  @override
  String get duel_empty => 'Aucune carte';

  @override
  String get duel_emptyHint =>
      'Choisir une photo de l’étiquette › Lancer l’analyse › Créer';

  @override
  String get duel_listed => 'En ligne';

  @override
  String get duel_unverified => 'Collection uniquement';

  @override
  String get duel_challenged => 'Déjà contesté';

  @override
  String get duel_list => 'Publier';

  @override
  String get duel_listings => 'Mes offres';

  @override
  String get duel_keep => 'Un défenseur gagnant reste sur le marché.';

  @override
  String get duel_flipHint =>
      'Seul le dos des cartes est visible avant la révélation.';

  @override
  String get duel_marketEmpty => 'Aucune carte à défier';

  @override
  String get duel_wait =>
      'Énumérez une carte et attendez que d\'autres inspecteurs vous défient.';

  @override
  String duel_challenges(Object count) {
    return 'Défis : $count';
  }

  @override
  String duel_counts(Object additives, Object ingredients) {
    return 'Ingrédients $ingredients · Additifs $additives';
  }

  @override
  String get duel_yours => 'Votre liste';

  @override
  String get duel_withdraw => 'Retirer';

  @override
  String get duel_challenge => 'Défier';

  @override
  String get duel_noResults => 'Aucun résultat';

  @override
  String get duel_start =>
      'Choisissez une carte du marché, comparez la santé ou les dommages et retournez-vous pour voir le résultat.';

  @override
  String get duel_drawShort => 'Égalité';

  @override
  String get duel_win => 'Victoire';

  @override
  String get duel_loss => 'Défaite';

  @override
  String get duel_attacked => 'En attaque';

  @override
  String get duel_defended => 'En défense';

  @override
  String get duel_health => 'Santé';

  @override
  String get duel_harm => 'Risque';

  @override
  String duel_earned(Object points) {
    return '+$points points';
  }

  @override
  String get duel_listQuestion => 'Publier sur le marché ?';

  @override
  String duel_listConfirm(Object card) {
    return 'Publier $card face cachée. La carte reste si elle gagne et se retire en cas de défaite ou d’égalité. Trois défis maximum.';
  }

  @override
  String get duel_publish => 'Publier';

  @override
  String get duel_waiting => 'Inscrit et en attente d\'un défi.';

  @override
  String get duel_listFailed => 'Je n\'ai pas pu lister la carte.';

  @override
  String get duel_withdrawn => 'Liste retirée.';

  @override
  String get duel_withdrawFailed => 'Je n\'ai pas pu retirer la carte.';

  @override
  String get duel_noVerified => 'Aucune carte vérifiée disponible pour jouer.';

  @override
  String get duel_failed => 'Le défi a échoué.';

  @override
  String get duel_flip => 'Duel de cartes';

  @override
  String get duel_opponent => 'Adversaire';

  @override
  String get duel_select => 'Choisissez votre carte';

  @override
  String get duel_dimension => 'Choisissez un critère';

  @override
  String get duel_healthMode => 'Santé';

  @override
  String get duel_harmMode => 'Risque';

  @override
  String get duel_higherHealth => 'Le meilleur score santé gagne';

  @override
  String get duel_higherHarm => 'Le risque le plus élevé gagne';

  @override
  String get duel_mine => 'Mon score';

  @override
  String get duel_play => 'Retourner · 1 duel';

  @override
  String get duel_rules =>
      'La carte adverse reste cachée jusqu’au verdict du serveur. Chaque carte ne peut attaquer qu’une fois et reste sur le marché si elle gagne en défense.';

  @override
  String get duel_draw => 'Égalité';

  @override
  String get duel_attackWin => 'Défi gagné';

  @override
  String get duel_defenseWin => 'Défense réussie';

  @override
  String get duel_attackLoss => 'Défi perdu';

  @override
  String get duel_defenseLoss => 'Défense perdue';

  @override
  String get duel_youAttack => 'Votre attaque';

  @override
  String get duel_theyAttack => 'Leur attaque';

  @override
  String get duel_youDefend => 'Votre défense';

  @override
  String get duel_theyDefend => 'Leur défense';

  @override
  String get duel_fixed =>
      'Les scores sont corrigés lorsque les cartes sont créées. Le serveur décide du résultat.';

  @override
  String duel_redeemTitle(Object item) {
    return 'Échanger contre $item ?';
  }

  @override
  String duel_price(Object cost) {
    return '$cost points';
  }

  @override
  String get duel_accept => 'Confirmer l’échange';

  @override
  String duel_redeemed(Object item) {
    return 'Échange effectué · $item';
  }

  @override
  String get duel_redeemFailed => 'L\'échange a échoué.';

  @override
  String get duel_earnMore => 'Gagnez d’autres duels pour obtenir des points.';

  @override
  String get duel_expires =>
      'Gagnez des points en duel. Les bonus obtenus expirent à la fin de la journée.';

  @override
  String get duel_max => 'Maximum';

  @override
  String get duel_pending => 'Échange en cours…';

  @override
  String get duel_ingredientCount => 'Ingrédients';

  @override
  String get duel_additives => 'Additifs';

  @override
  String get duel_highRisk => 'Risque élevé';

  @override
  String get duel_caution => 'Prudence';

  @override
  String get duel_verification => 'Vérification';

  @override
  String get duel_verified => 'Vérifiée';

  @override
  String get duel_collection => 'Collection uniquement';

  @override
  String get duel_attack => 'Attaque';

  @override
  String get duel_used => 'Utilisée';

  @override
  String get duel_available => '1 utilisation';

  @override
  String get duel_defense => 'Défense';

  @override
  String get duel_canList => 'Peut être listé une fois';

  @override
  String get duel_ingredients => 'Liste complète des ingrédients';

  @override
  String duel_frozen(Object version) {
    return 'Les scores de la carte sont fixés à la création (version $version).';
  }

  @override
  String get duel_legendary => 'Légendaire';

  @override
  String get duel_epic => 'Épique';

  @override
  String get duel_rare => 'Rare';

  @override
  String get duel_common => 'Commune';

  @override
  String get duel_detective => 'Détective';

  @override
  String get duel_reset => 'Réinitialisation demain';

  @override
  String get duel_simple => 'Très peu d’ingrédients';

  @override
  String get duel_clean => 'Aucun risque notable';

  @override
  String get duel_reveal => 'Flip pour révéler les scores.';

  @override
  String get duel_created => 'Ajoutée à la collection · Duels › Mes cartes';

  @override
  String get duel_manual =>
      'Utilisez une photo au lieu d\'une entrée manuelle pour créer une carte.';

  @override
  String get duel_noData => 'Aucun ingrédient disponible pour cette analyse.';

  @override
  String get duel_mintFailed => 'Impossible de créer la carte. Essayez encore.';

  @override
  String get duel_manualHint =>
      'Les entrées manuelles ne peuvent pas devenir des cartes. Analysez une photo et créez une carte au bas des résultats.';

  @override
  String get duel_added => 'Ajoutée à la collection';

  @override
  String get duel_create => 'Transformer cette analyse en carte';

  @override
  String get duel_listHint => 'Duels › Mes cartes › Publier';

  @override
  String get duel_canTrade => 'Duels › Publier';

  @override
  String get duel_cardHint =>
      'La carte garde ce score. Seuls les indices sur son dos sont visibles sur le marché.';

  @override
  String get duel_mint => 'Créer';

  @override
  String get auth_invalid => 'Courriel ou mot de passe incorrect.';

  @override
  String get auth_registered =>
      'Email déjà enregistré. Connectez-vous à la place.';

  @override
  String get auth_unavailable => 'Service indisponible. Réessayez plus tard.';

  @override
  String get profile_version => 'Version actuelle';

  @override
  String get profile_update => 'Vérifier les mises à jour';

  @override
  String get profile_appStore =>
      'Mettez à jour l\'application depuis l\'App Store.';

  @override
  String get profile_upToDate => 'Votre application est à jour.';

  @override
  String get profile_checking => 'Vérification des mises à jour...';

  @override
  String get update_downloadError => 'Le téléchargement a échoué';

  @override
  String get update_browser =>
      'Ouvrez plutôt la page de téléchargement dans votre navigateur.';

  @override
  String get update_retry =>
      'Télécharger a échoué. Vérifiez votre connexion et essayez à nouveau.';

  @override
  String get update_open => 'Ouvrir la page de téléchargement';

  @override
  String get update_permission => 'Autorisation d\'installation requise';

  @override
  String get update_installHelp =>
      'Permettre à cette application d\'installer des mises à jour dans les paramètres du système et essayer à nouveau.';

  @override
  String get update_busy => 'Téléchargement de la mise à jour';

  @override
  String get update_available => 'Mise à jour disponible';

  @override
  String get update_changes =>
      'Cette mise à jour comprend des améliorations et des corrections de bogues.';

  @override
  String get update_distributor =>
      'Cette mise à jour de Pgyer remplace la version actuelle et conserve votre historique d\'analyse.';

  @override
  String get update_now => 'Mettre à jour';

  @override
  String get permission_camera => 'Accès à la caméra nécessaire';

  @override
  String get permission_photos => 'Accès à la photo nécessaire';

  @override
  String get permission_cameraPurpose =>
      'Utilisez l’appareil photo pour photographier les repas ou les listes d’ingrédients à analyser.';

  @override
  String get permission_photosPurpose =>
      'Sélectionnez des photos de repas ou de listes d’ingrédients à analyser.';

  @override
  String get permission_hint =>
      'Autoriser l\'accès à cette application dans les paramètres de votre appareil, puis revenir et essayer à nouveau.';

  @override
  String get permission_closeApp => 'Fermer l’app';
}

/// The translations for French, as used in Canada (`fr_CA`).
class AppLocalizationsFrCa extends AppLocalizationsFr {
  AppLocalizationsFrCa() : super('fr_CA');

  @override
  String get common_cancel => 'Annuler';

  @override
  String get common_confirm => 'Confirmer';

  @override
  String get common_back => 'Retour';

  @override
  String get common_save => 'Enregistrer';

  @override
  String get common_loading => 'Chargement...';

  @override
  String get common_error => 'Quelque chose s\'est mal passé';

  @override
  String get common_retry => 'Réessayer';

  @override
  String get home_title => 'Ingredient Detective';

  @override
  String get home_scanButton => 'Scanner';

  @override
  String get home_inputButton => 'Saisie manuelle';

  @override
  String get profile_language => 'Langue';

  @override
  String get profile_signOut => 'Se déconnecter';

  @override
  String get profile_healthProfile => 'Profil de santé';

  @override
  String get profile_editProfile => 'Modifier les données de santé';

  @override
  String get profile_subscription => 'Abonnement';

  @override
  String get profile_help => 'Aide';

  @override
  String get profile_privacyPolicy => 'Politique de confidentialité';

  @override
  String get profile_deleteAccount => 'Supprimer le compte';

  @override
  String get analysis_score => 'Score santé';

  @override
  String get analysis_compliance => 'Vérification de l\'étiquette';

  @override
  String get analysis_complianceNoObviousIssue =>
      'Aucun problème évident n\'a été relevé';

  @override
  String get analysis_complianceCheckLabel => 'Vérifiez l\'étiquette';

  @override
  String get analysis_complianceInsufficient => 'Pas assez d\'informations';

  @override
  String get analysis_scoreBasis => 'Détail du score';

  @override
  String get analysis_scoreBasisHighRiskAdditive => 'Additifs à haut risque';

  @override
  String get analysis_scoreBasisCautionAdditive => 'Additifs à regarder';

  @override
  String get analysis_scoreBasisAdditiveCount => 'De nombreux additifs';

  @override
  String get analysis_scoreBasisSugarFirst =>
      'Sucre dans les trois premiers ingrédients';

  @override
  String get analysis_scoreBasisSaltFirst =>
      'Sel/sodium dans les trois premiers ingrédients';

  @override
  String get analysis_scoreBasisFatFirst =>
      'Huile/graisse dans les trois premiers ingrédients';

  @override
  String get analysis_scoreBasisUltraProcessed =>
      'Présence d’arômes, de colorants et d’épaississants';

  @override
  String get analysis_scoreBasisProcessingHigh => 'Hautement transformés';

  @override
  String get analysis_basisVerified => 'Base';

  @override
  String get analysis_basisUnverified => 'Arrêt type';

  @override
  String get analysis_streamWaitingHeader => 'Lire la liste des ingrédients...';

  @override
  String get analysis_streamGenerating =>
      'Analyser les ingrédients un par un...';

  @override
  String analysis_quotaRemaining(Object count) {
    return '$count analyses laissées aujourd\'hui';
  }

  @override
  String get analysis_quotaExceeded => 'Veuillez réessayer demain.';

  @override
  String get analysis_rateLimited =>
      'Trop de demandes. Veuillez réessayer rapidement.';

  @override
  String get analysis_cachedHint =>
      'Cette liste d\'ingrédients a déjà été analysée; les résultats sont réutilisés.';

  @override
  String get analysis_retry => 'Réessayer';

  @override
  String get analysis_errorGeneric =>
      'L\'analyse a échoué. Veuillez recommencer plus tard.';

  @override
  String get analysis_errorTimeout =>
      'L\'analyse est terminée. Veuillez réessayer.';

  @override
  String get analysis_errorOutput =>
      'Le modèle a rendu un résultat inattendu. Veuillez réessayer.';

  @override
  String get analysis_errorNoIngredients =>
      'Aucun ingrédient n\'a été détecté. Reprenez la photo ou entrez-la manuellement.';

  @override
  String get analysis_errorImageTooLarge =>
      'L\'image est trop grande ou non supportée. Veuillez la compresser et réessayer.';

  @override
  String get analysis_warnings => 'Avertissements';

  @override
  String get analysis_overallAssessment => 'Évaluation générale';

  @override
  String get analysis_personalizedAdvice => 'Conseils pour vous';

  @override
  String get analysis_streamAdvice => 'Préparer des conseils diététiques...';

  @override
  String get analysis_recommendations => 'Recommandations';

  @override
  String get analysis_ingredients => 'Ingrédients';

  @override
  String get analysis_processing => 'Niveau de traitement';

  @override
  String get error_sessionExpired => 'La séance a expiré.';

  @override
  String get error_ocrFailed => 'La reconnaissance de la ROC a échoué';

  @override
  String get error_analysisFailed => 'L\'analyse a échoué';

  @override
  String get error_networkError =>
      'Erreur réseau. Veuillez vérifier votre connexion.';

  @override
  String get error_unknown => 'Une erreur inconnue s\'est produite';

  @override
  String get error_unauthorized =>
      'Vous n\'avez pas la permission pour cette action';

  @override
  String get error_fetchHistoryFailed => 'Impossible de charger l\'historique';

  @override
  String get error_deleteFailed => 'Supprime l\'échec';

  @override
  String get error_accountDeleteFailed => 'La suppression du compte a échoué';

  @override
  String get error_subscriptionFailed =>
      'Impossible d\'obtenir le statut d\'abonnement';

  @override
  String get error_syncSubscriptionFailed =>
      'Impossible de synchroniser le statut d\'abonnement';

  @override
  String get error_notConfigured => 'API de moteur non configurée';

  @override
  String get error_analysisResultFailed =>
      'Impossible d\'obtenir le résultat de l\'analyse';

  @override
  String get home_startAnalysis => 'Lancer l’analyse';

  @override
  String get home_history => 'Historique';

  @override
  String get home_profile => 'Profil';

  @override
  String get home_tagline =>
      'Scanner les ingrédients, obtenir des informations sur la santé';

  @override
  String get home_permissionTest => 'Essai d\'autorisation';

  @override
  String get home_analysisTab => 'Scanner';

  @override
  String get home_historyTab => 'Historique';

  @override
  String get guest_trial =>
      'Un essai gratuit sans compte. Le résultat ne sera pas enregistré.';

  @override
  String get guest_mealUpload =>
      'Après confirmation, la photo du repas sera envoyée à Qwen. Évitez les photos contenant des données personnelles.';

  @override
  String get camera_loginPrompt =>
      'Essai gratuit utilisé. Connectez-vous pour continuer.';

  @override
  String get camera_loginRegister => 'Se connecter / Créer un compte';

  @override
  String get camera_proExclusive => 'Exclusivité Pro';

  @override
  String get camera_proDescription =>
      'L\'analyse des ingrédients est une fonction Pro, incluant la numérisation photo, le téléchargement d\'albums et l\'entrée manuelle. Vous pouvez toujours utiliser l\'historique, le profil et d\'autres fonctionnalités.';

  @override
  String get camera_later => 'Plus tard';

  @override
  String get camera_upgradePro => 'Passer à Pro';

  @override
  String get camera_cropTitle => 'Sélectionner la zone d\'ingrédient';

  @override
  String get camera_confirm => 'Confirmer';

  @override
  String get camera_ocrFailedMessage =>
      'Impossible d\'extraire le texte de l\'ingrédient de cette image. Essayez une photo plus claire de la liste des ingrédients, ou entrez les ingrédients manuellement.';

  @override
  String get camera_ocrError => 'La reconnaissance de la ROC a échoué';

  @override
  String get camera_manualInputError =>
      'Veuillez saisir au moins un ingrédient';

  @override
  String get camera_manualInputTitle => 'Entrée manuelle de l\'ingrédient';

  @override
  String get camera_imagePrefix => 'Image & #160;:';

  @override
  String get camera_productName => 'Nom du produit (facultatif)';

  @override
  String get camera_ingredientsLabel => 'Ingrédients';

  @override
  String get camera_ingredientsHint =>
      'Par exemple, farine, sucre, huile végétale, sel, aromatisation';

  @override
  String get camera_continueAnalysis => 'Continuer l\'analyse';

  @override
  String get camera_error => 'Erreur';

  @override
  String get camera_preparing => 'Préparation de l\'analyse';

  @override
  String get camera_whatYouGet => 'Ce que vous obtenez';

  @override
  String get camera_healthScoreTitle => 'Score et évaluation de la santé';

  @override
  String get camera_healthScoreDesc =>
      'Voyez si cette nourriture mérite votre attention avant de décider d\'acheter.';

  @override
  String get camera_ingredientAnalysisTitle => 'Analyse des ingrédients';

  @override
  String get camera_ingredientAnalysisDesc =>
      'Non seulement identifier les noms, mais expliquer le rôle réel de chaque ingrédient.';

  @override
  String get camera_healthReminderTitle => 'Alertes intégrées à la santé';

  @override
  String get camera_healthReminderDesc =>
      'Conseils plus ciblés pour les utilisateurs qui gèrent le sucre, le poids ou les maladies chroniques.';

  @override
  String get camera_proActive =>
      'Pro est actif. Photo et analyse de texte déverrouillés.';

  @override
  String get camera_proLocked =>
      'Pro non activé. Les fonctions d\'analyse sont verrouillées.';

  @override
  String get camera_upgrade => 'Mise à jour';

  @override
  String get camera_takePhotoDesc =>
      'Ouvrez l\'aperçu de la caméra pour saisir directement la liste des ingrédients.';

  @override
  String get camera_recommended => 'Photographier les ingrédients';

  @override
  String get camera_fromGallery => 'Photothèque';

  @override
  String get camera_galleryDesc =>
      'Télécharger les images de paquets existantes pour la reconnaissance et l\'analyse.';

  @override
  String get camera_manualInputDesc =>
      'Saisissez manuellement le nom du produit et le texte de l\'ingrédient lorsqu\'aucune image claire n\'est disponible.';

  @override
  String get camera_manualInputButton => 'Saisie manuelle';

  @override
  String get camera_photoTipsTitle => 'Comment obtenir une photo plus claire';

  @override
  String get camera_mealTips =>
      'Placez toute l\'assiette dans le cadre. Vous pouvez photographier plusieurs plats ensemble et ajuster chaque portion après.';

  @override
  String get camera_mealNote =>
      'L\'huile et les ingrédients cachés sont difficiles à voir. La gamme de calories est une estimation.';

  @override
  String get camera_packageTips =>
      'Aplatissez l\'emballage et affrontez la caméra directement sur l\'étiquette. Évitez l\'éblouissement et incluez la liste complète des ingrédients.';

  @override
  String get camera_packageNote =>
      'Vérifiez et modifiez les ingrédients avant de passer en revue la transformation, les notes d\'étiquette et les conseils alimentaires.';

  @override
  String get login_subtitleSignUp => 'Créer un compte pour commencer';

  @override
  String get login_subtitleSignIn =>
      'Connectez-vous pour enregistrer et revoir vos analyses.';

  @override
  String get login_emailLogin => 'Connectez-vous avec le courriel';

  @override
  String get login_emailLabel => 'Courriel';

  @override
  String get login_emailHint => 'name@example.com';

  @override
  String get login_emailRequired => 'Veuillez saisir votre courriel';

  @override
  String get login_emailInvalid => 'Veuillez saisir un courriel valide';

  @override
  String get login_passwordLabel => 'Mot de passe';

  @override
  String get login_passwordHint => 'Au moins 6 caractères';

  @override
  String get login_passwordRequired => 'Veuillez saisir votre mot de passe';

  @override
  String get login_passwordMinLength =>
      'Le mot de passe doit être au moins 6 caractères';

  @override
  String get login_confirmPasswordLabel => 'Confirmer le mot de passe';

  @override
  String get login_confirmPasswordHint =>
      'Entrez de nouveau votre mot de passe';

  @override
  String get login_confirmPasswordRequired =>
      'Merci de confirmer votre mot de passe';

  @override
  String get login_passwordsNotMatch =>
      'Les mots de passe ne correspondent pas';

  @override
  String get login_forgotPassword => 'Mot de passe oublié ?';

  @override
  String get login_forgotPasswordTitle => 'Réinitialiser le mot de passe';

  @override
  String get login_forgotPasswordLabel => 'Courriel';

  @override
  String get login_forgotPasswordHint => 'Entrez votre courriel enregistré';

  @override
  String get login_forgotPasswordSend => 'Envoyer Réinitialiser l\'courriel';

  @override
  String get login_forgotPasswordInvalidEmail =>
      'Veuillez saisir une adresse courriel valide';

  @override
  String get login_signUpButton => 'Créer un compte';

  @override
  String get login_signInButton => 'Se connecter';

  @override
  String get login_toggleSignUp => 'Vous n\'avez pas de compte? Inscrivez-vous';

  @override
  String get login_toggleSignIn => 'Vous avez déjà un compte? Connectez-vous';

  @override
  String get login_agreementSignUp => 'En vous inscrivant, vous acceptez notre';

  @override
  String get login_agreementSignIn => 'En continuant, vous acceptez notre';

  @override
  String get login_termsOfService => 'Conditions d’utilisation';

  @override
  String get login_privacyPolicy => 'Politique de confidentialité';

  @override
  String get login_and => 'et';

  @override
  String get login_icp => '鲁ICP备2026019011号-2A';

  @override
  String get login_googleFailed =>
      'Google se connecter a échoué, s\'il vous plaît essayer de nouveau';

  @override
  String get login_appleFailed =>
      'Apple signe en échec, s\'il vous plaît essayez encore';

  @override
  String get analysis_scoreExcellent => 'Excellent';

  @override
  String get analysis_scoreGood => 'Bon';

  @override
  String get analysis_scoreFair => 'Moyen';

  @override
  String get analysis_scorePoor => 'À surveiller';

  @override
  String get analysis_processingLight => 'Peu transformé';

  @override
  String get analysis_processingMedium => 'Modérément transformé';

  @override
  String get analysis_processingHigh => 'Très transformé';

  @override
  String get analysis_processingUnknown => 'Inconnu';

  @override
  String get analysis_ingredientHigh => 'Risque élevé';

  @override
  String get analysis_ingredientSafe => 'Sans danger';

  @override
  String get analysis_ingredientCaution => 'Prudence';

  @override
  String get analysis_ingredientAdditive => 'Additif';

  @override
  String get analysis_ingredientNormal => 'Normal';

  @override
  String get analysis_unknownFood => 'Aliments inconnus';

  @override
  String get analysis_pendingModel => 'Réponse du modèle en attente';

  @override
  String get analysis_processingLabel => 'Traitement';

  @override
  String get analysis_resultTitle => 'Résultat de l’analyse';

  @override
  String get analysis_ingredientSection => 'Analyse des ingrédients';

  @override
  String get analysis_fieldFunction => 'Rôle';

  @override
  String get analysis_fieldNutrition => 'Nutrition';

  @override
  String get analysis_fieldComplianceProcessing => 'Conformité/traitement';

  @override
  String get analysis_fieldRisk => 'Risque';

  @override
  String get analysis_fieldAdvice => 'Conseil';

  @override
  String get analysis_expandAll => 'Afficher tous les ingrédients';

  @override
  String get analysis_collapseAll => 'Effacer les ingrédients';

  @override
  String analysis_itemsRemaining(Object count) {
    return '$count autres ingrédients cachés';
  }

  @override
  String get analysis_generatingDetails =>
      'Une analyse détaillée des ingrédients est en cours d\'élaboration, veuillez patienter.';

  @override
  String get analysis_noDetails =>
      'Pas encore d\'information détaillée sur les ingrédients.';

  @override
  String get analysis_detailFailed => 'L\'analyse détaillée a échoué';

  @override
  String get analysis_detailGenerating => 'Complément à l\'analyse détaillée';

  @override
  String get analysis_detailError =>
      'Résultat détaillé erreur de rafraîchissement';

  @override
  String get analysis_detailFailedMessage =>
      'Le modèle n\'a pas rendu de résultats structurés utilisables. Veuillez relancer l\'analyse.';

  @override
  String get analysis_detailGeneratingMessage =>
      'Les résultats préliminaires sont disponibles. L\'analyse détaillée est complétée. Vous pouvez attendre ou rafraîchir manuellement.';

  @override
  String get analysis_detailErrorMessage =>
      'La dernière mise à jour a échoué, mais les résultats affichés ne sont pas touchés. Essayez de nouveau plus tard.';

  @override
  String get analysis_generating => 'Génération';

  @override
  String get analysis_refetch => 'Récupérer les résultats';

  @override
  String get analysis_refreshDetails => 'Rafraîchir les détails';

  @override
  String get analysis_extraInfo => 'Informations supplémentaires';

  @override
  String get analysis_extraDesc =>
      'Analyse supplémentaire des réclamations et mise à jour de l\'état présenté ici.';

  @override
  String get analysis_disclaimer => 'Avertissement';

  @override
  String get analysis_disclaimerContent =>
      'Cette analyse est générée par un modèle d\'IA provenant de la liste des ingrédients et de sources publiques.\nRéférences d\'information sur les additifs alimentaires GB 2760-2024 et sources publiques.\nLa conformité réglementaire est déterminée par les organismes de réglementation et l\'étiquette du produit.\nConsultez un médecin ou un diététiste pour des questions de santé particulières.';

  @override
  String get analysis_reportClaimTitle => 'Analyse des réclamations';

  @override
  String get analysis_reportPollTitle => 'État du scrutin';

  @override
  String get analysis_reportPollError => 'Dernière erreur de mise à jour';

  @override
  String get analysis_reportDetailTitle => 'État de l\'analyse détaillée';

  @override
  String get analysis_reportDetailError =>
      'L\'analyse détaillée des ingrédients a échoué';

  @override
  String get analysis_labelCompliance => 'Conformité';

  @override
  String get analysis_labelProcessing => 'Traitement';

  @override
  String get history_sourceImage => 'Analyse de l\'image';

  @override
  String get history_sourceManual => 'Saisie manuelle';

  @override
  String get history_sourceDefault => 'Analyse des ingrédients';

  @override
  String get history_all => 'Tous';

  @override
  String get history_meals => 'Calories';

  @override
  String get history_adjusted => 'Portion ajustée';

  @override
  String get history_title => 'Historique de l\'analyse';

  @override
  String get history_description =>
      'Appuyez sur pour les détails, tirez pour rafraîchir ou glissez à gauche pour supprimer.';

  @override
  String history_metricTotal(Object count) {
    return 'Total général $count';
  }

  @override
  String history_metricHealthy(Object count) {
    return 'Santé $count';
  }

  @override
  String history_metricAttention(Object count) {
    return 'Attention $count';
  }

  @override
  String get history_emptyTitle => 'Pas encore d\'historique d\'analyse';

  @override
  String get history_emptyDesc =>
      'Prenez un repas ou une photo de l\'ingrédient pour économiser votre premier résultat.';

  @override
  String get history_deleteTitle => 'Confirmer la suppression';

  @override
  String get history_deleteContent =>
      'Voulez-vous vraiment supprimer cet enregistrement d\'analyse ?';

  @override
  String get history_delete => 'Supprimer';

  @override
  String get history_deleteSuccess => 'Supprimé avec succès';

  @override
  String get history_unnamedProduct => 'Produit sans nom';

  @override
  String history_ingredientCount(Object count) {
    return '$count ingrédients';
  }

  @override
  String get duel_loginPrompt => 'Connectez-vous pour participer aux duels';

  @override
  String get duel_loginDesc =>
      'Collectionnez des cartes, défiez d’autres détectives et consultez vos résultats.';

  @override
  String get camera_ocrUnavailable =>
      'La reconnaissance textuelle n\'est pas disponible. Réessayez plus tard ou entrez les ingrédients manuellement.';

  @override
  String get history_loginPrompt =>
      'Connectez-vous pour voir l\'historique de l\'analyse';

  @override
  String get history_loginDesc =>
      'Connectez-vous pour examiner les calories, ajuster les portions et revoir l\'analyse des ingrédients.';

  @override
  String get history_loginButton => 'Se connecter / Créer un compte';

  @override
  String get history_syncing => 'Synchroniser l\'histoire...';

  @override
  String history_previewIngredients(Object count) {
    return 'Détecté $count ingrédients. Appuyez sur pour voir l\'analyse détaillée.';
  }

  @override
  String get history_previewDefault =>
      'Voir l\'analyse complète des ingrédients et des conseils personnalisés.';

  @override
  String get subscription_purchaseCancelled => 'Achat annulé';

  @override
  String get subscription_purchaseFailed =>
      'L\'achat a échoué, s\'il vous plaît réessayer plus tard';

  @override
  String get subscription_purchaseError => 'L\'achat a échoué';

  @override
  String get subscription_restoreSuccess => 'Achats restaurés';

  @override
  String get subscription_restoreNotFound =>
      'Aucun achat trouvé pour restaurer';

  @override
  String get subscription_restoreFailed =>
      'Restaurer a échoué, s\'il vous plaît réessayer plus tard';

  @override
  String get subscription_restoreError => 'La restauration a échoué';

  @override
  String get subscription_planAnnual => 'Tous les ans';

  @override
  String get subscription_planAnnualDesc =>
      'Analyse de photos illimitées, téléchargement d\'albums et entrée manuelle pour une année complète, avec des conseils personnalisés sur la santé';

  @override
  String get subscription_planQuarterly => 'trimestrielles';

  @override
  String get subscription_planQuarterlyDesc =>
      'Analyse de photos illimitée, téléchargement d\'albums et entrée manuelle pendant trois mois';

  @override
  String get subscription_planMonthly => 'Mensuel';

  @override
  String get subscription_planMonthlyDesc =>
      'Analyse de photos illimitée, téléchargement d\'albums et entrée manuelle';

  @override
  String get subscription_planDurationYear => '1 an';

  @override
  String get subscription_planDurationQuarter => '3 mois';

  @override
  String get subscription_planDurationMonth => '1 mois';

  @override
  String get subscription_bestValue => 'Meilleure valeur';

  @override
  String get subscription_unitDay => 'jour';

  @override
  String get subscription_unitWeek => 'semaine';

  @override
  String get subscription_unitMonth => 'mois';

  @override
  String get subscription_unitYear => 'année';

  @override
  String get subscription_trialPrefix => 'Essai gratuit';

  @override
  String get subscription_title => 'Passer à Pro';

  @override
  String get subscription_loadError =>
      'Impossible de charger les options d\'abonnement';

  @override
  String get subscription_retryHint => 'Veuillez réessayer plus tard.';

  @override
  String get subscription_infoTitle => 'Informations sur l\'abonnement';

  @override
  String get subscription_infoContent =>
      'Inscrivez-vous pour déverrouiller : analyse photo, analyse de téléchargement d\'albums, saisie manuelle des ingrédients.\nLe paiement sera facturé à votre compte iTunes. Abonnement auto-renouvelle dans les 24 heures avant la fin de la période en cours. Gérer ou annuler le renouvellement automatique dans les paramètres de votre compte iTunes .';

  @override
  String get subscription_termsOfService => 'Conditions d’utilisation';

  @override
  String get subscription_privacyPolicy => 'Politique de confidentialité';

  @override
  String get subscription_restorePurchases => 'Restaurer les achats';

  @override
  String subscription_trialRenewal(Object price, Object trialInfo) {
    return '$trialInfo, puis renouvelle à $price. Annuler à tout moment.';
  }

  @override
  String get subscription_subscribeNow => 'Abonnez-vous maintenant';

  @override
  String get profile_defaultUserName => 'Utilisateur';

  @override
  String get profile_loggedInUser => 'Signé';

  @override
  String get profile_emailBound => 'Vérifié';

  @override
  String get profile_supabaseAccount => 'Compte Supabase';

  @override
  String get profile_healthProfileEnabled =>
      'Profil de santé actif. L\'analyse comprendra des conseils personnalisés basés sur vos données de santé.';

  @override
  String get profile_healthProfileDisabled =>
      'Complétez votre profil de santé pour une évaluation plus précise du sucre, du sel et des additifs pour vos besoins.';

  @override
  String get profile_editHealthInfo => 'Modifier les données de santé';

  @override
  String get profile_addHealthInfo => 'Ajouter des informations sur la santé';

  @override
  String get profile_healthInfoTitle => 'Information sur la santé';

  @override
  String get profile_healthInfoSubtitle =>
      'Ces données ont une incidence directe sur les alertes alimentaires et les avertissements de risque du modèle.';

  @override
  String get profile_statsTitle => 'Statistiques d\'utilisation';

  @override
  String get profile_statsSubtitle =>
      'Basé sur des enregistrements d\'analyse synchronisés à ce compte.';

  @override
  String get profile_analysisCount => 'Analyses';

  @override
  String get profile_healthyFood => 'Santé';

  @override
  String get profile_attentionFood => 'Regarde.';

  @override
  String get profile_accountSection => 'Compte & Services';

  @override
  String get profile_accountSectionDesc =>
      'Gérez votre compte, visualisez les guides et comprenez l\'utilisation des données.';

  @override
  String get profile_helpDesc =>
      'Envoi, reconnaissance, analyse et guide historique';

  @override
  String get profile_privacyPolicyDesc =>
      'Comment nous traitons les données, images et résultats d\'analyse sur la santé';

  @override
  String get profile_icpRecord => 'Compte rendu du PIC';

  @override
  String get profile_deleteAccountDesc =>
      'Supprimer définitivement le compte et toute l\'historique de l\'analyse';

  @override
  String get profile_signOutDesc =>
      'Se déconnecter et continuer en tant qu’invité';

  @override
  String get profile_pro => 'Ingredient Detective Pro';

  @override
  String get profile_upgradePro => 'Passer à Pro';

  @override
  String get profile_proActive => 'En activité';

  @override
  String get profile_proInactive => 'Inactif';

  @override
  String get profile_proEnabledDesc =>
      'Active — téléchargement d\'image et analyse de texte déverrouillé';

  @override
  String get profile_proDisabledDesc =>
      'Inactif — s\'abonner pour débloquer la caméra, la galerie et l\'analyse manuelle des entrées';

  @override
  String get profile_checkingStatus => 'Vérifier le statut de l\'abonnement...';

  @override
  String get profile_signOutTitle => 'Se déconnecter';

  @override
  String get profile_signOutContent =>
      'Vous devrez vous reconnecter pour consulter votre historique. Vous déconnecter ?';

  @override
  String get profile_cancel => 'Annuler';

  @override
  String get profile_signOutConfirm => 'Se déconnecter';

  @override
  String get profile_deleteAccountTitle => 'Supprimer le compte';

  @override
  String get profile_deleteAccountContent =>
      'Votre compte, tous les antécédents d\'analyse et les informations sur la santé seront définitivement supprimés et ne pourront pas être récupérés.';

  @override
  String get profile_deleteAccountConfirm => 'Supprimer le compte';

  @override
  String get profile_finalConfirmTitle => 'Confirmation finale';

  @override
  String get profile_finalConfirmContent =>
      'Cette action est irréversible. Confirmation supprimera immédiatement votre compte et toutes les données.';

  @override
  String get profile_thinkAgain => 'Réfléchir';

  @override
  String get profile_accountDeleted => 'Compte supprimé';

  @override
  String get profile_deleteFailed => 'Supprimer a échoué :';

  @override
  String get profile_healthDialogTitle => 'Informations personnelles et santé';

  @override
  String get profile_nickname => 'Pseudo';

  @override
  String get profile_gender => 'Genre';

  @override
  String get profile_height => 'Hauteur (cm)';

  @override
  String get profile_weight => 'Poids (kg)';

  @override
  String get profile_healthHistory => 'Historique de la santé';

  @override
  String get profile_healthHistoryHint =>
      'Par exemple, hypertension, intolérance au glucose, maladie rénale (facultatif)';

  @override
  String get profile_healthNote =>
      'L\'analyse utilise ces données pour des conseils personnalisés, comme les alertes à haute teneur en sucre ou en sel.';

  @override
  String get profile_healthConsent =>
      'J’accepte que les données de santé ci-dessus soient envoyées à un service d’IA tiers uniquement pour cette analyse.';

  @override
  String get profile_healthConsentRequired =>
      'Veuillez d\'abord lire et accepter l\'avis de données sur la santé.';

  @override
  String get profile_save => 'Enregistrer';

  @override
  String get profile_ok => 'OK';

  @override
  String get profile_male => 'Homme';

  @override
  String get profile_female => 'Femme';

  @override
  String get profile_otherGender => 'Autre';

  @override
  String get profile_noDisclose => 'Je préfère ne pas répondre';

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
    return 'Histoire: $v';
  }

  @override
  String get profile_noHealthData =>
      'Ajoutez des informations santé pour les alertes alimentaires personnalisées dans vos résultats d\'analyse.';

  @override
  String get profile_helpTitle => 'Aide';

  @override
  String get profile_helpStep1 =>
      '1. Téléchargez une image de l\'emballage alimentaire ou entrez manuellement les ingrédients sur la page Analyse.';

  @override
  String get profile_helpStep2 =>
      '2. Le système extrait le texte de l\'ingrédient, puis le modèle effectue une analyse point par point.';

  @override
  String get profile_helpStep3 =>
      '3. Si vous avez ajouté des informations de santé, les résultats comprendront des alertes alimentaires personnalisées.';

  @override
  String get profile_helpStep4 =>
      '4. Chaque analyse est enregistrée automatiquement dans l\'historique de votre compte.';

  @override
  String get profile_loginPromptTitle =>
      'Connectez-vous pour les fonctionnalités complètes';

  @override
  String get profile_loginPromptDesc =>
      'Connectez-vous pour voir l\'historique de l\'analyse, gérer votre profil de santé et obtenir des alertes alimentaires personnalisées.';

  @override
  String get profile_loginButton => 'Se connecter / Créer un compte';

  @override
  String get ocr_review_title => 'Révision des ingrédients';

  @override
  String ocr_review_description(Object count) {
    return 'Vous trouverez ci-dessous le résultat OCR. Vous pouvez modifier ou ajouter du contenu avant de commencer l\'analyse.\nL\'OCR a identifié $count ingrédients.';
  }

  @override
  String get ocr_review_enterContent =>
      'Veuillez saisir le contenu de l\'ingrédient';

  @override
  String get ocr_review_productName => 'Nom du produit (facultatif)';

  @override
  String get ocr_review_productNameHint => 'Par exemple, le yogourt aromatisé';

  @override
  String get ocr_review_ingredients => 'Ingrédients';

  @override
  String get ocr_review_ingredientsHint =>
      'Par exemple, farine de blé, sucre, huile végétale, sel, aromatisation';

  @override
  String get ocr_review_delimiterHint =>
      'Astuce : Séparer les ingrédients avec des virgules, des semi-colons ou des ruptures de ligne. L\'information nutritionnelle (protéines, graisses, etc.) peut également être conservée pour une analyse plus complète.';

  @override
  String get ocr_review_proOnly => 'Membres pro seulement';

  @override
  String get ocr_review_later => 'Plus tard';

  @override
  String get ocr_review_upgradePro => 'Passer à Pro';

  @override
  String get ocr_review_back => 'Retour';

  @override
  String get ocr_review_analyzing => 'Analyser...';

  @override
  String get ocr_review_startAnalysis => 'Lancer l’analyse';

  @override
  String get ocr_review_analysisFailed => 'L\'analyse a échoué :';

  @override
  String get login_forgotPasswordUnavailable =>
      'La réinitialisation du mot de passe en libre-service n\'est pas encore disponible. Veuillez contacter support@ingredient-detective.com à partir de votre courriel enregistré.';

  @override
  String get common_ok => 'OK';

  @override
  String get common_close => 'Fermer';

  @override
  String get common_view => 'Voir';

  @override
  String get common_remove => 'Retirer';

  @override
  String get common_undo => 'Annuler';

  @override
  String get common_failed => 'Veuillez réessayer plus tard.';

  @override
  String get common_loadFailed =>
      'Je n\'ai pas pu charger. Veuillez réessayer.';

  @override
  String get home_feedback => 'Avis';

  @override
  String get home_duels => 'Duels';

  @override
  String get home_duelTitle => 'Duels de détectives';

  @override
  String get camera_unavailable => 'Pas de caméra disponible.';

  @override
  String get camera_initFailure => 'Impossible de démarrer la caméra.';

  @override
  String get camera_takeFailure => 'Je n\'ai pas pu prendre de photo.';

  @override
  String get camera_pickFailure => 'Impossible de sélectionner la photo.';

  @override
  String get camera_frameMeal => 'Adaptez tout le repas dans le cadre.';

  @override
  String get camera_frameLabel =>
      'Adaptez la liste complète des ingrédients dans le cadre.';

  @override
  String get camera_capture => 'Prenez une photo';

  @override
  String get camera_angle =>
      'Photographiez toute la plaque d\'en haut sous un angle de bonne lumière.';

  @override
  String get camera_center =>
      'Centrer la liste des ingrédients et garder tout le texte au centre.';

  @override
  String get camera_switch => 'Changer de caméra';

  @override
  String get camera_quotaLoading => 'Vérification de la limite quotidienne...';

  @override
  String get camera_quick => 'Analyse rapide';

  @override
  String get camera_meal => 'Calories';

  @override
  String get camera_label => 'Ingrédients';

  @override
  String get camera_question => 'Combien de calories ?';

  @override
  String get camera_selectLabel => 'Choisir une photo de l’étiquette';

  @override
  String get camera_nutrients =>
      'Photographiez toute l’assiette pour estimer les calories, protéines, lipides et glucides.';

  @override
  String get camera_clearLabel =>
      'Choisissez une image claire de la liste complète des ingrédients.';

  @override
  String get camera_selectPhoto => 'Choisir une photo';

  @override
  String get camera_takeMeal => 'Photographier le repas';

  @override
  String get camera_mealCost =>
      'Si le repas est reconnu, une analyse sera décomptée.';

  @override
  String get camera_cardRule =>
      'Seules les analyses de photos permettent de créer des cartes de duel.';

  @override
  String get meal_breakfast => 'Déjeuner';

  @override
  String get meal_lunch => 'Dîner';

  @override
  String get meal_dinner => 'Souper';

  @override
  String get meal_snack => 'Collation';

  @override
  String get meal_energy => 'Calories';

  @override
  String get meal_carbs => 'Glucides';

  @override
  String get meal_fat => 'Lipides';

  @override
  String get meal_protein => 'Protéines';

  @override
  String get meal_grams => 'g';

  @override
  String get meal_kcal => 'kcal';

  @override
  String get meal_unchanged => 'A peu près la même chose que le repas original';

  @override
  String meal_more(Object amount) {
    return '$amount de plus que le repas initial';
  }

  @override
  String meal_less(Object amount) {
    return '$amount de moins que le repas initial';
  }

  @override
  String get meal_recheck => 'Vérifiez la taille des aliments et des portions.';

  @override
  String meal_tip(Object food, Object nutrient) {
    return 'Pour ajuster votre apport en $nutrient, commencez par la source principale, $food.';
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
  String get meal_editTime => 'Modifier l’heure';

  @override
  String get meal_future => 'L\'heure des repas ne peut pas être à l\'avenir.';

  @override
  String get meal_timeAuto =>
      'Changer le temps met à jour le type de repas. Vous pouvez toujours le sélectionner manuellement.';

  @override
  String get meal_time => 'Heure du repas';

  @override
  String get meal_prev => 'Jour précédent';

  @override
  String get meal_next => 'Jour suivant';

  @override
  String meal_today(Object count) {
    return 'Aujourd’hui · Repas comptés : $count';
  }

  @override
  String meal_day(Object count) {
    return 'Apport quotidien · Repas : $count';
  }

  @override
  String meal_estimate(Object value) {
    return '≈ $value kcal';
  }

  @override
  String meal_range(Object range) {
    return 'Fourchette estimée : $range kcal';
  }

  @override
  String get meal_selectionTime =>
      'Temps de photo non disponible. Utilisation de l\'heure de sélection.';

  @override
  String get meal_photoTime =>
      'En utilisant le temps que la photo a été prise.';

  @override
  String get meal_badPhoto =>
      'Impossible de lire la photo. Sélectionnez une image JPEG ou PNG.';

  @override
  String get meal_noFood =>
      'Pas de nourriture détectée. Essayez une photo de repas plus claire.';

  @override
  String get meal_quota =>
      'Essayez demain ou échangez des points pour plus d\'analyses.';

  @override
  String get meal_invalid =>
      'Pas d\'estimation fiable. Essayez de prendre une photo sous un autre angle.';

  @override
  String get meal_failed =>
      'Estimation non disponible. Vérifiez votre connexion et essayez à nouveau.';

  @override
  String get meal_confirm => 'Confirmer la photo du repas';

  @override
  String get meal_title => 'Estimation des calories';

  @override
  String get meal_review => 'Estimer les calories de ce repas';

  @override
  String get meal_uploadNotice =>
      'Après confirmation, la photo du repas et les données de santé dont vous avez autorisé le partage seront envoyées à Qwen. Notre serveur conserve l’estimation, mais pas la photo. Évitez les photos contenant des informations personnelles.';

  @override
  String get meal_cost =>
      'Si le repas est reconnu, une analyse sera décomptée.';

  @override
  String get meal_busy => 'Identification des aliments…';

  @override
  String get meal_send => 'Envoyer et estimer';

  @override
  String get meal_again => 'Réestimer';

  @override
  String get meal_reselect => 'Choisir une autre photo';

  @override
  String get meal_weight => 'Quantité consommée';

  @override
  String get meal_weightHint => '0.1–10000 g';

  @override
  String get meal_unsaved => 'Modifications non enregistrées';

  @override
  String get meal_discard => 'Ignorer les modifications';

  @override
  String meal_saved(Object date, Object type) {
    return '✓ $date · $type';
  }

  @override
  String get meal_advice => 'Conseils alimentaires';

  @override
  String get meal_include => 'Inclure dans le total du jour';

  @override
  String get meal_includeHint =>
      'Compter les calories et les nutriments en utilisant les portions actuelles.';

  @override
  String get meal_excludeHint =>
      'Enregistrer l\'estimation sans l\'ajouter aux totaux.';

  @override
  String get meal_scale =>
      'Écheller les autres aliments à partir de leurs portions originales';

  @override
  String get meal_half => 'Demi-portion';

  @override
  String get meal_one => 'Une portion';

  @override
  String get meal_two => 'Double';

  @override
  String get meal_items => 'Détail des aliments';

  @override
  String get meal_edit => 'Touchez un aliment pour modifier son poids.';

  @override
  String get meal_autoSave =>
      'Touchez un aliment pour ajuster son poids. Les modifications sont enregistrées automatiquement sans décompter d’autre analyse.';

  @override
  String get meal_saveFailed =>
      'Échec de l’enregistrement. Touchez pour réessayer.';

  @override
  String get meal_restore => 'Rétablir le repas initial';

  @override
  String get meal_editWeight => 'Modifier le poids';

  @override
  String meal_removed(Object food) {
    return 'Supprimé $food';
  }

  @override
  String get meal_disclaimer =>
      'Les photos ne peuvent pas montrer des portions exactes, de l\'huile ou des sauces. Les calories et les nutriments sont des estimations, et non des conseils médicaux.';

  @override
  String get meal_back => 'Retour à l’historique';

  @override
  String get meal_new => 'Autre repas';

  @override
  String get history_today => 'Aujourd’hui';

  @override
  String get history_daily => 'Par jour';

  @override
  String get history_recent => 'Récents';

  @override
  String get history_excluded => 'Exclus de l\'apport';

  @override
  String history_counted(Object value) {
    return '✓ ≈ $value kcal';
  }

  @override
  String history_moved(Object date) {
    return 'Transféré à $date';
  }

  @override
  String get history_emptyDay =>
      'Pas d\'enregistrements correspondants pour cette journée';

  @override
  String get duel_alreadyMinted => 'Cette analyse a déjà une carte.';

  @override
  String get duel_unverifiedError =>
      'Les cartes des entrées manuelles ne peuvent pas être listées.';

  @override
  String get duel_full =>
      'Pas de fentes gratuites. Retirez une carte ou échangez des points pour une fente.';

  @override
  String get duel_alreadyListed => 'Cette carte est déjà sur le marché.';

  @override
  String get duel_usedError => 'Cette carte s\'est déjà battue.';

  @override
  String get duel_defendedError =>
      'Cette carte a déjà été contestée et ne peut être répertoriée.';

  @override
  String get duel_limit =>
      'Aucun duel restant aujourd’hui. Revenez demain ou échangez des points.';

  @override
  String get duel_own => 'Vous ne pouvez pas contester votre propre carte.';

  @override
  String get duel_insufficient => 'Points insuffisants';

  @override
  String get duel_maxError => 'Niveau maximum atteint.';

  @override
  String get duel_closed => 'Essaie une autre carte.';

  @override
  String get duel_missing => 'Aucun ingrédient disponible pour cette carte.';

  @override
  String get duel_points => 'Points de détective';

  @override
  String duel_record(Object draws, Object losses, Object wins) {
    return 'Victoire $wins · Défaite $losses · Égalité $draws';
  }

  @override
  String get duel_redeem => 'Échanger';

  @override
  String get duel_analyses => 'Analyses du jour';

  @override
  String get duel_today => 'Duels du jour';

  @override
  String get duel_slots => 'Places';

  @override
  String get duel_cards => 'Mes cartes';

  @override
  String get duel_market => 'Marché';

  @override
  String get duel_reports => 'Résultats';

  @override
  String get duel_empty => 'Aucune carte';

  @override
  String get duel_emptyHint =>
      'Choisir une photo de l’étiquette › Lancer l’analyse › Créer';

  @override
  String get duel_listed => 'En ligne';

  @override
  String get duel_unverified => 'Collection uniquement';

  @override
  String get duel_challenged => 'Déjà contesté';

  @override
  String get duel_list => 'Publier';

  @override
  String get duel_listings => 'Mes offres';

  @override
  String get duel_keep => 'Un défenseur gagnant reste sur le marché.';

  @override
  String get duel_flipHint =>
      'Seul le dos des cartes est visible avant la révélation.';

  @override
  String get duel_marketEmpty => 'Aucune carte à défier';

  @override
  String get duel_wait =>
      'Énumérez une carte et attendez que d\'autres inspecteurs vous défient.';

  @override
  String duel_challenges(Object count) {
    return 'Défis : $count';
  }

  @override
  String duel_counts(Object additives, Object ingredients) {
    return 'Ingrédients $ingredients · Additifs $additives';
  }

  @override
  String get duel_yours => 'Votre liste';

  @override
  String get duel_withdraw => 'Retirer';

  @override
  String get duel_challenge => 'Défier';

  @override
  String get duel_noResults => 'Aucun résultat';

  @override
  String get duel_start =>
      'Choisissez une carte du marché, comparez la santé ou les dommages et retournez-vous pour voir le résultat.';

  @override
  String get duel_drawShort => 'Égalité';

  @override
  String get duel_win => 'Victoire';

  @override
  String get duel_loss => 'Défaite';

  @override
  String get duel_attacked => 'En attaque';

  @override
  String get duel_defended => 'En défense';

  @override
  String get duel_health => 'Santé';

  @override
  String get duel_harm => 'Risque';

  @override
  String duel_earned(Object points) {
    return '+$points points';
  }

  @override
  String get duel_listQuestion => 'Publier sur le marché ?';

  @override
  String duel_listConfirm(Object card) {
    return 'Publier $card face cachée. La carte reste si elle gagne et se retire en cas de défaite ou d’égalité. Trois défis maximum.';
  }

  @override
  String get duel_publish => 'Publier';

  @override
  String get duel_waiting => 'Inscrit et en attente d\'un défi.';

  @override
  String get duel_listFailed => 'Je n\'ai pas pu lister la carte.';

  @override
  String get duel_withdrawn => 'Liste retirée.';

  @override
  String get duel_withdrawFailed => 'Je n\'ai pas pu retirer la carte.';

  @override
  String get duel_noVerified => 'Aucune carte vérifiée disponible pour jouer.';

  @override
  String get duel_failed => 'Le défi a échoué.';

  @override
  String get duel_flip => 'Duel de cartes';

  @override
  String get duel_opponent => 'Adversaire';

  @override
  String get duel_select => 'Choisissez votre carte';

  @override
  String get duel_dimension => 'Choisissez un critère';

  @override
  String get duel_healthMode => 'Santé';

  @override
  String get duel_harmMode => 'Risque';

  @override
  String get duel_higherHealth => 'Le meilleur score santé gagne';

  @override
  String get duel_higherHarm => 'Le risque le plus élevé gagne';

  @override
  String get duel_mine => 'Mon score';

  @override
  String get duel_play => 'Retourner · 1 duel';

  @override
  String get duel_rules =>
      'La carte adverse reste cachée jusqu’au verdict du serveur. Chaque carte ne peut attaquer qu’une fois et reste sur le marché si elle gagne en défense.';

  @override
  String get duel_draw => 'Égalité';

  @override
  String get duel_attackWin => 'Défi gagné';

  @override
  String get duel_defenseWin => 'Défense réussie';

  @override
  String get duel_attackLoss => 'Défi perdu';

  @override
  String get duel_defenseLoss => 'Défense perdue';

  @override
  String get duel_youAttack => 'Votre attaque';

  @override
  String get duel_theyAttack => 'Leur attaque';

  @override
  String get duel_youDefend => 'Votre défense';

  @override
  String get duel_theyDefend => 'Leur défense';

  @override
  String get duel_fixed =>
      'Les scores sont corrigés lorsque les cartes sont créées. Le serveur décide du résultat.';

  @override
  String duel_redeemTitle(Object item) {
    return 'Échanger contre $item ?';
  }

  @override
  String duel_price(Object cost) {
    return '$cost points';
  }

  @override
  String get duel_accept => 'Confirmer l’échange';

  @override
  String duel_redeemed(Object item) {
    return 'Échange effectué · $item';
  }

  @override
  String get duel_redeemFailed => 'L\'échange a échoué.';

  @override
  String get duel_earnMore => 'Gagnez d’autres duels pour obtenir des points.';

  @override
  String get duel_expires =>
      'Gagnez des points en duel. Les bonus obtenus expirent à la fin de la journée.';

  @override
  String get duel_max => 'Maximum';

  @override
  String get duel_pending => 'Échange en cours…';

  @override
  String get duel_ingredientCount => 'Ingrédients';

  @override
  String get duel_additives => 'Additifs';

  @override
  String get duel_highRisk => 'Risque élevé';

  @override
  String get duel_caution => 'Prudence';

  @override
  String get duel_verification => 'Vérification';

  @override
  String get duel_verified => 'Vérifiée';

  @override
  String get duel_collection => 'Collection uniquement';

  @override
  String get duel_attack => 'Attaque';

  @override
  String get duel_used => 'Utilisée';

  @override
  String get duel_available => '1 utilisation';

  @override
  String get duel_defense => 'Défense';

  @override
  String get duel_canList => 'Peut être listé une fois';

  @override
  String get duel_ingredients => 'Liste complète des ingrédients';

  @override
  String duel_frozen(Object version) {
    return 'Les scores de la carte sont fixés à la création (version $version).';
  }

  @override
  String get duel_legendary => 'Légendaire';

  @override
  String get duel_epic => 'Épique';

  @override
  String get duel_rare => 'Rare';

  @override
  String get duel_common => 'Commune';

  @override
  String get duel_detective => 'Détective';

  @override
  String get duel_reset => 'Réinitialisation demain';

  @override
  String get duel_simple => 'Très peu d’ingrédients';

  @override
  String get duel_clean => 'Aucun risque notable';

  @override
  String get duel_reveal => 'Flip pour révéler les scores.';

  @override
  String get duel_created => 'Ajoutée à la collection · Duels › Mes cartes';

  @override
  String get duel_manual =>
      'Utilisez une photo au lieu d\'une entrée manuelle pour créer une carte.';

  @override
  String get duel_noData => 'Aucun ingrédient disponible pour cette analyse.';

  @override
  String get duel_mintFailed => 'Impossible de créer la carte. Essayez encore.';

  @override
  String get duel_manualHint =>
      'Les entrées manuelles ne peuvent pas devenir des cartes. Analysez une photo et créez une carte au bas des résultats.';

  @override
  String get duel_added => 'Ajoutée à la collection';

  @override
  String get duel_create => 'Transformer cette analyse en carte';

  @override
  String get duel_listHint => 'Duels › Mes cartes › Publier';

  @override
  String get duel_canTrade => 'Duels › Publier';

  @override
  String get duel_cardHint =>
      'La carte garde ce score. Seuls les indices sur son dos sont visibles sur le marché.';

  @override
  String get duel_mint => 'Créer';

  @override
  String get auth_invalid => 'Courriel ou mot de passe incorrect.';

  @override
  String get auth_registered =>
      'Courriel déjà enregistré. Connectez-vous à la place.';

  @override
  String get auth_unavailable => 'Service indisponible. Réessayez plus tard.';

  @override
  String get profile_version => 'Version actuelle';

  @override
  String get profile_update => 'Vérifier les mises à jour';

  @override
  String get profile_appStore =>
      'Mettez à jour l\'application depuis l\'App Store.';

  @override
  String get profile_upToDate => 'Votre application est à jour.';

  @override
  String get profile_checking => 'Vérification des mises à jour...';

  @override
  String get update_downloadError => 'Le téléchargement a échoué';

  @override
  String get update_browser =>
      'Ouvrez plutôt la page de téléchargement dans votre navigateur.';

  @override
  String get update_retry =>
      'Télécharger a échoué. Vérifiez votre connexion et essayez à nouveau.';

  @override
  String get update_open => 'Ouvrir la page de téléchargement';

  @override
  String get update_permission => 'Autorisation d\'installation requise';

  @override
  String get update_installHelp =>
      'Permettre à cette application d\'installer des mises à jour dans les paramètres du système et essayer à nouveau.';

  @override
  String get update_busy => 'Téléchargement de la mise à jour';

  @override
  String get update_available => 'Mise à jour disponible';

  @override
  String get update_changes =>
      'Cette mise à jour comprend des améliorations et des corrections de bogues.';

  @override
  String get update_distributor =>
      'Cette mise à jour de Pgyer remplace la version actuelle et conserve votre historique d\'analyse.';

  @override
  String get update_now => 'Mettre à jour';

  @override
  String get permission_camera => 'Accès à la caméra nécessaire';

  @override
  String get permission_photos => 'Accès à la photo nécessaire';

  @override
  String get permission_cameraPurpose =>
      'Utilisez l’appareil photo pour prendre des photos de repas ou de listes d’ingrédients à analyser.';

  @override
  String get permission_photosPurpose =>
      'Choisissez des photos de repas ou de listes d’ingrédients à analyser.';

  @override
  String get permission_hint =>
      'Autoriser l\'accès à cette application dans les paramètres de votre appareil, puis revenir et essayer à nouveau.';

  @override
  String get permission_closeApp => 'Fermer l’app';
}
