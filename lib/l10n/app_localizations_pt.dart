// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get common_cancel => 'Cancelar';

  @override
  String get common_confirm => 'Confirmar';

  @override
  String get common_back => 'Voltar';

  @override
  String get common_save => 'Salvar';

  @override
  String get common_loading => 'Carregando...';

  @override
  String get common_error => 'Algo correu mal.';

  @override
  String get common_retry => 'Tentar novamente';

  @override
  String get home_title => 'Ingredient Detective';

  @override
  String get home_scanButton => 'Analisar';

  @override
  String get home_inputButton => 'Inserir à mão';

  @override
  String get profile_language => 'Idioma';

  @override
  String get profile_signOut => 'Sair';

  @override
  String get profile_healthProfile => 'Perfil de saúde';

  @override
  String get profile_editProfile => 'Editar dados de saúde';

  @override
  String get profile_subscription => 'Assinatura';

  @override
  String get profile_help => 'Ajuda';

  @override
  String get profile_privacyPolicy => 'Política de privacidade';

  @override
  String get profile_deleteAccount => 'Excluir conta';

  @override
  String get analysis_score => 'Pontuação de saúde';

  @override
  String get analysis_compliance => 'Verificação de rótulos';

  @override
  String get analysis_complianceNoObviousIssue =>
      'Não foram encontrados problemas óbvios';

  @override
  String get analysis_complianceCheckLabel => 'Verificar o rótulo';

  @override
  String get analysis_complianceInsufficient =>
      'Não existem informações suficientes';

  @override
  String get analysis_scoreBasis => 'Detalhes da pontuação';

  @override
  String get analysis_scoreBasisHighRiskAdditive => 'Aditivos de alto risco';

  @override
  String get analysis_scoreBasisCautionAdditive => 'Aditivos a observar';

  @override
  String get analysis_scoreBasisAdditiveCount => 'Muitos aditivos';

  @override
  String get analysis_scoreBasisSugarFirst =>
      'Açúcar nos três primeiros ingredientes';

  @override
  String get analysis_scoreBasisSaltFirst =>
      'Sal/sódio nos três primeiros ingredientes';

  @override
  String get analysis_scoreBasisFatFirst =>
      'Óleo/gordura nos três primeiros ingredientes';

  @override
  String get analysis_scoreBasisUltraProcessed =>
      'Contém aromatizantes, corantes e espessantes';

  @override
  String get analysis_scoreBasisProcessingHigh => 'Altamente processado';

  @override
  String get analysis_basisVerified => 'Base';

  @override
  String get analysis_basisUnverified => 'Acórdão-modelo';

  @override
  String get analysis_streamWaitingHeader => 'Lendo a lista de ingredientes...';

  @override
  String get analysis_streamGenerating =>
      'Analisando ingredientes um por um...';

  @override
  String analysis_quotaRemaining(Object count) {
    return '$count análises deixadas hoje';
  }

  @override
  String get analysis_quotaExceeded =>
      'Limite diário atingido. Por favor, tente novamente amanhã.';

  @override
  String get analysis_rateLimited =>
      'Muitos pedidos. Por favor, tente novamente em breve.';

  @override
  String get analysis_cachedHint =>
      'Esta lista de ingredientes foi analisada antes; os resultados são reutilizados';

  @override
  String get analysis_retry => 'Tentar novamente';

  @override
  String get analysis_errorGeneric =>
      'A análise falhou. Por favor tente novamente mais tarde.';

  @override
  String get analysis_errorTimeout => 'A análise cronometrou.';

  @override
  String get analysis_errorOutput =>
      'O modelo devolveu um resultado inesperado. Por favor, tente novamente.';

  @override
  String get analysis_errorNoIngredients =>
      'Não foram detectados ingredientes. Retire a foto ou insira- a manualmente.';

  @override
  String get analysis_errorImageTooLarge =>
      'A imagem é demasiado grande ou não suportada. Por favor, comprima- a e tente novamente.';

  @override
  String get analysis_warnings => 'Avisos';

  @override
  String get analysis_overallAssessment => 'Avaliação global';

  @override
  String get analysis_personalizedAdvice => 'Conselhos para você';

  @override
  String get analysis_streamAdvice => 'Preparando conselhos dietéticos...';

  @override
  String get analysis_recommendations => 'Recomendações';

  @override
  String get analysis_ingredients => 'Ingredientes';

  @override
  String get analysis_processing => 'Nível de Processamento';

  @override
  String get error_sessionExpired =>
      'A sessão expirou. Por favor, entre novamente.';

  @override
  String get error_ocrFailed => 'Falha no reconhecimento do OCR';

  @override
  String get error_analysisFailed => 'A análise falhou';

  @override
  String get error_networkError =>
      'Erro de rede. Verifique por favor sua conexão.';

  @override
  String get error_unknown => 'Ocorreu um erro desconhecido';

  @override
  String get error_unauthorized => 'Você não tem permissão para esta ação';

  @override
  String get error_fetchHistoryFailed => 'Falha ao carregar o histórico';

  @override
  String get error_deleteFailed => 'A remoção falhou';

  @override
  String get error_accountDeleteFailed => 'A remoção da conta falhou';

  @override
  String get error_subscriptionFailed =>
      'Falha ao obter o status da assinatura';

  @override
  String get error_syncSubscriptionFailed =>
      'Falha ao sincronizar o status da assinatura';

  @override
  String get error_notConfigured => 'API da infra- estrutura não configurada';

  @override
  String get error_analysisResultFailed =>
      'Falha ao obter o resultado da análise';

  @override
  String get home_startAnalysis => 'Iniciar análise';

  @override
  String get home_history => 'Histórico';

  @override
  String get home_profile => 'Perfil';

  @override
  String get home_tagline => 'Analisar ingredientes, obter insights de saúde';

  @override
  String get home_permissionTest => 'Teste de Permissão';

  @override
  String get home_analysisTab => 'Analisar';

  @override
  String get home_historyTab => 'Histórico';

  @override
  String get guest_trial =>
      'Faça uma análise grátis sem conta. O resultado não será salvo.';

  @override
  String get guest_mealUpload =>
      'Após a confirmação, a foto da refeição será enviada ao Qwen. Evite fotos com dados pessoais.';

  @override
  String get camera_loginPrompt =>
      'Teste grátis utilizado. Entre para continuar.';

  @override
  String get camera_loginRegister => 'Entrar / Criar conta';

  @override
  String get camera_proExclusive => 'Exclusivo para Pro';

  @override
  String get camera_proDescription =>
      'A análise de ingredientes é um recurso Pro, incluindo digitalização de fotos, upload do álbum e entrada manual. Você ainda pode usar histórico, perfil e outros recursos.';

  @override
  String get camera_later => 'Mais tarde.';

  @override
  String get camera_upgradePro => 'Mudar para Pro';

  @override
  String get camera_cropTitle => 'Seleccionar a área do ingrediente';

  @override
  String get camera_confirm => 'Confirmar';

  @override
  String get camera_ocrFailedMessage =>
      'Não foi possível extrair o texto do ingrediente desta imagem. Tente uma foto mais clara da lista de ingredientes ou insira os ingredientes manualmente.';

  @override
  String get camera_ocrError => 'Falha no reconhecimento do OCR';

  @override
  String get camera_manualInputError => 'Introduza pelo menos um ingrediente';

  @override
  String get camera_manualInputTitle => 'Entrada Manual do Ingrediente';

  @override
  String get camera_imagePrefix => 'Imagem:';

  @override
  String get camera_productName => 'Nome do produto (opcional)';

  @override
  String get camera_ingredientsLabel => 'Ingredientes';

  @override
  String get camera_ingredientsHint =>
      'Por exemplo, farinha, açúcar, óleo vegetal, sal, aromatizante';

  @override
  String get camera_continueAnalysis => 'Continuar a Análise';

  @override
  String get camera_error => 'Erro';

  @override
  String get camera_preparing => 'Preparação da análise';

  @override
  String get camera_whatYouGet => 'O que você ganha';

  @override
  String get camera_healthScoreTitle => 'Pontuação e avaliação da saúde';

  @override
  String get camera_healthScoreDesc =>
      'Veja se este alimento vale a sua atenção antes de decidir comprar.';

  @override
  String get camera_ingredientAnalysisTitle => 'Análise dos ingredientes';

  @override
  String get camera_ingredientAnalysisDesc =>
      'Não só identificando nomes, mas explicando o papel real de cada ingrediente.';

  @override
  String get camera_healthReminderTitle => 'Alertas Integrados para a Saúde';

  @override
  String get camera_healthReminderDesc =>
      'Dicas mais direcionadas para usuários que gerenciam açúcar, peso ou condições crônicas.';

  @override
  String get camera_proActive =>
      'Pro está ativo. Foto e análise de texto desbloqueado.';

  @override
  String get camera_proLocked =>
      'Pro não ativado. Recursos de análise estão bloqueados.';

  @override
  String get camera_upgrade => 'Actualização';

  @override
  String get camera_takePhotoDesc =>
      'Abra a visualização da câmera para capturar a lista de ingredientes diretamente.';

  @override
  String get camera_recommended => 'Fotografar ingredientes';

  @override
  String get camera_fromGallery => 'Galeria';

  @override
  String get camera_galleryDesc =>
      'Envie imagens de pacotes existentes para reconhecimento e análise.';

  @override
  String get camera_manualInputDesc =>
      'Digite o nome do produto e o texto do ingrediente manualmente quando não estiver disponível nenhuma imagem clara.';

  @override
  String get camera_manualInputButton => 'Inserir à mão';

  @override
  String get camera_photoTipsTitle => 'Como obter uma foto mais clara';

  @override
  String get camera_mealTips =>
      'Coloque a placa inteira na moldura. Você pode fotografar vários pratos juntos e ajustar cada porção depois.';

  @override
  String get camera_mealNote =>
      'O óleo e os ingredientes escondidos são difíceis de ver. A gama de calorias é uma estimativa.';

  @override
  String get camera_packageTips =>
      'Aplaine a embalagem e encare a câmera diretamente na etiqueta. Evite o brilho e inclua toda a lista de ingredientes.';

  @override
  String get camera_packageNote =>
      'Verifique e edite os ingredientes antes de rever o processamento, notas de etiqueta e conselhos dietéticos.';

  @override
  String get login_subtitleSignUp => 'Criar uma conta para iniciar';

  @override
  String get login_subtitleSignIn => 'Entre para salvar e rever suas análises.';

  @override
  String get login_emailLogin => 'Iniciar sessão com o E-mail';

  @override
  String get login_emailLabel => 'E-mail';

  @override
  String get login_emailHint => 'name@example.com';

  @override
  String get login_emailRequired => 'Introduza o seu e- mail';

  @override
  String get login_emailInvalid => 'Digite um e- mail válido';

  @override
  String get login_passwordLabel => 'Senha';

  @override
  String get login_passwordHint => 'Pelo menos 6 caracteres';

  @override
  String get login_passwordRequired => 'Introduza a sua senha';

  @override
  String get login_passwordMinLength =>
      'A senha deve ter pelo menos 6 caracteres';

  @override
  String get login_confirmPasswordLabel => 'Confirmar senha';

  @override
  String get login_confirmPasswordHint => 'Reinicie sua senha';

  @override
  String get login_confirmPasswordRequired => 'Por favor, confirme a sua senha';

  @override
  String get login_passwordsNotMatch => 'As senhas não correspondem';

  @override
  String get login_forgotPassword => 'Esqueceu-se da senha?';

  @override
  String get login_forgotPasswordTitle => 'Reiniciar senha';

  @override
  String get login_forgotPasswordLabel => 'E-mail';

  @override
  String get login_forgotPasswordHint => 'Digite seu e-mail registrado';

  @override
  String get login_forgotPasswordSend => 'Enviar Reiniciar o E- mail';

  @override
  String get login_forgotPasswordInvalidEmail =>
      'Digite um endereço de e- mail válido';

  @override
  String get login_signUpButton => 'Criar conta';

  @override
  String get login_signInButton => 'Entrar';

  @override
  String get login_toggleSignUp => 'Não tem uma conta? Inscreva-se';

  @override
  String get login_toggleSignIn => 'Já tem uma conta?';

  @override
  String get login_agreementSignUp => 'Ao inscrever-se, concorda com o nosso';

  @override
  String get login_agreementSignIn => 'Ao continuar, você concorda com o nosso';

  @override
  String get login_termsOfService => 'Termos de uso';

  @override
  String get login_privacyPolicy => 'Política de privacidade';

  @override
  String get login_and => 'e';

  @override
  String get login_icp => '鲁ICP备2026019011号-2A';

  @override
  String get login_googleFailed =>
      'O login do Google falhou, por favor tente novamente';

  @override
  String get login_appleFailed =>
      'Falha na entrada do Apple, por favor tente novamente';

  @override
  String get analysis_scoreExcellent => 'Excelente';

  @override
  String get analysis_scoreGood => 'Bom';

  @override
  String get analysis_scoreFair => 'Regular';

  @override
  String get analysis_scorePoor => 'Atenção';

  @override
  String get analysis_processingLight => 'Pouco processado';

  @override
  String get analysis_processingMedium => 'Moderadamente processado';

  @override
  String get analysis_processingHigh => 'Muito processado';

  @override
  String get analysis_processingUnknown => 'Desconhecido';

  @override
  String get analysis_ingredientHigh => 'Alto risco';

  @override
  String get analysis_ingredientSafe => 'Seguro';

  @override
  String get analysis_ingredientCaution => 'Atenção';

  @override
  String get analysis_ingredientAdditive => 'Aditivo';

  @override
  String get analysis_ingredientNormal => 'Normal';

  @override
  String get analysis_unknownFood => 'Alimentos desconhecidos';

  @override
  String get analysis_pendingModel => 'Resposta do modelo pendente';

  @override
  String get analysis_processingLabel => 'Processamento';

  @override
  String get analysis_resultTitle => 'Resultado da análise';

  @override
  String get analysis_ingredientSection => 'Análise dos ingredientes';

  @override
  String get analysis_fieldFunction => 'Função';

  @override
  String get analysis_fieldNutrition => 'Nutrição';

  @override
  String get analysis_fieldComplianceProcessing => 'Conformidade/Processo';

  @override
  String get analysis_fieldRisk => 'Risco';

  @override
  String get analysis_fieldAdvice => 'Orientação';

  @override
  String get analysis_expandAll => 'Mostrar todos os ingredientes';

  @override
  String get analysis_collapseAll => 'Recolher Ingredientes';

  @override
  String analysis_itemsRemaining(Object count) {
    return '$count mais ingredientes escondidos';
  }

  @override
  String get analysis_generatingDetails =>
      'A análise detalhada dos ingredientes está sendo gerada, por favor aguarde.';

  @override
  String get analysis_noDetails =>
      'Ainda não há informações detalhadas sobre o ingrediente.';

  @override
  String get analysis_detailFailed => 'A análise detalhada falhou';

  @override
  String get analysis_detailGenerating => 'Complementar análise detalhada';

  @override
  String get analysis_detailError =>
      'Erro de atualização detalhado do resultado';

  @override
  String get analysis_detailFailedMessage =>
      'O modelo não devolveu resultados estruturados utilizáveis. Por favor, reinicie a análise.';

  @override
  String get analysis_detailGeneratingMessage =>
      'Os resultados preliminares estão disponíveis. A análise detalhada está sendo complementada. Você pode esperar ou atualizar manualmente.';

  @override
  String get analysis_detailErrorMessage =>
      'A última atualização não foi bem- sucedida, mas os resultados exibidos não foram afetados. Tente novamente mais tarde.';

  @override
  String get analysis_generating => 'Gerando';

  @override
  String get analysis_refetch => 'Re- obter os resultados';

  @override
  String get analysis_refreshDetails => 'Atualizar detalhes';

  @override
  String get analysis_extraInfo => 'Informações Suplementares';

  @override
  String get analysis_extraDesc =>
      'Análise de reivindicações adicionais e atualização do status mostrado aqui.';

  @override
  String get analysis_disclaimer => 'Limitação de responsabilidade';

  @override
  String get analysis_disclaimerContent =>
      'Esta análise é gerada por um modelo de IA a partir da lista de ingredientes e fontes públicas. É apenas para referência e não é aconselhamento médico ou jurídico.\nInformações de aditivos alimentares referências GB 2760-2024 e fontes públicas.\nA conformidade regulamentar é determinada pelos reguladores e pelo rótulo do produto.\nConsulte um médico ou nutricionista para preocupações específicas de saúde.';

  @override
  String get analysis_reportClaimTitle => 'Análise de Alegações';

  @override
  String get analysis_reportPollTitle => 'Status da pesquisa';

  @override
  String get analysis_reportPollError => 'Último erro de atualização';

  @override
  String get analysis_reportDetailTitle => 'Estado da Análise Detalhada';

  @override
  String get analysis_reportDetailError =>
      'A análise detalhada dos ingredientes falhou';

  @override
  String get analysis_labelCompliance => 'Cumprimento';

  @override
  String get analysis_labelProcessing => 'Processamento';

  @override
  String get history_sourceImage => 'Digitalização de Imagens';

  @override
  String get history_sourceManual => 'Inserir à mão';

  @override
  String get history_sourceDefault => 'Análise do Ingrediente';

  @override
  String get history_all => 'Tudo';

  @override
  String get history_meals => 'Calorias';

  @override
  String get history_adjusted => 'Porção ajustada';

  @override
  String get history_title => 'Histórico de Análises';

  @override
  String get history_description =>
      'Toque em para obter detalhes, puxe para atualizar ou deslize para a esquerda para excluir.';

  @override
  String history_metricTotal(Object count) {
    return 'Total $count';
  }

  @override
  String history_metricHealthy(Object count) {
    return 'Saudável $count';
  }

  @override
  String history_metricAttention(Object count) {
    return 'Atenção $count';
  }

  @override
  String get history_emptyTitle => 'Sem histórico de análise ainda';

  @override
  String get history_emptyDesc =>
      'Tire uma foto de refeição ou ingrediente para salvar seu primeiro resultado.';

  @override
  String get history_deleteTitle => 'Confirmar Apagar';

  @override
  String get history_deleteContent =>
      'Tem a certeza de que deseja apagar este registo de análise?';

  @override
  String get history_delete => 'Excluir';

  @override
  String get history_deleteSuccess => 'Apagado com sucesso';

  @override
  String get history_unnamedProduct => 'Produto sem Nome';

  @override
  String history_ingredientCount(Object count) {
    return '$count ingredientes';
  }

  @override
  String get duel_loginPrompt => 'Entre para participar dos duelos';

  @override
  String get duel_loginDesc =>
      'Colecione cartas, desafie outros detetives e consulte os resultados.';

  @override
  String get camera_ocrUnavailable =>
      'O reconhecimento de texto não está disponível. Tente novamente mais tarde ou insira os ingredientes manualmente.';

  @override
  String get history_loginPrompt =>
      'Iniciar sessão para ver o histórico de análise';

  @override
  String get history_loginDesc =>
      'Entre para rever calorias, ajustar porções e revisitar análises de ingredientes.';

  @override
  String get history_loginButton => 'Entrar / Criar conta';

  @override
  String get history_syncing => 'Sincronizar o histórico...';

  @override
  String history_previewIngredients(Object count) {
    return 'Detectado $count ingredientes. Toque rapidamente para ver a análise detalhada.';
  }

  @override
  String get history_previewDefault =>
      'Veja análise completa de ingredientes e dicas personalizadas.';

  @override
  String get subscription_purchaseCancelled => 'Compra cancelada';

  @override
  String get subscription_purchaseFailed =>
      'A compra falhou, por favor tente novamente mais tarde';

  @override
  String get subscription_purchaseError => 'A compra falhou';

  @override
  String get subscription_restoreSuccess => 'Compras restauradas';

  @override
  String get subscription_restoreNotFound =>
      'Nenhuma compra encontrada para restaurar';

  @override
  String get subscription_restoreFailed =>
      'A restauração falhou, por favor tente novamente mais tarde';

  @override
  String get subscription_restoreError => 'A restauração falhou';

  @override
  String get subscription_planAnnual => 'Anual';

  @override
  String get subscription_planAnnualDesc =>
      'Análise de fotos ilimitada, upload do álbum e entrada manual para um ano inteiro, com dicas de saúde personalizadas';

  @override
  String get subscription_planQuarterly => 'Trimestralmente';

  @override
  String get subscription_planQuarterlyDesc =>
      'Análise de fotos ilimitadas, upload do álbum e entrada manual por três meses';

  @override
  String get subscription_planMonthly => 'Mensal';

  @override
  String get subscription_planMonthlyDesc =>
      'Análise de fotos ilimitada, upload do álbum e entrada manual';

  @override
  String get subscription_planDurationYear => '1 ano';

  @override
  String get subscription_planDurationQuarter => '3 meses';

  @override
  String get subscription_planDurationMonth => '1 mês';

  @override
  String get subscription_bestValue => 'Melhor Valor';

  @override
  String get subscription_unitDay => 'dia';

  @override
  String get subscription_unitWeek => 'semana';

  @override
  String get subscription_unitMonth => 'mês';

  @override
  String get subscription_unitYear => 'ano';

  @override
  String get subscription_trialPrefix => 'Avaliação gratuita';

  @override
  String get subscription_title => 'Mudar para Pro';

  @override
  String get subscription_loadError =>
      'Não foi possível carregar as opções de assinatura';

  @override
  String get subscription_retryHint => 'Por favor, tente novamente mais tarde';

  @override
  String get subscription_infoTitle => 'Informação da Assinatura';

  @override
  String get subscription_infoContent =>
      'Inscreva-se para desbloquear: análise de fotos, análise de upload do álbum, entrada de ingrediente manual.\nO pagamento será cobrado na sua conta do iTunes. A assinatura renova-se automaticamente dentro de 24 horas antes do fim do período atual. Gerencie ou cancele a renovação automática nas configurações da sua conta no iTunes.';

  @override
  String get subscription_termsOfService => 'Termos de uso';

  @override
  String get subscription_privacyPolicy => 'Política de privacidade';

  @override
  String get subscription_restorePurchases => 'Restaurar compras';

  @override
  String subscription_trialRenewal(Object price, Object trialInfo) {
    return '$trialInfo, então renova em $price. Cancele a qualquer hora.';
  }

  @override
  String get subscription_subscribeNow => 'Inscrever-se agora';

  @override
  String get profile_defaultUserName => 'Utilizador';

  @override
  String get profile_loggedInUser => 'Assinado em';

  @override
  String get profile_emailBound => 'Verificado';

  @override
  String get profile_supabaseAccount => 'Conta Supabase';

  @override
  String get profile_healthProfileEnabled =>
      'Perfil de saúde ativo. A análise incluirá dicas personalizadas com base em seus dados de saúde.';

  @override
  String get profile_healthProfileDisabled =>
      'Complete seu perfil de saúde para uma avaliação mais precisa do açúcar, sal e aditivos para suas necessidades.';

  @override
  String get profile_editHealthInfo => 'Editar dados de saúde';

  @override
  String get profile_addHealthInfo => 'Adicionar informações de saúde';

  @override
  String get profile_healthInfoTitle => 'Informação sobre a saúde';

  @override
  String get profile_healthInfoSubtitle =>
      'Esses dados impactam diretamente os alertas dietéticos e alertas de risco do modelo.';

  @override
  String get profile_statsTitle => 'Estatísticas de Uso';

  @override
  String get profile_statsSubtitle =>
      'Com base nos registos de análise sincronizados com esta conta.';

  @override
  String get profile_analysisCount => 'Análises';

  @override
  String get profile_healthyFood => 'Saudável';

  @override
  String get profile_attentionFood => 'Observar';

  @override
  String get profile_accountSection => '& Serviços de Conta';

  @override
  String get profile_accountSectionDesc =>
      'Gerencie sua conta, veja guias e entenda o uso de dados.';

  @override
  String get profile_helpDesc =>
      'Guia de envio, reconhecimento, análise e histórico';

  @override
  String get profile_privacyPolicyDesc =>
      'Como lidamos com dados de saúde, imagens e resultados de análise';

  @override
  String get profile_icpRecord => 'Registo de PIC';

  @override
  String get profile_deleteAccountDesc =>
      'Apagar permanentemente a conta e todo o histórico de análise';

  @override
  String get profile_signOutDesc => 'Sair e continuar como visitante';

  @override
  String get profile_pro => 'Ingredient Detective Pro';

  @override
  String get profile_upgradePro => 'Mudar para Pro';

  @override
  String get profile_proActive => 'Activo';

  @override
  String get profile_proInactive => 'Inativo';

  @override
  String get profile_proEnabledDesc =>
      'Active — upload de imagens e análise de texto desbloqueados';

  @override
  String get profile_proDisabledDesc =>
      'Inativo — assine para desbloquear a câmera, galeria e análise manual de entrada';

  @override
  String get profile_checkingStatus => 'Verificando o status da assinatura...';

  @override
  String get profile_signOutTitle => 'Sair';

  @override
  String get profile_signOutContent =>
      'Será preciso entrar de novo para ver o histórico. Sair?';

  @override
  String get profile_cancel => 'Cancelar';

  @override
  String get profile_signOutConfirm => 'Sair';

  @override
  String get profile_deleteAccountTitle => 'Excluir conta';

  @override
  String get profile_deleteAccountContent =>
      'Sua conta, todo o histórico de análise e informações de saúde serão excluídos permanentemente e não podem ser recuperados. Confirmar?';

  @override
  String get profile_deleteAccountConfirm => 'Excluir conta';

  @override
  String get profile_finalConfirmTitle => 'Confirmação Final';

  @override
  String get profile_finalConfirmContent =>
      'Esta acção é irreversível. A confirmação irá apagar imediatamente a sua conta e todos os dados.';

  @override
  String get profile_thinkAgain => 'Pensa outra vez.';

  @override
  String get profile_accountDeleted => 'Conta apagada';

  @override
  String get profile_deleteFailed => 'A remoção falhou:';

  @override
  String get profile_healthDialogTitle => 'Informações pessoais e de saúde';

  @override
  String get profile_nickname => 'Apelido';

  @override
  String get profile_gender => 'Gênero';

  @override
  String get profile_height => 'Altura (cm)';

  @override
  String get profile_weight => 'Peso (kg)';

  @override
  String get profile_healthHistory => 'História da Saúde';

  @override
  String get profile_healthHistoryHint =>
      'Por exemplo, hipertensão, intolerância à glicose, doença renal (opcional)';

  @override
  String get profile_healthNote =>
      'A análise utiliza esses dados para dicas personalizadas, como alertas de ingredientes de alto açúcar ou alto sal.';

  @override
  String get profile_healthConsent =>
      'Concordo em enviar os dados de saúde acima a um serviço de IA de terceiros apenas para gerar esta análise.';

  @override
  String get profile_healthConsentRequired =>
      'Por favor, leia e concorde com o aviso de saúde primeiro.';

  @override
  String get profile_save => 'Salvar';

  @override
  String get profile_ok => 'OK';

  @override
  String get profile_male => 'Masculino';

  @override
  String get profile_female => 'Feminino';

  @override
  String get profile_otherGender => 'Outro';

  @override
  String get profile_noDisclose => 'Prefiro não informar';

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
    return 'História: $v';
  }

  @override
  String get profile_noHealthData =>
      'Adicione informações de saúde para alertas dietéticos personalizados em seus resultados de análise.';

  @override
  String get profile_helpTitle => 'Ajuda';

  @override
  String get profile_helpStep1 =>
      '1. Envie uma imagem de pacote de alimentos ou insira manualmente ingredientes na página Análise.';

  @override
  String get profile_helpStep2 =>
      '2. O sistema extrai o texto do ingrediente, em seguida, o modelo realiza a análise item-a-item.';

  @override
  String get profile_helpStep3 =>
      '3. Se você adicionou informações de saúde, os resultados incluirão alertas dietéticos personalizados.';

  @override
  String get profile_helpStep4 =>
      '4. Cada análise é salva automaticamente para o histórico da sua conta.';

  @override
  String get profile_loginPromptTitle =>
      'Iniciar sessão para recursos completos';

  @override
  String get profile_loginPromptDesc =>
      'Faça login para visualizar o histórico de análise, gerenciar seu perfil de saúde e obter alertas dietéticos personalizados.';

  @override
  String get profile_loginButton => 'Entrar / Criar conta';

  @override
  String get ocr_review_title => 'Ingredientes de Revisão';

  @override
  String ocr_review_description(Object count) {
    return 'Abaixo está o resultado do OCR. Você pode editar ou adicionar conteúdo antes de iniciar a análise.\nOCR identificou $count ingredientes.';
  }

  @override
  String get ocr_review_enterContent => 'Introduza o conteúdo do ingrediente';

  @override
  String get ocr_review_productName => 'Nome do produto (opcional)';

  @override
  String get ocr_review_productNameHint => 'Por exemplo, Iogurte com sabor';

  @override
  String get ocr_review_ingredients => 'Ingredientes';

  @override
  String get ocr_review_ingredientsHint =>
      'Por exemplo, farinha de trigo, açúcar, óleo vegetal, sal, aromatizante';

  @override
  String get ocr_review_delimiterHint =>
      'Dica: Ingredientes separados com vírgulas, pontos e vírgulas ou quebras de linha. Informações nutricionais (proteína, gordura, etc.) também podem ser mantidas para uma análise mais completa.';

  @override
  String get ocr_review_proOnly => 'Apenas membros pró';

  @override
  String get ocr_review_later => 'Mais tarde.';

  @override
  String get ocr_review_upgradePro => 'Mudar para Pro';

  @override
  String get ocr_review_back => 'Voltar';

  @override
  String get ocr_review_analyzing => 'Analisando...';

  @override
  String get ocr_review_startAnalysis => 'Iniciar análise';

  @override
  String get ocr_review_analysisFailed => 'A análise falhou:';

  @override
  String get login_forgotPasswordUnavailable =>
      'A redefinição da senha de auto-serviço ainda não está disponível. Por favor, contacte support@ingredient-detective.com a partir do seu e-mail registado.';

  @override
  String get common_ok => 'OK';

  @override
  String get common_close => 'Fechar';

  @override
  String get common_view => 'Ver';

  @override
  String get common_remove => 'Remover';

  @override
  String get common_undo => 'Desfazer';

  @override
  String get common_failed => 'Por favor, tente de novo mais tarde.';

  @override
  String get common_loadFailed =>
      'Não foi possível carregar. Por favor tente novamente.';

  @override
  String get home_feedback => 'Comentários';

  @override
  String get home_duels => 'Duelos';

  @override
  String get home_duelTitle => 'Duelos de detetives';

  @override
  String get camera_unavailable => 'Nenhuma câmera disponível.';

  @override
  String get camera_initFailure => 'Não foi possível ligar a câmara.';

  @override
  String get camera_takeFailure => 'Não foi possível tirar uma foto.';

  @override
  String get camera_pickFailure => 'Não foi possível selecionar a foto.';

  @override
  String get camera_frameMeal => 'Encaixe a refeição toda na moldura.';

  @override
  String get camera_frameLabel =>
      'Encaixe a lista completa de ingredientes na moldura.';

  @override
  String get camera_capture => 'Tire uma foto';

  @override
  String get camera_angle =>
      'Fotografe toda a placa de cima em um ângulo em boa luz.';

  @override
  String get camera_center =>
      'Centrar a lista de ingredientes e manter todo o texto em foco.';

  @override
  String get camera_switch => 'Trocar câmera';

  @override
  String get camera_quotaLoading => 'Verificando o limite diário...';

  @override
  String get camera_quick => 'Análise rápida';

  @override
  String get camera_meal => 'Calorias';

  @override
  String get camera_label => 'Ingredientes';

  @override
  String get camera_question => 'Quantas calorias tem?';

  @override
  String get camera_selectLabel => 'Selecionar foto do rótulo';

  @override
  String get camera_nutrients =>
      'Fotografe o prato inteiro para estimar calorias, proteínas, gorduras e carboidratos.';

  @override
  String get camera_clearLabel =>
      'Escolha uma imagem clara de toda a lista de ingredientes.';

  @override
  String get camera_selectPhoto => 'Escolher foto';

  @override
  String get camera_takeMeal => 'Fotografar refeição';

  @override
  String get camera_mealCost =>
      'Se a refeição for reconhecida, será descontada uma análise.';

  @override
  String get camera_cardRule =>
      'Só é possível criar cartas para duelos a partir de fotos.';

  @override
  String get meal_breakfast => 'Café da manhã';

  @override
  String get meal_lunch => 'Almoço';

  @override
  String get meal_dinner => 'Jantar';

  @override
  String get meal_snack => 'Lanche';

  @override
  String get meal_energy => 'Calorias';

  @override
  String get meal_carbs => 'Carboidratos';

  @override
  String get meal_fat => 'Gorduras';

  @override
  String get meal_protein => 'Proteínas';

  @override
  String get meal_grams => 'g';

  @override
  String get meal_kcal => 'kcal';

  @override
  String get meal_unchanged => 'Mais ou menos o mesmo que a refeição original';

  @override
  String meal_more(Object amount) {
    return '$amount a mais que na refeição original';
  }

  @override
  String meal_less(Object amount) {
    return '$amount a menos que na refeição original';
  }

  @override
  String get meal_recheck => 'Verifique os tamanhos de alimentos e porções.';

  @override
  String meal_tip(Object food, Object nutrient) {
    return 'Para ajustar o valor de $nutrient, comece pela fonte principal, $food.';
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
  String get meal_editTime => 'Alterar horário';

  @override
  String get meal_future => 'O tempo de refeições não pode ser no futuro.';

  @override
  String get meal_timeAuto =>
      'Mudando o tempo atualiza o tipo de refeição. Você ainda pode selecioná- lo manualmente.';

  @override
  String get meal_time => 'Hora da refeição';

  @override
  String get meal_prev => 'Dia anterior';

  @override
  String get meal_next => 'Dia seguinte';

  @override
  String meal_today(Object count) {
    return 'Hoje · Refeições registradas: $count';
  }

  @override
  String meal_day(Object count) {
    return 'Consumo diário · Refeições: $count';
  }

  @override
  String meal_estimate(Object value) {
    return '≈ $value kcal';
  }

  @override
  String meal_range(Object range) {
    return 'Intervalo estimado: $range kcal';
  }

  @override
  String get meal_selectionTime =>
      'Hora da foto indisponível. Usando o tempo de seleção.';

  @override
  String get meal_photoTime => 'Usando o tempo que a foto foi tirada.';

  @override
  String get meal_badPhoto =>
      'Não foi possível ler a foto. Selecione uma imagem JPEG ou PNG.';

  @override
  String get meal_noFood =>
      'Nenhuma comida detectada. Tente uma foto mais clara da refeição.';

  @override
  String get meal_quota =>
      'Limite diário atingido. Tente amanhã ou resgate pontos para mais análises.';

  @override
  String get meal_invalid => 'Tente tirar uma foto de outro ângulo.';

  @override
  String get meal_failed =>
      'Estimativa não disponível. Verifique sua conexão e tente novamente.';

  @override
  String get meal_confirm => 'Confirmar foto da refeição';

  @override
  String get meal_title => 'Estimativa de calorias';

  @override
  String get meal_review => 'Estimar as calorias desta refeição';

  @override
  String get meal_uploadNotice =>
      'Após a confirmação, a foto da refeição e os dados de saúde que autorizou compartilhar serão enviados ao Qwen. Nosso servidor guarda a estimativa, mas não a foto. Evite imagens com dados pessoais.';

  @override
  String get meal_cost =>
      'Se a refeição for reconhecida, será descontada uma análise.';

  @override
  String get meal_busy => 'Identificando alimentos…';

  @override
  String get meal_send => 'Enviar e estimar';

  @override
  String get meal_again => 'Estimar novamente';

  @override
  String get meal_reselect => 'Escolher outra foto';

  @override
  String get meal_weight => 'Quantidade consumida';

  @override
  String get meal_weightHint => '0.1–10000 g';

  @override
  String get meal_unsaved => 'Alterações não salvas';

  @override
  String get meal_discard => 'Descartar alterações';

  @override
  String meal_saved(Object date, Object type) {
    return '✓ $date · $type';
  }

  @override
  String get meal_advice => 'Dicas de alimentação';

  @override
  String get meal_include => 'Incluir no total diário';

  @override
  String get meal_includeHint =>
      'Contar calorias e nutrientes usando porções atuais.';

  @override
  String get meal_excludeHint =>
      'Salve a estimativa sem adicioná-la aos totais.';

  @override
  String get meal_scale =>
      'Escalar os alimentos remanescentes de suas porções originais';

  @override
  String get meal_half => 'Meia porção';

  @override
  String get meal_one => 'Uma porção';

  @override
  String get meal_two => 'Dobro';

  @override
  String get meal_items => 'Detalhes dos alimentos';

  @override
  String get meal_edit => 'Toque em um alimento para editar o peso.';

  @override
  String get meal_autoSave =>
      'Toque em um alimento para ajustar o peso. As alterações são salvas automaticamente sem gastar outra análise.';

  @override
  String get meal_saveFailed =>
      'Não foi possível salvar. Toque para tentar novamente.';

  @override
  String get meal_restore => 'Restaurar refeição original';

  @override
  String get meal_editWeight => 'Editar peso';

  @override
  String meal_removed(Object food) {
    return 'Removido $food';
  }

  @override
  String get meal_disclaimer =>
      'Fotos não podem mostrar porções exatas, óleo ou molhos. Calorias e nutrientes são estimativas, não conselhos médicos.';

  @override
  String get meal_back => 'Voltar ao histórico';

  @override
  String get meal_new => 'Outra refeição';

  @override
  String get history_today => 'Hoje';

  @override
  String get history_daily => 'Por dia';

  @override
  String get history_recent => 'Recentes';

  @override
  String get history_excluded => 'Excluído da ingestão';

  @override
  String history_counted(Object value) {
    return '✓ ≈ $value kcal';
  }

  @override
  String history_moved(Object date) {
    return 'Transferido para $date';
  }

  @override
  String get history_emptyDay => 'Nenhum registro correspondente para este dia';

  @override
  String get duel_alreadyMinted => 'Esta análise já tem um cartão.';

  @override
  String get duel_unverifiedError =>
      'Os cartões dos itens manuais não podem ser listados.';

  @override
  String get duel_full =>
      'Sem slots livres. Retire uma carta ou resgate pontos para um slot.';

  @override
  String get duel_alreadyListed => 'Este cartão já está no mercado.';

  @override
  String get duel_usedError => 'Este cartão já lutou.';

  @override
  String get duel_defendedError =>
      'Este cartão já foi contestado e não pode ser listado novamente.';

  @override
  String get duel_limit =>
      'Não há mais duelos hoje. Tente amanhã ou troque pontos.';

  @override
  String get duel_own => 'Você não pode desafiar o seu próprio cartão.';

  @override
  String get duel_insufficient => 'Pontos insuficientes';

  @override
  String get duel_maxError => 'Nível máximo atingido.';

  @override
  String get duel_closed => 'A listagem foi fechada, tente outra carta.';

  @override
  String get duel_missing =>
      'Não existem ingredientes disponíveis para este cartão.';

  @override
  String get duel_points => 'Pontos de detetive';

  @override
  String duel_record(Object draws, Object losses, Object wins) {
    return 'Vitória $wins · Derrota $losses · Empate $draws';
  }

  @override
  String get duel_redeem => 'Resgatar';

  @override
  String get duel_analyses => 'Análises hoje';

  @override
  String get duel_today => 'Duelos hoje';

  @override
  String get duel_slots => 'Vagas';

  @override
  String get duel_cards => 'Minhas cartas';

  @override
  String get duel_market => 'Mercado';

  @override
  String get duel_reports => 'Resultados';

  @override
  String get duel_empty => 'Nenhuma carta';

  @override
  String get duel_emptyHint =>
      'Selecionar foto do rótulo › Iniciar análise › Criar carta';

  @override
  String get duel_listed => 'No mercado';

  @override
  String get duel_unverified => 'Só coleção';

  @override
  String get duel_challenged => 'Já desafiado';

  @override
  String get duel_list => 'Publicar';

  @override
  String get duel_listings => 'Minhas ofertas';

  @override
  String get duel_keep => 'Um defensor vencedor permanece no mercado.';

  @override
  String get duel_flipHint =>
      'Só o verso das cartas fica visível até a revelação.';

  @override
  String get duel_marketEmpty => 'Sem cartas disponíveis';

  @override
  String get duel_wait =>
      'Liste um cartão e espere outros detetives para desafiá-lo.';

  @override
  String duel_challenges(Object count) {
    return 'Desafios: $count';
  }

  @override
  String duel_counts(Object additives, Object ingredients) {
    return 'Ingredientes $ingredients · Aditivos $additives';
  }

  @override
  String get duel_yours => 'A sua listagem';

  @override
  String get duel_withdraw => 'Retirar';

  @override
  String get duel_challenge => 'Desafiar';

  @override
  String get duel_noResults => 'Nenhum resultado';

  @override
  String get duel_start =>
      'Escolha um cartão do mercado, compare saúde ou dano e inverta para ver o resultado.';

  @override
  String get duel_drawShort => 'Empate';

  @override
  String get duel_win => 'Vitória';

  @override
  String get duel_loss => 'Derrota';

  @override
  String get duel_attacked => 'Ataquei';

  @override
  String get duel_defended => 'Defendi';

  @override
  String get duel_health => 'Saúde';

  @override
  String get duel_harm => 'Dano';

  @override
  String duel_earned(Object points) {
    return '+$points pontos';
  }

  @override
  String get duel_listQuestion => 'Publicar no mercado?';

  @override
  String duel_listConfirm(Object card) {
    return 'Publicar $card mostrando apenas o verso. A carta fica se vencer e sai se perder ou empatar. Máximo de 3 desafios.';
  }

  @override
  String get duel_publish => 'Publicar';

  @override
  String get duel_waiting => 'Listado e à espera de um desafio.';

  @override
  String get duel_listFailed =>
      'Não foi possível listar a carta. Tente novamente.';

  @override
  String get duel_withdrawn => 'A listagem foi retirada.';

  @override
  String get duel_withdrawFailed =>
      'Não foi possível retirar o cartão. Tente novamente.';

  @override
  String get duel_noVerified =>
      'Nenhuma carta verificada disponível para jogar.';

  @override
  String get duel_failed => 'O desafio falhou.';

  @override
  String get duel_flip => 'Duelo de cartas';

  @override
  String get duel_opponent => 'Oponente';

  @override
  String get duel_select => 'Escolha sua carta';

  @override
  String get duel_dimension => 'Escolha o critério';

  @override
  String get duel_healthMode => 'Saúde';

  @override
  String get duel_harmMode => 'Dano';

  @override
  String get duel_higherHealth => 'Vence a maior pontuação de saúde';

  @override
  String get duel_higherHarm => 'Vence o maior dano';

  @override
  String get duel_mine => 'Meu valor';

  @override
  String get duel_play => 'Virar cartas · 1 duelo';

  @override
  String get duel_rules =>
      'A carta adversária fica oculta até o servidor determinar o resultado. Cada carta pode atacar uma vez. Se vencer na defesa, continua no mercado.';

  @override
  String get duel_draw => 'Empate';

  @override
  String get duel_attackWin => 'Desafio vencido';

  @override
  String get duel_defenseWin => 'Defesa bem-sucedida';

  @override
  String get duel_attackLoss => 'Desafio perdido';

  @override
  String get duel_defenseLoss => 'Defesa perdida';

  @override
  String get duel_youAttack => 'O teu ataque';

  @override
  String get duel_theyAttack => 'O ataque deles';

  @override
  String get duel_youDefend => 'A sua defesa.';

  @override
  String get duel_theyDefend => 'A defesa deles';

  @override
  String get duel_fixed =>
      'As pontuações são corrigidas quando as cartas são criadas. O servidor decide o resultado.';

  @override
  String duel_redeemTitle(Object item) {
    return 'Resgatar $item?';
  }

  @override
  String duel_price(Object cost) {
    return '$cost pontos';
  }

  @override
  String get duel_accept => 'Confirmar troca';

  @override
  String duel_redeemed(Object item) {
    return 'Resgate concluído · $item';
  }

  @override
  String get duel_redeemFailed => 'A troca falhou. Tente novamente.';

  @override
  String get duel_earnMore => 'Vença mais duelos para ganhar pontos.';

  @override
  String get duel_expires =>
      'Ganhe pontos em duelos. Os extras resgatados expiram no fim do dia.';

  @override
  String get duel_max => 'Máximo';

  @override
  String get duel_pending => 'Resgatando…';

  @override
  String get duel_ingredientCount => 'Ingredientes';

  @override
  String get duel_additives => 'Aditivos';

  @override
  String get duel_highRisk => 'Alto risco';

  @override
  String get duel_caution => 'Atenção';

  @override
  String get duel_verification => 'Verificação';

  @override
  String get duel_verified => 'Verificada';

  @override
  String get duel_collection => 'Só coleção';

  @override
  String get duel_attack => 'Ataque';

  @override
  String get duel_used => 'Usada';

  @override
  String get duel_available => '1 uso';

  @override
  String get duel_defense => 'Defesa';

  @override
  String get duel_canList => 'Pode ser listado uma vez';

  @override
  String get duel_ingredients => 'Lista completa de ingredientes';

  @override
  String duel_frozen(Object version) {
    return 'As pontuações dos cartões são fixadas na criação (versão $version). As novas regras não alterarão esta carta.';
  }

  @override
  String get duel_legendary => 'Lendária';

  @override
  String get duel_epic => 'Épica';

  @override
  String get duel_rare => 'Rara';

  @override
  String get duel_common => 'Comum';

  @override
  String get duel_detective => 'Detetive';

  @override
  String get duel_reset => 'Reinicia amanhã';

  @override
  String get duel_simple => 'Poucos ingredientes';

  @override
  String get duel_clean => 'Nenhum risco evidente';

  @override
  String get duel_reveal => 'Flip para revelar as pontuações.';

  @override
  String get duel_created => 'Adicionada à coleção · Duelos › Minhas cartas';

  @override
  String get duel_manual =>
      'Use uma foto em vez de entrada manual para criar um cartão.';

  @override
  String get duel_noData =>
      'Não existem ingredientes disponíveis para esta análise.';

  @override
  String get duel_mintFailed =>
      'Não foi possível criar a carta. Tente novamente.';

  @override
  String get duel_manualHint =>
      'Os itens manuais não podem tornar-se cartões. Analise uma foto e crie uma carta na parte inferior dos resultados.';

  @override
  String get duel_added => 'Adicionada à coleção';

  @override
  String get duel_create => 'Transformar esta análise em carta';

  @override
  String get duel_listHint => 'Duelos › Minhas cartas › Publicar';

  @override
  String get duel_canTrade => 'Duelos › Publicar';

  @override
  String get duel_cardHint =>
      'O cartão mantém esta pontuação. Apenas as pistas nas suas costas são visíveis no mercado.';

  @override
  String get duel_mint => 'Criar carta';

  @override
  String get auth_invalid => 'E-mail ou senha incorretos.';

  @override
  String get auth_registered => 'O e- mail já está registado.';

  @override
  String get auth_unavailable =>
      'Serviço indisponível. Tente novamente mais tarde.';

  @override
  String get profile_version => 'Versão actual';

  @override
  String get profile_update => 'Verificar as actualizações';

  @override
  String get profile_appStore => 'Atualizar o aplicativo da App Store.';

  @override
  String get profile_upToDate => 'Seu aplicativo está atualizado.';

  @override
  String get profile_checking => 'A verificar as actualizações...';

  @override
  String get update_downloadError => 'A transferência falhou';

  @override
  String get update_browser =>
      'Abra a página de download no seu navegador em vez disso.';

  @override
  String get update_retry =>
      'A transferência falhou. Verifique a sua ligação e tente novamente.';

  @override
  String get update_open => 'Abrir página de download';

  @override
  String get update_permission => 'Autorização de instalação necessária';

  @override
  String get update_installHelp =>
      'Permitir que este aplicativo para instalar atualizações em configurações do sistema e tentar novamente.';

  @override
  String get update_busy => 'A transferir a actualização';

  @override
  String get update_available => 'Atualizar disponível';

  @override
  String get update_changes =>
      'Esta atualização inclui melhorias e correções de erros.';

  @override
  String get update_distributor =>
      'Esta atualização do Pgyer substitui a versão atual e mantém seu histórico de análise.';

  @override
  String get update_now => 'Atualizar agora';

  @override
  String get permission_camera => 'Acesso necessário à câmara';

  @override
  String get permission_photos => 'O acesso à fotografia é necessário';

  @override
  String get permission_cameraPurpose =>
      'Use a câmera para fotografar refeições ou listas de ingredientes para análise.';

  @override
  String get permission_photosPurpose =>
      'Selecione fotos de refeições ou listas de ingredientes para análise.';

  @override
  String get permission_hint =>
      'Permitir o acesso para este aplicativo em suas configurações do dispositivo, em seguida, retornar e tentar novamente.';

  @override
  String get permission_closeApp => 'Fechar aplicativo';
}

/// The translations for Portuguese, as used in Portugal (`pt_PT`).
class AppLocalizationsPtPt extends AppLocalizationsPt {
  AppLocalizationsPtPt() : super('pt_PT');

  @override
  String get common_cancel => 'Cancelar';

  @override
  String get common_confirm => 'Confirmar';

  @override
  String get common_back => 'Voltar';

  @override
  String get common_save => 'Guardar';

  @override
  String get common_loading => 'Carregando...';

  @override
  String get common_error => 'Algo correu mal.';

  @override
  String get common_retry => 'Tentar novamente';

  @override
  String get home_title => 'Ingredient Detective';

  @override
  String get home_scanButton => 'Analisar';

  @override
  String get home_inputButton => 'Inserir à mão';

  @override
  String get profile_language => 'Idioma';

  @override
  String get profile_signOut => 'Terminar sessão';

  @override
  String get profile_healthProfile => 'Perfil de saúde';

  @override
  String get profile_editProfile => 'Editar dados de saúde';

  @override
  String get profile_subscription => 'Assinatura';

  @override
  String get profile_help => 'Ajuda';

  @override
  String get profile_privacyPolicy => 'Política de privacidade';

  @override
  String get profile_deleteAccount => 'Eliminar conta';

  @override
  String get analysis_score => 'Pontuação de saúde';

  @override
  String get analysis_compliance => 'Verificação de rótulos';

  @override
  String get analysis_complianceNoObviousIssue =>
      'Não foram encontrados problemas óbvios';

  @override
  String get analysis_complianceCheckLabel => 'Verificar o rótulo';

  @override
  String get analysis_complianceInsufficient =>
      'Não existem informações suficientes';

  @override
  String get analysis_scoreBasis => 'Detalhes da pontuação';

  @override
  String get analysis_scoreBasisHighRiskAdditive => 'Aditivos de alto risco';

  @override
  String get analysis_scoreBasisCautionAdditive => 'Aditivos a observar';

  @override
  String get analysis_scoreBasisAdditiveCount => 'Muitos aditivos';

  @override
  String get analysis_scoreBasisSugarFirst =>
      'Açúcar nos três primeiros ingredientes';

  @override
  String get analysis_scoreBasisSaltFirst =>
      'Sal/sódio nos três primeiros ingredientes';

  @override
  String get analysis_scoreBasisFatFirst =>
      'Óleo/gordura nos três primeiros ingredientes';

  @override
  String get analysis_scoreBasisUltraProcessed =>
      'Contém aromatizantes, corantes e espessantes';

  @override
  String get analysis_scoreBasisProcessingHigh => 'Altamente processado';

  @override
  String get analysis_basisVerified => 'Base';

  @override
  String get analysis_basisUnverified => 'Acórdão-modelo';

  @override
  String get analysis_streamWaitingHeader => 'Lendo a lista de ingredientes...';

  @override
  String get analysis_streamGenerating =>
      'Analisando ingredientes um por um...';

  @override
  String analysis_quotaRemaining(Object count) {
    return '$count análises deixadas hoje';
  }

  @override
  String get analysis_quotaExceeded =>
      'Limite diário atingido. Por favor, tente novamente amanhã.';

  @override
  String get analysis_rateLimited =>
      'Muitos pedidos. Por favor, tente novamente em breve.';

  @override
  String get analysis_cachedHint =>
      'Esta lista de ingredientes foi analisada antes; os resultados são reutilizados';

  @override
  String get analysis_retry => 'Tentar novamente';

  @override
  String get analysis_errorGeneric =>
      'A análise falhou. Por favor tente novamente mais tarde.';

  @override
  String get analysis_errorTimeout => 'A análise cronometrou.';

  @override
  String get analysis_errorOutput =>
      'O modelo devolveu um resultado inesperado. Por favor, tente novamente.';

  @override
  String get analysis_errorNoIngredients =>
      'Não foram detectados ingredientes. Retire a foto ou insira- a manualmente.';

  @override
  String get analysis_errorImageTooLarge =>
      'A imagem é demasiado grande ou não suportada. Por favor, comprima- a e tente novamente.';

  @override
  String get analysis_warnings => 'Avisos';

  @override
  String get analysis_overallAssessment => 'Avaliação global';

  @override
  String get analysis_personalizedAdvice => 'Conselhos para você';

  @override
  String get analysis_streamAdvice => 'Preparando conselhos dietéticos...';

  @override
  String get analysis_recommendations => 'Recomendações';

  @override
  String get analysis_ingredients => 'Ingredientes';

  @override
  String get analysis_processing => 'Nível de Processamento';

  @override
  String get error_sessionExpired =>
      'A sessão expirou. Por favor, entre novamente.';

  @override
  String get error_ocrFailed => 'Falha no reconhecimento do OCR';

  @override
  String get error_analysisFailed => 'A análise falhou';

  @override
  String get error_networkError =>
      'Erro de rede. Verifique por favor sua conexão.';

  @override
  String get error_unknown => 'Ocorreu um erro desconhecido';

  @override
  String get error_unauthorized => 'Você não tem permissão para esta ação';

  @override
  String get error_fetchHistoryFailed => 'Falha ao carregar o histórico';

  @override
  String get error_deleteFailed => 'A remoção falhou';

  @override
  String get error_accountDeleteFailed => 'A remoção da conta falhou';

  @override
  String get error_subscriptionFailed =>
      'Falha ao obter o status da assinatura';

  @override
  String get error_syncSubscriptionFailed =>
      'Falha ao sincronizar o status da assinatura';

  @override
  String get error_notConfigured => 'API da infra- estrutura não configurada';

  @override
  String get error_analysisResultFailed =>
      'Falha ao obter o resultado da análise';

  @override
  String get home_startAnalysis => 'Iniciar análise';

  @override
  String get home_history => 'Histórico';

  @override
  String get home_profile => 'Perfil';

  @override
  String get home_tagline => 'Analisar ingredientes, obter insights de saúde';

  @override
  String get home_permissionTest => 'Teste de Permissão';

  @override
  String get home_analysisTab => 'Analisar';

  @override
  String get home_historyTab => 'Histórico';

  @override
  String get guest_trial =>
      'Experimente uma análise grátis sem conta. O resultado não será guardado.';

  @override
  String get guest_mealUpload =>
      'Após a confirmação, a foto da refeição será enviada para o Qwen. Evite fotos com dados pessoais.';

  @override
  String get camera_loginPrompt =>
      'Já usou a análise grátis. Inicie sessão para continuar.';

  @override
  String get camera_loginRegister => 'Entrar / Criar conta';

  @override
  String get camera_proExclusive => 'Exclusivo para Pro';

  @override
  String get camera_proDescription =>
      'A análise de ingredientes é um recurso Pro, incluindo digitalização de fotos, upload do álbum e entrada manual. Você ainda pode usar histórico, perfil e outros recursos.';

  @override
  String get camera_later => 'Mais tarde.';

  @override
  String get camera_upgradePro => 'Mudar para Pro';

  @override
  String get camera_cropTitle => 'Seleccionar a área do ingrediente';

  @override
  String get camera_confirm => 'Confirmar';

  @override
  String get camera_ocrFailedMessage =>
      'Não foi possível extrair o texto do ingrediente desta imagem. Tente uma foto mais clara da lista de ingredientes ou insira os ingredientes manualmente.';

  @override
  String get camera_ocrError => 'Falha no reconhecimento do OCR';

  @override
  String get camera_manualInputError => 'Introduza pelo menos um ingrediente';

  @override
  String get camera_manualInputTitle => 'Entrada Manual do Ingrediente';

  @override
  String get camera_imagePrefix => 'Imagem:';

  @override
  String get camera_productName => 'Nome do produto (opcional)';

  @override
  String get camera_ingredientsLabel => 'Ingredientes';

  @override
  String get camera_ingredientsHint =>
      'Por exemplo, farinha, açúcar, óleo vegetal, sal, aromatizante';

  @override
  String get camera_continueAnalysis => 'Continuar a Análise';

  @override
  String get camera_error => 'Erro';

  @override
  String get camera_preparing => 'Preparação da análise';

  @override
  String get camera_whatYouGet => 'O que você ganha';

  @override
  String get camera_healthScoreTitle => 'Pontuação e avaliação da saúde';

  @override
  String get camera_healthScoreDesc =>
      'Veja se este alimento vale a sua atenção antes de decidir comprar.';

  @override
  String get camera_ingredientAnalysisTitle => 'Análise dos ingredientes';

  @override
  String get camera_ingredientAnalysisDesc =>
      'Não só identificando nomes, mas explicando o papel real de cada ingrediente.';

  @override
  String get camera_healthReminderTitle => 'Alertas Integrados para a Saúde';

  @override
  String get camera_healthReminderDesc =>
      'Dicas mais direcionadas para utilizadors que gerenciam açúcar, peso ou condições crônicas.';

  @override
  String get camera_proActive =>
      'Pro está ativo. Foto e análise de texto desbloqueado.';

  @override
  String get camera_proLocked =>
      'Pro não ativado. Recursos de análise estão bloqueados.';

  @override
  String get camera_upgrade => 'Actualização';

  @override
  String get camera_takePhotoDesc =>
      'Abra a visualização da câmara para capturar a lista de ingredientes diretamente.';

  @override
  String get camera_recommended => 'Fotografar ingredientes';

  @override
  String get camera_fromGallery => 'Galeria';

  @override
  String get camera_galleryDesc =>
      'Envie imagens de pacotes existentes para reconhecimento e análise.';

  @override
  String get camera_manualInputDesc =>
      'Digite o nome do produto e o texto do ingrediente manualmente quando não estiver disponível nenhuma imagem clara.';

  @override
  String get camera_manualInputButton => 'Inserir à mão';

  @override
  String get camera_photoTipsTitle => 'Como obter uma foto mais clara';

  @override
  String get camera_mealTips =>
      'Coloque a placa inteira na moldura. Você pode fotografar vários pratos juntos e ajustar cada porção depois.';

  @override
  String get camera_mealNote =>
      'O óleo e os ingredientes escondidos são difíceis de ver. A gama de calorias é uma estimativa.';

  @override
  String get camera_packageTips =>
      'Aplaine a embalagem e encare a câmara diretamente na etiqueta. Evite o brilho e inclua toda a lista de ingredientes.';

  @override
  String get camera_packageNote =>
      'Verifique e edite os ingredientes antes de rever o processamento, notas de etiqueta e conselhos dietéticos.';

  @override
  String get login_subtitleSignUp => 'Criar uma conta para iniciar';

  @override
  String get login_subtitleSignIn =>
      'Inicie sessão para guardar e rever as suas análises.';

  @override
  String get login_emailLogin => 'Iniciar sessão com o E-mail';

  @override
  String get login_emailLabel => 'E-mail';

  @override
  String get login_emailHint => 'name@example.com';

  @override
  String get login_emailRequired => 'Introduza o seu e- mail';

  @override
  String get login_emailInvalid => 'Digite um e- mail válido';

  @override
  String get login_passwordLabel => 'Palavra-passe';

  @override
  String get login_passwordHint => 'Pelo menos 6 caracteres';

  @override
  String get login_passwordRequired => 'Introduza a sua palavra-passe';

  @override
  String get login_passwordMinLength =>
      'A palavra-passe deve ter pelo menos 6 caracteres';

  @override
  String get login_confirmPasswordLabel => 'Confirmar palavra-passe';

  @override
  String get login_confirmPasswordHint => 'Reinicie sua palavra-passe';

  @override
  String get login_confirmPasswordRequired =>
      'Por favor, confirme a sua palavra-passe';

  @override
  String get login_passwordsNotMatch => 'As palavra-passes não correspondem';

  @override
  String get login_forgotPassword => 'Esqueceu-se da palavra-passe?';

  @override
  String get login_forgotPasswordTitle => 'Reiniciar palavra-passe';

  @override
  String get login_forgotPasswordLabel => 'E-mail';

  @override
  String get login_forgotPasswordHint => 'Digite seu e-mail registado';

  @override
  String get login_forgotPasswordSend => 'Enviar Reiniciar o E- mail';

  @override
  String get login_forgotPasswordInvalidEmail =>
      'Digite um endereço de e- mail válido';

  @override
  String get login_signUpButton => 'Criar conta';

  @override
  String get login_signInButton => 'Iniciar sessão';

  @override
  String get login_toggleSignUp => 'Não tem uma conta? Inscreva-se';

  @override
  String get login_toggleSignIn => 'Já tem uma conta?';

  @override
  String get login_agreementSignUp => 'Ao inscrever-se, concorda com o nosso';

  @override
  String get login_agreementSignIn => 'Ao continuar, você concorda com o nosso';

  @override
  String get login_termsOfService => 'Termos de uso';

  @override
  String get login_privacyPolicy => 'Política de privacidade';

  @override
  String get login_and => 'e';

  @override
  String get login_icp => '鲁ICP备2026019011号-2A';

  @override
  String get login_googleFailed =>
      'O login do Google falhou, por favor tente novamente';

  @override
  String get login_appleFailed =>
      'Falha na entrada do Apple, por favor tente novamente';

  @override
  String get analysis_scoreExcellent => 'Excelente';

  @override
  String get analysis_scoreGood => 'Bom';

  @override
  String get analysis_scoreFair => 'Regular';

  @override
  String get analysis_scorePoor => 'Atenção';

  @override
  String get analysis_processingLight => 'Pouco processado';

  @override
  String get analysis_processingMedium => 'Moderadamente processado';

  @override
  String get analysis_processingHigh => 'Muito processado';

  @override
  String get analysis_processingUnknown => 'Desconhecido';

  @override
  String get analysis_ingredientHigh => 'Alto risco';

  @override
  String get analysis_ingredientSafe => 'Seguro';

  @override
  String get analysis_ingredientCaution => 'Atenção';

  @override
  String get analysis_ingredientAdditive => 'Aditivo';

  @override
  String get analysis_ingredientNormal => 'Normal';

  @override
  String get analysis_unknownFood => 'Alimentos desconhecidos';

  @override
  String get analysis_pendingModel => 'Resposta do modelo pendente';

  @override
  String get analysis_processingLabel => 'Processamento';

  @override
  String get analysis_resultTitle => 'Resultado da análise';

  @override
  String get analysis_ingredientSection => 'Análise dos ingredientes';

  @override
  String get analysis_fieldFunction => 'Função';

  @override
  String get analysis_fieldNutrition => 'Nutrição';

  @override
  String get analysis_fieldComplianceProcessing => 'Conformidade/Processo';

  @override
  String get analysis_fieldRisk => 'Risco';

  @override
  String get analysis_fieldAdvice => 'Orientação';

  @override
  String get analysis_expandAll => 'Mostrar todos os ingredientes';

  @override
  String get analysis_collapseAll => 'Recolher Ingredientes';

  @override
  String analysis_itemsRemaining(Object count) {
    return '$count mais ingredientes escondidos';
  }

  @override
  String get analysis_generatingDetails =>
      'A análise detalhada dos ingredientes está sendo gerada, por favor aguarde.';

  @override
  String get analysis_noDetails =>
      'Ainda não há informações detalhadas sobre o ingrediente.';

  @override
  String get analysis_detailFailed => 'A análise detalhada falhou';

  @override
  String get analysis_detailGenerating => 'Complementar análise detalhada';

  @override
  String get analysis_detailError =>
      'Erro de atualização detalhado do resultado';

  @override
  String get analysis_detailFailedMessage =>
      'O modelo não devolveu resultados estruturados utilizáveis. Por favor, reinicie a análise.';

  @override
  String get analysis_detailGeneratingMessage =>
      'Os resultados preliminares estão disponíveis. A análise detalhada está sendo complementada. Você pode esperar ou atualizar manualmente.';

  @override
  String get analysis_detailErrorMessage =>
      'A última atualização não foi bem- sucedida, mas os resultados exibidos não foram afetados. Tente novamente mais tarde.';

  @override
  String get analysis_generating => 'Gerando';

  @override
  String get analysis_refetch => 'Re- obter os resultados';

  @override
  String get analysis_refreshDetails => 'Atualizar detalhes';

  @override
  String get analysis_extraInfo => 'Informações Suplementares';

  @override
  String get analysis_extraDesc =>
      'Análise de reivindicações adicionais e atualização do status mostrado aqui.';

  @override
  String get analysis_disclaimer => 'Limitação de responsabilidade';

  @override
  String get analysis_disclaimerContent =>
      'Esta análise é gerada por um modelo de IA a partir da lista de ingredientes e fontes públicas. É apenas para referência e não é aconselhamento médico ou jurídico.\nInformações de aditivos alimentares referências GB 2760-2024 e fontes públicas.\nA conformidade regulamentar é determinada pelos reguladores e pelo rótulo do produto.\nConsulte um médico ou nutricionista para preocupações específicas de saúde.';

  @override
  String get analysis_reportClaimTitle => 'Análise de Alegações';

  @override
  String get analysis_reportPollTitle => 'Status da pesquisa';

  @override
  String get analysis_reportPollError => 'Último erro de atualização';

  @override
  String get analysis_reportDetailTitle => 'Estado da Análise Detalhada';

  @override
  String get analysis_reportDetailError =>
      'A análise detalhada dos ingredientes falhou';

  @override
  String get analysis_labelCompliance => 'Cumprimento';

  @override
  String get analysis_labelProcessing => 'Processamento';

  @override
  String get history_sourceImage => 'Digitalização de Imagens';

  @override
  String get history_sourceManual => 'Inserir à mão';

  @override
  String get history_sourceDefault => 'Análise do Ingrediente';

  @override
  String get history_all => 'Tudo';

  @override
  String get history_meals => 'Calorias';

  @override
  String get history_adjusted => 'Porção ajustada';

  @override
  String get history_title => 'Histórico de Análises';

  @override
  String get history_description =>
      'Toque em para obter detalhes, puxe para atualizar ou deslize para a esquerda para eliminar.';

  @override
  String history_metricTotal(Object count) {
    return 'Total $count';
  }

  @override
  String history_metricHealthy(Object count) {
    return 'Saudável $count';
  }

  @override
  String history_metricAttention(Object count) {
    return 'Atenção $count';
  }

  @override
  String get history_emptyTitle => 'Sem histórico de análise ainda';

  @override
  String get history_emptyDesc =>
      'Tire uma foto de refeição ou ingrediente para guardar seu primeiro resultado.';

  @override
  String get history_deleteTitle => 'Confirmar Apagar';

  @override
  String get history_deleteContent =>
      'Tem a certeza de que deseja apagar este registo de análise?';

  @override
  String get history_delete => 'Eliminar';

  @override
  String get history_deleteSuccess => 'Apagado com sucesso';

  @override
  String get history_unnamedProduct => 'Produto sem Nome';

  @override
  String history_ingredientCount(Object count) {
    return '$count ingredientes';
  }

  @override
  String get duel_loginPrompt => 'Inicie sessão para participar nos duelos';

  @override
  String get duel_loginDesc =>
      'Colecione cartas, desafie outros detetives e consulte os resultados.';

  @override
  String get camera_ocrUnavailable =>
      'O reconhecimento de texto não está disponível. Tente novamente mais tarde ou insira os ingredientes manualmente.';

  @override
  String get history_loginPrompt =>
      'Iniciar sessão para ver o histórico de análise';

  @override
  String get history_loginDesc =>
      'Entre para rever calorias, ajustar porções e revisitar análises de ingredientes.';

  @override
  String get history_loginButton => 'Entrar / Criar conta';

  @override
  String get history_syncing => 'Sincronizar o histórico...';

  @override
  String history_previewIngredients(Object count) {
    return 'Detectado $count ingredientes. Toque rapidamente para ver a análise detalhada.';
  }

  @override
  String get history_previewDefault =>
      'Veja análise completa de ingredientes e dicas personalizadas.';

  @override
  String get subscription_purchaseCancelled => 'Compra cancelada';

  @override
  String get subscription_purchaseFailed =>
      'A compra falhou, por favor tente novamente mais tarde';

  @override
  String get subscription_purchaseError => 'A compra falhou';

  @override
  String get subscription_restoreSuccess => 'Compras restauradas';

  @override
  String get subscription_restoreNotFound =>
      'Nenhuma compra encontrada para restaurar';

  @override
  String get subscription_restoreFailed =>
      'A restauração falhou, por favor tente novamente mais tarde';

  @override
  String get subscription_restoreError => 'A restauração falhou';

  @override
  String get subscription_planAnnual => 'Anual';

  @override
  String get subscription_planAnnualDesc =>
      'Análise de fotos ilimitada, upload do álbum e entrada manual para um ano inteiro, com dicas de saúde personalizadas';

  @override
  String get subscription_planQuarterly => 'Trimestralmente';

  @override
  String get subscription_planQuarterlyDesc =>
      'Análise de fotos ilimitadas, upload do álbum e entrada manual por três meses';

  @override
  String get subscription_planMonthly => 'Mensal';

  @override
  String get subscription_planMonthlyDesc =>
      'Análise de fotos ilimitada, upload do álbum e entrada manual';

  @override
  String get subscription_planDurationYear => '1 ano';

  @override
  String get subscription_planDurationQuarter => '3 meses';

  @override
  String get subscription_planDurationMonth => '1 mês';

  @override
  String get subscription_bestValue => 'Melhor Valor';

  @override
  String get subscription_unitDay => 'dia';

  @override
  String get subscription_unitWeek => 'semana';

  @override
  String get subscription_unitMonth => 'mês';

  @override
  String get subscription_unitYear => 'ano';

  @override
  String get subscription_trialPrefix => 'Avaliação gratuita';

  @override
  String get subscription_title => 'Mudar para Pro';

  @override
  String get subscription_loadError =>
      'Não foi possível carregar as opções de assinatura';

  @override
  String get subscription_retryHint => 'Por favor, tente novamente mais tarde';

  @override
  String get subscription_infoTitle => 'Informação da Assinatura';

  @override
  String get subscription_infoContent =>
      'Inscreva-se para desbloquear: análise de fotos, análise de upload do álbum, entrada de ingrediente manual.\nO pagamento será cobrado na sua conta do iTunes. A assinatura renova-se automaticamente dentro de 24 horas antes do fim do período atual. Gerencie ou cancele a renovação automática nas configurações da sua conta no iTunes.';

  @override
  String get subscription_termsOfService => 'Termos de uso';

  @override
  String get subscription_privacyPolicy => 'Política de privacidade';

  @override
  String get subscription_restorePurchases => 'Restaurar compras';

  @override
  String subscription_trialRenewal(Object price, Object trialInfo) {
    return '$trialInfo, então renova em $price. Cancele a qualquer hora.';
  }

  @override
  String get subscription_subscribeNow => 'Inscrever-se agora';

  @override
  String get profile_defaultUserName => 'Utilizador';

  @override
  String get profile_loggedInUser => 'Assinado em';

  @override
  String get profile_emailBound => 'Verificado';

  @override
  String get profile_supabaseAccount => 'Conta Supabase';

  @override
  String get profile_healthProfileEnabled =>
      'Perfil de saúde ativo. A análise incluirá dicas personalizadas com base em seus dados de saúde.';

  @override
  String get profile_healthProfileDisabled =>
      'Complete seu perfil de saúde para uma avaliação mais precisa do açúcar, sal e aditivos para suas necessidades.';

  @override
  String get profile_editHealthInfo => 'Editar dados de saúde';

  @override
  String get profile_addHealthInfo => 'Adicionar informações de saúde';

  @override
  String get profile_healthInfoTitle => 'Informação sobre a saúde';

  @override
  String get profile_healthInfoSubtitle =>
      'Esses dados impactam diretamente os alertas dietéticos e alertas de risco do modelo.';

  @override
  String get profile_statsTitle => 'Estatísticas de Uso';

  @override
  String get profile_statsSubtitle =>
      'Com base nos registos de análise sincronizados com esta conta.';

  @override
  String get profile_analysisCount => 'Análises';

  @override
  String get profile_healthyFood => 'Saudável';

  @override
  String get profile_attentionFood => 'Observar';

  @override
  String get profile_accountSection => '& Serviços de Conta';

  @override
  String get profile_accountSectionDesc =>
      'Gerencie sua conta, veja guias e entenda o uso de dados.';

  @override
  String get profile_helpDesc =>
      'Guia de envio, reconhecimento, análise e histórico';

  @override
  String get profile_privacyPolicyDesc =>
      'Como lidamos com dados de saúde, imagens e resultados de análise';

  @override
  String get profile_icpRecord => 'Registo de PIC';

  @override
  String get profile_deleteAccountDesc =>
      'Apagar permanentemente a conta e todo o histórico de análise';

  @override
  String get profile_signOutDesc => 'Sair e continuar como visitante';

  @override
  String get profile_pro => 'Ingredient Detective Pro';

  @override
  String get profile_upgradePro => 'Mudar para Pro';

  @override
  String get profile_proActive => 'Activo';

  @override
  String get profile_proInactive => 'Inativo';

  @override
  String get profile_proEnabledDesc =>
      'Active — upload de imagens e análise de texto desbloqueados';

  @override
  String get profile_proDisabledDesc =>
      'Inativo — assine para desbloquear a câmara, galeria e análise manual de entrada';

  @override
  String get profile_checkingStatus => 'Verificando o status da assinatura...';

  @override
  String get profile_signOutTitle => 'Terminar sessão';

  @override
  String get profile_signOutContent =>
      'Terá de iniciar sessão novamente para ver o histórico. Terminar sessão?';

  @override
  String get profile_cancel => 'Cancelar';

  @override
  String get profile_signOutConfirm => 'Terminar sessão';

  @override
  String get profile_deleteAccountTitle => 'Eliminar conta';

  @override
  String get profile_deleteAccountContent =>
      'Sua conta, todo o histórico de análise e informações de saúde serão excluídos permanentemente e não podem ser recuperados. Confirmar?';

  @override
  String get profile_deleteAccountConfirm => 'Eliminar conta';

  @override
  String get profile_finalConfirmTitle => 'Confirmação Final';

  @override
  String get profile_finalConfirmContent =>
      'Esta acção é irreversível. A confirmação irá apagar imediatamente a sua conta e todos os dados.';

  @override
  String get profile_thinkAgain => 'Pensa outra vez.';

  @override
  String get profile_accountDeleted => 'Conta apagada';

  @override
  String get profile_deleteFailed => 'A remoção falhou:';

  @override
  String get profile_healthDialogTitle => 'Informações pessoais e de saúde';

  @override
  String get profile_nickname => 'Apelido';

  @override
  String get profile_gender => 'Gênero';

  @override
  String get profile_height => 'Altura (cm)';

  @override
  String get profile_weight => 'Peso (kg)';

  @override
  String get profile_healthHistory => 'História da Saúde';

  @override
  String get profile_healthHistoryHint =>
      'Por exemplo, hipertensão, intolerância à glicose, doença renal (opcional)';

  @override
  String get profile_healthNote =>
      'A análise utiliza esses dados para dicas personalizadas, como alertas de ingredientes de alto açúcar ou alto sal.';

  @override
  String get profile_healthConsent =>
      'Concordo em enviar os dados de saúde acima a um serviço de IA de terceiros apenas para gerar esta análise.';

  @override
  String get profile_healthConsentRequired =>
      'Por favor, leia e concorde com o aviso de saúde primeiro.';

  @override
  String get profile_save => 'Guardar';

  @override
  String get profile_ok => 'OK';

  @override
  String get profile_male => 'Masculino';

  @override
  String get profile_female => 'Feminino';

  @override
  String get profile_otherGender => 'Outro';

  @override
  String get profile_noDisclose => 'Prefiro não informar';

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
    return 'História: $v';
  }

  @override
  String get profile_noHealthData =>
      'Adicione informações de saúde para alertas dietéticos personalizados em seus resultados de análise.';

  @override
  String get profile_helpTitle => 'Ajuda';

  @override
  String get profile_helpStep1 =>
      '1. Envie uma imagem de pacote de alimentos ou insira manualmente ingredientes na página Análise.';

  @override
  String get profile_helpStep2 =>
      '2. O sistema extrai o texto do ingrediente, em seguida, o modelo realiza a análise item-a-item.';

  @override
  String get profile_helpStep3 =>
      '3. Se você adicionou informações de saúde, os resultados incluirão alertas dietéticos personalizados.';

  @override
  String get profile_helpStep4 =>
      '4. Cada análise é guardada automaticamente para o histórico da sua conta.';

  @override
  String get profile_loginPromptTitle =>
      'Iniciar sessão para recursos completos';

  @override
  String get profile_loginPromptDesc =>
      'Faça login para visualizar o histórico de análise, gerenciar seu perfil de saúde e obter alertas dietéticos personalizados.';

  @override
  String get profile_loginButton => 'Entrar / Criar conta';

  @override
  String get ocr_review_title => 'Ingredientes de Revisão';

  @override
  String ocr_review_description(Object count) {
    return 'Abaixo está o resultado do OCR. Você pode editar ou adicionar conteúdo antes de iniciar a análise.\nOCR identificou $count ingredientes.';
  }

  @override
  String get ocr_review_enterContent => 'Introduza o conteúdo do ingrediente';

  @override
  String get ocr_review_productName => 'Nome do produto (opcional)';

  @override
  String get ocr_review_productNameHint => 'Por exemplo, Iogurte com sabor';

  @override
  String get ocr_review_ingredients => 'Ingredientes';

  @override
  String get ocr_review_ingredientsHint =>
      'Por exemplo, farinha de trigo, açúcar, óleo vegetal, sal, aromatizante';

  @override
  String get ocr_review_delimiterHint =>
      'Dica: Ingredientes separados com vírgulas, pontos e vírgulas ou quebras de linha. Informações nutricionais (proteína, gordura, etc.) também podem ser mantidas para uma análise mais completa.';

  @override
  String get ocr_review_proOnly => 'Apenas membros pró';

  @override
  String get ocr_review_later => 'Mais tarde.';

  @override
  String get ocr_review_upgradePro => 'Mudar para Pro';

  @override
  String get ocr_review_back => 'Voltar';

  @override
  String get ocr_review_analyzing => 'Analisando...';

  @override
  String get ocr_review_startAnalysis => 'Iniciar análise';

  @override
  String get ocr_review_analysisFailed => 'A análise falhou:';

  @override
  String get login_forgotPasswordUnavailable =>
      'A redefinição da palavra-passe de auto-serviço ainda não está disponível. Por favor, contacte support@ingredient-detective.com a partir do seu e-mail registado.';

  @override
  String get common_ok => 'OK';

  @override
  String get common_close => 'Fechar';

  @override
  String get common_view => 'Ver';

  @override
  String get common_remove => 'Remover';

  @override
  String get common_undo => 'Desfazer';

  @override
  String get common_failed => 'Por favor, tente de novo mais tarde.';

  @override
  String get common_loadFailed =>
      'Não foi possível carregar. Por favor tente novamente.';

  @override
  String get home_feedback => 'Comentários';

  @override
  String get home_duels => 'Duelos';

  @override
  String get home_duelTitle => 'Duelos de detetives';

  @override
  String get camera_unavailable => 'Nenhuma câmara disponível.';

  @override
  String get camera_initFailure => 'Não foi possível ligar a câmara.';

  @override
  String get camera_takeFailure => 'Não foi possível tirar uma foto.';

  @override
  String get camera_pickFailure => 'Não foi possível selecionar a foto.';

  @override
  String get camera_frameMeal => 'Encaixe a refeição toda na moldura.';

  @override
  String get camera_frameLabel =>
      'Encaixe a lista completa de ingredientes na moldura.';

  @override
  String get camera_capture => 'Tire uma foto';

  @override
  String get camera_angle =>
      'Fotografe toda a placa de cima em um ângulo em boa luz.';

  @override
  String get camera_center =>
      'Centrar a lista de ingredientes e manter todo o texto em foco.';

  @override
  String get camera_switch => 'Trocar câmara';

  @override
  String get camera_quotaLoading => 'Verificando o limite diário...';

  @override
  String get camera_quick => 'Análise rápida';

  @override
  String get camera_meal => 'Calorias';

  @override
  String get camera_label => 'Ingredientes';

  @override
  String get camera_question => 'Quantas calorias tem?';

  @override
  String get camera_selectLabel => 'Selecionar foto do rótulo';

  @override
  String get camera_nutrients =>
      'Fotografe o prato inteiro para estimar calorias, proteínas, gorduras e hidratos de carbono.';

  @override
  String get camera_clearLabel =>
      'Escolha uma imagem clara de toda a lista de ingredientes.';

  @override
  String get camera_selectPhoto => 'Escolher foto';

  @override
  String get camera_takeMeal => 'Fotografar refeição';

  @override
  String get camera_mealCost =>
      'Se a refeição for reconhecida, será descontada uma análise.';

  @override
  String get camera_cardRule =>
      'Só é possível criar cartas para duelos a partir de fotos.';

  @override
  String get meal_breakfast => 'Pequeno-almoço';

  @override
  String get meal_lunch => 'Almoço';

  @override
  String get meal_dinner => 'Jantar';

  @override
  String get meal_snack => 'Lanche';

  @override
  String get meal_energy => 'Calorias';

  @override
  String get meal_carbs => 'Hidratos de carbono';

  @override
  String get meal_fat => 'Gorduras';

  @override
  String get meal_protein => 'Proteínas';

  @override
  String get meal_grams => 'g';

  @override
  String get meal_kcal => 'kcal';

  @override
  String get meal_unchanged => 'Mais ou menos o mesmo que a refeição original';

  @override
  String meal_more(Object amount) {
    return '$amount a mais que na refeição original';
  }

  @override
  String meal_less(Object amount) {
    return '$amount a menos que na refeição original';
  }

  @override
  String get meal_recheck => 'Verifique os tamanhos de alimentos e porções.';

  @override
  String meal_tip(Object food, Object nutrient) {
    return 'Para ajustar o valor de $nutrient, comece pela fonte principal, $food.';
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
  String get meal_editTime => 'Alterar horário';

  @override
  String get meal_future => 'O tempo de refeições não pode ser no futuro.';

  @override
  String get meal_timeAuto =>
      'Mudando o tempo atualiza o tipo de refeição. Você ainda pode selecioná- lo manualmente.';

  @override
  String get meal_time => 'Hora da refeição';

  @override
  String get meal_prev => 'Dia anterior';

  @override
  String get meal_next => 'Dia seguinte';

  @override
  String meal_today(Object count) {
    return 'Hoje · Refeições registadas: $count';
  }

  @override
  String meal_day(Object count) {
    return 'Consumo diário · Refeições: $count';
  }

  @override
  String meal_estimate(Object value) {
    return '≈ $value kcal';
  }

  @override
  String meal_range(Object range) {
    return 'Intervalo estimado: $range kcal';
  }

  @override
  String get meal_selectionTime =>
      'Hora da foto indisponível. Usando o tempo de seleção.';

  @override
  String get meal_photoTime => 'Usando o tempo que a foto foi tirada.';

  @override
  String get meal_badPhoto =>
      'Não foi possível ler a foto. Selecione uma imagem JPEG ou PNG.';

  @override
  String get meal_noFood =>
      'Nenhuma comida detectada. Tente uma foto mais clara da refeição.';

  @override
  String get meal_quota =>
      'Limite diário atingido. Tente amanhã ou resgate pontos para mais análises.';

  @override
  String get meal_invalid => 'Tente tirar uma foto de outro ângulo.';

  @override
  String get meal_failed =>
      'Estimativa não disponível. Verifique sua conexão e tente novamente.';

  @override
  String get meal_confirm => 'Confirmar foto da refeição';

  @override
  String get meal_title => 'Estimativa de calorias';

  @override
  String get meal_review => 'Estimar as calorias desta refeição';

  @override
  String get meal_uploadNotice =>
      'Após a confirmação, a fotografia da refeição e os dados de saúde que autorizou partilhar serão enviados ao Qwen. O nosso servidor guarda a estimativa, mas não a fotografia. Evite imagens com dados pessoais.';

  @override
  String get meal_cost =>
      'Se a refeição for reconhecida, será descontada uma análise.';

  @override
  String get meal_busy => 'A identificar alimentos…';

  @override
  String get meal_send => 'Enviar e estimar';

  @override
  String get meal_again => 'Estimar novamente';

  @override
  String get meal_reselect => 'Escolher outra foto';

  @override
  String get meal_weight => 'Quantidade consumida';

  @override
  String get meal_weightHint => '0.1–10000 g';

  @override
  String get meal_unsaved => 'Alterações não guardadas';

  @override
  String get meal_discard => 'Descartar alterações';

  @override
  String meal_saved(Object date, Object type) {
    return '✓ $date · $type';
  }

  @override
  String get meal_advice => 'Dicas de alimentação';

  @override
  String get meal_include => 'Incluir no total diário';

  @override
  String get meal_includeHint =>
      'Contar calorias e nutrientes usando porções atuais.';

  @override
  String get meal_excludeHint =>
      'Salve a estimativa sem adicioná-la aos totais.';

  @override
  String get meal_scale =>
      'Escalar os alimentos remanescentes de suas porções originais';

  @override
  String get meal_half => 'Meia porção';

  @override
  String get meal_one => 'Uma porção';

  @override
  String get meal_two => 'Dobro';

  @override
  String get meal_items => 'Detalhes dos alimentos';

  @override
  String get meal_edit => 'Toque em um alimento para editar o peso.';

  @override
  String get meal_autoSave =>
      'Toque num alimento para ajustar o peso. As alterações são guardadas automaticamente sem gastar outra análise.';

  @override
  String get meal_saveFailed =>
      'Não foi possível guardar. Toque para tentar novamente.';

  @override
  String get meal_restore => 'Restaurar refeição original';

  @override
  String get meal_editWeight => 'Editar peso';

  @override
  String meal_removed(Object food) {
    return 'Removido $food';
  }

  @override
  String get meal_disclaimer =>
      'Fotos não podem mostrar porções exatas, óleo ou molhos. Calorias e nutrientes são estimativas, não conselhos médicos.';

  @override
  String get meal_back => 'Voltar ao histórico';

  @override
  String get meal_new => 'Outra refeição';

  @override
  String get history_today => 'Hoje';

  @override
  String get history_daily => 'Por dia';

  @override
  String get history_recent => 'Recentes';

  @override
  String get history_excluded => 'Excluído da ingestão';

  @override
  String history_counted(Object value) {
    return '✓ ≈ $value kcal';
  }

  @override
  String history_moved(Object date) {
    return 'Transferido para $date';
  }

  @override
  String get history_emptyDay => 'Nenhum registo correspondente para este dia';

  @override
  String get duel_alreadyMinted => 'Esta análise já tem um cartão.';

  @override
  String get duel_unverifiedError =>
      'Os cartões dos itens manuais não podem ser listados.';

  @override
  String get duel_full =>
      'Sem slots livres. Retire uma carta ou resgate pontos para um slot.';

  @override
  String get duel_alreadyListed => 'Este cartão já está no mercado.';

  @override
  String get duel_usedError => 'Este cartão já lutou.';

  @override
  String get duel_defendedError =>
      'Este cartão já foi contestado e não pode ser listado novamente.';

  @override
  String get duel_limit =>
      'Não há mais duelos hoje. Tente amanhã ou troque pontos.';

  @override
  String get duel_own => 'Você não pode desafiar o seu próprio cartão.';

  @override
  String get duel_insufficient => 'Pontos insuficientes';

  @override
  String get duel_maxError => 'Nível máximo atingido.';

  @override
  String get duel_closed => 'A listagem foi fechada, tente outra carta.';

  @override
  String get duel_missing =>
      'Não existem ingredientes disponíveis para este cartão.';

  @override
  String get duel_points => 'Pontos de detetive';

  @override
  String duel_record(Object draws, Object losses, Object wins) {
    return 'Vitória $wins · Derrota $losses · Empate $draws';
  }

  @override
  String get duel_redeem => 'Resgatar';

  @override
  String get duel_analyses => 'Análises hoje';

  @override
  String get duel_today => 'Duelos hoje';

  @override
  String get duel_slots => 'Vagas';

  @override
  String get duel_cards => 'Minhas cartas';

  @override
  String get duel_market => 'Mercado';

  @override
  String get duel_reports => 'Resultados';

  @override
  String get duel_empty => 'Nenhuma carta';

  @override
  String get duel_emptyHint =>
      'Selecionar foto do rótulo › Iniciar análise › Criar carta';

  @override
  String get duel_listed => 'No mercado';

  @override
  String get duel_unverified => 'Só coleção';

  @override
  String get duel_challenged => 'Já desafiado';

  @override
  String get duel_list => 'Publicar';

  @override
  String get duel_listings => 'Minhas ofertas';

  @override
  String get duel_keep => 'Um defensor vencedor permanece no mercado.';

  @override
  String get duel_flipHint =>
      'Só o verso das cartas fica visível até a revelação.';

  @override
  String get duel_marketEmpty => 'Sem cartas disponíveis';

  @override
  String get duel_wait =>
      'Liste um cartão e espere outros detetives para desafiá-lo.';

  @override
  String duel_challenges(Object count) {
    return 'Desafios: $count';
  }

  @override
  String duel_counts(Object additives, Object ingredients) {
    return 'Ingredientes $ingredients · Aditivos $additives';
  }

  @override
  String get duel_yours => 'A sua listagem';

  @override
  String get duel_withdraw => 'Retirar';

  @override
  String get duel_challenge => 'Desafiar';

  @override
  String get duel_noResults => 'Nenhum resultado';

  @override
  String get duel_start =>
      'Escolha um cartão do mercado, compare saúde ou dano e inverta para ver o resultado.';

  @override
  String get duel_drawShort => 'Empate';

  @override
  String get duel_win => 'Vitória';

  @override
  String get duel_loss => 'Derrota';

  @override
  String get duel_attacked => 'Ataquei';

  @override
  String get duel_defended => 'Defendi';

  @override
  String get duel_health => 'Saúde';

  @override
  String get duel_harm => 'Dano';

  @override
  String duel_earned(Object points) {
    return '+$points pontos';
  }

  @override
  String get duel_listQuestion => 'Publicar no mercado?';

  @override
  String duel_listConfirm(Object card) {
    return 'Publicar $card mostrando apenas o verso. A carta fica se vencer e sai se perder ou empatar. Máximo de 3 desafios.';
  }

  @override
  String get duel_publish => 'Publicar';

  @override
  String get duel_waiting => 'Listado e à espera de um desafio.';

  @override
  String get duel_listFailed =>
      'Não foi possível listar a carta. Tente novamente.';

  @override
  String get duel_withdrawn => 'A listagem foi retirada.';

  @override
  String get duel_withdrawFailed =>
      'Não foi possível retirar o cartão. Tente novamente.';

  @override
  String get duel_noVerified =>
      'Nenhuma carta verificada disponível para jogar.';

  @override
  String get duel_failed => 'O desafio falhou.';

  @override
  String get duel_flip => 'Duelo de cartas';

  @override
  String get duel_opponent => 'Oponente';

  @override
  String get duel_select => 'Escolha sua carta';

  @override
  String get duel_dimension => 'Escolha o critério';

  @override
  String get duel_healthMode => 'Saúde';

  @override
  String get duel_harmMode => 'Dano';

  @override
  String get duel_higherHealth => 'Vence a maior pontuação de saúde';

  @override
  String get duel_higherHarm => 'Vence o maior dano';

  @override
  String get duel_mine => 'Meu valor';

  @override
  String get duel_play => 'Virar cartas · 1 duelo';

  @override
  String get duel_rules =>
      'A carta adversária fica oculta até o servidor determinar o resultado. Cada carta pode atacar uma vez. Se vencer na defesa, continua no mercado.';

  @override
  String get duel_draw => 'Empate';

  @override
  String get duel_attackWin => 'Desafio vencido';

  @override
  String get duel_defenseWin => 'Defesa bem-sucedida';

  @override
  String get duel_attackLoss => 'Desafio perdido';

  @override
  String get duel_defenseLoss => 'Defesa perdida';

  @override
  String get duel_youAttack => 'O teu ataque';

  @override
  String get duel_theyAttack => 'O ataque deles';

  @override
  String get duel_youDefend => 'A sua defesa.';

  @override
  String get duel_theyDefend => 'A defesa deles';

  @override
  String get duel_fixed =>
      'As pontuações são corrigidas quando as cartas são criadas. O servidor decide o resultado.';

  @override
  String duel_redeemTitle(Object item) {
    return 'Resgatar $item?';
  }

  @override
  String duel_price(Object cost) {
    return '$cost pontos';
  }

  @override
  String get duel_accept => 'Confirmar troca';

  @override
  String duel_redeemed(Object item) {
    return 'Resgate concluído · $item';
  }

  @override
  String get duel_redeemFailed => 'A troca falhou. Tente novamente.';

  @override
  String get duel_earnMore => 'Vença mais duelos para ganhar pontos.';

  @override
  String get duel_expires =>
      'Ganhe pontos em duelos. Os extras resgatados expiram no fim do dia.';

  @override
  String get duel_max => 'Máximo';

  @override
  String get duel_pending => 'A resgatar…';

  @override
  String get duel_ingredientCount => 'Ingredientes';

  @override
  String get duel_additives => 'Aditivos';

  @override
  String get duel_highRisk => 'Alto risco';

  @override
  String get duel_caution => 'Atenção';

  @override
  String get duel_verification => 'Verificação';

  @override
  String get duel_verified => 'Verificada';

  @override
  String get duel_collection => 'Só coleção';

  @override
  String get duel_attack => 'Ataque';

  @override
  String get duel_used => 'Usada';

  @override
  String get duel_available => '1 uso';

  @override
  String get duel_defense => 'Defesa';

  @override
  String get duel_canList => 'Pode ser listado uma vez';

  @override
  String get duel_ingredients => 'Lista completa de ingredientes';

  @override
  String duel_frozen(Object version) {
    return 'As pontuações dos cartões são fixadas na criação (versão $version). As novas regras não alterarão esta carta.';
  }

  @override
  String get duel_legendary => 'Lendária';

  @override
  String get duel_epic => 'Épica';

  @override
  String get duel_rare => 'Rara';

  @override
  String get duel_common => 'Comum';

  @override
  String get duel_detective => 'Detetive';

  @override
  String get duel_reset => 'Reinicia amanhã';

  @override
  String get duel_simple => 'Poucos ingredientes';

  @override
  String get duel_clean => 'Nenhum risco evidente';

  @override
  String get duel_reveal => 'Flip para revelar as pontuações.';

  @override
  String get duel_created => 'Adicionada à coleção · Duelos › Minhas cartas';

  @override
  String get duel_manual =>
      'Use uma foto em vez de entrada manual para criar um cartão.';

  @override
  String get duel_noData =>
      'Não existem ingredientes disponíveis para esta análise.';

  @override
  String get duel_mintFailed =>
      'Não foi possível criar a carta. Tente novamente.';

  @override
  String get duel_manualHint =>
      'Os itens manuais não podem tornar-se cartões. Analise uma foto e crie uma carta na parte inferior dos resultados.';

  @override
  String get duel_added => 'Adicionada à coleção';

  @override
  String get duel_create => 'Transformar esta análise em carta';

  @override
  String get duel_listHint => 'Duelos › Minhas cartas › Publicar';

  @override
  String get duel_canTrade => 'Duelos › Publicar';

  @override
  String get duel_cardHint =>
      'O cartão mantém esta pontuação. Apenas as pistas nas suas costas são visíveis no mercado.';

  @override
  String get duel_mint => 'Criar carta';

  @override
  String get auth_invalid => 'E-mail ou palavra-passe incorretos.';

  @override
  String get auth_registered => 'O e- mail já está registado.';

  @override
  String get auth_unavailable =>
      'Serviço indisponível. Tente novamente mais tarde.';

  @override
  String get profile_version => 'Versão actual';

  @override
  String get profile_update => 'Verificar as actualizações';

  @override
  String get profile_appStore => 'Atualizar o aplicação da App Store.';

  @override
  String get profile_upToDate => 'Seu aplicação está atualizado.';

  @override
  String get profile_checking => 'A verificar as actualizações...';

  @override
  String get update_downloadError => 'A transferência falhou';

  @override
  String get update_browser =>
      'Abra a página de download no seu navegador em vez disso.';

  @override
  String get update_retry =>
      'A transferência falhou. Verifique a sua ligação e tente novamente.';

  @override
  String get update_open => 'Abrir página de download';

  @override
  String get update_permission => 'Autorização de instalação necessária';

  @override
  String get update_installHelp =>
      'Permitir que este aplicação para instalar atualizações em configurações do sistema e tentar novamente.';

  @override
  String get update_busy => 'A transferir a actualização';

  @override
  String get update_available => 'Atualizar disponível';

  @override
  String get update_changes =>
      'Esta atualização inclui melhorias e correções de erros.';

  @override
  String get update_distributor =>
      'Esta atualização do Pgyer substitui a versão atual e mantém seu histórico de análise.';

  @override
  String get update_now => 'Atualizar agora';

  @override
  String get permission_camera => 'Acesso necessário à câmara';

  @override
  String get permission_photos => 'O acesso à fotografia é necessário';

  @override
  String get permission_cameraPurpose =>
      'Use a câmara para fotografar refeições ou listas de ingredientes para análise.';

  @override
  String get permission_photosPurpose =>
      'Selecione fotografias de refeições ou listas de ingredientes para análise.';

  @override
  String get permission_hint =>
      'Permitir o acesso para este aplicação em suas configurações do dispositivo, em seguida, retornar e tentar novamente.';

  @override
  String get permission_closeApp => 'Fechar aplicação';
}
