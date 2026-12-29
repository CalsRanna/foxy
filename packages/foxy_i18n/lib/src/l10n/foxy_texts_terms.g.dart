// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
part of 'foxy_texts.dart';

class FoxyTerms<R> {
  final _Emit<R> _emit;
  const FoxyTerms._(this._emit);
  ActivityTerms<R> get activity => ActivityTerms._(_emit);
  AssetsTerms<R> get assets => AssetsTerms._(_emit);
  AssistantTerms<R> get assistant => AssistantTerms._(_emit);
  CommonTerms<R> get common => CommonTerms._(_emit);
  ErrorsTerms<R> get errors => ErrorsTerms._(_emit);
  FeedbackTerms<R> get feedback => FeedbackTerms._(_emit);
  HelpTerms<R> get help => HelpTerms._(_emit);
  IntegrityTerms<R> get integrity => IntegrityTerms._(_emit);
  LanguageTerms<R> get language => LanguageTerms._(_emit);
  ModulesTerms<R> get modules => ModulesTerms._(_emit);
  NavigationTerms<R> get navigation => NavigationTerms._(_emit);
  SharedTerms<R> get shared => SharedTerms._(_emit);
  ShellTerms<R> get shell => ShellTerms._(_emit);
  SyncTerms<R> get sync => SyncTerms._(_emit);
  TabsTerms<R> get tabs => TabsTerms._(_emit);
}

extension type ActivityTerms<R>._(_Emit<R> _emit) {
  ActivityActivityLogDetailTerms<R> get activityLogDetail => ActivityActivityLogDetailTerms._(_emit);
  ActivityActivityLogPresentationTerms<R> get activityLogPresentation => ActivityActivityLogPresentationTerms._(_emit);
  ActivityActivitySqlExportDialogTerms<R> get activitySqlExportDialog => ActivityActivitySqlExportDialogTerms._(_emit);
  ActivityActivitySqlExporterTerms<R> get activitySqlExporter => ActivityActivitySqlExporterTerms._(_emit);
  ActivityRollbackActivityLogUseCaseTerms<R> get rollbackActivityLogUseCase => ActivityRollbackActivityLogUseCaseTerms._(_emit);
}

extension type ActivityActivityLogDetailTerms<R>._(_Emit<R> _emit) {
  R get after => _emit(_Id.activityActivityLogDetailAfter);
  R get before => _emit(_Id.activityActivityLogDetailBefore);
  R get buildEmptyChangesBody => _emit(_Id.activityActivityLogDetailBuildEmptyChangesBody);
  R get confirmUndo => _emit(_Id.activityActivityLogDetailConfirmUndo);
  R get copySource => _emit(_Id.activityActivityLogDetailCopySource);
  R get deleted => _emit(_Id.activityActivityLogDetailDeleted);
  R get discrepanciesNotAvailable => _emit(_Id.activityActivityLogDetailDiscrepanciesNotAvailable);
  R expandLineUnchanged(String count) => _emit(_Id.activityActivityLogDetailExpandLineUnchanged, [count]);
  R get exportSql => _emit(_Id.activityActivityLogDetailExportSql);
  R get field => _emit(_Id.activityActivityLogDetailField);
  R fields(String fieldCount) => _emit(_Id.activityActivityLogDetailFields, [fieldCount]);
  R impactLog(String value) => _emit(_Id.activityActivityLogDetailImpactLog, [value]);
  R get noChangeAtThisTime => _emit(_Id.activityActivityLogDetailNoChangeAtThisTime);
  R get primaryKeyChanged => _emit(_Id.activityActivityLogDetailPrimaryKeyChanged);
  R rollbackDescription(String label) => _emit(_Id.activityActivityLogDetailRollbackDescription, [label]);
  R get sourceWorldBankUnknown => _emit(_Id.activityActivityLogDetailSourceWorldBankUnknown);
  R get theChangeWasCancelled => _emit(_Id.activityActivityLogDetailTheChangeWasCancelled);
  R get thisDynamicDoesNotRecordThe => _emit(_Id.activityActivityLogDetailThisDynamicDoesNotRecordThe);
  R get undo => _emit(_Id.activityActivityLogDetailUndo);
  R get undoChange => _emit(_Id.activityActivityLogDetailUndoChange);
  R get undoing => _emit(_Id.activityActivityLogDetailUndoing);
  R undoingFailed(FoxyMessage reason) => _emit(_Id.activityActivityLogDetailUndoingFailed, [reason]);
  R get untitledRecord => _emit(_Id.activityActivityLogDetailUntitledRecord);
}

extension type ActivityActivityLogPresentationTerms<R>._(_Emit<R> _emit) {
  R dAgo(String inDays) => _emit(_Id.activityActivityLogPresentationDAgo, [inDays]);
  R get emptyString => _emit(_Id.activityActivityLogPresentationEmptyString);
  R hAgo(String inHours) => _emit(_Id.activityActivityLogPresentationHAgo, [inHours]);
  R get justNow => _emit(_Id.activityActivityLogPresentationJustNow);
  R minAgo(String inMinutes) => _emit(_Id.activityActivityLogPresentationMinAgo, [inMinutes]);
}

extension type ActivityActivitySqlExportDialogTerms<R>._(_Emit<R> _emit) {
  R buildNoticeSection({required String skippedCount, required String statementCount}) => _emit(_Id.activityActivitySqlExportDialogBuildNoticeSection, [skippedCount, statementCount]);
  R buildNoticeSection2(String skippedCount) => _emit(_Id.activityActivitySqlExportDialogBuildNoticeSection2, [skippedCount]);
  R get buildOptionBarLabel => _emit(_Id.activityActivitySqlExportDialogBuildOptionBarLabel);
  R get buildOptionBarLabel2 => _emit(_Id.activityActivitySqlExportDialogBuildOptionBarLabel2);
  R get buildPreviewPanelChild => _emit(_Id.activityActivitySqlExportDialogBuildPreviewPanelChild);
  R get buildPreviewPanelChild2 => _emit(_Id.activityActivitySqlExportDialogBuildPreviewPanelChild2);
  R get buildPreviewPanelChild3 => _emit(_Id.activityActivitySqlExportDialogBuildPreviewPanelChild3);
  R get buildPreviewPanelChild4 => _emit(_Id.activityActivitySqlExportDialogBuildPreviewPanelChild4);
  R get copySql => _emit(_Id.activityActivitySqlExportDialogCopySql);
  R get copyedSqlToClipboard => _emit(_Id.activityActivitySqlExportDialogCopyedSqlToClipboard);
  R exportContainsWarning(String value) => _emit(_Id.activityActivitySqlExportDialogExportContainsWarning, [value]);
  R get exportSql => _emit(_Id.activityActivitySqlExportDialogExportSql);
  R failedToGenerateSql(FoxyMessage reason) => _emit(_Id.activityActivitySqlExportDialogFailedToGenerateSql, [reason]);
  R get generatingSql => _emit(_Id.activityActivitySqlExportDialogGeneratingSql);
  R get saveAs => _emit(_Id.activityActivitySqlExportDialogSaveAs);
  R get sqlFileSaved => _emit(_Id.activityActivitySqlExportDialogSqlFileSaved);
  R get sqlScript => _emit(_Id.activityActivitySqlExportDialogSqlScript);
  R get thereIsCurrentlyNoSqlStatement => _emit(_Id.activityActivitySqlExportDialogThereIsCurrentlyNoSqlStatement);
}

extension type ActivityActivitySqlExporterTerms<R>._(_Emit<R> _emit) {
  R export({required String keyDesc, required String table}) => _emit(_Id.activityActivitySqlExporterExport, [keyDesc, table]);
  R noDetails({required String id, required String name}) => _emit(_Id.activityActivitySqlExporterNoDetails, [id, name]);
}

extension type ActivityRollbackActivityLogUseCaseTerms<R>._(_Emit<R> _emit) {
  R undo(String suffix) => _emit(_Id.activityRollbackActivityLogUseCaseUndo, [suffix]);
}

extension type AssetsTerms<R>._(_Emit<R> _emit) {
  R diagnostic(String detail) => _emit(_Id.assetsDiagnostic, [detail]);
  R emptyData(String clientDir) => _emit(_Id.assetsEmptyData, [clientDir]);
  R emptyFile(String path) => _emit(_Id.assetsEmptyFile, [path]);
  R get extracting => _emit(_Id.assetsExtracting);
  R missingData(String clientDir) => _emit(_Id.assetsMissingData, [clientDir]);
  R noArchives(String path) => _emit(_Id.assetsNoArchives, [path]);
  R noLocaleArchives({required String clientDir, required String folders}) => _emit(_Id.assetsNoLocaleArchives, [clientDir, folders]);
  R get omitted => _emit(_Id.assetsOmitted);
  R get packing => _emit(_Id.assetsPacking);
  R scanning(String locale) => _emit(_Id.assetsScanning, [locale]);
  R unreadableData({required String clientDir, required String error}) => _emit(_Id.assetsUnreadableData, [clientDir, error]);
  R workerFailed(String error) => _emit(_Id.assetsWorkerFailed, [error]);
}

extension type AssistantTerms<R>._(_Emit<R> _emit) {
  AssistantAgentTerms<R> get agent => AssistantAgentTerms._(_emit);
  AssistantAgentComposerTerms<R> get agentComposer => AssistantAgentComposerTerms._(_emit);
  AssistantAgentMessageWidgetsTerms<R> get agentMessageWidgets => AssistantAgentMessageWidgetsTerms._(_emit);
  AssistantAgentProviderDialogTerms<R> get agentProviderDialog => AssistantAgentProviderDialogTerms._(_emit);
}

extension type AssistantAgentTerms<R>._(_Emit<R> _emit) {
  R areYouSureYouWantTo(String title) => _emit(_Id.assistantAgentAreYouSureYouWantTo, [title]);
  R get buildEmptyStateChild => _emit(_Id.assistantAgentBuildEmptyStateChild);
  R buildEmptyStateChild2(String label) => _emit(_Id.assistantAgentBuildEmptyStateChild2, [label]);
  R call({required String arguments, required String name}) => _emit(_Id.assistantAgentCall, [arguments, name]);
  R get configureAiModel => _emit(_Id.assistantAgentConfigureAiModel);
  R get conversation => _emit(_Id.assistantAgentConversation);
  R get deleteChat => _emit(_Id.assistantAgentDeleteChat);
  R failedToDeleteSession(FoxyMessage reason) => _emit(_Id.assistantAgentFailedToDeleteSession, [reason]);
  R foxyRunDiagnostic(String text) => _emit(_Id.assistantAgentFoxyRunDiagnostic, [text]);
  R get generating => _emit(_Id.assistantAgentGenerating);
  R handleMarkdownLinkTap(String label) => _emit(_Id.assistantAgentHandleMarkdownLinkTap, [label]);
  R get newChat => _emit(_Id.assistantAgentNewChat);
  R get noCallResultsRecorded => _emit(_Id.assistantAgentNoCallResultsRecorded);
  R get noPreviousChats => _emit(_Id.assistantAgentNoPreviousChats);
  R get noReply => _emit(_Id.assistantAgentNoReply);
  R get noReturnContent => _emit(_Id.assistantAgentNoReturnContent);
  R openLinkFailed(String uri) => _emit(_Id.assistantAgentOpenLinkFailed, [uri]);
  R roundNotCompleted(FoxyMessage reason) => _emit(_Id.assistantAgentRoundNotCompleted, [reason]);
  R get scrollToBottom => _emit(_Id.assistantAgentScrollToBottom);
  R secondFailure(String failureCount) => _emit(_Id.assistantAgentSecondFailure, [failureCount]);
  R get thinking => _emit(_Id.assistantAgentThinking);
  R get thinking2 => _emit(_Id.assistantAgentThinking2);
  R thinkingMin(String minutes) => _emit(_Id.assistantAgentThinkingMin, [minutes]);
  R thinkingMinSec({required String minutes, required String remainder}) => _emit(_Id.assistantAgentThinkingMinSec, [minutes, remainder]);
  R thinkingSeconds(String seconds) => _emit(_Id.assistantAgentThinkingSeconds, [seconds]);
  R toolsCallNumbers({required String callCount, required String failureSummary}) => _emit(_Id.assistantAgentToolsCallNumbers, [callCount, failureSummary]);
  R get toolsUnderImplementation => _emit(_Id.assistantAgentToolsUnderImplementation);
  R get whatWouldYouLikeToKnow => _emit(_Id.assistantAgentWhatWouldYouLikeToKnow);
}

extension type AssistantAgentComposerTerms<R>._(_Emit<R> _emit) {
  R aroundPlusYourQuestions(String displayLabel) => _emit(_Id.assistantAgentComposerAroundPlusYourQuestions, [displayLabel]);
  R get buildFooterMeta => _emit(_Id.assistantAgentComposerBuildFooterMeta);
  R get clearTheContextOfTheRecord => _emit(_Id.assistantAgentComposerClearTheContextOfTheRecord);
  R get clickOnTheRightButtonTo => _emit(_Id.assistantAgentComposerClickOnTheRightButtonTo);
  R get configureTheAiModelInThe => _emit(_Id.assistantAgentComposerConfigureTheAiModelInThe);
  R get currentRecord => _emit(_Id.assistantAgentComposerCurrentRecord);
  R get generatingAResponseCanContinueAsking => _emit(_Id.assistantAgentComposerGeneratingAResponseCanContinueAsking);
  R get loadingModelConfiguration => _emit(_Id.assistantAgentComposerLoadingModelConfiguration);
  R get loadingModelConfiguration2 => _emit(_Id.assistantAgentComposerLoadingModelConfiguration2);
  R get modelServerNotConfigured => _emit(_Id.assistantAgentComposerModelServerNotConfigured);
  R get questionsToScholarsForExampleAbout => _emit(_Id.assistantAgentComposerQuestionsToScholarsForExampleAbout);
  R get sendEnter => _emit(_Id.assistantAgentComposerSendEnter);
  R get stop => _emit(_Id.assistantAgentComposerStop);
}

extension type AssistantAgentMessageWidgetsTerms<R>._(_Emit<R> _emit) {
  R get copyResponse => _emit(_Id.assistantAgentMessageWidgetsCopyResponse);
  R get failedToCopyReply => _emit(_Id.assistantAgentMessageWidgetsFailedToCopyReply);
}

extension type AssistantAgentProviderDialogTerms<R>._(_Emit<R> _emit) {
  AssistantAgentProviderDialogFieldsTerms<R> get fields => AssistantAgentProviderDialogFieldsTerms._(_emit);
  R get forExampleGpt4O => _emit(_Id.assistantAgentProviderDialogForExampleGpt4O);
  R get localServiceCanBeLeftEmpty => _emit(_Id.assistantAgentProviderDialogLocalServiceCanBeLeftEmpty);
  R get modelProvider => _emit(_Id.assistantAgentProviderDialogModelProvider);
  R get submit => _emit(_Id.assistantAgentProviderDialogSubmit);
  R get submit2 => _emit(_Id.assistantAgentProviderDialogSubmit2);
  R get summaryOfRequestsForReasoningModels => _emit(_Id.assistantAgentProviderDialogSummaryOfRequestsForReasoningModels);
  R useAnyResponsesCompatibleProviderRequests(String baseUrl) => _emit(_Id.assistantAgentProviderDialogUseAnyResponsesCompatibleProviderRequests, [baseUrl]);
}

extension type AssistantAgentProviderDialogFieldsTerms<R>._(_Emit<R> _emit) {
  R get modelName => _emit(_Id.assistantAgentProviderDialogFieldsModelName);
  R get reasoningSummary => _emit(_Id.assistantAgentProviderDialogFieldsReasoningSummary);
}

extension type CommonTerms<R>._(_Emit<R> _emit) {
  R get add => _emit(_Id.commonAdd);
  R get basicInfo => _emit(_Id.commonBasicInfo);
  R get cancel => _emit(_Id.commonCancel);
  R get cancelExport => _emit(_Id.commonCancelExport);
  R get cancelExtraction => _emit(_Id.commonCancelExtraction);
  R get cancelImport => _emit(_Id.commonCancelImport);
  R get canceling => _emit(_Id.commonCanceling);
  R get clear => _emit(_Id.commonClear);
  R get close => _emit(_Id.commonClose);
  R get confirm => _emit(_Id.commonConfirm);
  R get confirmCopy => _emit(_Id.commonConfirmCopy);
  R get confirmDeletion => _emit(_Id.commonConfirmDeletion);
  R get copied => _emit(_Id.commonCopied);
  R get copy => _emit(_Id.commonCopy);
  R get create => _emit(_Id.commonCreate);
  R get delete => _emit(_Id.commonDelete);
  R get edit => _emit(_Id.commonEdit);
  R get error => _emit(_Id.commonError);
  CommonFieldsTerms<R> get fields => CommonFieldsTerms._(_emit);
  R get listSeparator => _emit(_Id.commonListSeparator);
  R get loading => _emit(_Id.commonLoading);
  R get newRecord => _emit(_Id.commonNewRecord);
  R get noData => _emit(_Id.commonNoData);
  R get openSettings => _emit(_Id.commonOpenSettings);
  CommonPaginationTerms<R> get pagination => CommonPaginationTerms._(_emit);
  R get preparing => _emit(_Id.commonPreparing);
  R get reset => _emit(_Id.commonReset);
  R results(int count) => _emit(_Id.commonResults, [count]);
  R get save => _emit(_Id.commonSave);
  R get saveFirst => _emit(_Id.commonSaveFirst);
  R get saveSuccess => _emit(_Id.commonSaveSuccess);
  R get saving => _emit(_Id.commonSaving);
  R get search => _emit(_Id.commonSearch);
  R get select => _emit(_Id.commonSelect);
  R get selectAll => _emit(_Id.commonSelectAll);
  R get unknown => _emit(_Id.commonUnknown);
  R get unsaved => _emit(_Id.commonUnsaved);
  R get update => _emit(_Id.commonUpdate);
}

extension type CommonFieldsTerms<R>._(_Emit<R> _emit) {
  R get description => _emit(_Id.commonFieldsDescription);
  R get entry => _emit(_Id.commonFieldsEntry);
  R get name => _emit(_Id.commonFieldsName);
}

extension type CommonPaginationTerms<R>._(_Emit<R> _emit) {
  R get back => _emit(_Id.commonPaginationBack);
  R get forward => _emit(_Id.commonPaginationForward);
  R get jump => _emit(_Id.commonPaginationJump);
  R get next => _emit(_Id.commonPaginationNext);
  R get page => _emit(_Id.commonPaginationPage);
  R get previous => _emit(_Id.commonPaginationPrevious);
}

extension type ErrorsTerms<R>._(_Emit<R> _emit) {
  R get activityConflict => _emit(_Id.errorsActivityConflict);
  R get activityDatabase => _emit(_Id.errorsActivityDatabase);
  R get agentAuth => _emit(_Id.errorsAgentAuth);
  R get agentEndpoint => _emit(_Id.errorsAgentEndpoint);
  R get agentFailed => _emit(_Id.errorsAgentFailed);
  R get agentLimit => _emit(_Id.errorsAgentLimit);
  R agentRequest(int statusCode) => _emit(_Id.errorsAgentRequest, [statusCode]);
  R agentUnavailable(int statusCode) => _emit(_Id.errorsAgentUnavailable, [statusCode]);
  R get argument => _emit(_Id.errorsArgument);
  R get busy => _emit(_Id.errorsBusy);
  R get columnMissing => _emit(_Id.errorsColumnMissing);
  R get connectionLost => _emit(_Id.errorsConnectionLost);
  R get copyUnsupported => _emit(_Id.errorsCopyUnsupported);
  R createFailed(FoxyMessage reason) => _emit(_Id.errorsCreateFailed, [reason]);
  R get dbcInvalid => _emit(_Id.errorsDbcInvalid);
  R deleteFailed(FoxyMessage reason) => _emit(_Id.errorsDeleteFailed, [reason]);
  R detail(String value) => _emit(_Id.errorsDetail, [value]);
  R get disconnected => _emit(_Id.errorsDisconnected);
  R dungeonConflict(int templateId) => _emit(_Id.errorsDungeonConflict, [templateId]);
  R get duplicateKey => _emit(_Id.errorsDuplicateKey);
  R get encoding => _emit(_Id.errorsEncoding);
  R get file => _emit(_Id.errorsFile);
  R get format => _emit(_Id.errorsFormat);
  R formationConflict(int leaderGuid) => _emit(_Id.errorsFormationConflict, [leaderGuid]);
  R get invalidKey => _emit(_Id.errorsInvalidKey);
  R get linkMissing => _emit(_Id.errorsLinkMissing);
  R loadFailed(FoxyMessage reason) => _emit(_Id.errorsLoadFailed, [reason]);
  R get lockConflict => _emit(_Id.errorsLockConflict);
  R get lockTimeout => _emit(_Id.errorsLockTimeout);
  R get missingReference => _emit(_Id.errorsMissingReference);
  R get noIds => _emit(_Id.errorsNoIds);
  R get outOfRange => _emit(_Id.errorsOutOfRange);
  R get permission => _emit(_Id.errorsPermission);
  R get recordNotFound => _emit(_Id.errorsRecordNotFound);
  R get referenced => _emit(_Id.errorsReferenced);
  R refreshFailed(FoxyMessage reason) => _emit(_Id.errorsRefreshFailed, [reason]);
  R saveFailed(FoxyMessage reason) => _emit(_Id.errorsSaveFailed, [reason]);
  R get state => _emit(_Id.errorsState);
  R get tableMissing => _emit(_Id.errorsTableMissing);
  R get tooLong => _emit(_Id.errorsTooLong);
  R get updateCanceled => _emit(_Id.errorsUpdateCanceled);
  R get updateFile => _emit(_Id.errorsUpdateFile);
  R get updateManifest => _emit(_Id.errorsUpdateManifest);
  R get updateNetwork => _emit(_Id.errorsUpdateNetwork);
  R get updateVerification => _emit(_Id.errorsUpdateVerification);
  R get validation => _emit(_Id.errorsValidation);
}

extension type FeedbackTerms<R>._(_Emit<R> _emit) {
  R get appLabel => _emit(_Id.feedbackAppLabel);
  R get cancelButton => _emit(_Id.feedbackCancelButton);
  R get copiedToast => _emit(_Id.feedbackCopiedToast);
  R get copyButton => _emit(_Id.feedbackCopyButton);
  R copyFailed(String error) => _emit(_Id.feedbackCopyFailed, [error]);
  R get databaseLabel => _emit(_Id.feedbackDatabaseLabel);
  R get dbcTablesLabel => _emit(_Id.feedbackDbcTablesLabel);
  R get dialogTitle => _emit(_Id.feedbackDialogTitle);
  R get environmentHint => _emit(_Id.feedbackEnvironmentHint);
  R get environmentLoading => _emit(_Id.feedbackEnvironmentLoading);
  R get errorLogChecking => _emit(_Id.feedbackErrorLogChecking);
  R get errorLogEmpty => _emit(_Id.feedbackErrorLogEmpty);
  R errorLogIncluded(int count) => _emit(_Id.feedbackErrorLogIncluded, [count]);
  FeedbackFieldsTerms<R> get fields => FeedbackFieldsTerms._(_emit);
  R get fillTemplateButton => _emit(_Id.feedbackFillTemplateButton);
  R get localeTablesLabel => _emit(_Id.feedbackLocaleTablesLabel);
  R openFailed(String button) => _emit(_Id.feedbackOpenFailed, [button]);
  R openPageFailed(String error) => _emit(_Id.feedbackOpenPageFailed, [error]);
  FeedbackReportTerms<R> get report => FeedbackReportTerms._(_emit);
  R get submitButton => _emit(_Id.feedbackSubmitButton);
  R get systemLabel => _emit(_Id.feedbackSystemLabel);
  R get titleRequired => _emit(_Id.feedbackTitleRequired);
  R get unknownSystem => _emit(_Id.feedbackUnknownSystem);
  R get unknownVersion => _emit(_Id.feedbackUnknownVersion);
}

extension type FeedbackFieldsTerms<R>._(_Emit<R> _emit) {
  R get descriptionLabel => _emit(_Id.feedbackFieldsDescriptionLabel);
  R get environmentSection => _emit(_Id.feedbackFieldsEnvironmentSection);
  R get errorLogSection => _emit(_Id.feedbackFieldsErrorLogSection);
  R get kindLabel => _emit(_Id.feedbackFieldsKindLabel);
  R get serverOriginLabel => _emit(_Id.feedbackFieldsServerOriginLabel);
  R get titleLabel => _emit(_Id.feedbackFieldsTitleLabel);
}

extension type FeedbackReportTerms<R>._(_Emit<R> _emit) {
  R buildEnvironmentSection({required String appVersion, required String channel, required String databaseLabel, required String dbcStatusLabel, required String localeLabel, required String operatingSystem, required String reportText}) => _emit(_Id.feedbackReportBuildEnvironmentSection, [appVersion, channel, databaseLabel, dbcStatusLabel, localeLabel, operatingSystem, reportText]);
  R buildMarkdown(String log) => _emit(_Id.feedbackReportBuildMarkdown, [log]);
  R detailedDescription(String desc) => _emit(_Id.feedbackReportDetailedDescription, [desc]);
  R get empty => _emit(_Id.feedbackReportEmpty);
  R imported({required String imported, required String total}) => _emit(_Id.feedbackReportImported, [imported, total]);
  R typeOfFeedback(String label) => _emit(_Id.feedbackReportTypeOfFeedback, [label]);
}

extension type HelpTerms<R>._(_Emit<R> _emit) {
  R dependsOn(String value) => _emit(_Id.helpDependsOn, [value]);
  R kindOfBranchMeaning(String value) => _emit(_Id.helpKindOfBranchMeaning, [value]);
  R get negative => _emit(_Id.helpNegative);
  R references(String target) => _emit(_Id.helpReferences, [target]);
  R get specialValues => _emit(_Id.helpSpecialValues);
  R get theMeaningDependsOnOtherFields => _emit(_Id.helpTheMeaningDependsOnOtherFields);
  R get thisFieldIsUnusedInThis => _emit(_Id.helpThisFieldIsUnusedInThis);
}

extension type IntegrityTerms<R>._(_Emit<R> _emit) {
  IntegrityIntegrityCheckTerms<R> get integrityCheck => IntegrityIntegrityCheckTerms._(_emit);
  IntegrityIntegrityCheckDialogTerms<R> get integrityCheckDialog => IntegrityIntegrityCheckDialogTerms._(_emit);
  IntegrityIntegrityCycleCheckTerms<R> get integrityCycleCheck => IntegrityIntegrityCycleCheckTerms._(_emit);
  IntegrityIntegrityScanRulesTerms<R> get integrityScanRules => IntegrityIntegrityScanRulesTerms._(_emit);
  IntegrityScanTerms<R> get scan => IntegrityScanTerms._(_emit);
  IntegrityWhereUsedSheetTerms<R> get whereUsedSheet => IntegrityWhereUsedSheetTerms._(_emit);
}

extension type IntegrityIntegrityCheckTerms<R>._(_Emit<R> _emit) {
  R aWarning(String warningCount) => _emit(_Id.integrityIntegrityCheckAWarning, [warningCount]);
  R get askTheScholar => _emit(_Id.integrityIntegrityCheckAskTheScholar);
  R get askTheScholar2 => _emit(_Id.integrityIntegrityCheckAskTheScholar2);
  R get buildFiltersPlaceholder => _emit(_Id.integrityIntegrityCheckBuildFiltersPlaceholder);
  R buildSummaryBar({required String dBC, required String scannedRuleCount, required String scannedTableCount}) => _emit(_Id.integrityIntegrityCheckBuildSummaryBar, [dBC, scannedRuleCount, scannedTableCount]);
  R get copyReasonUnusual => _emit(_Id.integrityIntegrityCheckCopyReasonUnusual);
  R get detailsOfMedicalExaminationProblems => _emit(_Id.integrityIntegrityCheckDetailsOfMedicalExaminationProblems);
  R get emptyTableText => _emit(_Id.integrityIntegrityCheckEmptyTableText);
  R error(String errorCount) => _emit(_Id.integrityIntegrityCheckError, [errorCount]);
  R get goingToFixIt => _emit(_Id.integrityIntegrityCheckGoingToFixIt);
  R get integrityCheck => _emit(_Id.integrityIntegrityCheckIntegrityCheck);
  R get issue => _emit(_Id.integrityIntegrityCheckIssue);
  R get label0Errors => _emit(_Id.integrityIntegrityCheckLabel0Errors);
  R get label0Questions => _emit(_Id.integrityIntegrityCheckLabel0Questions);
  R get label0Warnings => _emit(_Id.integrityIntegrityCheckLabel0Warnings);
  R get lastScan => _emit(_Id.integrityIntegrityCheckLastScan);
  R get location => _emit(_Id.integrityIntegrityCheckLocation);
  R get noDataProblemsHaveBeenIdentified => _emit(_Id.integrityIntegrityCheckNoDataProblemsHaveBeenIdentified);
  R get noMatchesUnderCurrentFilterConditions => _emit(_Id.integrityIntegrityCheckNoMatchesUnderCurrentFilterConditions);
  R open(FoxyMessage title) => _emit(_Id.integrityIntegrityCheckOpen, [title]);
  R queryFailed(FoxyMessage reason) => _emit(_Id.integrityIntegrityCheckQueryFailed, [reason]);
  R get reason => _emit(_Id.integrityIntegrityCheckReason);
  R get recordKey => _emit(_Id.integrityIntegrityCheckRecordKey);
  R get rule => _emit(_Id.integrityIntegrityCheckRule);
  R get severity => _emit(_Id.integrityIntegrityCheckSeverity);
  R get showIssueDetailDialogChildren => _emit(_Id.integrityIntegrityCheckShowIssueDetailDialogChildren);
  R get startScan => _emit(_Id.integrityIntegrityCheckStartScan);
  R get table => _emit(_Id.integrityIntegrityCheckTable);
  R tableWithName({required FoxyMessage label, required String table}) => _emit(_Id.integrityIntegrityCheckTableWithName, [label, table]);
  R get theCauseOfTheAnomalyHas => _emit(_Id.integrityIntegrityCheckTheCauseOfTheAnomalyHas);
  R get viewDetails => _emit(_Id.integrityIntegrityCheckViewDetails);
}

extension type IntegrityIntegrityCheckDialogTerms<R>._(_Emit<R> _emit) {
  R get cancelScan => _emit(_Id.integrityIntegrityCheckDialogCancelScan);
  R completed0Rule0ProblemsDetected(String totalRuleCount) => _emit(_Id.integrityIntegrityCheckDialogCompleted0Rule0ProblemsDetected, [totalRuleCount]);
  R completedValueAWatchFoundIt({required String completedRules, required String errorCount, required String issuesFound, required String tablesScanned, required String totalRules, required String warningCount}) => _emit(_Id.integrityIntegrityCheckDialogCompletedValueAWatchFoundIt, [completedRules, errorCount, issuesFound, tablesScanned, totalRules, warningCount]);
  R get dataExaminationCompleted => _emit(_Id.integrityIntegrityCheckDialogDataExaminationCompleted);
  R get dataMedicalExaminationFailed => _emit(_Id.integrityIntegrityCheckDialogDataMedicalExaminationFailed);
  R formatSummary(String skipped) => _emit(_Id.integrityIntegrityCheckDialogFormatSummary, [skipped]);
  R formatSummary2({required String scannedRuleCount, required String scannedTableCount, required String skippedText}) => _emit(_Id.integrityIntegrityCheckDialogFormatSummary2, [scannedRuleCount, scannedTableCount, skippedText]);
  R formatSummary3({required String errorCount, required String scannedRuleCount, required String scannedTableCount, required String skippedText, required String warningCount}) => _emit(_Id.integrityIntegrityCheckDialogFormatSummary3, [errorCount, scannedRuleCount, scannedTableCount, skippedText, warningCount]);
  R get medicalCheckUpsAreCancelled => _emit(_Id.integrityIntegrityCheckDialogMedicalCheckUpsAreCancelled);
  R get preparingScan => _emit(_Id.integrityIntegrityCheckDialogPreparingScan);
  R get scanComplete => _emit(_Id.integrityIntegrityCheckDialogScanComplete);
  R scanning(String currentRuleLabel) => _emit(_Id.integrityIntegrityCheckDialogScanning, [currentRuleLabel]);
  R get scanning2 => _emit(_Id.integrityIntegrityCheckDialogScanning2);
  R skipDbcNotImported(String currentRuleLabel) => _emit(_Id.integrityIntegrityCheckDialogSkipDbcNotImported, [currentRuleLabel]);
  R get theDataCheckHasBeenCancelled => _emit(_Id.integrityIntegrityCheckDialogTheDataCheckHasBeenCancelled);
  R get unscanning => _emit(_Id.integrityIntegrityCheckDialogUnscanning);
}

extension type IntegrityIntegrityCycleCheckTerms<R>._(_Emit<R> _emit) {
  R generateNestingLoops(String entry) => _emit(_Id.integrityIntegrityCycleCheckGenerateNestingLoops, [entry]);
}

extension type IntegrityIntegrityScanRulesTerms<R>._(_Emit<R> _emit) {
  R quotedTemplatesDoesNotExist({required FoxyMessage sourceTableLabel, required String value}) => _emit(_Id.integrityIntegrityScanRulesQuotedTemplatesDoesNotExist, [sourceTableLabel, value]);
  R ruleCreatureConfigBrokenReasonBuilder({required FoxyMessage label, required String sourceColumn, required String targetTable, required String value}) => _emit(_Id.integrityIntegrityScanRulesRuleCreatureConfigBrokenReasonBuilder, [label, sourceColumn, targetTable, value]);
  R ruleEntranceReferenceBrokenReasonBuilder({required FoxyMessage fieldLabel, required String targetTable, required String value}) => _emit(_Id.integrityIntegrityScanRulesRuleEntranceReferenceBrokenReasonBuilder, [fieldLabel, targetTable, value]);
  R ruleItemNotSyncedDbcReason(String dbcFile) => _emit(_Id.integrityIntegrityScanRulesRuleItemNotSyncedDbcReason, [dbcFile]);
  R ruleLootGroupChanceExceededReason({required String formatted, required String group}) => _emit(_Id.integrityIntegrityScanRulesRuleLootGroupChanceExceededReason, [formatted, group]);
  R ruleLootItemMissingReasonBuilder({required String targetTable, required String value}) => _emit(_Id.integrityIntegrityScanRulesRuleLootItemMissingReasonBuilder, [targetTable, value]);
  R rulePoolEventBrokenReason(String node) => _emit(_Id.integrityIntegrityScanRulesRulePoolEventBrokenReason, [node]);
  R rulePoolEventBrokenReason2(String node) => _emit(_Id.integrityIntegrityScanRulesRulePoolEventBrokenReason2, [node]);
  R rulePoolEventBrokenReasonBuilder({required FoxyMessage fieldLabel, required FoxyMessage parent, required String toLowerCase, required String value}) => _emit(_Id.integrityIntegrityScanRulesRulePoolEventBrokenReasonBuilder, [fieldLabel, parent, toLowerCase, value]);
  R rulePoolEventBrokenReasonBuilder2({required FoxyMessage fieldLabel, required String sourceColumn, required String targetTable, required String value}) => _emit(_Id.integrityIntegrityScanRulesRulePoolEventBrokenReasonBuilder2, [fieldLabel, sourceColumn, targetTable, value]);
  R ruleQuestRelationMissingReasonBuilder({required FoxyMessage noun, required String targetTable, required String value}) => _emit(_Id.integrityIntegrityScanRulesRuleQuestRelationMissingReasonBuilder, [noun, targetTable, value]);
  R ruleReferenceLootBrokenReasonBuilder({required String targetTable, required String value}) => _emit(_Id.integrityIntegrityScanRulesRuleReferenceLootBrokenReasonBuilder, [targetTable, value]);
  R ruleSpawnReferenceBrokenReasonBuilder({required FoxyMessage targetTableLabel, required String value}) => _emit(_Id.integrityIntegrityScanRulesRuleSpawnReferenceBrokenReasonBuilder, [targetTableLabel, value]);
  R ruleSpawnReferenceBrokenReasonBuilder2({required String targetTable, required String value}) => _emit(_Id.integrityIntegrityScanRulesRuleSpawnReferenceBrokenReasonBuilder2, [targetTable, value]);
  R ruleSpawnReferenceBrokenReasonBuilder3(String value) => _emit(_Id.integrityIntegrityScanRulesRuleSpawnReferenceBrokenReasonBuilder3, [value]);
  R ruleSpawnReferenceBrokenReasonBuilder4({required FoxyMessage leader, required String value}) => _emit(_Id.integrityIntegrityScanRulesRuleSpawnReferenceBrokenReasonBuilder4, [leader, value]);
  R ruleSpawnReferenceBrokenReasonBuilder5({required String abs, required FoxyMessage targetTableLabel}) => _emit(_Id.integrityIntegrityScanRulesRuleSpawnReferenceBrokenReasonBuilder5, [abs, targetTableLabel]);
  R ruleVendorItemMissingReasonBuilder(String abs) => _emit(_Id.integrityIntegrityScanRulesRuleVendorItemMissingReasonBuilder, [abs]);
  R ruleVendorItemMissingReasonBuilder2({required String targetTable, required String value}) => _emit(_Id.integrityIntegrityScanRulesRuleVendorItemMissingReasonBuilder2, [targetTable, value]);
  R ruleWorldDbcReferenceMissingReasonBuilder({required FoxyMessage fieldLabel, required String targetFile, required String value}) => _emit(_Id.integrityIntegrityScanRulesRuleWorldDbcReferenceMissingReasonBuilder, [fieldLabel, targetFile, value]);
}

extension type IntegrityScanTerms<R>._(_Emit<R> _emit) {
  R get leader => _emit(_Id.integrityScanLeader);
  R get member => _emit(_Id.integrityScanMember);
  R skipped(int count) => _emit(_Id.integrityScanSkipped, [count]);
}

extension type IntegrityWhereUsedSheetTerms<R>._(_Emit<R> _emit) {
  R buildEmptyStateChildren(String scannedTableCount) => _emit(_Id.integrityWhereUsedSheetBuildEmptyStateChildren, [scannedTableCount]);
  R buildGroupCardChild({required String totalCount, required String value, required String valueOther}) => _emit(_Id.integrityWhereUsedSheetBuildGroupCardChild, [totalCount, value, valueOther]);
  R buildSkippedDbcNoticeChild({required String labels, required String suffix, required String value}) => _emit(_Id.integrityWhereUsedSheetBuildSkippedDbcNoticeChild, [labels, suffix, value]);
  R buildSummaryBar({required String failedTableCount, required String hitTableCount, required String totalHitCount}) => _emit(_Id.integrityWhereUsedSheetBuildSummaryBar, [failedTableCount, hitTableCount, totalHitCount]);
  R buildSummaryBar2({required String hitTableCount, required String totalHitCount}) => _emit(_Id.integrityWhereUsedSheetBuildSummaryBar2, [hitTableCount, totalHitCount]);
  R get checkingAssociationTableStructure => _emit(_Id.integrityWhereUsedSheetCheckingAssociationTableStructure);
  R get collapseAll => _emit(_Id.integrityWhereUsedSheetCollapseAll);
  R get expandAll => _emit(_Id.integrityWhereUsedSheetExpandAll);
  R fieldWithBranch({required FoxyMessage branch, required FoxyMessage field}) => _emit(_Id.integrityWhereUsedSheetFieldWithBranch, [branch, field]);
  R get noOtherTableCitingThisRecord => _emit(_Id.integrityWhereUsedSheetNoOtherTableCitingThisRecord);
  R previous({required String totalCount, required String value}) => _emit(_Id.integrityWhereUsedSheetPrevious, [totalCount, value]);
  R get query => _emit(_Id.integrityWhereUsedSheetQuery);
  R get queryAnomaly => _emit(_Id.integrityWhereUsedSheetQueryAnomaly);
  R get queryingReferences => _emit(_Id.integrityWhereUsedSheetQueryingReferences);
  R get quotedQueriesCouldNotBeCompleted => _emit(_Id.integrityWhereUsedSheetQuotedQueriesCouldNotBeCompleted);
  R quotingQueryFailed(FoxyMessage message) => _emit(_Id.integrityWhereUsedSheetQuotingQueryFailed, [message]);
  R get references => _emit(_Id.integrityWhereUsedSheetReferences);
  R rule(String totalCount) => _emit(_Id.integrityWhereUsedSheetRule, [totalCount]);
  R scannedTable({required String completedTables, required String currentTableLabel, required String totalTables}) => _emit(_Id.integrityWhereUsedSheetScannedTable, [completedTables, currentTableLabel, totalTables]);
  R get wait => _emit(_Id.integrityWhereUsedSheetWait);
}

extension type LanguageTerms<R>._(_Emit<R> _emit) {
  R get check => _emit(_Id.languageCheck);
  R get delete => _emit(_Id.languageDelete);
  R get deleteDescription => _emit(_Id.languageDeleteDescription);
  R get deleted => _emit(_Id.languageDeleted);
  R get description => _emit(_Id.languageDescription);
  R get exportPack => _emit(_Id.languageExportPack);
  R get exportTemplate => _emit(_Id.languageExportTemplate);
  R get exported => _emit(_Id.languageExported);
  R failed(FoxyMessage reason) => _emit(_Id.languageFailed, [reason]);
  R get install => _emit(_Id.languageInstall);
  R get invalid => _emit(_Id.languageInvalid);
  R get issues => _emit(_Id.languageIssues);
  R get manage => _emit(_Id.languageManage);
  R get missing => _emit(_Id.languageMissing);
  R get officialEn => _emit(_Id.languageOfficialEn);
  R get officialZh => _emit(_Id.languageOfficialZh);
  R pluralForms(String forms) => _emit(_Id.languagePluralForms, [forms]);
  R get pluralFormsTitle => _emit(_Id.languagePluralFormsTitle);
  R get replace => _emit(_Id.languageReplace);
  R report({required int current, required int invalid, required int total}) => _emit(_Id.languageReport, [current, invalid, total]);
  R get system => _emit(_Id.languageSystem);
  R get title => _emit(_Id.languageTitle);
}

extension type ModulesTerms<R>._(_Emit<R> _emit) {
  ModulesAchievementTerms<R> get achievement => ModulesAchievementTerms._(_emit);
  ModulesAreaTableTerms<R> get areaTable => ModulesAreaTableTerms._(_emit);
  ModulesAreaTriggerTerms<R> get areaTrigger => ModulesAreaTriggerTerms._(_emit);
  ModulesBroadcastTextTerms<R> get broadcastText => ModulesBroadcastTextTerms._(_emit);
  ModulesConditionTerms<R> get condition => ModulesConditionTerms._(_emit);
  ModulesCreatureTerms<R> get creature => ModulesCreatureTerms._(_emit);
  ModulesCreatureTemplateTerms<R> get creatureTemplate => ModulesCreatureTemplateTerms._(_emit);
  ModulesCreatureTextTerms<R> get creatureText => ModulesCreatureTextTerms._(_emit);
  ModulesCurrencyTypeTerms<R> get currencyType => ModulesCurrencyTypeTerms._(_emit);
  ModulesDbcFactionTerms<R> get dbcFaction => ModulesDbcFactionTerms._(_emit);
  ModulesDbcFactionTemplateTerms<R> get dbcFactionTemplate => ModulesDbcFactionTemplateTerms._(_emit);
  ModulesDisableTerms<R> get disable => ModulesDisableTerms._(_emit);
  ModulesDisenchantLootTemplateTerms<R> get disenchantLootTemplate => ModulesDisenchantLootTemplateTerms._(_emit);
  ModulesDungeonAccessTemplateTerms<R> get dungeonAccessTemplate => ModulesDungeonAccessTemplateTerms._(_emit);
  ModulesEmoteTextTerms<R> get emoteText => ModulesEmoteTextTerms._(_emit);
  ModulesFishingLootTemplateTerms<R> get fishingLootTemplate => ModulesFishingLootTemplateTerms._(_emit);
  ModulesGameEventTerms<R> get gameEvent => ModulesGameEventTerms._(_emit);
  ModulesGameObjectTerms<R> get gameObject => ModulesGameObjectTerms._(_emit);
  ModulesGameObjectTemplateTerms<R> get gameObjectTemplate => ModulesGameObjectTemplateTerms._(_emit);
  ModulesGameTeleTerms<R> get gameTele => ModulesGameTeleTerms._(_emit);
  ModulesGemPropertyTerms<R> get gemProperty => ModulesGemPropertyTerms._(_emit);
  ModulesGlyphPropertyTerms<R> get glyphProperty => ModulesGlyphPropertyTerms._(_emit);
  ModulesGossipMenuTerms<R> get gossipMenu => ModulesGossipMenuTerms._(_emit);
  ModulesGossipMenuOptionTerms<R> get gossipMenuOption => ModulesGossipMenuOptionTerms._(_emit);
  ModulesHolidayTerms<R> get holiday => ModulesHolidayTerms._(_emit);
  ModulesInstanceTemplateTerms<R> get instanceTemplate => ModulesInstanceTemplateTerms._(_emit);
  ModulesItemDisplayInfoTerms<R> get itemDisplayInfo => ModulesItemDisplayInfoTerms._(_emit);
  ModulesItemEnchantmentTemplateTerms<R> get itemEnchantmentTemplate => ModulesItemEnchantmentTemplateTerms._(_emit);
  ModulesItemExtendedCostTerms<R> get itemExtendedCost => ModulesItemExtendedCostTerms._(_emit);
  ModulesItemRandomPropertiesTerms<R> get itemRandomProperties => ModulesItemRandomPropertiesTerms._(_emit);
  ModulesItemRandomSuffixTerms<R> get itemRandomSuffix => ModulesItemRandomSuffixTerms._(_emit);
  ModulesItemSetTerms<R> get itemSet => ModulesItemSetTerms._(_emit);
  ModulesItemTemplateTerms<R> get itemTemplate => ModulesItemTemplateTerms._(_emit);
  ModulesLootTemplateTerms<R> get lootTemplate => ModulesLootTemplateTerms._(_emit);
  ModulesMailLootTemplateTerms<R> get mailLootTemplate => ModulesMailLootTemplateTerms._(_emit);
  ModulesNpcTextTerms<R> get npcText => ModulesNpcTextTerms._(_emit);
  ModulesNpcVendorTerms<R> get npcVendor => ModulesNpcVendorTerms._(_emit);
  ModulesPageTextTerms<R> get pageText => ModulesPageTextTerms._(_emit);
  ModulesPlayerCreateInfoTerms<R> get playerCreateInfo => ModulesPlayerCreateInfoTerms._(_emit);
  ModulesPoolTemplateTerms<R> get poolTemplate => ModulesPoolTemplateTerms._(_emit);
  ModulesQuestFactionRewardTerms<R> get questFactionReward => ModulesQuestFactionRewardTerms._(_emit);
  ModulesQuestInfoTerms<R> get questInfo => ModulesQuestInfoTerms._(_emit);
  ModulesQuestSortTerms<R> get questSort => ModulesQuestSortTerms._(_emit);
  ModulesQuestTemplateTerms<R> get questTemplate => ModulesQuestTemplateTerms._(_emit);
  ModulesReferenceLootTemplateTerms<R> get referenceLootTemplate => ModulesReferenceLootTemplateTerms._(_emit);
  ModulesScalingStatDistributionTerms<R> get scalingStatDistribution => ModulesScalingStatDistributionTerms._(_emit);
  ModulesScalingStatValueTerms<R> get scalingStatValue => ModulesScalingStatValueTerms._(_emit);
  ModulesSkillLineTerms<R> get skillLine => ModulesSkillLineTerms._(_emit);
  ModulesSmartScriptTerms<R> get smartScript => ModulesSmartScriptTerms._(_emit);
  ModulesSpellTerms<R> get spell => ModulesSpellTerms._(_emit);
  ModulesSpellGroupTerms<R> get spellGroup => ModulesSpellGroupTerms._(_emit);
  ModulesSpellItemEnchantmentTerms<R> get spellItemEnchantment => ModulesSpellItemEnchantmentTerms._(_emit);
  ModulesTalentTerms<R> get talent => ModulesTalentTerms._(_emit);
  ModulesTrainerTerms<R> get trainer => ModulesTrainerTerms._(_emit);
  ModulesWaypointDataTerms<R> get waypointData => ModulesWaypointDataTerms._(_emit);
}

extension type ModulesAchievementTerms<R>._(_Emit<R> _emit) {
  ModulesAchievementColumnsTerms<R> get columns => ModulesAchievementColumnsTerms._(_emit);
  R get conditionsAttachedAndTiming => _emit(_Id.modulesAchievementConditionsAttachedAndTiming);
  ModulesAchievementFieldsTerms<R> get fields => ModulesAchievementFieldsTerms._(_emit);
  ModulesAchievementTitlesTerms<R> get titles => ModulesAchievementTitlesTerms._(_emit);
}

extension type ModulesAchievementColumnsTerms<R>._(_Emit<R> _emit) {
  R get awards => _emit(_Id.modulesAchievementColumnsAwards);
  R get count => _emit(_Id.modulesAchievementColumnsCount);
  R get sort => _emit(_Id.modulesAchievementColumnsSort);
  R get targetResources => _emit(_Id.modulesAchievementColumnsTargetResources);
  R get title => _emit(_Id.modulesAchievementColumnsTitle);
  R get type => _emit(_Id.modulesAchievementColumnsType);
}

extension type ModulesAchievementFieldsTerms<R>._(_Emit<R> _emit) {
  R get achievementId => _emit(_Id.modulesAchievementFieldsAchievementId);
  R get assetId => _emit(_Id.modulesAchievementFieldsAssetId);
  R get body => _emit(_Id.modulesAchievementFieldsBody);
  R get category => _emit(_Id.modulesAchievementFieldsCategory);
  R get descriptionLangFlags => _emit(_Id.modulesAchievementFieldsDescriptionLangFlags);
  R get descriptionLangZhCN => _emit(_Id.modulesAchievementFieldsDescriptionLangZhCN);
  R get faction => _emit(_Id.modulesAchievementFieldsFaction);
  R get failAsset => _emit(_Id.modulesAchievementFieldsFailAsset);
  R get failEvent => _emit(_Id.modulesAchievementFieldsFailEvent);
  R get flags => _emit(_Id.modulesAchievementFieldsFlags);
  R get flags2 => _emit(_Id.modulesAchievementFieldsFlags2);
  R get iconID => _emit(_Id.modulesAchievementFieldsIconID);
  R get id => _emit(_Id.modulesAchievementFieldsId);
  R get id2 => _emit(_Id.modulesAchievementFieldsId2);
  R get instanceID => _emit(_Id.modulesAchievementFieldsInstanceID);
  R get itemId => _emit(_Id.modulesAchievementFieldsItemId);
  R get mailTemplateId => _emit(_Id.modulesAchievementFieldsMailTemplateId);
  R get minimumcriteria => _emit(_Id.modulesAchievementFieldsMinimumcriteria);
  R get points => _emit(_Id.modulesAchievementFieldsPoints);
  R get quantity => _emit(_Id.modulesAchievementFieldsQuantity);
  R get rewardLangZhCN => _emit(_Id.modulesAchievementFieldsRewardLangZhCN);
  R get sender => _emit(_Id.modulesAchievementFieldsSender);
  R get sharescriteria => _emit(_Id.modulesAchievementFieldsSharescriteria);
  R get startAsset => _emit(_Id.modulesAchievementFieldsStartAsset);
  R get startEvent => _emit(_Id.modulesAchievementFieldsStartEvent);
  R get subject => _emit(_Id.modulesAchievementFieldsSubject);
  R get supercedes => _emit(_Id.modulesAchievementFieldsSupercedes);
  R get timerAssetId => _emit(_Id.modulesAchievementFieldsTimerAssetId);
  R get timerStartEvent => _emit(_Id.modulesAchievementFieldsTimerStartEvent);
  R get timerTime => _emit(_Id.modulesAchievementFieldsTimerTime);
  R get titleA => _emit(_Id.modulesAchievementFieldsTitleA);
  R get titleH => _emit(_Id.modulesAchievementFieldsTitleH);
  R get titleLangZhCN => _emit(_Id.modulesAchievementFieldsTitleLangZhCN);
  R get type => _emit(_Id.modulesAchievementFieldsType);
  R get uiOrder => _emit(_Id.modulesAchievementFieldsUiOrder);
}

extension type ModulesAchievementTitlesTerms<R>._(_Emit<R> _emit) {
  R get addReachingConditions => _emit(_Id.modulesAchievementTitlesAddReachingConditions);
  R get editCondition => _emit(_Id.modulesAchievementTitlesEditCondition);
  R get incentiveLocalizationOfText => _emit(_Id.modulesAchievementTitlesIncentiveLocalizationOfText);
  R get localisedText => _emit(_Id.modulesAchievementTitlesLocalisedText);
  R get localizationOfTheConditionOfAchievement => _emit(_Id.modulesAchievementTitlesLocalizationOfTheConditionOfAchievement);
  R get localizeDescription => _emit(_Id.modulesAchievementTitlesLocalizeDescription);
  R get localizingTitles => _emit(_Id.modulesAchievementTitlesLocalizingTitles);
  R get other => _emit(_Id.modulesAchievementTitlesOther);
  R get rewardMail => _emit(_Id.modulesAchievementTitlesRewardMail);
  R get titleAndItemAwards => _emit(_Id.modulesAchievementTitlesTitleAndItemAwards);
}

extension type ModulesAreaTableTerms<R>._(_Emit<R> _emit) {
  ModulesAreaTableColumnsTerms<R> get columns => ModulesAreaTableColumnsTerms._(_emit);
  ModulesAreaTableFieldsTerms<R> get fields => ModulesAreaTableFieldsTerms._(_emit);
  R rQuoteFallingTemplate(String reference) => _emit(_Id.modulesAreaTableRQuoteFallingTemplate, [reference]);
  ModulesAreaTableTitlesTerms<R> get titles => ModulesAreaTableTitlesTerms._(_emit);
}

extension type ModulesAreaTableColumnsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(_Id.modulesAreaTableColumnsChance);
  R get continental => _emit(_Id.modulesAreaTableColumnsContinental);
  R get exploreLevel => _emit(_Id.modulesAreaTableColumnsExploreLevel);
  R get groupId => _emit(_Id.modulesAreaTableColumnsGroupId);
  R get itemLineMarking => _emit(_Id.modulesAreaTableColumnsItemLineMarking);
  R get lowestAltitude => _emit(_Id.modulesAreaTableColumnsLowestAltitude);
  R get numberRange => _emit(_Id.modulesAreaTableColumnsNumberRange);
  R get referenceTemplates => _emit(_Id.modulesAreaTableColumnsReferenceTemplates);
  R get regionalMusic => _emit(_Id.modulesAreaTableColumnsRegionalMusic);
}

extension type ModulesAreaTableFieldsTerms<R>._(_Emit<R> _emit) {
  R get ambienceID => _emit(_Id.modulesAreaTableFieldsAmbienceID);
  R get ambientmultiplier => _emit(_Id.modulesAreaTableFieldsAmbientmultiplier);
  R get areaBit => _emit(_Id.modulesAreaTableFieldsAreaBit);
  R get areaNamelangFlags => _emit(_Id.modulesAreaTableFieldsAreaNamelangFlags);
  R get continentID => _emit(_Id.modulesAreaTableFieldsContinentID);
  R get explorationLevel => _emit(_Id.modulesAreaTableFieldsExplorationLevel);
  R get factionGroupMask => _emit(_Id.modulesAreaTableFieldsFactionGroupMask);
  R get flags => _emit(_Id.modulesAreaTableFieldsFlags);
  R get id => _emit(_Id.modulesAreaTableFieldsId);
  R get introSound => _emit(_Id.modulesAreaTableFieldsIntroSound);
  R get lightID => _emit(_Id.modulesAreaTableFieldsLightID);
  R get liquidTypeID0 => _emit(_Id.modulesAreaTableFieldsLiquidTypeID0);
  R get liquidTypeID1 => _emit(_Id.modulesAreaTableFieldsLiquidTypeID1);
  R get liquidTypeID2 => _emit(_Id.modulesAreaTableFieldsLiquidTypeID2);
  R get liquidTypeID3 => _emit(_Id.modulesAreaTableFieldsLiquidTypeID3);
  R get minElevation => _emit(_Id.modulesAreaTableFieldsMinElevation);
  R get name => _emit(_Id.modulesAreaTableFieldsName);
  R get parentAreaID => _emit(_Id.modulesAreaTableFieldsParentAreaID);
  R get soundProviderPref => _emit(_Id.modulesAreaTableFieldsSoundProviderPref);
  R get soundProviderPrefUnderwater => _emit(_Id.modulesAreaTableFieldsSoundProviderPrefUnderwater);
  R get zoneMusic => _emit(_Id.modulesAreaTableFieldsZoneMusic);
}

extension type ModulesAreaTableTitlesTerms<R>._(_Emit<R> _emit) {
  R get environmentAndSound => _emit(_Id.modulesAreaTableTitlesEnvironmentAndSound);
  R get liquidType => _emit(_Id.modulesAreaTableTitlesLiquidType);
  R get localizationOfAreaNames => _emit(_Id.modulesAreaTableTitlesLocalizationOfAreaNames);
}

extension type ModulesAreaTriggerTerms<R>._(_Emit<R> _emit) {
  ModulesAreaTriggerColumnsTerms<R> get columns => ModulesAreaTriggerColumnsTerms._(_emit);
  ModulesAreaTriggerFieldsTerms<R> get fields => ModulesAreaTriggerFieldsTerms._(_emit);
  ModulesAreaTriggerTitlesTerms<R> get titles => ModulesAreaTriggerTitlesTerms._(_emit);
}

extension type ModulesAreaTriggerColumnsTerms<R>._(_Emit<R> _emit) {
  R get map => _emit(_Id.modulesAreaTriggerColumnsMap);
  R get radius => _emit(_Id.modulesAreaTriggerColumnsRadius);
  R get xCoordinates => _emit(_Id.modulesAreaTriggerColumnsXCoordinates);
  R get yCoordinates => _emit(_Id.modulesAreaTriggerColumnsYCoordinates);
  R get zCoordinates => _emit(_Id.modulesAreaTriggerColumnsZCoordinates);
}

extension type ModulesAreaTriggerFieldsTerms<R>._(_Emit<R> _emit) {
  R get entry => _emit(_Id.modulesAreaTriggerFieldsEntry);
  R get faction => _emit(_Id.modulesAreaTriggerFieldsFaction);
  R get height => _emit(_Id.modulesAreaTriggerFieldsHeight);
  R get id => _emit(_Id.modulesAreaTriggerFieldsId);
  R get length => _emit(_Id.modulesAreaTriggerFieldsLength);
  R get map => _emit(_Id.modulesAreaTriggerFieldsMap);
  R get name => _emit(_Id.modulesAreaTriggerFieldsName);
  R get orientation => _emit(_Id.modulesAreaTriggerFieldsOrientation);
  R get quest => _emit(_Id.modulesAreaTriggerFieldsQuest);
  R get radius => _emit(_Id.modulesAreaTriggerFieldsRadius);
  R get targetMap => _emit(_Id.modulesAreaTriggerFieldsTargetMap);
  R get targetOrientation => _emit(_Id.modulesAreaTriggerFieldsTargetOrientation);
  R get targetPositionX => _emit(_Id.modulesAreaTriggerFieldsTargetPositionX);
  R get targetPositionY => _emit(_Id.modulesAreaTriggerFieldsTargetPositionY);
  R get targetPositionZ => _emit(_Id.modulesAreaTriggerFieldsTargetPositionZ);
  R get width => _emit(_Id.modulesAreaTriggerFieldsWidth);
  R get x => _emit(_Id.modulesAreaTriggerFieldsX);
  R get y => _emit(_Id.modulesAreaTriggerFieldsY);
  R get z => _emit(_Id.modulesAreaTriggerFieldsZ);
}

extension type ModulesAreaTriggerTitlesTerms<R>._(_Emit<R> _emit) {
  R get targetCoordinates => _emit(_Id.modulesAreaTriggerTitlesTargetCoordinates);
  R get triggerRange => _emit(_Id.modulesAreaTriggerTitlesTriggerRange);
}

extension type ModulesBroadcastTextTerms<R>._(_Emit<R> _emit) {
  ModulesBroadcastTextColumnsTerms<R> get columns => ModulesBroadcastTextColumnsTerms._(_emit);
  ModulesBroadcastTextFieldsTerms<R> get fields => ModulesBroadcastTextFieldsTerms._(_emit);
  ModulesBroadcastTextTitlesTerms<R> get titles => ModulesBroadcastTextTitlesTerms._(_emit);
}

extension type ModulesBroadcastTextColumnsTerms<R>._(_Emit<R> _emit) {
  R get femaleText => _emit(_Id.modulesBroadcastTextColumnsFemaleText);
  R get language => _emit(_Id.modulesBroadcastTextColumnsLanguage);
  R get maleText => _emit(_Id.modulesBroadcastTextColumnsMaleText);
}

extension type ModulesBroadcastTextFieldsTerms<R>._(_Emit<R> _emit) {
  R get delay1 => _emit(_Id.modulesBroadcastTextFieldsDelay1);
  R get delay2 => _emit(_Id.modulesBroadcastTextFieldsDelay2);
  R get delay3 => _emit(_Id.modulesBroadcastTextFieldsDelay3);
  R get emote1 => _emit(_Id.modulesBroadcastTextFieldsEmote1);
  R get emote2 => _emit(_Id.modulesBroadcastTextFieldsEmote2);
  R get emote3 => _emit(_Id.modulesBroadcastTextFieldsEmote3);
  R get emotesId => _emit(_Id.modulesBroadcastTextFieldsEmotesId);
  R get femaleText => _emit(_Id.modulesBroadcastTextFieldsFemaleText);
  R get flags => _emit(_Id.modulesBroadcastTextFieldsFlags);
  R get id => _emit(_Id.modulesBroadcastTextFieldsId);
  R get languageId => _emit(_Id.modulesBroadcastTextFieldsLanguageId);
  R get maleText => _emit(_Id.modulesBroadcastTextFieldsMaleText);
  R get soundEntriesId => _emit(_Id.modulesBroadcastTextFieldsSoundEntriesId);
  R get verifiedBuild => _emit(_Id.modulesBroadcastTextFieldsVerifiedBuild);
}

extension type ModulesBroadcastTextTitlesTerms<R>._(_Emit<R> _emit) {
  R get emoticonConfiguration => _emit(_Id.modulesBroadcastTextTitlesEmoticonConfiguration);
  R get text => _emit(_Id.modulesBroadcastTextTitlesText);
}

extension type ModulesConditionTerms<R>._(_Emit<R> _emit) {
  ModulesConditionColumnsTerms<R> get columns => ModulesConditionColumnsTerms._(_emit);
  R get creature => _emit(_Id.modulesConditionCreature);
  ModulesConditionFieldsTerms<R> get fields => ModulesConditionFieldsTerms._(_emit);
  R get objective0 => _emit(_Id.modulesConditionObjective0);
  R get objective1 => _emit(_Id.modulesConditionObjective1);
  R get objective2 => _emit(_Id.modulesConditionObjective2);
  ModulesConditionTitlesTerms<R> get titles => ModulesConditionTitlesTerms._(_emit);
}

extension type ModulesConditionColumnsTerms<R>._(_Emit<R> _emit) {
  R get annotations => _emit(_Id.modulesConditionColumnsAnnotations);
  R get condition => _emit(_Id.modulesConditionColumnsCondition);
  R get parameters1 => _emit(_Id.modulesConditionColumnsParameters1);
  R get sourceEntry => _emit(_Id.modulesConditionColumnsSourceEntry);
  R get sourceType => _emit(_Id.modulesConditionColumnsSourceType);
}

extension type ModulesConditionFieldsTerms<R>._(_Emit<R> _emit) {
  R get articlesReferences => _emit(_Id.modulesConditionFieldsArticlesReferences);
  R get businessmanBiologicals => _emit(_Id.modulesConditionFieldsBusinessmanBiologicals);
  R get comment => _emit(_Id.modulesConditionFieldsComment);
  R get conditionMode => _emit(_Id.modulesConditionFieldsConditionMode);
  R get conditionReferenceId => _emit(_Id.modulesConditionFieldsConditionReferenceId);
  R get conditionReferenceId2 => _emit(_Id.modulesConditionFieldsConditionReferenceId2);
  R get conditionSourceTypeSmartEvent => _emit(_Id.modulesConditionFieldsConditionSourceTypeSmartEvent);
  R get conditionTarget => _emit(_Id.modulesConditionFieldsConditionTarget);
  R get creatureId => _emit(_Id.modulesConditionFieldsCreatureId);
  R get defaultSourceGroup => _emit(_Id.modulesConditionFieldsDefaultSourceGroup);
  R get defaultSourceId => _emit(_Id.modulesConditionFieldsDefaultSourceId);
  R get dialogueMenuId => _emit(_Id.modulesConditionFieldsDialogueMenuId);
  R get effectMask => _emit(_Id.modulesConditionFieldsEffectMask);
  R get errorTextId => _emit(_Id.modulesConditionFieldsErrorTextId);
  R get errorType => _emit(_Id.modulesConditionFieldsErrorType);
  R get gameObject => _emit(_Id.modulesConditionFieldsGameObject);
  R get generateGuid => _emit(_Id.modulesConditionFieldsGenerateGuid);
  R get itemId => _emit(_Id.modulesConditionFieldsItemId);
  R get logicalGrouping => _emit(_Id.modulesConditionFieldsLogicalGrouping);
  R get lootTemplates => _emit(_Id.modulesConditionFieldsLootTemplates);
  R get negativeCondition => _emit(_Id.modulesConditionFieldsNegativeCondition);
  R get npcTextId => _emit(_Id.modulesConditionFieldsNpcTextId);
  R get optionId => _emit(_Id.modulesConditionFieldsOptionId);
  R get questId => _emit(_Id.modulesConditionFieldsQuestId);
  R get scriptName => _emit(_Id.modulesConditionFieldsScriptName);
  R get sourceEntry => _emit(_Id.modulesConditionFieldsSourceEntry);
  R get sourceGroup => _emit(_Id.modulesConditionFieldsSourceGroup);
  R get sourceId => _emit(_Id.modulesConditionFieldsSourceId);
  R get sourceMode => _emit(_Id.modulesConditionFieldsSourceMode);
  R get sourceReferenceId => _emit(_Id.modulesConditionFieldsSourceReferenceId);
  R get sourceReferenceId2 => _emit(_Id.modulesConditionFieldsSourceReferenceId2);
  R get spellId => _emit(_Id.modulesConditionFieldsSpellId);
  R get value => _emit(_Id.modulesConditionFieldsValue);
}

extension type ModulesConditionTitlesTerms<R>._(_Emit<R> _emit) {
  R get conditionalInformation => _emit(_Id.modulesConditionTitlesConditionalInformation);
  R get errorsAndScripts => _emit(_Id.modulesConditionTitlesErrorsAndScripts);
}

extension type ModulesCreatureTerms<R>._(_Emit<R> _emit) {
  ModulesCreatureColumnsTerms<R> get columns => ModulesCreatureColumnsTerms._(_emit);
  R get disabledTabTooltips => _emit(_Id.modulesCreatureDisabledTabTooltips);
  R get dismissingFormations => _emit(_Id.modulesCreatureDismissingFormations);
  R get exampleOverwrite => _emit(_Id.modulesCreatureExampleOverwrite);
  R failed({required String action, required FoxyMessage reason}) => _emit(_Id.modulesCreatureFailed, [action, reason]);
  ModulesCreatureFieldsTerms<R> get fields => ModulesCreatureFieldsTerms._(_emit);
  R get outOfMembership => _emit(_Id.modulesCreatureOutOfMembership);
  R get refreshAndMove => _emit(_Id.modulesCreatureRefreshAndMove);
  R get reload => _emit(_Id.modulesCreatureReload);
  R removeDescription(String leaderGuid) => _emit(_Id.modulesCreatureRemoveDescription, [leaderGuid]);
  R removeDescription2(String memberGuid) => _emit(_Id.modulesCreatureRemoveDescription2, [memberGuid]);
  R succeeded(String action) => _emit(_Id.modulesCreatureSucceeded, [action]);
  R template(String id) => _emit(_Id.modulesCreatureTemplate, [id]);
  ModulesCreatureTitlesTerms<R> get titles => ModulesCreatureTitlesTerms._(_emit);
}

extension type ModulesCreatureColumnsTerms<R>._(_Emit<R> _emit) {
  R get angle => _emit(_Id.modulesCreatureColumnsAngle);
  R get area => _emit(_Id.modulesCreatureColumnsArea);
  R get coordinatesXYZ => _emit(_Id.modulesCreatureColumnsCoordinatesXYZ);
  R get followDistance => _emit(_Id.modulesCreatureColumnsFollowDistance);
  R get lineUp => _emit(_Id.modulesCreatureColumnsLineUp);
  R get map => _emit(_Id.modulesCreatureColumnsMap);
  R get refreshTimeSecs => _emit(_Id.modulesCreatureColumnsRefreshTimeSecs);
  R get subregion => _emit(_Id.modulesCreatureColumnsSubregion);
  R get templateName => _emit(_Id.modulesCreatureColumnsTemplateName);
  R get value1 => _emit(_Id.modulesCreatureColumnsValue1);
  R get value2 => _emit(_Id.modulesCreatureColumnsValue2);
}

extension type ModulesCreatureFieldsTerms<R>._(_Emit<R> _emit) {
  R get angle => _emit(_Id.modulesCreatureFieldsAngle);
  R get areaId => _emit(_Id.modulesCreatureFieldsAreaId);
  R get auras => _emit(_Id.modulesCreatureFieldsAuras);
  R get bytes1 => _emit(_Id.modulesCreatureFieldsBytes1);
  R get bytes2 => _emit(_Id.modulesCreatureFieldsBytes2);
  R get chase => _emit(_Id.modulesCreatureFieldsChase);
  R get createObject => _emit(_Id.modulesCreatureFieldsCreateObject);
  R get curHealth => _emit(_Id.modulesCreatureFieldsCurHealth);
  R get curMana => _emit(_Id.modulesCreatureFieldsCurMana);
  R get currentWaypoint => _emit(_Id.modulesCreatureFieldsCurrentWaypoint);
  R get dist => _emit(_Id.modulesCreatureFieldsDist);
  R get dynamicFlags => _emit(_Id.modulesCreatureFieldsDynamicFlags);
  R get emote => _emit(_Id.modulesCreatureFieldsEmote);
  R get equipmentId => _emit(_Id.modulesCreatureFieldsEquipmentId);
  R get flight => _emit(_Id.modulesCreatureFieldsFlight);
  R get ground => _emit(_Id.modulesCreatureFieldsGround);
  R get groupAI => _emit(_Id.modulesCreatureFieldsGroupAI);
  R get id => _emit(_Id.modulesCreatureFieldsId);
  R get interactionPauseTimer => _emit(_Id.modulesCreatureFieldsInteractionPauseTimer);
  R get leaderGuid => _emit(_Id.modulesCreatureFieldsLeaderGuid);
  R get mapId => _emit(_Id.modulesCreatureFieldsMapId);
  R get memberGuid => _emit(_Id.modulesCreatureFieldsMemberGuid);
  R get mount => _emit(_Id.modulesCreatureFieldsMount);
  R get movementType => _emit(_Id.modulesCreatureFieldsMovementType);
  R get npcFlag => _emit(_Id.modulesCreatureFieldsNpcFlag);
  R get orientation => _emit(_Id.modulesCreatureFieldsOrientation);
  R get pathId => _emit(_Id.modulesCreatureFieldsPathId);
  R get phaseMask => _emit(_Id.modulesCreatureFieldsPhaseMask);
  R get point1 => _emit(_Id.modulesCreatureFieldsPoint1);
  R get point2 => _emit(_Id.modulesCreatureFieldsPoint2);
  R get positionX => _emit(_Id.modulesCreatureFieldsPositionX);
  R get positionY => _emit(_Id.modulesCreatureFieldsPositionY);
  R get positionZ => _emit(_Id.modulesCreatureFieldsPositionZ);
  R get random => _emit(_Id.modulesCreatureFieldsRandom);
  R get rooted => _emit(_Id.modulesCreatureFieldsRooted);
  R get scriptName => _emit(_Id.modulesCreatureFieldsScriptName);
  R get spawnComment => _emit(_Id.modulesCreatureFieldsSpawnComment);
  R get spawnMask => _emit(_Id.modulesCreatureFieldsSpawnMask);
  R get spawnTimeSecs => _emit(_Id.modulesCreatureFieldsSpawnTimeSecs);
  R get swim => _emit(_Id.modulesCreatureFieldsSwim);
  R get unitFlags => _emit(_Id.modulesCreatureFieldsUnitFlags);
  R get visibilityDistanceType => _emit(_Id.modulesCreatureFieldsVisibilityDistanceType);
  R get wanderDistance => _emit(_Id.modulesCreatureFieldsWanderDistance);
  R get zoneId => _emit(_Id.modulesCreatureFieldsZoneId);
}

extension type ModulesCreatureTitlesTerms<R>._(_Emit<R> _emit) {
  R get addANewBiologicalFormation => _emit(_Id.modulesCreatureTitlesAddANewBiologicalFormation);
  R get editBiologicalExamples => _emit(_Id.modulesCreatureTitlesEditBiologicalExamples);
  R get editBiologicalFormations => _emit(_Id.modulesCreatureTitlesEditBiologicalFormations);
  R get exampleOverwrite => _emit(_Id.modulesCreatureTitlesExampleOverwrite);
  R get newBiologicalExample => _emit(_Id.modulesCreatureTitlesNewBiologicalExample);
  R get overwriteData => _emit(_Id.modulesCreatureTitlesOverwriteData);
  R get refreshAndMove => _emit(_Id.modulesCreatureTitlesRefreshAndMove);
}

extension type ModulesCreatureTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesCreatureTemplateColumnsTerms<R> get columns => ModulesCreatureTemplateColumnsTerms._(_emit);
  R get disabledTabTooltips => _emit(_Id.modulesCreatureTemplateDisabledTabTooltips);
  R get disabledTabTooltips2 => _emit(_Id.modulesCreatureTemplateDisabledTabTooltips2);
  R get disabledTabTooltips3 => _emit(_Id.modulesCreatureTemplateDisabledTabTooltips3);
  R get disabledTabTooltips4 => _emit(_Id.modulesCreatureTemplateDisabledTabTooltips4);
  ModulesCreatureTemplateFieldsTerms<R> get fields => ModulesCreatureTemplateFieldsTerms._(_emit);
  R get no => _emit(_Id.modulesCreatureTemplateNo);
  R quoteDropTemplate(String reference) => _emit(_Id.modulesCreatureTemplateQuoteDropTemplate, [reference]);
  R get textAndPerformance => _emit(_Id.modulesCreatureTemplateTextAndPerformance);
  ModulesCreatureTemplateTitlesTerms<R> get titles => ModulesCreatureTemplateTitlesTerms._(_emit);
  R unknown(String school) => _emit(_Id.modulesCreatureTemplateUnknown, [school]);
  R get unlimited => _emit(_Id.modulesCreatureTemplateUnlimited);
  R get yes => _emit(_Id.modulesCreatureTemplateYes);
}

extension type ModulesCreatureTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get build => _emit(_Id.modulesCreatureTemplateColumnsBuild);
  R get chance => _emit(_Id.modulesCreatureTemplateColumnsChance);
  R get chatType => _emit(_Id.modulesCreatureTemplateColumnsChatType);
  R get comment => _emit(_Id.modulesCreatureTemplateColumnsComment);
  R get conditionsOfPurchaseId => _emit(_Id.modulesCreatureTemplateColumnsConditionsOfPurchaseId);
  R get count => _emit(_Id.modulesCreatureTemplateColumnsCount);
  R get group => _emit(_Id.modulesCreatureTemplateColumnsGroup);
  R get groupId => _emit(_Id.modulesCreatureTemplateColumnsGroupId);
  R get inventoryCeiling => _emit(_Id.modulesCreatureTemplateColumnsInventoryCeiling);
  R get itemId => _emit(_Id.modulesCreatureTemplateColumnsItemId);
  R get itemName => _emit(_Id.modulesCreatureTemplateColumnsItemName);
  R get itemOrList => _emit(_Id.modulesCreatureTemplateColumnsItemOrList);
  R get labelIndex => _emit(_Id.modulesCreatureTemplateColumnsLabelIndex);
  R get lineText => _emit(_Id.modulesCreatureTemplateColumnsLineText);
  R get longRangeWeapons => _emit(_Id.modulesCreatureTemplateColumnsLongRangeWeapons);
  R get magicName => _emit(_Id.modulesCreatureTemplateColumnsMagicName);
  R get masterWeapon => _emit(_Id.modulesCreatureTemplateColumnsMasterWeapon);
  R get maxLevel => _emit(_Id.modulesCreatureTemplateColumnsMaxLevel);
  R get minLevel => _emit(_Id.modulesCreatureTemplateColumnsMinLevel);
  R get modelName => _emit(_Id.modulesCreatureTemplateColumnsModelName);
  R get probabilityOfWeights => _emit(_Id.modulesCreatureTemplateColumnsProbabilityOfWeights);
  R get quest => _emit(_Id.modulesCreatureTemplateColumnsQuest);
  R get resistance => _emit(_Id.modulesCreatureTemplateColumnsResistance);
  R get scale => _emit(_Id.modulesCreatureTemplateColumnsScale);
  R get secondHandWeapons => _emit(_Id.modulesCreatureTemplateColumnsSecondHandWeapons);
  R get showId => _emit(_Id.modulesCreatureTemplateColumnsShowId);
  R get sortingCommodities => _emit(_Id.modulesCreatureTemplateColumnsSortingCommodities);
  R get title => _emit(_Id.modulesCreatureTemplateColumnsTitle);
  R get typeOfResistance => _emit(_Id.modulesCreatureTemplateColumnsTypeOfResistance);
  R get value => _emit(_Id.modulesCreatureTemplateColumnsValue);
}

extension type ModulesCreatureTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get aiName => _emit(_Id.modulesCreatureTemplateFieldsAiName);
  R get armorModifier => _emit(_Id.modulesCreatureTemplateFieldsArmorModifier);
  R get auras => _emit(_Id.modulesCreatureTemplateFieldsAuras);
  R get baseAttackTime => _emit(_Id.modulesCreatureTemplateFieldsBaseAttackTime);
  R get baseVariance => _emit(_Id.modulesCreatureTemplateFieldsBaseVariance);
  R get broadcastTextId => _emit(_Id.modulesCreatureTemplateFieldsBroadcastTextId);
  R get bytes1 => _emit(_Id.modulesCreatureTemplateFieldsBytes1);
  R get bytes2 => _emit(_Id.modulesCreatureTemplateFieldsBytes2);
  R get chance => _emit(_Id.modulesCreatureTemplateFieldsChance);
  R get chase => _emit(_Id.modulesCreatureTemplateFieldsChase);
  R get comment => _emit(_Id.modulesCreatureTemplateFieldsComment);
  R get creatureDisplayID => _emit(_Id.modulesCreatureTemplateFieldsCreatureDisplayID);
  R get creatureEntry => _emit(_Id.modulesCreatureTemplateFieldsCreatureEntry);
  R get creatureId => _emit(_Id.modulesCreatureTemplateFieldsCreatureId);
  R get creatureImmunitiesId => _emit(_Id.modulesCreatureTemplateFieldsCreatureImmunitiesId);
  R get damageModifier => _emit(_Id.modulesCreatureTemplateFieldsDamageModifier);
  R get damageSchool => _emit(_Id.modulesCreatureTemplateFieldsDamageSchool);
  R get detectionRange => _emit(_Id.modulesCreatureTemplateFieldsDetectionRange);
  R get difficultyEntry1 => _emit(_Id.modulesCreatureTemplateFieldsDifficultyEntry1);
  R get difficultyEntry2 => _emit(_Id.modulesCreatureTemplateFieldsDifficultyEntry2);
  R get difficultyEntry3 => _emit(_Id.modulesCreatureTemplateFieldsDifficultyEntry3);
  R get displayScale => _emit(_Id.modulesCreatureTemplateFieldsDisplayScale);
  R get duration => _emit(_Id.modulesCreatureTemplateFieldsDuration);
  R get dynamicFlags => _emit(_Id.modulesCreatureTemplateFieldsDynamicFlags);
  R get emote => _emit(_Id.modulesCreatureTemplateFieldsEmote);
  R get entry => _emit(_Id.modulesCreatureTemplateFieldsEntry);
  R get entry2 => _emit(_Id.modulesCreatureTemplateFieldsEntry2);
  R get entry3 => _emit(_Id.modulesCreatureTemplateFieldsEntry3);
  R get entry4 => _emit(_Id.modulesCreatureTemplateFieldsEntry4);
  R get exp => _emit(_Id.modulesCreatureTemplateFieldsExp);
  R get experienceModifier => _emit(_Id.modulesCreatureTemplateFieldsExperienceModifier);
  R get extendedCost => _emit(_Id.modulesCreatureTemplateFieldsExtendedCost);
  R get faction => _emit(_Id.modulesCreatureTemplateFieldsFaction);
  R get family => _emit(_Id.modulesCreatureTemplateFieldsFamily);
  R get flagsExtra => _emit(_Id.modulesCreatureTemplateFieldsFlagsExtra);
  R get flight => _emit(_Id.modulesCreatureTemplateFieldsFlight);
  R get gossipMenuId => _emit(_Id.modulesCreatureTemplateFieldsGossipMenuId);
  R get ground => _emit(_Id.modulesCreatureTemplateFieldsGround);
  R get groupId => _emit(_Id.modulesCreatureTemplateFieldsGroupId);
  R get groupId2 => _emit(_Id.modulesCreatureTemplateFieldsGroupId2);
  R get healthModifier => _emit(_Id.modulesCreatureTemplateFieldsHealthModifier);
  R get hoverHeight => _emit(_Id.modulesCreatureTemplateFieldsHoverHeight);
  R get iconName => _emit(_Id.modulesCreatureTemplateFieldsIconName);
  R get id => _emit(_Id.modulesCreatureTemplateFieldsId);
  R get idx => _emit(_Id.modulesCreatureTemplateFieldsIdx);
  R get incrtime => _emit(_Id.modulesCreatureTemplateFieldsIncrtime);
  R get interactionPauseTimer => _emit(_Id.modulesCreatureTemplateFieldsInteractionPauseTimer);
  R get isTeamAward1 => _emit(_Id.modulesCreatureTemplateFieldsIsTeamAward1);
  R get isTeamAward2 => _emit(_Id.modulesCreatureTemplateFieldsIsTeamAward2);
  R get item => _emit(_Id.modulesCreatureTemplateFieldsItem);
  R get item2 => _emit(_Id.modulesCreatureTemplateFieldsItem2);
  R get item3 => _emit(_Id.modulesCreatureTemplateFieldsItem3);
  R get itemID1 => _emit(_Id.modulesCreatureTemplateFieldsItemID1);
  R get itemID2 => _emit(_Id.modulesCreatureTemplateFieldsItemID2);
  R get itemID3 => _emit(_Id.modulesCreatureTemplateFieldsItemID3);
  R get itemId => _emit(_Id.modulesCreatureTemplateFieldsItemId);
  R get killCredit1 => _emit(_Id.modulesCreatureTemplateFieldsKillCredit1);
  R get killCredit2 => _emit(_Id.modulesCreatureTemplateFieldsKillCredit2);
  R get labelIndex => _emit(_Id.modulesCreatureTemplateFieldsLabelIndex);
  R get language => _emit(_Id.modulesCreatureTemplateFieldsLanguage);
  R get lootId => _emit(_Id.modulesCreatureTemplateFieldsLootId);
  R get lootMode => _emit(_Id.modulesCreatureTemplateFieldsLootMode);
  R get manaModifier => _emit(_Id.modulesCreatureTemplateFieldsManaModifier);
  R get maxCount => _emit(_Id.modulesCreatureTemplateFieldsMaxCount);
  R get maxGold => _emit(_Id.modulesCreatureTemplateFieldsMaxGold);
  R get maxLevel => _emit(_Id.modulesCreatureTemplateFieldsMaxLevel);
  R get maxStanding1 => _emit(_Id.modulesCreatureTemplateFieldsMaxStanding1);
  R get maxStanding2 => _emit(_Id.modulesCreatureTemplateFieldsMaxStanding2);
  R get maxStock => _emit(_Id.modulesCreatureTemplateFieldsMaxStock);
  R get minCount => _emit(_Id.modulesCreatureTemplateFieldsMinCount);
  R get minGold => _emit(_Id.modulesCreatureTemplateFieldsMinGold);
  R get minLevel => _emit(_Id.modulesCreatureTemplateFieldsMinLevel);
  R get mount => _emit(_Id.modulesCreatureTemplateFieldsMount);
  R get movementId => _emit(_Id.modulesCreatureTemplateFieldsMovementId);
  R get movementType => _emit(_Id.modulesCreatureTemplateFieldsMovementType);
  R get name => _emit(_Id.modulesCreatureTemplateFieldsName);
  R get npcFlag => _emit(_Id.modulesCreatureTemplateFieldsNpcFlag);
  R get pathId => _emit(_Id.modulesCreatureTemplateFieldsPathId);
  R get petSpellDataId => _emit(_Id.modulesCreatureTemplateFieldsPetSpellDataId);
  R get pickpocketLoot => _emit(_Id.modulesCreatureTemplateFieldsPickpocketLoot);
  R get probability => _emit(_Id.modulesCreatureTemplateFieldsProbability);
  R get probability2 => _emit(_Id.modulesCreatureTemplateFieldsProbability2);
  R get questRequired => _emit(_Id.modulesCreatureTemplateFieldsQuestRequired);
  R get racialLeader => _emit(_Id.modulesCreatureTemplateFieldsRacialLeader);
  R get random => _emit(_Id.modulesCreatureTemplateFieldsRandom);
  R get rangeAttackTime => _emit(_Id.modulesCreatureTemplateFieldsRangeAttackTime);
  R get rangeVariance => _emit(_Id.modulesCreatureTemplateFieldsRangeVariance);
  R get rank => _emit(_Id.modulesCreatureTemplateFieldsRank);
  R get reference => _emit(_Id.modulesCreatureTemplateFieldsReference);
  R get regenHealth => _emit(_Id.modulesCreatureTemplateFieldsRegenHealth);
  R get resistance => _emit(_Id.modulesCreatureTemplateFieldsResistance);
  R get rewOnKillRepFaction1 => _emit(_Id.modulesCreatureTemplateFieldsRewOnKillRepFaction1);
  R get rewOnKillRepFaction2 => _emit(_Id.modulesCreatureTemplateFieldsRewOnKillRepFaction2);
  R get rewOnKillRepValue1 => _emit(_Id.modulesCreatureTemplateFieldsRewOnKillRepValue1);
  R get rewOnKillRepValue2 => _emit(_Id.modulesCreatureTemplateFieldsRewOnKillRepValue2);
  R get rooted => _emit(_Id.modulesCreatureTemplateFieldsRooted);
  R get school => _emit(_Id.modulesCreatureTemplateFieldsSchool);
  R get scriptName => _emit(_Id.modulesCreatureTemplateFieldsScriptName);
  R get skinLoot => _emit(_Id.modulesCreatureTemplateFieldsSkinLoot);
  R get slot => _emit(_Id.modulesCreatureTemplateFieldsSlot);
  R get sound => _emit(_Id.modulesCreatureTemplateFieldsSound);
  R get speedFlight => _emit(_Id.modulesCreatureTemplateFieldsSpeedFlight);
  R get speedRun => _emit(_Id.modulesCreatureTemplateFieldsSpeedRun);
  R get speedSwim => _emit(_Id.modulesCreatureTemplateFieldsSpeedSwim);
  R get speedWalk => _emit(_Id.modulesCreatureTemplateFieldsSpeedWalk);
  R get spell => _emit(_Id.modulesCreatureTemplateFieldsSpell);
  R get subName => _emit(_Id.modulesCreatureTemplateFieldsSubName);
  R get swim => _emit(_Id.modulesCreatureTemplateFieldsSwim);
  R get teamDependent => _emit(_Id.modulesCreatureTemplateFieldsTeamDependent);
  R get text => _emit(_Id.modulesCreatureTemplateFieldsText);
  R get textRange => _emit(_Id.modulesCreatureTemplateFieldsTextRange);
  R get trainerId => _emit(_Id.modulesCreatureTemplateFieldsTrainerId);
  R get type => _emit(_Id.modulesCreatureTemplateFieldsType);
  R get type2 => _emit(_Id.modulesCreatureTemplateFieldsType2);
  R get typeFlags => _emit(_Id.modulesCreatureTemplateFieldsTypeFlags);
  R get unitClass => _emit(_Id.modulesCreatureTemplateFieldsUnitClass);
  R get unitFlags => _emit(_Id.modulesCreatureTemplateFieldsUnitFlags);
  R get unitFlags2 => _emit(_Id.modulesCreatureTemplateFieldsUnitFlags2);
  R get vehicleId => _emit(_Id.modulesCreatureTemplateFieldsVehicleId);
  R get verifiedBuild => _emit(_Id.modulesCreatureTemplateFieldsVerifiedBuild);
  R get verifiedBuild2 => _emit(_Id.modulesCreatureTemplateFieldsVerifiedBuild2);
  R get visibilityDistanceType => _emit(_Id.modulesCreatureTemplateFieldsVisibilityDistanceType);
}

extension type ModulesCreatureTemplateTitlesTerms<R>._(_Emit<R> _emit) {
  R get addBioMagic => _emit(_Id.modulesCreatureTemplateTitlesAddBioMagic);
  R get addBiologicalLines => _emit(_Id.modulesCreatureTemplateTitlesAddBiologicalLines);
  R get addDrop => _emit(_Id.modulesCreatureTemplateTitlesAddDrop);
  R get addResistance => _emit(_Id.modulesCreatureTemplateTitlesAddResistance);
  R get combatProperties => _emit(_Id.modulesCreatureTemplateTitlesCombatProperties);
  R get defaultTrainerBinding => _emit(_Id.modulesCreatureTemplateTitlesDefaultTrainerBinding);
  R get difficultyAndScripts => _emit(_Id.modulesCreatureTemplateTitlesDifficultyAndScripts);
  R get drop => _emit(_Id.modulesCreatureTemplateTitlesDrop);
  R get editBioMethodology => _emit(_Id.modulesCreatureTemplateTitlesEditBioMethodology);
  R get editBiologicalLines => _emit(_Id.modulesCreatureTemplateTitlesEditBiologicalLines);
  R get editCommodities => _emit(_Id.modulesCreatureTemplateTitlesEditCommodities);
  R get editDeviceTemplate => _emit(_Id.modulesCreatureTemplateTitlesEditDeviceTemplate);
  R get editFall => _emit(_Id.modulesCreatureTemplateTitlesEditFall);
  R get editResistance => _emit(_Id.modulesCreatureTemplateTitlesEditResistance);
  R get editSkinModel => _emit(_Id.modulesCreatureTemplateTitlesEditSkinModel);
  R get editTaskItems => _emit(_Id.modulesCreatureTemplateTitlesEditTaskItems);
  R get killReputation => _emit(_Id.modulesCreatureTemplateTitlesKillReputation);
  R get markingAndImmunization => _emit(_Id.modulesCreatureTemplateTitlesMarkingAndImmunization);
  R get moveProperties => _emit(_Id.modulesCreatureTemplateTitlesMoveProperties);
  R get movement => _emit(_Id.modulesCreatureTemplateTitlesMovement);
  R get newAppearanceModel => _emit(_Id.modulesCreatureTemplateTitlesNewAppearanceModel);
  R get newCommodities => _emit(_Id.modulesCreatureTemplateTitlesNewCommodities);
  R get newDeviceTemplate => _emit(_Id.modulesCreatureTemplateTitlesNewDeviceTemplate);
  R get newTaskItems => _emit(_Id.modulesCreatureTemplateTitlesNewTaskItems);
  R get overwriteData => _emit(_Id.modulesCreatureTemplateTitlesOverwriteData);
  R get serviceendExtraMarker => _emit(_Id.modulesCreatureTemplateTitlesServiceendExtraMarker);
  R get typeAndCamp => _emit(_Id.modulesCreatureTemplateTitlesTypeAndCamp);
}

extension type ModulesCreatureTextTerms<R>._(_Emit<R> _emit) {
  ModulesCreatureTextColumnsTerms<R> get columns => ModulesCreatureTextColumnsTerms._(_emit);
  ModulesCreatureTextFieldsTerms<R> get fields => ModulesCreatureTextFieldsTerms._(_emit);
  ModulesCreatureTextTitlesTerms<R> get titles => ModulesCreatureTextTitlesTerms._(_emit);
}

extension type ModulesCreatureTextColumnsTerms<R>._(_Emit<R> _emit) {
  R get biologicalId => _emit(_Id.modulesCreatureTextColumnsBiologicalId);
  R get biologicalName => _emit(_Id.modulesCreatureTextColumnsBiologicalName);
  R get chatType => _emit(_Id.modulesCreatureTextColumnsChatType);
  R get comment => _emit(_Id.modulesCreatureTextColumnsComment);
  R get groupId => _emit(_Id.modulesCreatureTextColumnsGroupId);
  R get lineText => _emit(_Id.modulesCreatureTextColumnsLineText);
}

extension type ModulesCreatureTextFieldsTerms<R>._(_Emit<R> _emit) {
  R get broadcastTextId => _emit(_Id.modulesCreatureTextFieldsBroadcastTextId);
  R get comment => _emit(_Id.modulesCreatureTextFieldsComment);
  R get creatureId => _emit(_Id.modulesCreatureTextFieldsCreatureId);
  R get duration => _emit(_Id.modulesCreatureTextFieldsDuration);
  R get emote => _emit(_Id.modulesCreatureTextFieldsEmote);
  R get groupId => _emit(_Id.modulesCreatureTextFieldsGroupId);
  R get language => _emit(_Id.modulesCreatureTextFieldsLanguage);
  R get probability => _emit(_Id.modulesCreatureTextFieldsProbability);
  R get sound => _emit(_Id.modulesCreatureTextFieldsSound);
  R get text => _emit(_Id.modulesCreatureTextFieldsText);
  R get textRange => _emit(_Id.modulesCreatureTextFieldsTextRange);
  R get type => _emit(_Id.modulesCreatureTextFieldsType);
}

extension type ModulesCreatureTextTitlesTerms<R>._(_Emit<R> _emit) {
  R get textAndPerformance => _emit(_Id.modulesCreatureTextTitlesTextAndPerformance);
}

extension type ModulesCurrencyTypeTerms<R>._(_Emit<R> _emit) {
  ModulesCurrencyTypeColumnsTerms<R> get columns => ModulesCurrencyTypeColumnsTerms._(_emit);
  ModulesCurrencyTypeFieldsTerms<R> get fields => ModulesCurrencyTypeFieldsTerms._(_emit);
}

extension type ModulesCurrencyTypeColumnsTerms<R>._(_Emit<R> _emit) {
  R get bitIndex => _emit(_Id.modulesCurrencyTypeColumnsBitIndex);
  R get category => _emit(_Id.modulesCurrencyTypeColumnsCategory);
}

extension type ModulesCurrencyTypeFieldsTerms<R>._(_Emit<R> _emit) {
  R get bitIndex => _emit(_Id.modulesCurrencyTypeFieldsBitIndex);
  R get categoryID => _emit(_Id.modulesCurrencyTypeFieldsCategoryID);
  R get id => _emit(_Id.modulesCurrencyTypeFieldsId);
  R get itemID => _emit(_Id.modulesCurrencyTypeFieldsItemID);
}

extension type ModulesDbcFactionTerms<R>._(_Emit<R> _emit) {
  ModulesDbcFactionColumnsTerms<R> get columns => ModulesDbcFactionColumnsTerms._(_emit);
  ModulesDbcFactionFieldsTerms<R> get fields => ModulesDbcFactionFieldsTerms._(_emit);
  ModulesDbcFactionTitlesTerms<R> get titles => ModulesDbcFactionTitlesTerms._(_emit);
}

extension type ModulesDbcFactionColumnsTerms<R>._(_Emit<R> _emit) {
  R get flags => _emit(_Id.modulesDbcFactionColumnsFlags);
  R get friendshipGroup => _emit(_Id.modulesDbcFactionColumnsFriendshipGroup);
  R get group => _emit(_Id.modulesDbcFactionColumnsGroup);
  R get groupName => _emit(_Id.modulesDbcFactionColumnsGroupName);
  R get hostileGroup => _emit(_Id.modulesDbcFactionColumnsHostileGroup);
  R get templateNumbering => _emit(_Id.modulesDbcFactionColumnsTemplateNumbering);
}

extension type ModulesDbcFactionFieldsTerms<R>._(_Emit<R> _emit) {
  R get classMask0 => _emit(_Id.modulesDbcFactionFieldsClassMask0);
  R get classMask1 => _emit(_Id.modulesDbcFactionFieldsClassMask1);
  R get classMask2 => _emit(_Id.modulesDbcFactionFieldsClassMask2);
  R get classMask3 => _emit(_Id.modulesDbcFactionFieldsClassMask3);
  R get descriptionLangZhCN => _emit(_Id.modulesDbcFactionFieldsDescriptionLangZhCN);
  R get id => _emit(_Id.modulesDbcFactionFieldsId);
  R get nameLangZhCN => _emit(_Id.modulesDbcFactionFieldsNameLangZhCN);
  R get parentFactionCap0 => _emit(_Id.modulesDbcFactionFieldsParentFactionCap0);
  R get parentFactionCap1 => _emit(_Id.modulesDbcFactionFieldsParentFactionCap1);
  R get parentFactionId => _emit(_Id.modulesDbcFactionFieldsParentFactionId);
  R get parentFactionMod0 => _emit(_Id.modulesDbcFactionFieldsParentFactionMod0);
  R get parentFactionMod1 => _emit(_Id.modulesDbcFactionFieldsParentFactionMod1);
  R get raceMask0 => _emit(_Id.modulesDbcFactionFieldsRaceMask0);
  R get raceMask1 => _emit(_Id.modulesDbcFactionFieldsRaceMask1);
  R get raceMask2 => _emit(_Id.modulesDbcFactionFieldsRaceMask2);
  R get raceMask3 => _emit(_Id.modulesDbcFactionFieldsRaceMask3);
  R get reputationIndex => _emit(_Id.modulesDbcFactionFieldsReputationIndex);
  R get value0 => _emit(_Id.modulesDbcFactionFieldsValue0);
  R get value02 => _emit(_Id.modulesDbcFactionFieldsValue02);
  R get value1 => _emit(_Id.modulesDbcFactionFieldsValue1);
  R get value12 => _emit(_Id.modulesDbcFactionFieldsValue12);
  R get value2 => _emit(_Id.modulesDbcFactionFieldsValue2);
  R get value22 => _emit(_Id.modulesDbcFactionFieldsValue22);
  R get value3 => _emit(_Id.modulesDbcFactionFieldsValue3);
  R get value32 => _emit(_Id.modulesDbcFactionFieldsValue32);
}

extension type ModulesDbcFactionTitlesTerms<R>._(_Emit<R> _emit) {
  R get fatherCamping => _emit(_Id.modulesDbcFactionTitlesFatherCamping);
  R get initialRevealConfiguration => _emit(_Id.modulesDbcFactionTitlesInitialRevealConfiguration);
  R get localizationOfCamps => _emit(_Id.modulesDbcFactionTitlesLocalizationOfCamps);
  R get localizeCampNames => _emit(_Id.modulesDbcFactionTitlesLocalizeCampNames);
}

extension type ModulesDbcFactionTemplateTerms<R>._(_Emit<R> _emit) {
  R array(String faction) => _emit(_Id.modulesDbcFactionTemplateArray, [faction]);
  ModulesDbcFactionTemplateColumnsTerms<R> get columns => ModulesDbcFactionTemplateColumnsTerms._(_emit);
  ModulesDbcFactionTemplateFieldsTerms<R> get fields => ModulesDbcFactionTemplateFieldsTerms._(_emit);
  ModulesDbcFactionTemplateTitlesTerms<R> get titles => ModulesDbcFactionTemplateTitlesTerms._(_emit);
}

extension type ModulesDbcFactionTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get friendshipGroup => _emit(_Id.modulesDbcFactionTemplateColumnsFriendshipGroup);
  R get groupName => _emit(_Id.modulesDbcFactionTemplateColumnsGroupName);
  R get hostileGroup => _emit(_Id.modulesDbcFactionTemplateColumnsHostileGroup);
  R get organisation => _emit(_Id.modulesDbcFactionTemplateColumnsOrganisation);
}

extension type ModulesDbcFactionTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get enemies0 => _emit(_Id.modulesDbcFactionTemplateFieldsEnemies0);
  R get enemies1 => _emit(_Id.modulesDbcFactionTemplateFieldsEnemies1);
  R get enemies2 => _emit(_Id.modulesDbcFactionTemplateFieldsEnemies2);
  R get enemies3 => _emit(_Id.modulesDbcFactionTemplateFieldsEnemies3);
  R get enemyGroup => _emit(_Id.modulesDbcFactionTemplateFieldsEnemyGroup);
  R get faction => _emit(_Id.modulesDbcFactionTemplateFieldsFaction);
  R get factionGroup => _emit(_Id.modulesDbcFactionTemplateFieldsFactionGroup);
  R get flags => _emit(_Id.modulesDbcFactionTemplateFieldsFlags);
  R get friend0 => _emit(_Id.modulesDbcFactionTemplateFieldsFriend0);
  R get friend1 => _emit(_Id.modulesDbcFactionTemplateFieldsFriend1);
  R get friend2 => _emit(_Id.modulesDbcFactionTemplateFieldsFriend2);
  R get friend3 => _emit(_Id.modulesDbcFactionTemplateFieldsFriend3);
  R get friendGroup => _emit(_Id.modulesDbcFactionTemplateFieldsFriendGroup);
  R get id => _emit(_Id.modulesDbcFactionTemplateFieldsId);
}

extension type ModulesDbcFactionTemplateTitlesTerms<R>._(_Emit<R> _emit) {
  R get arrayTemplateMark => _emit(_Id.modulesDbcFactionTemplateTitlesArrayTemplateMark);
  R get groupMask => _emit(_Id.modulesDbcFactionTemplateTitlesGroupMask);
  R get prominentFriendlyCamp => _emit(_Id.modulesDbcFactionTemplateTitlesProminentFriendlyCamp);
  R get prominentHostileCamp => _emit(_Id.modulesDbcFactionTemplateTitlesProminentHostileCamp);
}

extension type ModulesDisableTerms<R>._(_Emit<R> _emit) {
  ModulesDisableColumnsTerms<R> get columns => ModulesDisableColumnsTerms._(_emit);
  ModulesDisableFieldsTerms<R> get fields => ModulesDisableFieldsTerms._(_emit);
  ModulesDisableTitlesTerms<R> get titles => ModulesDisableTitlesTerms._(_emit);
}

extension type ModulesDisableColumnsTerms<R>._(_Emit<R> _emit) {
  R get comment => _emit(_Id.modulesDisableColumnsComment);
  R get disableType => _emit(_Id.modulesDisableColumnsDisableType);
  R get flags => _emit(_Id.modulesDisableColumnsFlags);
  R get objectiveId => _emit(_Id.modulesDisableColumnsObjectiveId);
  R get parameters0 => _emit(_Id.modulesDisableColumnsParameters0);
  R get parameters1 => _emit(_Id.modulesDisableColumnsParameters1);
}

extension type ModulesDisableFieldsTerms<R>._(_Emit<R> _emit) {
  R get comment => _emit(_Id.modulesDisableFieldsComment);
  R get conditionsOfAchievementId => _emit(_Id.modulesDisableFieldsConditionsOfAchievementId);
  R get entry => _emit(_Id.modulesDisableFieldsEntry);
  R get fieldId => _emit(_Id.modulesDisableFieldsFieldId);
  R get flags => _emit(_Id.modulesDisableFieldsFlags);
  R get gameEventId => _emit(_Id.modulesDisableFieldsGameEventId);
  R get gameObjectId => _emit(_Id.modulesDisableFieldsGameObjectId);
  R get mapId => _emit(_Id.modulesDisableFieldsMapId);
  R get objectiveId => _emit(_Id.modulesDisableFieldsObjectiveId);
  R get outdoorPvpId => _emit(_Id.modulesDisableFieldsOutdoorPvpId);
  R get params0 => _emit(_Id.modulesDisableFieldsParams0);
  R get params02 => _emit(_Id.modulesDisableFieldsParams02);
  R get params1 => _emit(_Id.modulesDisableFieldsParams1);
  R get params12 => _emit(_Id.modulesDisableFieldsParams12);
  R get questId => _emit(_Id.modulesDisableFieldsQuestId);
  R get sourceType => _emit(_Id.modulesDisableFieldsSourceType);
  R get spellId => _emit(_Id.modulesDisableFieldsSpellId);
}

extension type ModulesDisableTitlesTerms<R>._(_Emit<R> _emit) {
  R get disableSign => _emit(_Id.modulesDisableTitlesDisableSign);
}

extension type ModulesDisenchantLootTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesDisenchantLootTemplateColumnsTerms<R> get columns => ModulesDisenchantLootTemplateColumnsTerms._(_emit);
  ModulesDisenchantLootTemplateFieldsTerms<R> get fields => ModulesDisenchantLootTemplateFieldsTerms._(_emit);
  R rQuoteFallingTemplate(String reference) => _emit(_Id.modulesDisenchantLootTemplateRQuoteFallingTemplate, [reference]);
}

extension type ModulesDisenchantLootTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(_Id.modulesDisenchantLootTemplateColumnsChance);
  R get decompositionTemplateId => _emit(_Id.modulesDisenchantLootTemplateColumnsDecompositionTemplateId);
  R get itemLineMarking => _emit(_Id.modulesDisenchantLootTemplateColumnsItemLineMarking);
  R get maxCount => _emit(_Id.modulesDisenchantLootTemplateColumnsMaxCount);
  R get minCount => _emit(_Id.modulesDisenchantLootTemplateColumnsMinCount);
  R get referenceTemplates => _emit(_Id.modulesDisenchantLootTemplateColumnsReferenceTemplates);
}

extension type ModulesDisenchantLootTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(_Id.modulesDisenchantLootTemplateFieldsChance);
  R get comment => _emit(_Id.modulesDisenchantLootTemplateFieldsComment);
  R get entry => _emit(_Id.modulesDisenchantLootTemplateFieldsEntry);
  R get groupId => _emit(_Id.modulesDisenchantLootTemplateFieldsGroupId);
  R get item => _emit(_Id.modulesDisenchantLootTemplateFieldsItem);
  R get item2 => _emit(_Id.modulesDisenchantLootTemplateFieldsItem2);
  R get lootMode => _emit(_Id.modulesDisenchantLootTemplateFieldsLootMode);
  R get maxCount => _emit(_Id.modulesDisenchantLootTemplateFieldsMaxCount);
  R get minCount => _emit(_Id.modulesDisenchantLootTemplateFieldsMinCount);
  R get questRequired => _emit(_Id.modulesDisenchantLootTemplateFieldsQuestRequired);
  R get reference => _emit(_Id.modulesDisenchantLootTemplateFieldsReference);
}

extension type ModulesDungeonAccessTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesDungeonAccessTemplateColumnsTerms<R> get columns => ModulesDungeonAccessTemplateColumnsTerms._(_emit);
  ModulesDungeonAccessTemplateFieldsTerms<R> get fields => ModulesDungeonAccessTemplateFieldsTerms._(_emit);
  ModulesDungeonAccessTemplateTitlesTerms<R> get titles => ModulesDungeonAccessTemplateTitlesTerms._(_emit);
}

extension type ModulesDungeonAccessTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get appliedCamps => _emit(_Id.modulesDungeonAccessTemplateColumnsAppliedCamps);
  R get comment => _emit(_Id.modulesDungeonAccessTemplateColumnsComment);
  R get condition => _emit(_Id.modulesDungeonAccessTemplateColumnsCondition);
  R get conditionDifficultyId => _emit(_Id.modulesDungeonAccessTemplateColumnsConditionDifficultyId);
  R get justCheckTheCaptain => _emit(_Id.modulesDungeonAccessTemplateColumnsJustCheckTheCaptain);
  R get map => _emit(_Id.modulesDungeonAccessTemplateColumnsMap);
  R get maxLevel => _emit(_Id.modulesDungeonAccessTemplateColumnsMaxLevel);
  R get minLevel => _emit(_Id.modulesDungeonAccessTemplateColumnsMinLevel);
  R get minimumEquivalent => _emit(_Id.modulesDungeonAccessTemplateColumnsMinimumEquivalent);
  R get priority => _emit(_Id.modulesDungeonAccessTemplateColumnsPriority);
  R get targetNumber => _emit(_Id.modulesDungeonAccessTemplateColumnsTargetNumber);
}

extension type ModulesDungeonAccessTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get comment => _emit(_Id.modulesDungeonAccessTemplateFieldsComment);
  R get difficulty => _emit(_Id.modulesDungeonAccessTemplateFieldsDifficulty);
  R get dungeonAccessId => _emit(_Id.modulesDungeonAccessTemplateFieldsDungeonAccessId);
  R get faction => _emit(_Id.modulesDungeonAccessTemplateFieldsFaction);
  R get id => _emit(_Id.modulesDungeonAccessTemplateFieldsId);
  R get leaderOnly => _emit(_Id.modulesDungeonAccessTemplateFieldsLeaderOnly);
  R get mapId => _emit(_Id.modulesDungeonAccessTemplateFieldsMapId);
  R get maxLevel => _emit(_Id.modulesDungeonAccessTemplateFieldsMaxLevel);
  R get minAvgItemLevel => _emit(_Id.modulesDungeonAccessTemplateFieldsMinAvgItemLevel);
  R get minLevel => _emit(_Id.modulesDungeonAccessTemplateFieldsMinLevel);
  R get priority => _emit(_Id.modulesDungeonAccessTemplateFieldsPriority);
  R get requirementId => _emit(_Id.modulesDungeonAccessTemplateFieldsRequirementId);
  R get requirementNote => _emit(_Id.modulesDungeonAccessTemplateFieldsRequirementNote);
  R get requirementType => _emit(_Id.modulesDungeonAccessTemplateFieldsRequirementType);
}

extension type ModulesDungeonAccessTemplateTitlesTerms<R>._(_Emit<R> _emit) {
  R get editAccessConditions => _emit(_Id.modulesDungeonAccessTemplateTitlesEditAccessConditions);
  R get levelLimit => _emit(_Id.modulesDungeonAccessTemplateTitlesLevelLimit);
  R get newAccessConditions => _emit(_Id.modulesDungeonAccessTemplateTitlesNewAccessConditions);
}

extension type ModulesEmoteTextTerms<R>._(_Emit<R> _emit) {
  R get clearSlot => _emit(_Id.modulesEmoteTextClearSlot);
  ModulesEmoteTextColumnsTerms<R> get columns => ModulesEmoteTextColumnsTerms._(_emit);
  R get deleteSuccess => _emit(_Id.modulesEmoteTextDeleteSuccess);
  ModulesEmoteTextFieldsTerms<R> get fields => ModulesEmoteTextFieldsTerms._(_emit);
  R get openSlotDialog => _emit(_Id.modulesEmoteTextOpenSlotDialog);
  ModulesEmoteTextTitlesTerms<R> get titles => ModulesEmoteTextTitlesTerms._(_emit);
}

extension type ModulesEmoteTextColumnsTerms<R>._(_Emit<R> _emit) {
  R get chineseText => _emit(_Id.modulesEmoteTextColumnsChineseText);
  R get emoticons => _emit(_Id.modulesEmoteTextColumnsEmoticons);
  R get english => _emit(_Id.modulesEmoteTextColumnsEnglish);
  R get slots => _emit(_Id.modulesEmoteTextColumnsSlots);
  R get textId => _emit(_Id.modulesEmoteTextColumnsTextId);
}

extension type ModulesEmoteTextFieldsTerms<R>._(_Emit<R> _emit) {
  R get emoteID => _emit(_Id.modulesEmoteTextFieldsEmoteID);
  R get emoteText0 => _emit(_Id.modulesEmoteTextFieldsEmoteText0);
  R get emoteText1 => _emit(_Id.modulesEmoteTextFieldsEmoteText1);
  R get emoteText10 => _emit(_Id.modulesEmoteTextFieldsEmoteText10);
  R get emoteText11 => _emit(_Id.modulesEmoteTextFieldsEmoteText11);
  R get emoteText12 => _emit(_Id.modulesEmoteTextFieldsEmoteText12);
  R get emoteText13 => _emit(_Id.modulesEmoteTextFieldsEmoteText13);
  R get emoteText14 => _emit(_Id.modulesEmoteTextFieldsEmoteText14);
  R get emoteText15 => _emit(_Id.modulesEmoteTextFieldsEmoteText15);
  R get emoteText2 => _emit(_Id.modulesEmoteTextFieldsEmoteText2);
  R get emoteText3 => _emit(_Id.modulesEmoteTextFieldsEmoteText3);
  R get emoteText4 => _emit(_Id.modulesEmoteTextFieldsEmoteText4);
  R get emoteText5 => _emit(_Id.modulesEmoteTextFieldsEmoteText5);
  R get emoteText6 => _emit(_Id.modulesEmoteTextFieldsEmoteText6);
  R get emoteText7 => _emit(_Id.modulesEmoteTextFieldsEmoteText7);
  R get emoteText8 => _emit(_Id.modulesEmoteTextFieldsEmoteText8);
  R get emoteText9 => _emit(_Id.modulesEmoteTextFieldsEmoteText9);
  R get id => _emit(_Id.modulesEmoteTextFieldsId);
  R get name => _emit(_Id.modulesEmoteTextFieldsName);
  R get textLangZhCN => _emit(_Id.modulesEmoteTextFieldsTextLangZhCN);
  R get textlangFlags => _emit(_Id.modulesEmoteTextFieldsTextlangFlags);
}

extension type ModulesEmoteTextTitlesTerms<R>._(_Emit<R> _emit) {
  R get emoteText => _emit(_Id.modulesEmoteTextTitlesEmoteText);
  R get localizeEmoticonText => _emit(_Id.modulesEmoteTextTitlesLocalizeEmoticonText);
  R openSlotDialogTitle(String slotIndex) => _emit(_Id.modulesEmoteTextTitlesOpenSlotDialogTitle, [slotIndex]);
  R openSlotDialogTitle2(String slotIndex) => _emit(_Id.modulesEmoteTextTitlesOpenSlotDialogTitle2, [slotIndex]);
}

extension type ModulesFishingLootTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesFishingLootTemplateColumnsTerms<R> get columns => ModulesFishingLootTemplateColumnsTerms._(_emit);
  ModulesFishingLootTemplateFieldsTerms<R> get fields => ModulesFishingLootTemplateFieldsTerms._(_emit);
  R rQuoteFallingTemplate(String reference) => _emit(_Id.modulesFishingLootTemplateRQuoteFallingTemplate, [reference]);
}

extension type ModulesFishingLootTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get area => _emit(_Id.modulesFishingLootTemplateColumnsArea);
  R get chance => _emit(_Id.modulesFishingLootTemplateColumnsChance);
  R get itemLineMarking => _emit(_Id.modulesFishingLootTemplateColumnsItemLineMarking);
  R get maxCount => _emit(_Id.modulesFishingLootTemplateColumnsMaxCount);
  R get minCount => _emit(_Id.modulesFishingLootTemplateColumnsMinCount);
  R get referenceTemplates => _emit(_Id.modulesFishingLootTemplateColumnsReferenceTemplates);
}

extension type ModulesFishingLootTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(_Id.modulesFishingLootTemplateFieldsChance);
  R get comment => _emit(_Id.modulesFishingLootTemplateFieldsComment);
  R get entry => _emit(_Id.modulesFishingLootTemplateFieldsEntry);
  R get groupId => _emit(_Id.modulesFishingLootTemplateFieldsGroupId);
  R get item => _emit(_Id.modulesFishingLootTemplateFieldsItem);
  R get item2 => _emit(_Id.modulesFishingLootTemplateFieldsItem2);
  R get lootMode => _emit(_Id.modulesFishingLootTemplateFieldsLootMode);
  R get maxCount => _emit(_Id.modulesFishingLootTemplateFieldsMaxCount);
  R get minCount => _emit(_Id.modulesFishingLootTemplateFieldsMinCount);
  R get questRequired => _emit(_Id.modulesFishingLootTemplateFieldsQuestRequired);
  R get reference => _emit(_Id.modulesFishingLootTemplateFieldsReference);
}

extension type ModulesGameEventTerms<R>._(_Emit<R> _emit) {
  ModulesGameEventColumnsTerms<R> get columns => ModulesGameEventColumnsTerms._(_emit);
  R disablePeriod(String eventEntry) => _emit(_Id.modulesGameEventDisablePeriod, [eventEntry]);
  R enableDuringPeriod(String eventEntry) => _emit(_Id.modulesGameEventEnableDuringPeriod, [eventEntry]);
  ModulesGameEventFieldsTerms<R> get fields => ModulesGameEventFieldsTerms._(_emit);
  R periodHide(String eventEntry) => _emit(_Id.modulesGameEventPeriodHide, [eventEntry]);
  R periodUpdate(String eventEntry) => _emit(_Id.modulesGameEventPeriodUpdate, [eventEntry]);
  R showCreateDialogDescription(String eventEntry) => _emit(_Id.modulesGameEventShowCreateDialogDescription, [eventEntry]);
  R showCreateDialogDescription2(String eventEntry) => _emit(_Id.modulesGameEventShowCreateDialogDescription2, [eventEntry]);
  R showCreateDialogDescription3(String eventEntry) => _emit(_Id.modulesGameEventShowCreateDialogDescription3, [eventEntry]);
  R showEditDialogDescription(String eventEntry) => _emit(_Id.modulesGameEventShowEditDialogDescription, [eventEntry]);
  R showEditDialogDescription2(String eventEntry) => _emit(_Id.modulesGameEventShowEditDialogDescription2, [eventEntry]);
  R showEditDialogDescription3(String eventEntry) => _emit(_Id.modulesGameEventShowEditDialogDescription3, [eventEntry]);
  ModulesGameEventTitlesTerms<R> get titles => ModulesGameEventTitlesTerms._(_emit);
  R get unlimited => _emit(_Id.modulesGameEventUnlimited);
}

extension type ModulesGameEventColumnsTerms<R>._(_Emit<R> _emit) {
  R get biologicalGuid => _emit(_Id.modulesGameEventColumnsBiologicalGuid);
  R get businessmanGuid => _emit(_Id.modulesGameEventColumnsBusinessmanGuid);
  R get conditionsOfPurchaseId => _emit(_Id.modulesGameEventColumnsConditionsOfPurchaseId);
  R get creatureTemplate => _emit(_Id.modulesGameEventColumnsCreatureTemplate);
  R get eventType => _emit(_Id.modulesGameEventColumnsEventType);
  R get holidayId => _emit(_Id.modulesGameEventColumnsHolidayId);
  R get inventoryCeiling => _emit(_Id.modulesGameEventColumnsInventoryCeiling);
  R get item => _emit(_Id.modulesGameEventColumnsItem);
  R get nameOfBusinessman => _emit(_Id.modulesGameEventColumnsNameOfBusinessman);
  R get objectGuid => _emit(_Id.modulesGameEventColumnsObjectGuid);
  R get objectTemplate => _emit(_Id.modulesGameEventColumnsObjectTemplate);
  R get preEventDescription => _emit(_Id.modulesGameEventColumnsPreEventDescription);
  R get preEventId => _emit(_Id.modulesGameEventColumnsPreEventId);
  R get questId => _emit(_Id.modulesGameEventColumnsQuestId);
  R get refreshPoolDescription => _emit(_Id.modulesGameEventColumnsRefreshPoolDescription);
  R get refreshPoolId => _emit(_Id.modulesGameEventColumnsRefreshPoolId);
  R get synchronisingFolder => _emit(_Id.modulesGameEventColumnsSynchronisingFolder);
  R get taskName => _emit(_Id.modulesGameEventColumnsTaskName);
  R get triggerBehavior => _emit(_Id.modulesGameEventColumnsTriggerBehavior);
  R get value => _emit(_Id.modulesGameEventColumnsValue);
  R get value2 => _emit(_Id.modulesGameEventColumnsValue2);
}

extension type ModulesGameEventFieldsTerms<R>._(_Emit<R> _emit) {
  R get announce => _emit(_Id.modulesGameEventFieldsAnnounce);
  R get description => _emit(_Id.modulesGameEventFieldsDescription);
  R get endTime => _emit(_Id.modulesGameEventFieldsEndTime);
  R get eventEntry => _emit(_Id.modulesGameEventFieldsEventEntry);
  R get extendedCost => _emit(_Id.modulesGameEventFieldsExtendedCost);
  R get guid => _emit(_Id.modulesGameEventFieldsGuid);
  R get guid2 => _emit(_Id.modulesGameEventFieldsGuid2);
  R get guid3 => _emit(_Id.modulesGameEventFieldsGuid3);
  R get holiday => _emit(_Id.modulesGameEventFieldsHoliday);
  R get holidayStage => _emit(_Id.modulesGameEventFieldsHolidayStage);
  R get id => _emit(_Id.modulesGameEventFieldsId);
  R get id2 => _emit(_Id.modulesGameEventFieldsId2);
  R get incrtime => _emit(_Id.modulesGameEventFieldsIncrtime);
  R get item => _emit(_Id.modulesGameEventFieldsItem);
  R get length => _emit(_Id.modulesGameEventFieldsLength);
  R get maxcount => _emit(_Id.modulesGameEventFieldsMaxcount);
  R get occurence => _emit(_Id.modulesGameEventFieldsOccurence);
  R get poolEntry => _emit(_Id.modulesGameEventFieldsPoolEntry);
  R get prerequisiteEvent => _emit(_Id.modulesGameEventFieldsPrerequisiteEvent);
  R get quest => _emit(_Id.modulesGameEventFieldsQuest);
  R get questId => _emit(_Id.modulesGameEventFieldsQuestId);
  R get slot => _emit(_Id.modulesGameEventFieldsSlot);
  R get startTime => _emit(_Id.modulesGameEventFieldsStartTime);
  R get worldEvent => _emit(_Id.modulesGameEventFieldsWorldEvent);
}

extension type ModulesGameEventTitlesTerms<R>._(_Emit<R> _emit) {
  R get addAnEventObject => _emit(_Id.modulesGameEventTitlesAddAnEventObject);
  R get addPreEvents => _emit(_Id.modulesGameEventTitlesAddPreEvents);
  R get additionalSeasonalTasks => _emit(_Id.modulesGameEventTitlesAdditionalSeasonalTasks);
  R get editBiologicalTasks => _emit(_Id.modulesGameEventTitlesEditBiologicalTasks);
  R get editEventCommodities => _emit(_Id.modulesGameEventTitlesEditEventCommodities);
  R get editEventObject => _emit(_Id.modulesGameEventTitlesEditEventObject);
  R get editEventOrganism => _emit(_Id.modulesGameEventTitlesEditEventOrganism);
  R get editEventRefreshPool => _emit(_Id.modulesGameEventTitlesEditEventRefreshPool);
  R get editObjectTasks => _emit(_Id.modulesGameEventTitlesEditObjectTasks);
  R get editPreEvents => _emit(_Id.modulesGameEventTitlesEditPreEvents);
  R get editSeasonTasks => _emit(_Id.modulesGameEventTitlesEditSeasonTasks);
  R get newBiologicalTask => _emit(_Id.modulesGameEventTitlesNewBiologicalTask);
  R get newEventCommodity => _emit(_Id.modulesGameEventTitlesNewEventCommodity);
  R get newEventOrganism => _emit(_Id.modulesGameEventTitlesNewEventOrganism);
  R get newEventRefreshPool => _emit(_Id.modulesGameEventTitlesNewEventRefreshPool);
  R get newObjectTask => _emit(_Id.modulesGameEventTitlesNewObjectTask);
  R get timeAndCycle => _emit(_Id.modulesGameEventTitlesTimeAndCycle);
}

extension type ModulesGameObjectTerms<R>._(_Emit<R> _emit) {
  ModulesGameObjectColumnsTerms<R> get columns => ModulesGameObjectColumnsTerms._(_emit);
  ModulesGameObjectFieldsTerms<R> get fields => ModulesGameObjectFieldsTerms._(_emit);
  R get positionRotate => _emit(_Id.modulesGameObjectPositionRotate);
  R get refreshAndScript => _emit(_Id.modulesGameObjectRefreshAndScript);
  R template(String templateId) => _emit(_Id.modulesGameObjectTemplate, [templateId]);
  ModulesGameObjectTitlesTerms<R> get titles => ModulesGameObjectTitlesTerms._(_emit);
}

extension type ModulesGameObjectColumnsTerms<R>._(_Emit<R> _emit) {
  R get area => _emit(_Id.modulesGameObjectColumnsArea);
  R get coordinatesXYZ => _emit(_Id.modulesGameObjectColumnsCoordinatesXYZ);
  R get map => _emit(_Id.modulesGameObjectColumnsMap);
  R get refreshTimeSecs => _emit(_Id.modulesGameObjectColumnsRefreshTimeSecs);
  R get subregion => _emit(_Id.modulesGameObjectColumnsSubregion);
  R get templateName => _emit(_Id.modulesGameObjectColumnsTemplateName);
}

extension type ModulesGameObjectFieldsTerms<R>._(_Emit<R> _emit) {
  R get animProgress => _emit(_Id.modulesGameObjectFieldsAnimProgress);
  R get areaId => _emit(_Id.modulesGameObjectFieldsAreaId);
  R get id => _emit(_Id.modulesGameObjectFieldsId);
  R get invisibilityType => _emit(_Id.modulesGameObjectFieldsInvisibilityType);
  R get invisibilityValue => _emit(_Id.modulesGameObjectFieldsInvisibilityValue);
  R get mapId => _emit(_Id.modulesGameObjectFieldsMapId);
  R get orientation => _emit(_Id.modulesGameObjectFieldsOrientation);
  R get parentRotation0 => _emit(_Id.modulesGameObjectFieldsParentRotation0);
  R get parentRotation1 => _emit(_Id.modulesGameObjectFieldsParentRotation1);
  R get parentRotation2 => _emit(_Id.modulesGameObjectFieldsParentRotation2);
  R get parentRotation3 => _emit(_Id.modulesGameObjectFieldsParentRotation3);
  R get phaseMask => _emit(_Id.modulesGameObjectFieldsPhaseMask);
  R get positionX => _emit(_Id.modulesGameObjectFieldsPositionX);
  R get positionY => _emit(_Id.modulesGameObjectFieldsPositionY);
  R get positionZ => _emit(_Id.modulesGameObjectFieldsPositionZ);
  R get rotation0 => _emit(_Id.modulesGameObjectFieldsRotation0);
  R get rotation1 => _emit(_Id.modulesGameObjectFieldsRotation1);
  R get rotation2 => _emit(_Id.modulesGameObjectFieldsRotation2);
  R get rotation3 => _emit(_Id.modulesGameObjectFieldsRotation3);
  R get scriptName => _emit(_Id.modulesGameObjectFieldsScriptName);
  R get spawnComment => _emit(_Id.modulesGameObjectFieldsSpawnComment);
  R get spawnMask => _emit(_Id.modulesGameObjectFieldsSpawnMask);
  R get spawnTimeSecs => _emit(_Id.modulesGameObjectFieldsSpawnTimeSecs);
  R get state => _emit(_Id.modulesGameObjectFieldsState);
  R get zoneId => _emit(_Id.modulesGameObjectFieldsZoneId);
}

extension type ModulesGameObjectTitlesTerms<R>._(_Emit<R> _emit) {
  R get addAnExampleOfGameObject => _emit(_Id.modulesGameObjectTitlesAddAnExampleOfGameObject);
  R get editAnExampleOfTheObject => _emit(_Id.modulesGameObjectTitlesEditAnExampleOfTheObject);
  R get parentRotate => _emit(_Id.modulesGameObjectTitlesParentRotate);
  R get positionRotate => _emit(_Id.modulesGameObjectTitlesPositionRotate);
  R get refreshAndScript => _emit(_Id.modulesGameObjectTitlesRefreshAndScript);
}

extension type ModulesGameObjectTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesGameObjectTemplateColumnsTerms<R> get columns => ModulesGameObjectTemplateColumnsTerms._(_emit);
  R get disabledTabTooltips => _emit(_Id.modulesGameObjectTemplateDisabledTabTooltips);
  ModulesGameObjectTemplateFieldsTerms<R> get fields => ModulesGameObjectTemplateFieldsTerms._(_emit);
  R get no => _emit(_Id.modulesGameObjectTemplateNo);
  R get onlyTreasureBoxAndFishPoint => _emit(_Id.modulesGameObjectTemplateOnlyTreasureBoxAndFishPoint);
  R quoteDropTemplate(String reference) => _emit(_Id.modulesGameObjectTemplateQuoteDropTemplate, [reference]);
  ModulesGameObjectTemplateTitlesTerms<R> get titles => ModulesGameObjectTemplateTitlesTerms._(_emit);
  R get yes => _emit(_Id.modulesGameObjectTemplateYes);
}

extension type ModulesGameObjectTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get build => _emit(_Id.modulesGameObjectTemplateColumnsBuild);
  R get chance => _emit(_Id.modulesGameObjectTemplateColumnsChance);
  R get count => _emit(_Id.modulesGameObjectTemplateColumnsCount);
  R get dimensions => _emit(_Id.modulesGameObjectTemplateColumnsDimensions);
  R get group => _emit(_Id.modulesGameObjectTemplateColumnsGroup);
  R get itemId => _emit(_Id.modulesGameObjectTemplateColumnsItemId);
  R get itemName => _emit(_Id.modulesGameObjectTemplateColumnsItemName);
  R get labelIndex => _emit(_Id.modulesGameObjectTemplateColumnsLabelIndex);
  R get quest => _emit(_Id.modulesGameObjectTemplateColumnsQuest);
  R get type => _emit(_Id.modulesGameObjectTemplateColumnsType);
}

extension type ModulesGameObjectTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get castBarCaption => _emit(_Id.modulesGameObjectTemplateFieldsCastBarCaption);
  R get chance => _emit(_Id.modulesGameObjectTemplateFieldsChance);
  R get comment => _emit(_Id.modulesGameObjectTemplateFieldsComment);
  R display(String labelIndex) => _emit(_Id.modulesGameObjectTemplateFieldsDisplay, [labelIndex]);
  R get displayId => _emit(_Id.modulesGameObjectTemplateFieldsDisplayId);
  R get entry => _emit(_Id.modulesGameObjectTemplateFieldsEntry);
  R get entry2 => _emit(_Id.modulesGameObjectTemplateFieldsEntry2);
  R get faction => _emit(_Id.modulesGameObjectTemplateFieldsFaction);
  R get flags => _emit(_Id.modulesGameObjectTemplateFieldsFlags);
  R get gameObjectEntry => _emit(_Id.modulesGameObjectTemplateFieldsGameObjectEntry);
  R get groupId => _emit(_Id.modulesGameObjectTemplateFieldsGroupId);
  R get iconName => _emit(_Id.modulesGameObjectTemplateFieldsIconName);
  R get idx => _emit(_Id.modulesGameObjectTemplateFieldsIdx);
  R get item => _emit(_Id.modulesGameObjectTemplateFieldsItem);
  R get item2 => _emit(_Id.modulesGameObjectTemplateFieldsItem2);
  R get itemId => _emit(_Id.modulesGameObjectTemplateFieldsItemId);
  R get lootMode => _emit(_Id.modulesGameObjectTemplateFieldsLootMode);
  R get maxCount => _emit(_Id.modulesGameObjectTemplateFieldsMaxCount);
  R get maxgold => _emit(_Id.modulesGameObjectTemplateFieldsMaxgold);
  R get minCount => _emit(_Id.modulesGameObjectTemplateFieldsMinCount);
  R get mingold => _emit(_Id.modulesGameObjectTemplateFieldsMingold);
  R get name => _emit(_Id.modulesGameObjectTemplateFieldsName);
  R get questRequired => _emit(_Id.modulesGameObjectTemplateFieldsQuestRequired);
  R get reference => _emit(_Id.modulesGameObjectTemplateFieldsReference);
  R get scriptName => _emit(_Id.modulesGameObjectTemplateFieldsScriptName);
  R get size => _emit(_Id.modulesGameObjectTemplateFieldsSize);
  R get type => _emit(_Id.modulesGameObjectTemplateFieldsType);
  R get unk1 => _emit(_Id.modulesGameObjectTemplateFieldsUnk1);
  R get verifiedBuild => _emit(_Id.modulesGameObjectTemplateFieldsVerifiedBuild);
}

extension type ModulesGameObjectTemplateTitlesTerms<R>._(_Emit<R> _emit) {
  R get addDrop => _emit(_Id.modulesGameObjectTemplateTitlesAddDrop);
  R get aiScript => _emit(_Id.modulesGameObjectTemplateTitlesAiScript);
  R get dynamicData => _emit(_Id.modulesGameObjectTemplateTitlesDynamicData);
  R get editFall => _emit(_Id.modulesGameObjectTemplateTitlesEditFall);
  R get editTaskItems => _emit(_Id.modulesGameObjectTemplateTitlesEditTaskItems);
  R get gameObjectMarker => _emit(_Id.modulesGameObjectTemplateTitlesGameObjectMarker);
  R get moneyAndDecoration => _emit(_Id.modulesGameObjectTemplateTitlesMoneyAndDecoration);
  R get newTaskItems => _emit(_Id.modulesGameObjectTemplateTitlesNewTaskItems);
  R get typeAndAppearance => _emit(_Id.modulesGameObjectTemplateTitlesTypeAndAppearance);
}

extension type ModulesGameTeleTerms<R>._(_Emit<R> _emit) {
  ModulesGameTeleColumnsTerms<R> get columns => ModulesGameTeleColumnsTerms._(_emit);
  ModulesGameTeleFieldsTerms<R> get fields => ModulesGameTeleFieldsTerms._(_emit);
  ModulesGameTeleTitlesTerms<R> get titles => ModulesGameTeleTitlesTerms._(_emit);
}

extension type ModulesGameTeleColumnsTerms<R>._(_Emit<R> _emit) {
  R get map => _emit(_Id.modulesGameTeleColumnsMap);
  R get orientation => _emit(_Id.modulesGameTeleColumnsOrientation);
  R get xCoordinates => _emit(_Id.modulesGameTeleColumnsXCoordinates);
  R get yCoordinates => _emit(_Id.modulesGameTeleColumnsYCoordinates);
  R get zCoordinates => _emit(_Id.modulesGameTeleColumnsZCoordinates);
}

extension type ModulesGameTeleFieldsTerms<R>._(_Emit<R> _emit) {
  R get id => _emit(_Id.modulesGameTeleFieldsId);
  R get map => _emit(_Id.modulesGameTeleFieldsMap);
  R get name => _emit(_Id.modulesGameTeleFieldsName);
  R get orientation => _emit(_Id.modulesGameTeleFieldsOrientation);
  R get positionX => _emit(_Id.modulesGameTeleFieldsPositionX);
  R get positionY => _emit(_Id.modulesGameTeleFieldsPositionY);
  R get positionZ => _emit(_Id.modulesGameTeleFieldsPositionZ);
}

extension type ModulesGameTeleTitlesTerms<R>._(_Emit<R> _emit) {
  R get targetCoordinates => _emit(_Id.modulesGameTeleTitlesTargetCoordinates);
}

extension type ModulesGemPropertyTerms<R>._(_Emit<R> _emit) {
  ModulesGemPropertyColumnsTerms<R> get columns => ModulesGemPropertyColumnsTerms._(_emit);
  ModulesGemPropertyFieldsTerms<R> get fields => ModulesGemPropertyFieldsTerms._(_emit);
}

extension type ModulesGemPropertyColumnsTerms<R>._(_Emit<R> _emit) {
  R get itemEnchantment => _emit(_Id.modulesGemPropertyColumnsItemEnchantment);
  R get jewelColour => _emit(_Id.modulesGemPropertyColumnsJewelColour);
}

extension type ModulesGemPropertyFieldsTerms<R>._(_Emit<R> _emit) {
  R get enchantID => _emit(_Id.modulesGemPropertyFieldsEnchantID);
  R get id => _emit(_Id.modulesGemPropertyFieldsId);
  R get maxcountinv => _emit(_Id.modulesGemPropertyFieldsMaxcountinv);
  R get maxcountitem => _emit(_Id.modulesGemPropertyFieldsMaxcountitem);
  R get type => _emit(_Id.modulesGemPropertyFieldsType);
}

extension type ModulesGlyphPropertyTerms<R>._(_Emit<R> _emit) {
  ModulesGlyphPropertyColumnsTerms<R> get columns => ModulesGlyphPropertyColumnsTerms._(_emit);
  ModulesGlyphPropertyFieldsTerms<R> get fields => ModulesGlyphPropertyFieldsTerms._(_emit);
}

extension type ModulesGlyphPropertyColumnsTerms<R>._(_Emit<R> _emit) {
  R get magicDescription => _emit(_Id.modulesGlyphPropertyColumnsMagicDescription);
  R get sculptureType => _emit(_Id.modulesGlyphPropertyColumnsSculptureType);
  R get spell => _emit(_Id.modulesGlyphPropertyColumnsSpell);
}

extension type ModulesGlyphPropertyFieldsTerms<R>._(_Emit<R> _emit) {
  R get glyphSlotFlags => _emit(_Id.modulesGlyphPropertyFieldsGlyphSlotFlags);
  R get id => _emit(_Id.modulesGlyphPropertyFieldsId);
  R get spellID => _emit(_Id.modulesGlyphPropertyFieldsSpellID);
  R get spellIconID => _emit(_Id.modulesGlyphPropertyFieldsSpellIconID);
}

extension type ModulesGossipMenuTerms<R>._(_Emit<R> _emit) {
  ModulesGossipMenuColumnsTerms<R> get columns => ModulesGossipMenuColumnsTerms._(_emit);
  ModulesGossipMenuFieldsTerms<R> get fields => ModulesGossipMenuFieldsTerms._(_emit);
  R get optionsAndConfirmationText => _emit(_Id.modulesGossipMenuOptionsAndConfirmationText);
  ModulesGossipMenuTitlesTerms<R> get titles => ModulesGossipMenuTitlesTerms._(_emit);
}

extension type ModulesGossipMenuColumnsTerms<R>._(_Emit<R> _emit) {
  R get icon => _emit(_Id.modulesGossipMenuColumnsIcon);
  R get optionId => _emit(_Id.modulesGossipMenuColumnsOptionId);
  R get requiredNpcLogo => _emit(_Id.modulesGossipMenuColumnsRequiredNpcLogo);
  R get targetMenuId => _emit(_Id.modulesGossipMenuColumnsTargetMenuId);
  R get text => _emit(_Id.modulesGossipMenuColumnsText);
  R get textNumbering => _emit(_Id.modulesGossipMenuColumnsTextNumbering);
  R get type => _emit(_Id.modulesGossipMenuColumnsType);
}

extension type ModulesGossipMenuFieldsTerms<R>._(_Emit<R> _emit) {
  R get actionPoiId => _emit(_Id.modulesGossipMenuFieldsActionPoiId);
  R get boxBroadcastTextId => _emit(_Id.modulesGossipMenuFieldsBoxBroadcastTextId);
  R get boxCoded => _emit(_Id.modulesGossipMenuFieldsBoxCoded);
  R get boxMoney => _emit(_Id.modulesGossipMenuFieldsBoxMoney);
  R get boxText => _emit(_Id.modulesGossipMenuFieldsBoxText);
  R get menuId => _emit(_Id.modulesGossipMenuFieldsMenuId);
  R get optionBroadcastTextId => _emit(_Id.modulesGossipMenuFieldsOptionBroadcastTextId);
  R get optionIcon => _emit(_Id.modulesGossipMenuFieldsOptionIcon);
  R get optionId => _emit(_Id.modulesGossipMenuFieldsOptionId);
  R get optionNpcFlag => _emit(_Id.modulesGossipMenuFieldsOptionNpcFlag);
  R get optionText => _emit(_Id.modulesGossipMenuFieldsOptionText);
  R get optionType => _emit(_Id.modulesGossipMenuFieldsOptionType);
  R get textId => _emit(_Id.modulesGossipMenuFieldsTextId);
  R get verifiedBuild => _emit(_Id.modulesGossipMenuFieldsVerifiedBuild);
}

extension type ModulesGossipMenuTitlesTerms<R>._(_Emit<R> _emit) {
  R get editOptions => _emit(_Id.modulesGossipMenuTitlesEditOptions);
  R get newOptions => _emit(_Id.modulesGossipMenuTitlesNewOptions);
}

extension type ModulesGossipMenuOptionTerms<R>._(_Emit<R> _emit) {
  ModulesGossipMenuOptionColumnsTerms<R> get columns => ModulesGossipMenuOptionColumnsTerms._(_emit);
  ModulesGossipMenuOptionFieldsTerms<R> get fields => ModulesGossipMenuOptionFieldsTerms._(_emit);
  ModulesGossipMenuOptionTitlesTerms<R> get titles => ModulesGossipMenuOptionTitlesTerms._(_emit);
}

extension type ModulesGossipMenuOptionColumnsTerms<R>._(_Emit<R> _emit) {
  R get menuId => _emit(_Id.modulesGossipMenuOptionColumnsMenuId);
  R get optionId => _emit(_Id.modulesGossipMenuOptionColumnsOptionId);
  R get optionText => _emit(_Id.modulesGossipMenuOptionColumnsOptionText);
  R get targetMenuId => _emit(_Id.modulesGossipMenuOptionColumnsTargetMenuId);
  R get type => _emit(_Id.modulesGossipMenuOptionColumnsType);
}

extension type ModulesGossipMenuOptionFieldsTerms<R>._(_Emit<R> _emit) {
  R get actionMenuId => _emit(_Id.modulesGossipMenuOptionFieldsActionMenuId);
  R get actionMenuId2 => _emit(_Id.modulesGossipMenuOptionFieldsActionMenuId2);
  R get actionMenuId3 => _emit(_Id.modulesGossipMenuOptionFieldsActionMenuId3);
  R get actionPoiId => _emit(_Id.modulesGossipMenuOptionFieldsActionPoiId);
  R get boxBroadcastTextId => _emit(_Id.modulesGossipMenuOptionFieldsBoxBroadcastTextId);
  R get boxCoded => _emit(_Id.modulesGossipMenuOptionFieldsBoxCoded);
  R get boxMoney => _emit(_Id.modulesGossipMenuOptionFieldsBoxMoney);
  R get boxText => _emit(_Id.modulesGossipMenuOptionFieldsBoxText);
  R get menuId => _emit(_Id.modulesGossipMenuOptionFieldsMenuId);
  R get optionBroadcastTextId => _emit(_Id.modulesGossipMenuOptionFieldsOptionBroadcastTextId);
  R get optionIcon => _emit(_Id.modulesGossipMenuOptionFieldsOptionIcon);
  R get optionId => _emit(_Id.modulesGossipMenuOptionFieldsOptionId);
  R get optionNpcFlag => _emit(_Id.modulesGossipMenuOptionFieldsOptionNpcFlag);
  R get optionText => _emit(_Id.modulesGossipMenuOptionFieldsOptionText);
  R get optionType => _emit(_Id.modulesGossipMenuOptionFieldsOptionType);
  R get verifiedBuild => _emit(_Id.modulesGossipMenuOptionFieldsVerifiedBuild);
}

extension type ModulesGossipMenuOptionTitlesTerms<R>._(_Emit<R> _emit) {
  R get optionsAndConfirmationText => _emit(_Id.modulesGossipMenuOptionTitlesOptionsAndConfirmationText);
}

extension type ModulesHolidayTerms<R>._(_Emit<R> _emit) {
  ModulesHolidayColumnsTerms<R> get columns => ModulesHolidayColumnsTerms._(_emit);
  ModulesHolidayFieldsTerms<R> get fields => ModulesHolidayFieldsTerms._(_emit);
  ModulesHolidayTitlesTerms<R> get titles => ModulesHolidayTitlesTerms._(_emit);
}

extension type ModulesHolidayColumnsTerms<R>._(_Emit<R> _emit) {
  R get calendarTextureFile => _emit(_Id.modulesHolidayColumnsCalendarTextureFile);
  R get holidayNameId => _emit(_Id.modulesHolidayColumnsHolidayNameId);
}

extension type ModulesHolidayFieldsTerms<R>._(_Emit<R> _emit) {
  R get calendarFilterType => _emit(_Id.modulesHolidayFieldsCalendarFilterType);
  R get flags => _emit(_Id.modulesHolidayFieldsFlags);
  R get flags0 => _emit(_Id.modulesHolidayFieldsFlags0);
  R get flags1 => _emit(_Id.modulesHolidayFieldsFlags1);
  R get flags2 => _emit(_Id.modulesHolidayFieldsFlags2);
  R get flags3 => _emit(_Id.modulesHolidayFieldsFlags3);
  R get flags4 => _emit(_Id.modulesHolidayFieldsFlags4);
  R get flags5 => _emit(_Id.modulesHolidayFieldsFlags5);
  R get flags6 => _emit(_Id.modulesHolidayFieldsFlags6);
  R get flags7 => _emit(_Id.modulesHolidayFieldsFlags7);
  R get flags8 => _emit(_Id.modulesHolidayFieldsFlags8);
  R get flags9 => _emit(_Id.modulesHolidayFieldsFlags9);
  R get holidayDescriptionId => _emit(_Id.modulesHolidayFieldsHolidayDescriptionId);
  R get holidayNameId => _emit(_Id.modulesHolidayFieldsHolidayNameId);
  R get id => _emit(_Id.modulesHolidayFieldsId);
  R get looping => _emit(_Id.modulesHolidayFieldsLooping);
  R get priority => _emit(_Id.modulesHolidayFieldsPriority);
  R get region => _emit(_Id.modulesHolidayFieldsRegion);
  R get textureFileName => _emit(_Id.modulesHolidayFieldsTextureFileName);
  R get value0 => _emit(_Id.modulesHolidayFieldsValue0);
  R get value02 => _emit(_Id.modulesHolidayFieldsValue02);
  R get value1 => _emit(_Id.modulesHolidayFieldsValue1);
  R get value10 => _emit(_Id.modulesHolidayFieldsValue10);
  R get value11 => _emit(_Id.modulesHolidayFieldsValue11);
  R get value110 => _emit(_Id.modulesHolidayFieldsValue110);
  R get value12 => _emit(_Id.modulesHolidayFieldsValue12);
  R get value13 => _emit(_Id.modulesHolidayFieldsValue13);
  R get value14 => _emit(_Id.modulesHolidayFieldsValue14);
  R get value15 => _emit(_Id.modulesHolidayFieldsValue15);
  R get value16 => _emit(_Id.modulesHolidayFieldsValue16);
  R get value17 => _emit(_Id.modulesHolidayFieldsValue17);
  R get value18 => _emit(_Id.modulesHolidayFieldsValue18);
  R get value19 => _emit(_Id.modulesHolidayFieldsValue19);
  R get value2 => _emit(_Id.modulesHolidayFieldsValue2);
  R get value20 => _emit(_Id.modulesHolidayFieldsValue20);
  R get value21 => _emit(_Id.modulesHolidayFieldsValue21);
  R get value22 => _emit(_Id.modulesHolidayFieldsValue22);
  R get value23 => _emit(_Id.modulesHolidayFieldsValue23);
  R get value24 => _emit(_Id.modulesHolidayFieldsValue24);
  R get value25 => _emit(_Id.modulesHolidayFieldsValue25);
  R get value26 => _emit(_Id.modulesHolidayFieldsValue26);
  R get value3 => _emit(_Id.modulesHolidayFieldsValue3);
  R get value32 => _emit(_Id.modulesHolidayFieldsValue32);
  R get value4 => _emit(_Id.modulesHolidayFieldsValue4);
  R get value42 => _emit(_Id.modulesHolidayFieldsValue42);
  R get value5 => _emit(_Id.modulesHolidayFieldsValue5);
  R get value52 => _emit(_Id.modulesHolidayFieldsValue52);
  R get value6 => _emit(_Id.modulesHolidayFieldsValue6);
  R get value62 => _emit(_Id.modulesHolidayFieldsValue62);
  R get value7 => _emit(_Id.modulesHolidayFieldsValue7);
  R get value72 => _emit(_Id.modulesHolidayFieldsValue72);
  R get value8 => _emit(_Id.modulesHolidayFieldsValue8);
  R get value82 => _emit(_Id.modulesHolidayFieldsValue82);
  R get value9 => _emit(_Id.modulesHolidayFieldsValue9);
  R get value92 => _emit(_Id.modulesHolidayFieldsValue92);
}

extension type ModulesHolidayTitlesTerms<R>._(_Emit<R> _emit) {
  R get organisation => _emit(_Id.modulesHolidayTitlesOrganisation);
  R get periodDurationHours => _emit(_Id.modulesHolidayTitlesPeriodDurationHours);
  R get triggerDateEncoding => _emit(_Id.modulesHolidayTitlesTriggerDateEncoding);
}

extension type ModulesInstanceTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesInstanceTemplateColumnsTerms<R> get columns => ModulesInstanceTemplateColumnsTerms._(_emit);
  ModulesInstanceTemplateFieldsTerms<R> get fields => ModulesInstanceTemplateFieldsTerms._(_emit);
}

extension type ModulesInstanceTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get fatherMap => _emit(_Id.modulesInstanceTemplateColumnsFatherMap);
  R get mapName => _emit(_Id.modulesInstanceTemplateColumnsMapName);
  R get mapNumber => _emit(_Id.modulesInstanceTemplateColumnsMapNumber);
  R get permissionToRide => _emit(_Id.modulesInstanceTemplateColumnsPermissionToRide);
  R get script => _emit(_Id.modulesInstanceTemplateColumnsScript);
}

extension type ModulesInstanceTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get allowMount => _emit(_Id.modulesInstanceTemplateFieldsAllowMount);
  R get map => _emit(_Id.modulesInstanceTemplateFieldsMap);
  R get parent => _emit(_Id.modulesInstanceTemplateFieldsParent);
  R get script => _emit(_Id.modulesInstanceTemplateFieldsScript);
}

extension type ModulesItemDisplayInfoTerms<R>._(_Emit<R> _emit) {
  ModulesItemDisplayInfoColumnsTerms<R> get columns => ModulesItemDisplayInfoColumnsTerms._(_emit);
  ModulesItemDisplayInfoFieldsTerms<R> get fields => ModulesItemDisplayInfoFieldsTerms._(_emit);
  ModulesItemDisplayInfoTitlesTerms<R> get titles => ModulesItemDisplayInfoTitlesTerms._(_emit);
}

extension type ModulesItemDisplayInfoColumnsTerms<R>._(_Emit<R> _emit) {
  R get modelName => _emit(_Id.modulesItemDisplayInfoColumnsModelName);
  R get objectIcon => _emit(_Id.modulesItemDisplayInfoColumnsObjectIcon);
}

extension type ModulesItemDisplayInfoFieldsTerms<R>._(_Emit<R> _emit) {
  R get aTorsoSticker => _emit(_Id.modulesItemDisplayInfoFieldsATorsoSticker);
  R get aTorsoSticker2 => _emit(_Id.modulesItemDisplayInfoFieldsATorsoSticker2);
  R get flags => _emit(_Id.modulesItemDisplayInfoFieldsFlags);
  R get footpad => _emit(_Id.modulesItemDisplayInfoFieldsFootpad);
  R get groupSoundIndex => _emit(_Id.modulesItemDisplayInfoFieldsGroupSoundIndex);
  R get handpad => _emit(_Id.modulesItemDisplayInfoFieldsHandpad);
  R get helmetSVisible => _emit(_Id.modulesItemDisplayInfoFieldsHelmetSVisible);
  R get id => _emit(_Id.modulesItemDisplayInfoFieldsId);
  R get itemVisual => _emit(_Id.modulesItemDisplayInfoFieldsItemVisual);
  R get leftModel => _emit(_Id.modulesItemDisplayInfoFieldsLeftModel);
  R get leftModelSticker => _emit(_Id.modulesItemDisplayInfoFieldsLeftModelSticker);
  R get lowerArmPap => _emit(_Id.modulesItemDisplayInfoFieldsLowerArmPap);
  R get lowerLegPixmap => _emit(_Id.modulesItemDisplayInfoFieldsLowerLegPixmap);
  R get mainIcon => _emit(_Id.modulesItemDisplayInfoFieldsMainIcon);
  R get particleColorId => _emit(_Id.modulesItemDisplayInfoFieldsParticleColorId);
  R get rightModel => _emit(_Id.modulesItemDisplayInfoFieldsRightModel);
  R get rightModelTab => _emit(_Id.modulesItemDisplayInfoFieldsRightModelTab);
  R get spellVisualId => _emit(_Id.modulesItemDisplayInfoFieldsSpellVisualId);
  R get subIcon => _emit(_Id.modulesItemDisplayInfoFieldsSubIcon);
  R get theHelmetIsVisible => _emit(_Id.modulesItemDisplayInfoFieldsTheHelmetIsVisible);
  R get topArmMap => _emit(_Id.modulesItemDisplayInfoFieldsTopArmMap);
  R get topLegSticker => _emit(_Id.modulesItemDisplayInfoFieldsTopLegSticker);
  R get value0 => _emit(_Id.modulesItemDisplayInfoFieldsValue0);
  R get value1 => _emit(_Id.modulesItemDisplayInfoFieldsValue1);
  R get value2 => _emit(_Id.modulesItemDisplayInfoFieldsValue2);
}

extension type ModulesItemDisplayInfoTitlesTerms<R>._(_Emit<R> _emit) {
  R get armourPatches => _emit(_Id.modulesItemDisplayInfoTitlesArmourPatches);
  R get geometryAndHelmets => _emit(_Id.modulesItemDisplayInfoTitlesGeometryAndHelmets);
  R get iconsAndModels => _emit(_Id.modulesItemDisplayInfoTitlesIconsAndModels);
}

extension type ModulesItemEnchantmentTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesItemEnchantmentTemplateColumnsTerms<R> get columns => ModulesItemEnchantmentTemplateColumnsTerms._(_emit);
  ModulesItemEnchantmentTemplateFieldsTerms<R> get fields => ModulesItemEnchantmentTemplateFieldsTerms._(_emit);
}

extension type ModulesItemEnchantmentTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(_Id.modulesItemEnchantmentTemplateColumnsChance);
  R get iD => _emit(_Id.modulesItemEnchantmentTemplateColumnsID);
  R get phraseId => _emit(_Id.modulesItemEnchantmentTemplateColumnsPhraseId);
  R get referenceType => _emit(_Id.modulesItemEnchantmentTemplateColumnsReferenceType);
  R get threadName => _emit(_Id.modulesItemEnchantmentTemplateColumnsThreadName);
}

extension type ModulesItemEnchantmentTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(_Id.modulesItemEnchantmentTemplateFieldsChance);
  R get ench => _emit(_Id.modulesItemEnchantmentTemplateFieldsEnch);
  R get ench2 => _emit(_Id.modulesItemEnchantmentTemplateFieldsEnch2);
  R get ench3 => _emit(_Id.modulesItemEnchantmentTemplateFieldsEnch3);
  R get entry => _emit(_Id.modulesItemEnchantmentTemplateFieldsEntry);
}

extension type ModulesItemExtendedCostTerms<R>._(_Emit<R> _emit) {
  ModulesItemExtendedCostColumnsTerms<R> get columns => ModulesItemExtendedCostColumnsTerms._(_emit);
  ModulesItemExtendedCostFieldsTerms<R> get fields => ModulesItemExtendedCostFieldsTerms._(_emit);
  R get item0 => _emit(_Id.modulesItemExtendedCostItem0);
  R get item1 => _emit(_Id.modulesItemExtendedCostItem1);
  ModulesItemExtendedCostTitlesTerms<R> get titles => ModulesItemExtendedCostTitlesTerms._(_emit);
}

extension type ModulesItemExtendedCostColumnsTerms<R>._(_Emit<R> _emit) {
  R get count0 => _emit(_Id.modulesItemExtendedCostColumnsCount0);
  R get count1 => _emit(_Id.modulesItemExtendedCostColumnsCount1);
  R get honours => _emit(_Id.modulesItemExtendedCostColumnsHonours);
  R get numberOfArenas => _emit(_Id.modulesItemExtendedCostColumnsNumberOfArenas);
}

extension type ModulesItemExtendedCostFieldsTerms<R>._(_Emit<R> _emit) {
  R get arenaBracket => _emit(_Id.modulesItemExtendedCostFieldsArenaBracket);
  R get arenaPoints => _emit(_Id.modulesItemExtendedCostFieldsArenaPoints);
  R get honorPoints => _emit(_Id.modulesItemExtendedCostFieldsHonorPoints);
  R get id => _emit(_Id.modulesItemExtendedCostFieldsId);
  R get itemCount0 => _emit(_Id.modulesItemExtendedCostFieldsItemCount0);
  R get itemCount1 => _emit(_Id.modulesItemExtendedCostFieldsItemCount1);
  R get itemCount2 => _emit(_Id.modulesItemExtendedCostFieldsItemCount2);
  R get itemCount3 => _emit(_Id.modulesItemExtendedCostFieldsItemCount3);
  R get itemCount4 => _emit(_Id.modulesItemExtendedCostFieldsItemCount4);
  R get itemID0 => _emit(_Id.modulesItemExtendedCostFieldsItemID0);
  R get itemID1 => _emit(_Id.modulesItemExtendedCostFieldsItemID1);
  R get itemID2 => _emit(_Id.modulesItemExtendedCostFieldsItemID2);
  R get itemID3 => _emit(_Id.modulesItemExtendedCostFieldsItemID3);
  R get itemID4 => _emit(_Id.modulesItemExtendedCostFieldsItemID4);
  R get itemPurchaseGroup => _emit(_Id.modulesItemExtendedCostFieldsItemPurchaseGroup);
  R get requiredArenaRating => _emit(_Id.modulesItemExtendedCostFieldsRequiredArenaRating);
}

extension type ModulesItemExtendedCostTitlesTerms<R>._(_Emit<R> _emit) {
  R get itemsRequired => _emit(_Id.modulesItemExtendedCostTitlesItemsRequired);
  R get restrictedAndPurchaseGroup => _emit(_Id.modulesItemExtendedCostTitlesRestrictedAndPurchaseGroup);
}

extension type ModulesItemRandomPropertiesTerms<R>._(_Emit<R> _emit) {
  ModulesItemRandomPropertiesColumnsTerms<R> get columns => ModulesItemRandomPropertiesColumnsTerms._(_emit);
  ModulesItemRandomPropertiesFieldsTerms<R> get fields => ModulesItemRandomPropertiesFieldsTerms._(_emit);
  ModulesItemRandomPropertiesTitlesTerms<R> get titles => ModulesItemRandomPropertiesTitlesTerms._(_emit);
}

extension type ModulesItemRandomPropertiesColumnsTerms<R>._(_Emit<R> _emit) {
  R get internalName => _emit(_Id.modulesItemRandomPropertiesColumnsInternalName);
}

extension type ModulesItemRandomPropertiesFieldsTerms<R>._(_Emit<R> _emit) {
  R get enchanting0 => _emit(_Id.modulesItemRandomPropertiesFieldsEnchanting0);
  R get enchanting1 => _emit(_Id.modulesItemRandomPropertiesFieldsEnchanting1);
  R get enchanting2 => _emit(_Id.modulesItemRandomPropertiesFieldsEnchanting2);
  R get enchanting3 => _emit(_Id.modulesItemRandomPropertiesFieldsEnchanting3);
  R get enchanting4 => _emit(_Id.modulesItemRandomPropertiesFieldsEnchanting4);
  R get id => _emit(_Id.modulesItemRandomPropertiesFieldsId);
  R get name => _emit(_Id.modulesItemRandomPropertiesFieldsName);
  R get nameLangZhCN => _emit(_Id.modulesItemRandomPropertiesFieldsNameLangZhCN);
}

extension type ModulesItemRandomPropertiesTitlesTerms<R>._(_Emit<R> _emit) {
  R get auxiliaryEffect => _emit(_Id.modulesItemRandomPropertiesTitlesAuxiliaryEffect);
  R get localizationOfRandomAttributeNames => _emit(_Id.modulesItemRandomPropertiesTitlesLocalizationOfRandomAttributeNames);
}

extension type ModulesItemRandomSuffixTerms<R>._(_Emit<R> _emit) {
  ModulesItemRandomSuffixColumnsTerms<R> get columns => ModulesItemRandomSuffixColumnsTerms._(_emit);
  ModulesItemRandomSuffixFieldsTerms<R> get fields => ModulesItemRandomSuffixFieldsTerms._(_emit);
  ModulesItemRandomSuffixTitlesTerms<R> get titles => ModulesItemRandomSuffixTitlesTerms._(_emit);
}

extension type ModulesItemRandomSuffixColumnsTerms<R>._(_Emit<R> _emit) {
  R get internalName => _emit(_Id.modulesItemRandomSuffixColumnsInternalName);
}

extension type ModulesItemRandomSuffixFieldsTerms<R>._(_Emit<R> _emit) {
  R get enchanting0 => _emit(_Id.modulesItemRandomSuffixFieldsEnchanting0);
  R get enchanting1 => _emit(_Id.modulesItemRandomSuffixFieldsEnchanting1);
  R get enchanting2 => _emit(_Id.modulesItemRandomSuffixFieldsEnchanting2);
  R get enchanting3 => _emit(_Id.modulesItemRandomSuffixFieldsEnchanting3);
  R get enchanting4 => _emit(_Id.modulesItemRandomSuffixFieldsEnchanting4);
  R get id => _emit(_Id.modulesItemRandomSuffixFieldsId);
  R get internalName => _emit(_Id.modulesItemRandomSuffixFieldsInternalName);
  R get nameLangZhCN => _emit(_Id.modulesItemRandomSuffixFieldsNameLangZhCN);
  R get value0 => _emit(_Id.modulesItemRandomSuffixFieldsValue0);
  R get value1 => _emit(_Id.modulesItemRandomSuffixFieldsValue1);
  R get value2 => _emit(_Id.modulesItemRandomSuffixFieldsValue2);
  R get value3 => _emit(_Id.modulesItemRandomSuffixFieldsValue3);
  R get value4 => _emit(_Id.modulesItemRandomSuffixFieldsValue4);
}

extension type ModulesItemRandomSuffixTitlesTerms<R>._(_Emit<R> _emit) {
  R get auxiliariesAndWeights => _emit(_Id.modulesItemRandomSuffixTitlesAuxiliariesAndWeights);
  R get randomSuffixNameLocalizes => _emit(_Id.modulesItemRandomSuffixTitlesRandomSuffixNameLocalizes);
}

extension type ModulesItemSetTerms<R>._(_Emit<R> _emit) {
  ModulesItemSetColumnsTerms<R> get columns => ModulesItemSetColumnsTerms._(_emit);
  ModulesItemSetFieldsTerms<R> get fields => ModulesItemSetFieldsTerms._(_emit);
  ModulesItemSetTitlesTerms<R> get titles => ModulesItemSetTitlesTerms._(_emit);
}

extension type ModulesItemSetColumnsTerms<R>._(_Emit<R> _emit) {
  R get needsSkills => _emit(_Id.modulesItemSetColumnsNeedsSkills);
  R get reqLevel => _emit(_Id.modulesItemSetColumnsReqLevel);
}

extension type ModulesItemSetFieldsTerms<R>._(_Emit<R> _emit) {
  R get id => _emit(_Id.modulesItemSetFieldsId);
  R get item0 => _emit(_Id.modulesItemSetFieldsItem0);
  R get item1 => _emit(_Id.modulesItemSetFieldsItem1);
  R get item10 => _emit(_Id.modulesItemSetFieldsItem10);
  R get item11 => _emit(_Id.modulesItemSetFieldsItem11);
  R get item12 => _emit(_Id.modulesItemSetFieldsItem12);
  R get item13 => _emit(_Id.modulesItemSetFieldsItem13);
  R get item14 => _emit(_Id.modulesItemSetFieldsItem14);
  R get item15 => _emit(_Id.modulesItemSetFieldsItem15);
  R get item16 => _emit(_Id.modulesItemSetFieldsItem16);
  R get item2 => _emit(_Id.modulesItemSetFieldsItem2);
  R get item3 => _emit(_Id.modulesItemSetFieldsItem3);
  R get item4 => _emit(_Id.modulesItemSetFieldsItem4);
  R get item5 => _emit(_Id.modulesItemSetFieldsItem5);
  R get item6 => _emit(_Id.modulesItemSetFieldsItem6);
  R get item7 => _emit(_Id.modulesItemSetFieldsItem7);
  R get item8 => _emit(_Id.modulesItemSetFieldsItem8);
  R get item9 => _emit(_Id.modulesItemSetFieldsItem9);
  R get nameLangZhCN => _emit(_Id.modulesItemSetFieldsNameLangZhCN);
  R get requiredSkill => _emit(_Id.modulesItemSetFieldsRequiredSkill);
  R get requiredSkillRank => _emit(_Id.modulesItemSetFieldsRequiredSkillRank);
  R get spell0 => _emit(_Id.modulesItemSetFieldsSpell0);
  R get spell1 => _emit(_Id.modulesItemSetFieldsSpell1);
  R get spell2 => _emit(_Id.modulesItemSetFieldsSpell2);
  R get spell3 => _emit(_Id.modulesItemSetFieldsSpell3);
  R get spell4 => _emit(_Id.modulesItemSetFieldsSpell4);
  R get spell5 => _emit(_Id.modulesItemSetFieldsSpell5);
  R get spell6 => _emit(_Id.modulesItemSetFieldsSpell6);
  R get spell7 => _emit(_Id.modulesItemSetFieldsSpell7);
  R get value0 => _emit(_Id.modulesItemSetFieldsValue0);
  R get value1 => _emit(_Id.modulesItemSetFieldsValue1);
  R get value2 => _emit(_Id.modulesItemSetFieldsValue2);
  R get value3 => _emit(_Id.modulesItemSetFieldsValue3);
  R get value4 => _emit(_Id.modulesItemSetFieldsValue4);
  R get value5 => _emit(_Id.modulesItemSetFieldsValue5);
  R get value6 => _emit(_Id.modulesItemSetFieldsValue6);
  R get value7 => _emit(_Id.modulesItemSetFieldsValue7);
}

extension type ModulesItemSetTitlesTerms<R>._(_Emit<R> _emit) {
  R get localizePackageNames => _emit(_Id.modulesItemSetTitlesLocalizePackageNames);
  R get packageEffects => _emit(_Id.modulesItemSetTitlesPackageEffects);
  R get packages => _emit(_Id.modulesItemSetTitlesPackages);
}

extension type ModulesItemTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesItemTemplateColumnsTerms<R> get columns => ModulesItemTemplateColumnsTerms._(_emit);
  ModulesItemTemplateFieldsTerms<R> get fields => ModulesItemTemplateFieldsTerms._(_emit);
  R get no => _emit(_Id.modulesItemTemplateNo);
  R quoteDropTemplate(String reference) => _emit(_Id.modulesItemTemplateQuoteDropTemplate, [reference]);
  ModulesItemTemplateTitlesTerms<R> get titles => ModulesItemTemplateTitlesTerms._(_emit);
  R get unknown => _emit(_Id.modulesItemTemplateUnknown);
  R get yes => _emit(_Id.modulesItemTemplateYes);
}

extension type ModulesItemTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(_Id.modulesItemTemplateColumnsChance);
  R get count => _emit(_Id.modulesItemTemplateColumnsCount);
  R get group => _emit(_Id.modulesItemTemplateColumnsGroup);
  R get itemId => _emit(_Id.modulesItemTemplateColumnsItemId);
  R get itemLevel => _emit(_Id.modulesItemTemplateColumnsItemLevel);
  R get itemName => _emit(_Id.modulesItemTemplateColumnsItemName);
  R get labelClass => _emit(_Id.modulesItemTemplateColumnsLabelClass);
  R get quest => _emit(_Id.modulesItemTemplateColumnsQuest);
  R get reqLevel => _emit(_Id.modulesItemTemplateColumnsReqLevel);
  R get slot => _emit(_Id.modulesItemTemplateColumnsSlot);
  R get subclass => _emit(_Id.modulesItemTemplateColumnsSubclass);
}

extension type ModulesItemTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get allowableClass => _emit(_Id.modulesItemTemplateFieldsAllowableClass);
  R get allowableRace => _emit(_Id.modulesItemTemplateFieldsAllowableRace);
  R get ammoType => _emit(_Id.modulesItemTemplateFieldsAmmoType);
  R get arcaneres => _emit(_Id.modulesItemTemplateFieldsArcaneres);
  R get area => _emit(_Id.modulesItemTemplateFieldsArea);
  R get armor => _emit(_Id.modulesItemTemplateFieldsArmor);
  R get armorDamageModifier => _emit(_Id.modulesItemTemplateFieldsArmorDamageModifier);
  R get bagFamily => _emit(_Id.modulesItemTemplateFieldsBagFamily);
  R get block => _emit(_Id.modulesItemTemplateFieldsBlock);
  R get bonding => _emit(_Id.modulesItemTemplateFieldsBonding);
  R get buyCount => _emit(_Id.modulesItemTemplateFieldsBuyCount);
  R get buyPrice => _emit(_Id.modulesItemTemplateFieldsBuyPrice);
  R get category => _emit(_Id.modulesItemTemplateFieldsCategory);
  R get categoryCooldown => _emit(_Id.modulesItemTemplateFieldsCategoryCooldown);
  R get chance => _emit(_Id.modulesItemTemplateFieldsChance);
  R get charges => _emit(_Id.modulesItemTemplateFieldsCharges);
  R get className => _emit(_Id.modulesItemTemplateFieldsClassName);
  R get comment => _emit(_Id.modulesItemTemplateFieldsComment);
  R get containerSlots => _emit(_Id.modulesItemTemplateFieldsContainerSlots);
  R get cooldown => _emit(_Id.modulesItemTemplateFieldsCooldown);
  R get delay => _emit(_Id.modulesItemTemplateFieldsDelay);
  R get description => _emit(_Id.modulesItemTemplateFieldsDescription);
  R get disenchantID => _emit(_Id.modulesItemTemplateFieldsDisenchantID);
  R get displayId => _emit(_Id.modulesItemTemplateFieldsDisplayId);
  R get dmgType1 => _emit(_Id.modulesItemTemplateFieldsDmgType1);
  R get dmgType2 => _emit(_Id.modulesItemTemplateFieldsDmgType2);
  R get dmgmax1 => _emit(_Id.modulesItemTemplateFieldsDmgmax1);
  R get dmgmax2 => _emit(_Id.modulesItemTemplateFieldsDmgmax2);
  R get dmgmin1 => _emit(_Id.modulesItemTemplateFieldsDmgmin1);
  R get dmgmin2 => _emit(_Id.modulesItemTemplateFieldsDmgmin2);
  R get duration => _emit(_Id.modulesItemTemplateFieldsDuration);
  R get entry => _emit(_Id.modulesItemTemplateFieldsEntry);
  R get entry2 => _emit(_Id.modulesItemTemplateFieldsEntry2);
  R get fireres => _emit(_Id.modulesItemTemplateFieldsFireres);
  R firstType(String firstNumber) => _emit(_Id.modulesItemTemplateFieldsFirstType, [firstNumber]);
  R firstValue(String firstNumber) => _emit(_Id.modulesItemTemplateFieldsFirstValue, [firstNumber]);
  R get flags => _emit(_Id.modulesItemTemplateFieldsFlags);
  R get flagsCustom => _emit(_Id.modulesItemTemplateFieldsFlagsCustom);
  R get flagsExtra => _emit(_Id.modulesItemTemplateFieldsFlagsExtra);
  R get foodType => _emit(_Id.modulesItemTemplateFieldsFoodType);
  R get frostres => _emit(_Id.modulesItemTemplateFieldsFrostres);
  R get gemProperties => _emit(_Id.modulesItemTemplateFieldsGemProperties);
  R get groupId => _emit(_Id.modulesItemTemplateFieldsGroupId);
  R get holidayId => _emit(_Id.modulesItemTemplateFieldsHolidayId);
  R get holyres => _emit(_Id.modulesItemTemplateFieldsHolyres);
  R get inventoryType => _emit(_Id.modulesItemTemplateFieldsInventoryType);
  R get item => _emit(_Id.modulesItemTemplateFieldsItem);
  R get item2 => _emit(_Id.modulesItemTemplateFieldsItem2);
  R get itemLevel => _emit(_Id.modulesItemTemplateFieldsItemLevel);
  R get itemLimitCategory => _emit(_Id.modulesItemTemplateFieldsItemLimitCategory);
  R get itemset => _emit(_Id.modulesItemTemplateFieldsItemset);
  R get languageId => _emit(_Id.modulesItemTemplateFieldsLanguageId);
  R get lockid => _emit(_Id.modulesItemTemplateFieldsLockid);
  R get lootMode => _emit(_Id.modulesItemTemplateFieldsLootMode);
  R get mapId => _emit(_Id.modulesItemTemplateFieldsMapId);
  R get material => _emit(_Id.modulesItemTemplateFieldsMaterial);
  R get maxCount => _emit(_Id.modulesItemTemplateFieldsMaxCount);
  R get maxDurability => _emit(_Id.modulesItemTemplateFieldsMaxDurability);
  R get maxMoneyLoot => _emit(_Id.modulesItemTemplateFieldsMaxMoneyLoot);
  R get maxOwned => _emit(_Id.modulesItemTemplateFieldsMaxOwned);
  R get minCount => _emit(_Id.modulesItemTemplateFieldsMinCount);
  R get minMoneyLoot => _emit(_Id.modulesItemTemplateFieldsMinMoneyLoot);
  R get name => _emit(_Id.modulesItemTemplateFieldsName);
  R get natureres => _emit(_Id.modulesItemTemplateFieldsNatureres);
  R get pageMaterial => _emit(_Id.modulesItemTemplateFieldsPageMaterial);
  R get pageText => _emit(_Id.modulesItemTemplateFieldsPageText);
  R get ppmRate => _emit(_Id.modulesItemTemplateFieldsPpmRate);
  R get quality => _emit(_Id.modulesItemTemplateFieldsQuality);
  R get questRequired => _emit(_Id.modulesItemTemplateFieldsQuestRequired);
  R get randomProperty => _emit(_Id.modulesItemTemplateFieldsRandomProperty);
  R get randomSuffix => _emit(_Id.modulesItemTemplateFieldsRandomSuffix);
  R get rangedModRange => _emit(_Id.modulesItemTemplateFieldsRangedModRange);
  R get reference => _emit(_Id.modulesItemTemplateFieldsReference);
  R get requiredCityRank => _emit(_Id.modulesItemTemplateFieldsRequiredCityRank);
  R get requiredDisenchantSkill => _emit(_Id.modulesItemTemplateFieldsRequiredDisenchantSkill);
  R get requiredLevel => _emit(_Id.modulesItemTemplateFieldsRequiredLevel);
  R get requiredReputationFaction => _emit(_Id.modulesItemTemplateFieldsRequiredReputationFaction);
  R get requiredReputationRank => _emit(_Id.modulesItemTemplateFieldsRequiredReputationRank);
  R get requiredSkill => _emit(_Id.modulesItemTemplateFieldsRequiredSkill);
  R get requiredSkillRank => _emit(_Id.modulesItemTemplateFieldsRequiredSkillRank);
  R get requiredSpell => _emit(_Id.modulesItemTemplateFieldsRequiredSpell);
  R get requiredhonorrank => _emit(_Id.modulesItemTemplateFieldsRequiredhonorrank);
  R get scalingStatDistribution => _emit(_Id.modulesItemTemplateFieldsScalingStatDistribution);
  R get scalingStatValue => _emit(_Id.modulesItemTemplateFieldsScalingStatValue);
  R get scriptName => _emit(_Id.modulesItemTemplateFieldsScriptName);
  R secondType(String secondNumber) => _emit(_Id.modulesItemTemplateFieldsSecondType, [secondNumber]);
  R secondValue(String secondNumber) => _emit(_Id.modulesItemTemplateFieldsSecondValue, [secondNumber]);
  R get sellPrice => _emit(_Id.modulesItemTemplateFieldsSellPrice);
  R get shadowres => _emit(_Id.modulesItemTemplateFieldsShadowres);
  R get sheath => _emit(_Id.modulesItemTemplateFieldsSheath);
  R get socketBonus => _emit(_Id.modulesItemTemplateFieldsSocketBonus);
  R get socketColor1 => _emit(_Id.modulesItemTemplateFieldsSocketColor1);
  R get socketColor2 => _emit(_Id.modulesItemTemplateFieldsSocketColor2);
  R get socketColor3 => _emit(_Id.modulesItemTemplateFieldsSocketColor3);
  R get socketContent1 => _emit(_Id.modulesItemTemplateFieldsSocketContent1);
  R get socketContent2 => _emit(_Id.modulesItemTemplateFieldsSocketContent2);
  R get socketContent3 => _emit(_Id.modulesItemTemplateFieldsSocketContent3);
  R get soundOverrideSubclass => _emit(_Id.modulesItemTemplateFieldsSoundOverrideSubclass);
  R spellNumber(String number) => _emit(_Id.modulesItemTemplateFieldsSpellNumber, [number]);
  R get stackable => _emit(_Id.modulesItemTemplateFieldsStackable);
  R get startquest => _emit(_Id.modulesItemTemplateFieldsStartquest);
  R get subclass => _emit(_Id.modulesItemTemplateFieldsSubclass);
  R get totemCategory => _emit(_Id.modulesItemTemplateFieldsTotemCategory);
  R get trigger => _emit(_Id.modulesItemTemplateFieldsTrigger);
  R get verifiedBuild => _emit(_Id.modulesItemTemplateFieldsVerifiedBuild);
}

extension type ModulesItemTemplateTitlesTerms<R>._(_Emit<R> _emit) {
  R get addDrop => _emit(_Id.modulesItemTemplateTitlesAddDrop);
  R get booksAndScripts => _emit(_Id.modulesItemTemplateTitlesBooksAndScripts);
  R get editFall => _emit(_Id.modulesItemTemplateTitlesEditFall);
  R get flags => _emit(_Id.modulesItemTemplateTitlesFlags);
  R get hurtsAndArmor => _emit(_Id.modulesItemTemplateTitlesHurtsAndArmor);
  R magicTriggerType(String number) => _emit(_Id.modulesItemTemplateTitlesMagicTriggerType, [number]);
  R get needs => _emit(_Id.modulesItemTemplateTitlesNeeds);
  R get packageAndRandom => _emit(_Id.modulesItemTemplateTitlesPackageAndRandom);
  R get packagingsAndMiscellaneous => _emit(_Id.modulesItemTemplateTitlesPackagingsAndMiscellaneous);
  R get pricesAndQuantities => _emit(_Id.modulesItemTemplateTitlesPricesAndQuantities);
  R get propertiesAndScales => _emit(_Id.modulesItemTemplateTitlesPropertiesAndScales);
  R propertiesType(String firstNumber) => _emit(_Id.modulesItemTemplateTitlesPropertiesType, [firstNumber]);
  R propertiesType2(String secondNumber) => _emit(_Id.modulesItemTemplateTitlesPropertiesType2, [secondNumber]);
  R get resistances => _emit(_Id.modulesItemTemplateTitlesResistances);
  R get slotsAndGems => _emit(_Id.modulesItemTemplateTitlesSlotsAndGems);
  R get spell => _emit(_Id.modulesItemTemplateTitlesSpell);
}

extension type ModulesLootTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesLootTemplateColumnsTerms<R> get columns => ModulesLootTemplateColumnsTerms._(_emit);
  ModulesLootTemplateFieldsTerms<R> get fields => ModulesLootTemplateFieldsTerms._(_emit);
  R rQuoteFallingTemplate(String reference) => _emit(_Id.modulesLootTemplateRQuoteFallingTemplate, [reference]);
}

extension type ModulesLootTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(_Id.modulesLootTemplateColumnsChance);
  R get groupId => _emit(_Id.modulesLootTemplateColumnsGroupId);
  R get itemLineMarking => _emit(_Id.modulesLootTemplateColumnsItemLineMarking);
  R get numberRange => _emit(_Id.modulesLootTemplateColumnsNumberRange);
  R get referenceTemplates => _emit(_Id.modulesLootTemplateColumnsReferenceTemplates);
  R get templateId => _emit(_Id.modulesLootTemplateColumnsTemplateId);
}

extension type ModulesLootTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(_Id.modulesLootTemplateFieldsChance);
  R get comment => _emit(_Id.modulesLootTemplateFieldsComment);
  R get entry => _emit(_Id.modulesLootTemplateFieldsEntry);
  R get groupId => _emit(_Id.modulesLootTemplateFieldsGroupId);
  R get item => _emit(_Id.modulesLootTemplateFieldsItem);
  R get item2 => _emit(_Id.modulesLootTemplateFieldsItem2);
  R get lootMode => _emit(_Id.modulesLootTemplateFieldsLootMode);
  R get maxCount => _emit(_Id.modulesLootTemplateFieldsMaxCount);
  R get minCount => _emit(_Id.modulesLootTemplateFieldsMinCount);
  R get questRequired => _emit(_Id.modulesLootTemplateFieldsQuestRequired);
  R get reference => _emit(_Id.modulesLootTemplateFieldsReference);
}

extension type ModulesMailLootTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesMailLootTemplateColumnsTerms<R> get columns => ModulesMailLootTemplateColumnsTerms._(_emit);
  ModulesMailLootTemplateFieldsTerms<R> get fields => ModulesMailLootTemplateFieldsTerms._(_emit);
  R rQuoteFallingTemplate(String reference) => _emit(_Id.modulesMailLootTemplateRQuoteFallingTemplate, [reference]);
}

extension type ModulesMailLootTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(_Id.modulesMailLootTemplateColumnsChance);
  R get itemLineMarking => _emit(_Id.modulesMailLootTemplateColumnsItemLineMarking);
  R get mailTheme => _emit(_Id.modulesMailLootTemplateColumnsMailTheme);
  R get maxCount => _emit(_Id.modulesMailLootTemplateColumnsMaxCount);
  R get minCount => _emit(_Id.modulesMailLootTemplateColumnsMinCount);
  R get referenceTemplates => _emit(_Id.modulesMailLootTemplateColumnsReferenceTemplates);
}

extension type ModulesMailLootTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(_Id.modulesMailLootTemplateFieldsChance);
  R get comment => _emit(_Id.modulesMailLootTemplateFieldsComment);
  R get entry => _emit(_Id.modulesMailLootTemplateFieldsEntry);
  R get groupId => _emit(_Id.modulesMailLootTemplateFieldsGroupId);
  R get item => _emit(_Id.modulesMailLootTemplateFieldsItem);
  R get item2 => _emit(_Id.modulesMailLootTemplateFieldsItem2);
  R get lootMode => _emit(_Id.modulesMailLootTemplateFieldsLootMode);
  R get maxCount => _emit(_Id.modulesMailLootTemplateFieldsMaxCount);
  R get minCount => _emit(_Id.modulesMailLootTemplateFieldsMinCount);
  R get questRequired => _emit(_Id.modulesMailLootTemplateFieldsQuestRequired);
  R get reference => _emit(_Id.modulesMailLootTemplateFieldsReference);
}

extension type ModulesNpcTextTerms<R>._(_Emit<R> _emit) {
  ModulesNpcTextColumnsTerms<R> get columns => ModulesNpcTextColumnsTerms._(_emit);
  ModulesNpcTextFieldsTerms<R> get fields => ModulesNpcTextFieldsTerms._(_emit);
  ModulesNpcTextTitlesTerms<R> get titles => ModulesNpcTextTitlesTerms._(_emit);
}

extension type ModulesNpcTextColumnsTerms<R>._(_Emit<R> _emit) {
  R get text0 => _emit(_Id.modulesNpcTextColumnsText0);
  R get text1 => _emit(_Id.modulesNpcTextColumnsText1);
}

extension type ModulesNpcTextFieldsTerms<R>._(_Emit<R> _emit) {
  R get broadcast => _emit(_Id.modulesNpcTextFieldsBroadcast);
  R get delay1 => _emit(_Id.modulesNpcTextFieldsDelay1);
  R get delay2 => _emit(_Id.modulesNpcTextFieldsDelay2);
  R get delay3 => _emit(_Id.modulesNpcTextFieldsDelay3);
  R get emote1 => _emit(_Id.modulesNpcTextFieldsEmote1);
  R get emote2 => _emit(_Id.modulesNpcTextFieldsEmote2);
  R get emote3 => _emit(_Id.modulesNpcTextFieldsEmote3);
  R get id => _emit(_Id.modulesNpcTextFieldsId);
  R get language => _emit(_Id.modulesNpcTextFieldsLanguage);
  R get probability => _emit(_Id.modulesNpcTextFieldsProbability);
  R get text0 => _emit(_Id.modulesNpcTextFieldsText0);
  R get text1 => _emit(_Id.modulesNpcTextFieldsText1);
  R get verifiedBuild => _emit(_Id.modulesNpcTextFieldsVerifiedBuild);
}

extension type ModulesNpcTextTitlesTerms<R>._(_Emit<R> _emit) {
  R group(String labelIndex) => _emit(_Id.modulesNpcTextTitlesGroup, [labelIndex]);
  R text0(String labelIndex) => _emit(_Id.modulesNpcTextTitlesText0, [labelIndex]);
  R text1(String labelIndex) => _emit(_Id.modulesNpcTextTitlesText1, [labelIndex]);
  R textLanguage(String labelIndex) => _emit(_Id.modulesNpcTextTitlesTextLanguage, [labelIndex]);
}

extension type ModulesNpcVendorTerms<R>._(_Emit<R> _emit) {
  ModulesNpcVendorColumnsTerms<R> get columns => ModulesNpcVendorColumnsTerms._(_emit);
  ModulesNpcVendorFieldsTerms<R> get fields => ModulesNpcVendorFieldsTerms._(_emit);
  R get openTheBioTemplateToWhich => _emit(_Id.modulesNpcVendorOpenTheBioTemplateToWhich);
  R get unlimited => _emit(_Id.modulesNpcVendorUnlimited);
}

extension type ModulesNpcVendorColumnsTerms<R>._(_Emit<R> _emit) {
  R get biologicalTemplateId => _emit(_Id.modulesNpcVendorColumnsBiologicalTemplateId);
  R get conditionsOfPurchaseId => _emit(_Id.modulesNpcVendorColumnsConditionsOfPurchaseId);
  R get inventoryCeiling => _emit(_Id.modulesNpcVendorColumnsInventoryCeiling);
  R get itemOrList => _emit(_Id.modulesNpcVendorColumnsItemOrList);
  R get nameOfBusinessman => _emit(_Id.modulesNpcVendorColumnsNameOfBusinessman);
  R get sortingCommodities => _emit(_Id.modulesNpcVendorColumnsSortingCommodities);
}

extension type ModulesNpcVendorFieldsTerms<R>._(_Emit<R> _emit) {
  R get entry => _emit(_Id.modulesNpcVendorFieldsEntry);
  R get extendedCost => _emit(_Id.modulesNpcVendorFieldsExtendedCost);
  R get incrtime => _emit(_Id.modulesNpcVendorFieldsIncrtime);
  R get item => _emit(_Id.modulesNpcVendorFieldsItem);
  R get maxcount => _emit(_Id.modulesNpcVendorFieldsMaxcount);
  R get slot => _emit(_Id.modulesNpcVendorFieldsSlot);
  R get verifiedBuild => _emit(_Id.modulesNpcVendorFieldsVerifiedBuild);
}

extension type ModulesPageTextTerms<R>._(_Emit<R> _emit) {
  ModulesPageTextColumnsTerms<R> get columns => ModulesPageTextColumnsTerms._(_emit);
  ModulesPageTextFieldsTerms<R> get fields => ModulesPageTextFieldsTerms._(_emit);
}

extension type ModulesPageTextColumnsTerms<R>._(_Emit<R> _emit) {
  R get nextPageId => _emit(_Id.modulesPageTextColumnsNextPageId);
  R get text => _emit(_Id.modulesPageTextColumnsText);
}

extension type ModulesPageTextFieldsTerms<R>._(_Emit<R> _emit) {
  R get id => _emit(_Id.modulesPageTextFieldsId);
  R get nextPageID => _emit(_Id.modulesPageTextFieldsNextPageID);
  R get text => _emit(_Id.modulesPageTextFieldsText);
  R get verifiedBuild => _emit(_Id.modulesPageTextFieldsVerifiedBuild);
}

extension type ModulesPlayerCreateInfoTerms<R>._(_Emit<R> _emit) {
  R get addLoginApplication => _emit(_Id.modulesPlayerCreateInfoAddLoginApplication);
  ModulesPlayerCreateInfoColumnsTerms<R> get columns => ModulesPlayerCreateInfoColumnsTerms._(_emit);
  R get editLoginApplication => _emit(_Id.modulesPlayerCreateInfoEditLoginApplication);
  R get editorialSkills => _emit(_Id.modulesPlayerCreateInfoEditorialSkills);
  ModulesPlayerCreateInfoFieldsTerms<R> get fields => ModulesPlayerCreateInfoFieldsTerms._(_emit);
  R get newSkills => _emit(_Id.modulesPlayerCreateInfoNewSkills);
  ModulesPlayerCreateInfoTitlesTerms<R> get titles => ModulesPlayerCreateInfoTitlesTerms._(_emit);
}

extension type ModulesPlayerCreateInfoColumnsTerms<R>._(_Emit<R> _emit) {
  R get actions => _emit(_Id.modulesPlayerCreateInfoColumnsActions);
  R get area => _emit(_Id.modulesPlayerCreateInfoColumnsArea);
  R get button => _emit(_Id.modulesPlayerCreateInfoColumnsButton);
  R get classMask => _emit(_Id.modulesPlayerCreateInfoColumnsClassMask);
  R get comment => _emit(_Id.modulesPlayerCreateInfoColumnsComment);
  R get coordinates => _emit(_Id.modulesPlayerCreateInfoColumnsCoordinates);
  R get count => _emit(_Id.modulesPlayerCreateInfoColumnsCount);
  R get itemId => _emit(_Id.modulesPlayerCreateInfoColumnsItemId);
  R get itemName => _emit(_Id.modulesPlayerCreateInfoColumnsItemName);
  R get labelClass => _emit(_Id.modulesPlayerCreateInfoColumnsLabelClass);
  R get magicName => _emit(_Id.modulesPlayerCreateInfoColumnsMagicName);
  R get map => _emit(_Id.modulesPlayerCreateInfoColumnsMap);
  R get order => _emit(_Id.modulesPlayerCreateInfoColumnsOrder);
  R get race => _emit(_Id.modulesPlayerCreateInfoColumnsRace);
  R get raceMask => _emit(_Id.modulesPlayerCreateInfoColumnsRaceMask);
  R get skill => _emit(_Id.modulesPlayerCreateInfoColumnsSkill);
  R get skillsName => _emit(_Id.modulesPlayerCreateInfoColumnsSkillsName);
  R get spell => _emit(_Id.modulesPlayerCreateInfoColumnsSpell);
  R get type => _emit(_Id.modulesPlayerCreateInfoColumnsType);
}

extension type ModulesPlayerCreateInfoFieldsTerms<R>._(_Emit<R> _emit) {
  R get actions => _emit(_Id.modulesPlayerCreateInfoFieldsActions);
  R get amount => _emit(_Id.modulesPlayerCreateInfoFieldsAmount);
  R get button => _emit(_Id.modulesPlayerCreateInfoFieldsButton);
  R get classMask => _emit(_Id.modulesPlayerCreateInfoFieldsClassMask);
  R get comment => _emit(_Id.modulesPlayerCreateInfoFieldsComment);
  R get itemid => _emit(_Id.modulesPlayerCreateInfoFieldsItemid);
  R get labelClass => _emit(_Id.modulesPlayerCreateInfoFieldsLabelClass);
  R get map => _emit(_Id.modulesPlayerCreateInfoFieldsMap);
  R get note => _emit(_Id.modulesPlayerCreateInfoFieldsNote);
  R get orientation => _emit(_Id.modulesPlayerCreateInfoFieldsOrientation);
  R get positionx => _emit(_Id.modulesPlayerCreateInfoFieldsPositionx);
  R get positiony => _emit(_Id.modulesPlayerCreateInfoFieldsPositiony);
  R get positionz => _emit(_Id.modulesPlayerCreateInfoFieldsPositionz);
  R get race => _emit(_Id.modulesPlayerCreateInfoFieldsRace);
  R get raceMask => _emit(_Id.modulesPlayerCreateInfoFieldsRaceMask);
  R get rank => _emit(_Id.modulesPlayerCreateInfoFieldsRank);
  R get skill => _emit(_Id.modulesPlayerCreateInfoFieldsSkill);
  R get spell => _emit(_Id.modulesPlayerCreateInfoFieldsSpell);
  R get type => _emit(_Id.modulesPlayerCreateInfoFieldsType);
  R get zone => _emit(_Id.modulesPlayerCreateInfoFieldsZone);
}

extension type ModulesPlayerCreateInfoTitlesTerms<R>._(_Emit<R> _emit) {
  R get addAction => _emit(_Id.modulesPlayerCreateInfoTitlesAddAction);
  R get addCustomMagic => _emit(_Id.modulesPlayerCreateInfoTitlesAddCustomMagic);
  R get addStartItem => _emit(_Id.modulesPlayerCreateInfoTitlesAddStartItem);
  R get editActions => _emit(_Id.modulesPlayerCreateInfoTitlesEditActions);
  R get editCustomMagic => _emit(_Id.modulesPlayerCreateInfoTitlesEditCustomMagic);
  R get editStartItem => _emit(_Id.modulesPlayerCreateInfoTitlesEditStartItem);
}

extension type ModulesPoolTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesPoolTemplateColumnsTerms<R> get columns => ModulesPoolTemplateColumnsTerms._(_emit);
  ModulesPoolTemplateFieldsTerms<R> get fields => ModulesPoolTemplateFieldsTerms._(_emit);
  ModulesPoolTemplateTitlesTerms<R> get titles => ModulesPoolTemplateTitlesTerms._(_emit);
  R get unlimited => _emit(_Id.modulesPoolTemplateUnlimited);
  R get value => _emit(_Id.modulesPoolTemplateValue);
}

extension type ModulesPoolTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get annotations => _emit(_Id.modulesPoolTemplateColumnsAnnotations);
  R get biologicalGuid => _emit(_Id.modulesPoolTemplateColumnsBiologicalGuid);
  R get creatureTemplate => _emit(_Id.modulesPoolTemplateColumnsCreatureTemplate);
  R get iLlCleanUpThePool => _emit(_Id.modulesPoolTemplateColumnsILlCleanUpThePool);
  R get koizumiDescription => _emit(_Id.modulesPoolTemplateColumnsKoizumiDescription);
  R get objectGuid => _emit(_Id.modulesPoolTemplateColumnsObjectGuid);
  R get objectTemplate => _emit(_Id.modulesPoolTemplateColumnsObjectTemplate);
  R get questId => _emit(_Id.modulesPoolTemplateColumnsQuestId);
  R get refreshCaps => _emit(_Id.modulesPoolTemplateColumnsRefreshCaps);
  R get strengthProbability => _emit(_Id.modulesPoolTemplateColumnsStrengthProbability);
  R get taskName => _emit(_Id.modulesPoolTemplateColumnsTaskName);
}

extension type ModulesPoolTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(_Id.modulesPoolTemplateFieldsChance);
  R get description => _emit(_Id.modulesPoolTemplateFieldsDescription);
  R get entry => _emit(_Id.modulesPoolTemplateFieldsEntry);
  R get entry2 => _emit(_Id.modulesPoolTemplateFieldsEntry2);
  R get guid => _emit(_Id.modulesPoolTemplateFieldsGuid);
  R get guid2 => _emit(_Id.modulesPoolTemplateFieldsGuid2);
  R get maxLimit => _emit(_Id.modulesPoolTemplateFieldsMaxLimit);
  R get motherPool => _emit(_Id.modulesPoolTemplateFieldsMotherPool);
  R get poolEntry => _emit(_Id.modulesPoolTemplateFieldsPoolEntry);
  R get poolId => _emit(_Id.modulesPoolTemplateFieldsPoolId);
}

extension type ModulesPoolTemplateTitlesTerms<R>._(_Emit<R> _emit) {
  R get addASubPoolMember => _emit(_Id.modulesPoolTemplateTitlesAddASubPoolMember);
  R get editBiomember => _emit(_Id.modulesPoolTemplateTitlesEditBiomember);
  R get editObjectMembers => _emit(_Id.modulesPoolTemplateTitlesEditObjectMembers);
  R get editTaskMember => _emit(_Id.modulesPoolTemplateTitlesEditTaskMember);
  R get memberOfTheEditorSKoizumi => _emit(_Id.modulesPoolTemplateTitlesMemberOfTheEditorSKoizumi);
  R get membershipOfNewObjects => _emit(_Id.modulesPoolTemplateTitlesMembershipOfNewObjects);
  R get newBiomember => _emit(_Id.modulesPoolTemplateTitlesNewBiomember);
  R get newTaskMembers => _emit(_Id.modulesPoolTemplateTitlesNewTaskMembers);
}

extension type ModulesQuestFactionRewardTerms<R>._(_Emit<R> _emit) {
  ModulesQuestFactionRewardColumnsTerms<R> get columns => ModulesQuestFactionRewardColumnsTerms._(_emit);
  ModulesQuestFactionRewardFieldsTerms<R> get fields => ModulesQuestFactionRewardFieldsTerms._(_emit);
  ModulesQuestFactionRewardTitlesTerms<R> get titles => ModulesQuestFactionRewardTitlesTerms._(_emit);
}

extension type ModulesQuestFactionRewardColumnsTerms<R>._(_Emit<R> _emit) {
  R get conditionDifficultyId0 => _emit(_Id.modulesQuestFactionRewardColumnsConditionDifficultyId0);
  R get conditionDifficultyId1 => _emit(_Id.modulesQuestFactionRewardColumnsConditionDifficultyId1);
  R get conditionDifficultyId2 => _emit(_Id.modulesQuestFactionRewardColumnsConditionDifficultyId2);
  R get conditionDifficultyId3 => _emit(_Id.modulesQuestFactionRewardColumnsConditionDifficultyId3);
  R get conditionDifficultyId4 => _emit(_Id.modulesQuestFactionRewardColumnsConditionDifficultyId4);
  R get conditionDifficultyId5 => _emit(_Id.modulesQuestFactionRewardColumnsConditionDifficultyId5);
  R get conditionDifficultyId6 => _emit(_Id.modulesQuestFactionRewardColumnsConditionDifficultyId6);
  R get conditionDifficultyId7 => _emit(_Id.modulesQuestFactionRewardColumnsConditionDifficultyId7);
  R get conditionDifficultyId8 => _emit(_Id.modulesQuestFactionRewardColumnsConditionDifficultyId8);
  R get conditionDifficultyId9 => _emit(_Id.modulesQuestFactionRewardColumnsConditionDifficultyId9);
}

extension type ModulesQuestFactionRewardFieldsTerms<R>._(_Emit<R> _emit) {
  R get difficulty0 => _emit(_Id.modulesQuestFactionRewardFieldsDifficulty0);
  R get difficulty1 => _emit(_Id.modulesQuestFactionRewardFieldsDifficulty1);
  R get difficulty2 => _emit(_Id.modulesQuestFactionRewardFieldsDifficulty2);
  R get difficulty3 => _emit(_Id.modulesQuestFactionRewardFieldsDifficulty3);
  R get difficulty4 => _emit(_Id.modulesQuestFactionRewardFieldsDifficulty4);
  R get difficulty5 => _emit(_Id.modulesQuestFactionRewardFieldsDifficulty5);
  R get difficulty6 => _emit(_Id.modulesQuestFactionRewardFieldsDifficulty6);
  R get difficulty7 => _emit(_Id.modulesQuestFactionRewardFieldsDifficulty7);
  R get difficulty8 => _emit(_Id.modulesQuestFactionRewardFieldsDifficulty8);
  R get difficulty9 => _emit(_Id.modulesQuestFactionRewardFieldsDifficulty9);
  R get id => _emit(_Id.modulesQuestFactionRewardFieldsId);
}

extension type ModulesQuestFactionRewardTitlesTerms<R>._(_Emit<R> _emit) {
  R get honourRewardValue => _emit(_Id.modulesQuestFactionRewardTitlesHonourRewardValue);
}

extension type ModulesQuestInfoTerms<R>._(_Emit<R> _emit) {
  ModulesQuestInfoFieldsTerms<R> get fields => ModulesQuestInfoFieldsTerms._(_emit);
  ModulesQuestInfoTitlesTerms<R> get titles => ModulesQuestInfoTitlesTerms._(_emit);
}

extension type ModulesQuestInfoFieldsTerms<R>._(_Emit<R> _emit) {
  R get id => _emit(_Id.modulesQuestInfoFieldsId);
  R get infoNamelangFlags => _emit(_Id.modulesQuestInfoFieldsInfoNamelangFlags);
  R get name => _emit(_Id.modulesQuestInfoFieldsName);
}

extension type ModulesQuestInfoTitlesTerms<R>._(_Emit<R> _emit) {
  R get localizationOfJobTypeNames => _emit(_Id.modulesQuestInfoTitlesLocalizationOfJobTypeNames);
}

extension type ModulesQuestSortTerms<R>._(_Emit<R> _emit) {
  ModulesQuestSortFieldsTerms<R> get fields => ModulesQuestSortFieldsTerms._(_emit);
  ModulesQuestSortTitlesTerms<R> get titles => ModulesQuestSortTitlesTerms._(_emit);
}

extension type ModulesQuestSortFieldsTerms<R>._(_Emit<R> _emit) {
  R get id => _emit(_Id.modulesQuestSortFieldsId);
  R get name => _emit(_Id.modulesQuestSortFieldsName);
  R get sortNamelangFlags => _emit(_Id.modulesQuestSortFieldsSortNamelangFlags);
}

extension type ModulesQuestSortTitlesTerms<R>._(_Emit<R> _emit) {
  R get localizeTaskCatalogueNames => _emit(_Id.modulesQuestSortTitlesLocalizeTaskCatalogueNames);
}

extension type ModulesQuestTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesQuestTemplateColumnsTerms<R> get columns => ModulesQuestTemplateColumnsTerms._(_emit);
  ModulesQuestTemplateFieldsTerms<R> get fields => ModulesQuestTemplateFieldsTerms._(_emit);
  ModulesQuestTemplateTitlesTerms<R> get titles => ModulesQuestTemplateTitlesTerms._(_emit);
}

extension type ModulesQuestTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get level => _emit(_Id.modulesQuestTemplateColumnsLevel);
  R get linkage => _emit(_Id.modulesQuestTemplateColumnsLinkage);
  R get minLevel => _emit(_Id.modulesQuestTemplateColumnsMinLevel);
  R get questId => _emit(_Id.modulesQuestTemplateColumnsQuestId);
  R get taskTitle => _emit(_Id.modulesQuestTemplateColumnsTaskTitle);
  R get title => _emit(_Id.modulesQuestTemplateColumnsTitle);
}

extension type ModulesQuestTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get allowableClasses => _emit(_Id.modulesQuestTemplateFieldsAllowableClasses);
  R get allowableRaces => _emit(_Id.modulesQuestTemplateFieldsAllowableRaces);
  R get areaDescription => _emit(_Id.modulesQuestTemplateFieldsAreaDescription);
  R get breadcrumbForQuestId => _emit(_Id.modulesQuestTemplateFieldsBreadcrumbForQuestId);
  R get completionText => _emit(_Id.modulesQuestTemplateFieldsCompletionText);
  R get emote1 => _emit(_Id.modulesQuestTemplateFieldsEmote1);
  R get emote2 => _emit(_Id.modulesQuestTemplateFieldsEmote2);
  R get emote3 => _emit(_Id.modulesQuestTemplateFieldsEmote3);
  R get emote4 => _emit(_Id.modulesQuestTemplateFieldsEmote4);
  R get emoteDelay1 => _emit(_Id.modulesQuestTemplateFieldsEmoteDelay1);
  R get emoteDelay2 => _emit(_Id.modulesQuestTemplateFieldsEmoteDelay2);
  R get emoteDelay3 => _emit(_Id.modulesQuestTemplateFieldsEmoteDelay3);
  R get emoteDelay4 => _emit(_Id.modulesQuestTemplateFieldsEmoteDelay4);
  R get emoteOnComplete => _emit(_Id.modulesQuestTemplateFieldsEmoteOnComplete);
  R get emoteOnIncomplete => _emit(_Id.modulesQuestTemplateFieldsEmoteOnIncomplete);
  R get exclusiveGroup => _emit(_Id.modulesQuestTemplateFieldsExclusiveGroup);
  R get flags => _emit(_Id.modulesQuestTemplateFieldsFlags);
  R get id => _emit(_Id.modulesQuestTemplateFieldsId);
  R get id2 => _emit(_Id.modulesQuestTemplateFieldsId2);
  R get id3 => _emit(_Id.modulesQuestTemplateFieldsId3);
  R get itemDrop1 => _emit(_Id.modulesQuestTemplateFieldsItemDrop1);
  R get itemDrop2 => _emit(_Id.modulesQuestTemplateFieldsItemDrop2);
  R get itemDrop3 => _emit(_Id.modulesQuestTemplateFieldsItemDrop3);
  R get itemDrop4 => _emit(_Id.modulesQuestTemplateFieldsItemDrop4);
  R get itemDropQuantity1 => _emit(_Id.modulesQuestTemplateFieldsItemDropQuantity1);
  R get itemDropQuantity2 => _emit(_Id.modulesQuestTemplateFieldsItemDropQuantity2);
  R get itemDropQuantity3 => _emit(_Id.modulesQuestTemplateFieldsItemDropQuantity3);
  R get itemDropQuantity4 => _emit(_Id.modulesQuestTemplateFieldsItemDropQuantity4);
  R get logDescription => _emit(_Id.modulesQuestTemplateFieldsLogDescription);
  R get logTitle => _emit(_Id.modulesQuestTemplateFieldsLogTitle);
  R get maxLevel => _emit(_Id.modulesQuestTemplateFieldsMaxLevel);
  R get minLevel => _emit(_Id.modulesQuestTemplateFieldsMinLevel);
  R get nextQuestID => _emit(_Id.modulesQuestTemplateFieldsNextQuestID);
  R get objectiveText1 => _emit(_Id.modulesQuestTemplateFieldsObjectiveText1);
  R get objectiveText2 => _emit(_Id.modulesQuestTemplateFieldsObjectiveText2);
  R get objectiveText3 => _emit(_Id.modulesQuestTemplateFieldsObjectiveText3);
  R get objectiveText4 => _emit(_Id.modulesQuestTemplateFieldsObjectiveText4);
  R get pOIContinent => _emit(_Id.modulesQuestTemplateFieldsPOIContinent);
  R get pOIPriority => _emit(_Id.modulesQuestTemplateFieldsPOIPriority);
  R get prevQuestID => _emit(_Id.modulesQuestTemplateFieldsPrevQuestID);
  R get providedItemCount => _emit(_Id.modulesQuestTemplateFieldsProvidedItemCount);
  R get quest => _emit(_Id.modulesQuestTemplateFieldsQuest);
  R get questCompletionLog => _emit(_Id.modulesQuestTemplateFieldsQuestCompletionLog);
  R get questDescription => _emit(_Id.modulesQuestTemplateFieldsQuestDescription);
  R get questId => _emit(_Id.modulesQuestTemplateFieldsQuestId);
  R get questInfoID => _emit(_Id.modulesQuestTemplateFieldsQuestInfoID);
  R get questLevel => _emit(_Id.modulesQuestTemplateFieldsQuestLevel);
  R get questSortID => _emit(_Id.modulesQuestTemplateFieldsQuestSortID);
  R get questType => _emit(_Id.modulesQuestTemplateFieldsQuestType);
  R get requiredFactionId1 => _emit(_Id.modulesQuestTemplateFieldsRequiredFactionId1);
  R get requiredFactionId2 => _emit(_Id.modulesQuestTemplateFieldsRequiredFactionId2);
  R get requiredFactionValue1 => _emit(_Id.modulesQuestTemplateFieldsRequiredFactionValue1);
  R get requiredFactionValue2 => _emit(_Id.modulesQuestTemplateFieldsRequiredFactionValue2);
  R get requiredItemCount1 => _emit(_Id.modulesQuestTemplateFieldsRequiredItemCount1);
  R get requiredItemCount2 => _emit(_Id.modulesQuestTemplateFieldsRequiredItemCount2);
  R get requiredItemCount3 => _emit(_Id.modulesQuestTemplateFieldsRequiredItemCount3);
  R get requiredItemCount4 => _emit(_Id.modulesQuestTemplateFieldsRequiredItemCount4);
  R get requiredItemCount5 => _emit(_Id.modulesQuestTemplateFieldsRequiredItemCount5);
  R get requiredItemCount6 => _emit(_Id.modulesQuestTemplateFieldsRequiredItemCount6);
  R get requiredItemId1 => _emit(_Id.modulesQuestTemplateFieldsRequiredItemId1);
  R get requiredItemId2 => _emit(_Id.modulesQuestTemplateFieldsRequiredItemId2);
  R get requiredItemId3 => _emit(_Id.modulesQuestTemplateFieldsRequiredItemId3);
  R get requiredItemId4 => _emit(_Id.modulesQuestTemplateFieldsRequiredItemId4);
  R get requiredItemId5 => _emit(_Id.modulesQuestTemplateFieldsRequiredItemId5);
  R get requiredItemId6 => _emit(_Id.modulesQuestTemplateFieldsRequiredItemId6);
  R get requiredMaxRepFaction => _emit(_Id.modulesQuestTemplateFieldsRequiredMaxRepFaction);
  R get requiredMaxRepValue => _emit(_Id.modulesQuestTemplateFieldsRequiredMaxRepValue);
  R get requiredMinRepFaction => _emit(_Id.modulesQuestTemplateFieldsRequiredMinRepFaction);
  R get requiredMinRepValue => _emit(_Id.modulesQuestTemplateFieldsRequiredMinRepValue);
  R get requiredNpcOrGo1 => _emit(_Id.modulesQuestTemplateFieldsRequiredNpcOrGo1);
  R get requiredNpcOrGo2 => _emit(_Id.modulesQuestTemplateFieldsRequiredNpcOrGo2);
  R get requiredNpcOrGo3 => _emit(_Id.modulesQuestTemplateFieldsRequiredNpcOrGo3);
  R get requiredNpcOrGo4 => _emit(_Id.modulesQuestTemplateFieldsRequiredNpcOrGo4);
  R get requiredNpcOrGoCount1 => _emit(_Id.modulesQuestTemplateFieldsRequiredNpcOrGoCount1);
  R get requiredNpcOrGoCount2 => _emit(_Id.modulesQuestTemplateFieldsRequiredNpcOrGoCount2);
  R get requiredNpcOrGoCount3 => _emit(_Id.modulesQuestTemplateFieldsRequiredNpcOrGoCount3);
  R get requiredNpcOrGoCount4 => _emit(_Id.modulesQuestTemplateFieldsRequiredNpcOrGoCount4);
  R get requiredPlayerKills => _emit(_Id.modulesQuestTemplateFieldsRequiredPlayerKills);
  R get requiredSkillID => _emit(_Id.modulesQuestTemplateFieldsRequiredSkillID);
  R get requiredSkillPoints => _emit(_Id.modulesQuestTemplateFieldsRequiredSkillPoints);
  R get rewardAmount1 => _emit(_Id.modulesQuestTemplateFieldsRewardAmount1);
  R get rewardAmount2 => _emit(_Id.modulesQuestTemplateFieldsRewardAmount2);
  R get rewardAmount3 => _emit(_Id.modulesQuestTemplateFieldsRewardAmount3);
  R get rewardAmount4 => _emit(_Id.modulesQuestTemplateFieldsRewardAmount4);
  R get rewardArenaPoints => _emit(_Id.modulesQuestTemplateFieldsRewardArenaPoints);
  R get rewardChoiceItemID1 => _emit(_Id.modulesQuestTemplateFieldsRewardChoiceItemID1);
  R get rewardChoiceItemID2 => _emit(_Id.modulesQuestTemplateFieldsRewardChoiceItemID2);
  R get rewardChoiceItemID3 => _emit(_Id.modulesQuestTemplateFieldsRewardChoiceItemID3);
  R get rewardChoiceItemID4 => _emit(_Id.modulesQuestTemplateFieldsRewardChoiceItemID4);
  R get rewardChoiceItemID5 => _emit(_Id.modulesQuestTemplateFieldsRewardChoiceItemID5);
  R get rewardChoiceItemID6 => _emit(_Id.modulesQuestTemplateFieldsRewardChoiceItemID6);
  R get rewardChoiceItemQuantity1 => _emit(_Id.modulesQuestTemplateFieldsRewardChoiceItemQuantity1);
  R get rewardChoiceItemQuantity2 => _emit(_Id.modulesQuestTemplateFieldsRewardChoiceItemQuantity2);
  R get rewardChoiceItemQuantity3 => _emit(_Id.modulesQuestTemplateFieldsRewardChoiceItemQuantity3);
  R get rewardChoiceItemQuantity4 => _emit(_Id.modulesQuestTemplateFieldsRewardChoiceItemQuantity4);
  R get rewardChoiceItemQuantity5 => _emit(_Id.modulesQuestTemplateFieldsRewardChoiceItemQuantity5);
  R get rewardChoiceItemQuantity6 => _emit(_Id.modulesQuestTemplateFieldsRewardChoiceItemQuantity6);
  R get rewardDisplaySpell => _emit(_Id.modulesQuestTemplateFieldsRewardDisplaySpell);
  R get rewardFactionID1 => _emit(_Id.modulesQuestTemplateFieldsRewardFactionID1);
  R get rewardFactionID2 => _emit(_Id.modulesQuestTemplateFieldsRewardFactionID2);
  R get rewardFactionID3 => _emit(_Id.modulesQuestTemplateFieldsRewardFactionID3);
  R get rewardFactionID4 => _emit(_Id.modulesQuestTemplateFieldsRewardFactionID4);
  R get rewardFactionID5 => _emit(_Id.modulesQuestTemplateFieldsRewardFactionID5);
  R get rewardFactionOverride1 => _emit(_Id.modulesQuestTemplateFieldsRewardFactionOverride1);
  R get rewardFactionOverride2 => _emit(_Id.modulesQuestTemplateFieldsRewardFactionOverride2);
  R get rewardFactionOverride3 => _emit(_Id.modulesQuestTemplateFieldsRewardFactionOverride3);
  R get rewardFactionOverride4 => _emit(_Id.modulesQuestTemplateFieldsRewardFactionOverride4);
  R get rewardFactionOverride5 => _emit(_Id.modulesQuestTemplateFieldsRewardFactionOverride5);
  R get rewardFactionValue1 => _emit(_Id.modulesQuestTemplateFieldsRewardFactionValue1);
  R get rewardFactionValue2 => _emit(_Id.modulesQuestTemplateFieldsRewardFactionValue2);
  R get rewardFactionValue3 => _emit(_Id.modulesQuestTemplateFieldsRewardFactionValue3);
  R get rewardFactionValue4 => _emit(_Id.modulesQuestTemplateFieldsRewardFactionValue4);
  R get rewardFactionValue5 => _emit(_Id.modulesQuestTemplateFieldsRewardFactionValue5);
  R get rewardHonor => _emit(_Id.modulesQuestTemplateFieldsRewardHonor);
  R get rewardItem1 => _emit(_Id.modulesQuestTemplateFieldsRewardItem1);
  R get rewardItem2 => _emit(_Id.modulesQuestTemplateFieldsRewardItem2);
  R get rewardItem3 => _emit(_Id.modulesQuestTemplateFieldsRewardItem3);
  R get rewardItem4 => _emit(_Id.modulesQuestTemplateFieldsRewardItem4);
  R get rewardKillHonor => _emit(_Id.modulesQuestTemplateFieldsRewardKillHonor);
  R get rewardMailDelay => _emit(_Id.modulesQuestTemplateFieldsRewardMailDelay);
  R get rewardMailTemplateID => _emit(_Id.modulesQuestTemplateFieldsRewardMailTemplateID);
  R get rewardMoney => _emit(_Id.modulesQuestTemplateFieldsRewardMoney);
  R get rewardMoneyDifficulty => _emit(_Id.modulesQuestTemplateFieldsRewardMoneyDifficulty);
  R get rewardNextQuest => _emit(_Id.modulesQuestTemplateFieldsRewardNextQuest);
  R get rewardSpell => _emit(_Id.modulesQuestTemplateFieldsRewardSpell);
  R get rewardTalents => _emit(_Id.modulesQuestTemplateFieldsRewardTalents);
  R get rewardText => _emit(_Id.modulesQuestTemplateFieldsRewardText);
  R get rewardTitle => _emit(_Id.modulesQuestTemplateFieldsRewardTitle);
  R get rewardXPDifficulty => _emit(_Id.modulesQuestTemplateFieldsRewardXPDifficulty);
  R get role => _emit(_Id.modulesQuestTemplateFieldsRole);
  R get sourceSpellID => _emit(_Id.modulesQuestTemplateFieldsSourceSpellID);
  R get specialFlags => _emit(_Id.modulesQuestTemplateFieldsSpecialFlags);
  R get startItem => _emit(_Id.modulesQuestTemplateFieldsStartItem);
  R get suggestedGroupNum => _emit(_Id.modulesQuestTemplateFieldsSuggestedGroupNum);
  R get timeAllowed => _emit(_Id.modulesQuestTemplateFieldsTimeAllowed);
  R get unknown0 => _emit(_Id.modulesQuestTemplateFieldsUnknown0);
  R get verifiedBuild => _emit(_Id.modulesQuestTemplateFieldsVerifiedBuild);
}

extension type ModulesQuestTemplateTitlesTerms<R>._(_Emit<R> _emit) {
  R get accessConditions => _emit(_Id.modulesQuestTemplateTitlesAccessConditions);
  R get addANewAcceptanceObject => _emit(_Id.modulesQuestTemplateTitlesAddANewAcceptanceObject);
  R get addDeliveryNpc => _emit(_Id.modulesQuestTemplateTitlesAddDeliveryNpc);
  R get addIntakeOfNpc => _emit(_Id.modulesQuestTemplateTitlesAddIntakeOfNpc);
  R get addTaskAssociate => _emit(_Id.modulesQuestTemplateTitlesAddTaskAssociate);
  R get basicIncentives => _emit(_Id.modulesQuestTemplateTitlesBasicIncentives);
  R get editDeliveryObject => _emit(_Id.modulesQuestTemplateTitlesEditDeliveryObject);
  R get editDeliveryToNpc => _emit(_Id.modulesQuestTemplateTitlesEditDeliveryToNpc);
  R get editReceiveNpc => _emit(_Id.modulesQuestTemplateTitlesEditReceiveNpc);
  R get editReceiveObject => _emit(_Id.modulesQuestTemplateTitlesEditReceiveObject);
  R get emoticonsAndFinishedText => _emit(_Id.modulesQuestTemplateTitlesEmoticonsAndFinishedText);
  R get emoticonsAndRewardText => _emit(_Id.modulesQuestTemplateTitlesEmoticonsAndRewardText);
  R get incentives => _emit(_Id.modulesQuestTemplateTitlesIncentives);
  R get incentivesAndSpecialities => _emit(_Id.modulesQuestTemplateTitlesIncentivesAndSpecialities);
  R get incentivesForPrestige => _emit(_Id.modulesQuestTemplateTitlesIncentivesForPrestige);
  R get missionChain => _emit(_Id.modulesQuestTemplateTitlesMissionChain);
  R get missionObjective => _emit(_Id.modulesQuestTemplateTitlesMissionObjective);
  R get missionSDown => _emit(_Id.modulesQuestTemplateTitlesMissionSDown);
  R get newDeliveryObject => _emit(_Id.modulesQuestTemplateTitlesNewDeliveryObject);
  R get offerEmotes => _emit(_Id.modulesQuestTemplateTitlesOfferEmotes);
  R get positionsAndOther => _emit(_Id.modulesQuestTemplateTitlesPositionsAndOther);
  R get taskMarker => _emit(_Id.modulesQuestTemplateTitlesTaskMarker);
  R get taskSpecialMarks => _emit(_Id.modulesQuestTemplateTitlesTaskSpecialMarks);
  R get taskText => _emit(_Id.modulesQuestTemplateTitlesTaskText);
}

extension type ModulesReferenceLootTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesReferenceLootTemplateColumnsTerms<R> get columns => ModulesReferenceLootTemplateColumnsTerms._(_emit);
  ModulesReferenceLootTemplateFieldsTerms<R> get fields => ModulesReferenceLootTemplateFieldsTerms._(_emit);
  R get no => _emit(_Id.modulesReferenceLootTemplateNo);
  R rQuoteFallingTemplate(String reference) => _emit(_Id.modulesReferenceLootTemplateRQuoteFallingTemplate, [reference]);
  R get yes => _emit(_Id.modulesReferenceLootTemplateYes);
}

extension type ModulesReferenceLootTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(_Id.modulesReferenceLootTemplateColumnsChance);
  R get itemLineMarking => _emit(_Id.modulesReferenceLootTemplateColumnsItemLineMarking);
  R get maxCount => _emit(_Id.modulesReferenceLootTemplateColumnsMaxCount);
  R get minCount => _emit(_Id.modulesReferenceLootTemplateColumnsMinCount);
  R get questOnly => _emit(_Id.modulesReferenceLootTemplateColumnsQuestOnly);
  R get referenceTemplates => _emit(_Id.modulesReferenceLootTemplateColumnsReferenceTemplates);
  R get templateId => _emit(_Id.modulesReferenceLootTemplateColumnsTemplateId);
}

extension type ModulesReferenceLootTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(_Id.modulesReferenceLootTemplateFieldsChance);
  R get comment => _emit(_Id.modulesReferenceLootTemplateFieldsComment);
  R get entry => _emit(_Id.modulesReferenceLootTemplateFieldsEntry);
  R get groupId => _emit(_Id.modulesReferenceLootTemplateFieldsGroupId);
  R get item => _emit(_Id.modulesReferenceLootTemplateFieldsItem);
  R get item2 => _emit(_Id.modulesReferenceLootTemplateFieldsItem2);
  R get lootMode => _emit(_Id.modulesReferenceLootTemplateFieldsLootMode);
  R get maxCount => _emit(_Id.modulesReferenceLootTemplateFieldsMaxCount);
  R get minCount => _emit(_Id.modulesReferenceLootTemplateFieldsMinCount);
  R get questRequired => _emit(_Id.modulesReferenceLootTemplateFieldsQuestRequired);
  R get reference => _emit(_Id.modulesReferenceLootTemplateFieldsReference);
}

extension type ModulesScalingStatDistributionTerms<R>._(_Emit<R> _emit) {
  ModulesScalingStatDistributionColumnsTerms<R> get columns => ModulesScalingStatDistributionColumnsTerms._(_emit);
  ModulesScalingStatDistributionFieldsTerms<R> get fields => ModulesScalingStatDistributionFieldsTerms._(_emit);
  ModulesScalingStatDistributionTitlesTerms<R> get titles => ModulesScalingStatDistributionTitlesTerms._(_emit);
}

extension type ModulesScalingStatDistributionColumnsTerms<R>._(_Emit<R> _emit) {
  R get propertiesDistribution => _emit(_Id.modulesScalingStatDistributionColumnsPropertiesDistribution);
}

extension type ModulesScalingStatDistributionFieldsTerms<R>._(_Emit<R> _emit) {
  R get bonus0 => _emit(_Id.modulesScalingStatDistributionFieldsBonus0);
  R get bonus1 => _emit(_Id.modulesScalingStatDistributionFieldsBonus1);
  R get bonus2 => _emit(_Id.modulesScalingStatDistributionFieldsBonus2);
  R get bonus3 => _emit(_Id.modulesScalingStatDistributionFieldsBonus3);
  R get bonus4 => _emit(_Id.modulesScalingStatDistributionFieldsBonus4);
  R get bonus5 => _emit(_Id.modulesScalingStatDistributionFieldsBonus5);
  R get bonus6 => _emit(_Id.modulesScalingStatDistributionFieldsBonus6);
  R get bonus7 => _emit(_Id.modulesScalingStatDistributionFieldsBonus7);
  R get bonus8 => _emit(_Id.modulesScalingStatDistributionFieldsBonus8);
  R get bonus9 => _emit(_Id.modulesScalingStatDistributionFieldsBonus9);
  R get id => _emit(_Id.modulesScalingStatDistributionFieldsId);
  R get maxlevel => _emit(_Id.modulesScalingStatDistributionFieldsMaxlevel);
  R get statId0 => _emit(_Id.modulesScalingStatDistributionFieldsStatId0);
  R get statId1 => _emit(_Id.modulesScalingStatDistributionFieldsStatId1);
  R get statId2 => _emit(_Id.modulesScalingStatDistributionFieldsStatId2);
  R get statId3 => _emit(_Id.modulesScalingStatDistributionFieldsStatId3);
  R get statId4 => _emit(_Id.modulesScalingStatDistributionFieldsStatId4);
  R get statId5 => _emit(_Id.modulesScalingStatDistributionFieldsStatId5);
  R get statId6 => _emit(_Id.modulesScalingStatDistributionFieldsStatId6);
  R get statId7 => _emit(_Id.modulesScalingStatDistributionFieldsStatId7);
  R get statId8 => _emit(_Id.modulesScalingStatDistributionFieldsStatId8);
  R get statId9 => _emit(_Id.modulesScalingStatDistributionFieldsStatId9);
}

extension type ModulesScalingStatDistributionTitlesTerms<R>._(_Emit<R> _emit) {
  R get zoomProperties => _emit(_Id.modulesScalingStatDistributionTitlesZoomProperties);
}

extension type ModulesScalingStatValueTerms<R>._(_Emit<R> _emit) {
  ModulesScalingStatValueColumnsTerms<R> get columns => ModulesScalingStatValueColumnsTerms._(_emit);
  ModulesScalingStatValueFieldsTerms<R> get fields => ModulesScalingStatValueFieldsTerms._(_emit);
  ModulesScalingStatValueTitlesTerms<R> get titles => ModulesScalingStatValueTitlesTerms._(_emit);
}

extension type ModulesScalingStatValueColumnsTerms<R>._(_Emit<R> _emit) {
  R get apparelBudget => _emit(_Id.modulesScalingStatValueColumnsApparelBudget);
  R get levelIiiBudget => _emit(_Id.modulesScalingStatValueColumnsLevelIiiBudget);
  R get longRangeWeaponsBudget => _emit(_Id.modulesScalingStatValueColumnsLongRangeWeaponsBudget);
  R get mainBudget => _emit(_Id.modulesScalingStatValueColumnsMainBudget);
  R get roleLevel => _emit(_Id.modulesScalingStatValueColumnsRoleLevel);
  R get shoulderBudget => _emit(_Id.modulesScalingStatValueColumnsShoulderBudget);
  R get singleArmBudget => _emit(_Id.modulesScalingStatValueColumnsSingleArmBudget);
}

extension type ModulesScalingStatValueFieldsTerms<R>._(_Emit<R> _emit) {
  R get charlevel => _emit(_Id.modulesScalingStatValueFieldsCharlevel);
  R get clothChestArmor => _emit(_Id.modulesScalingStatValueFieldsClothChestArmor);
  R get clothCloakArmor => _emit(_Id.modulesScalingStatValueFieldsClothCloakArmor);
  R get clothShoulderArmor => _emit(_Id.modulesScalingStatValueFieldsClothShoulderArmor);
  R get id => _emit(_Id.modulesScalingStatValueFieldsId);
  R get leatherChestArmor => _emit(_Id.modulesScalingStatValueFieldsLeatherChestArmor);
  R get leatherShoulderArmor => _emit(_Id.modulesScalingStatValueFieldsLeatherShoulderArmor);
  R get mailChestArmor => _emit(_Id.modulesScalingStatValueFieldsMailChestArmor);
  R get mailShoulderArmor => _emit(_Id.modulesScalingStatValueFieldsMailShoulderArmor);
  R get plateChestArmor => _emit(_Id.modulesScalingStatValueFieldsPlateChestArmor);
  R get plateShoulderArmor => _emit(_Id.modulesScalingStatValueFieldsPlateShoulderArmor);
  R get primaryBudget => _emit(_Id.modulesScalingStatValueFieldsPrimaryBudget);
  R get rangedBudget => _emit(_Id.modulesScalingStatValueFieldsRangedBudget);
  R get rangedDPS => _emit(_Id.modulesScalingStatValueFieldsRangedDPS);
  R get shoulderBudget => _emit(_Id.modulesScalingStatValueFieldsShoulderBudget);
  R get spellPower => _emit(_Id.modulesScalingStatValueFieldsSpellPower);
  R get spellcasterDPS1H => _emit(_Id.modulesScalingStatValueFieldsSpellcasterDPS1H);
  R get spellcasterDPS2H => _emit(_Id.modulesScalingStatValueFieldsSpellcasterDPS2H);
  R get tertiaryBudget => _emit(_Id.modulesScalingStatValueFieldsTertiaryBudget);
  R get trinketBudget => _emit(_Id.modulesScalingStatValueFieldsTrinketBudget);
  R get wandDPS => _emit(_Id.modulesScalingStatValueFieldsWandDPS);
  R get weaponBudget1H => _emit(_Id.modulesScalingStatValueFieldsWeaponBudget1H);
  R get weaponDPS1H => _emit(_Id.modulesScalingStatValueFieldsWeaponDPS1H);
  R get weaponDPS2H => _emit(_Id.modulesScalingStatValueFieldsWeaponDPS2H);
}

extension type ModulesScalingStatValueTitlesTerms<R>._(_Emit<R> _emit) {
  R get armorValue => _emit(_Id.modulesScalingStatValueTitlesArmorValue);
  R get budgetValue => _emit(_Id.modulesScalingStatValueTitlesBudgetValue);
  R get dpsValue => _emit(_Id.modulesScalingStatValueTitlesDpsValue);
}

extension type ModulesSkillLineTerms<R>._(_Emit<R> _emit) {
  R get all => _emit(_Id.modulesSkillLineAll);
  ModulesSkillLineColumnsTerms<R> get columns => ModulesSkillLineColumnsTerms._(_emit);
  ModulesSkillLineFieldsTerms<R> get fields => ModulesSkillLineFieldsTerms._(_emit);
  R get levelCapsAndPoints => _emit(_Id.modulesSkillLineLevelCapsAndPoints);
  ModulesSkillLineTitlesTerms<R> get titles => ModulesSkillLineTitlesTerms._(_emit);
}

extension type ModulesSkillLineColumnsTerms<R>._(_Emit<R> _emit) {
  R get access => _emit(_Id.modulesSkillLineColumnsAccess);
  R get category => _emit(_Id.modulesSkillLineColumnsCategory);
  R get classMask => _emit(_Id.modulesSkillLineColumnsClassMask);
  R get costId => _emit(_Id.modulesSkillLineColumnsCostId);
  R get minLevel => _emit(_Id.modulesSkillLineColumnsMinLevel);
  R get minimumSkillLevel => _emit(_Id.modulesSkillLineColumnsMinimumSkillLevel);
  R get raceMask => _emit(_Id.modulesSkillLineColumnsRaceMask);
  R get skillLevelId => _emit(_Id.modulesSkillLineColumnsSkillLevelId);
  R get spell => _emit(_Id.modulesSkillLineColumnsSpell);
}

extension type ModulesSkillLineFieldsTerms<R>._(_Emit<R> _emit) {
  R get acquireMethod => _emit(_Id.modulesSkillLineFieldsAcquireMethod);
  R get alternateVerbLangZhCN => _emit(_Id.modulesSkillLineFieldsAlternateVerbLangZhCN);
  R get alternateVerblangFlags => _emit(_Id.modulesSkillLineFieldsAlternateVerblangFlags);
  R get canLink => _emit(_Id.modulesSkillLineFieldsCanLink);
  R get categoryId => _emit(_Id.modulesSkillLineFieldsCategoryId);
  R get characterPoints0 => _emit(_Id.modulesSkillLineFieldsCharacterPoints0);
  R get characterPoints1 => _emit(_Id.modulesSkillLineFieldsCharacterPoints1);
  R get classMask => _emit(_Id.modulesSkillLineFieldsClassMask);
  R get descriptionLangZhCN => _emit(_Id.modulesSkillLineFieldsDescriptionLangZhCN);
  R get descriptionlangFlags => _emit(_Id.modulesSkillLineFieldsDescriptionlangFlags);
  R get displayNameLangZhCN => _emit(_Id.modulesSkillLineFieldsDisplayNameLangZhCN);
  R get displayNamelangFlags => _emit(_Id.modulesSkillLineFieldsDisplayNamelangFlags);
  R get excludeClass => _emit(_Id.modulesSkillLineFieldsExcludeClass);
  R get excludeRace => _emit(_Id.modulesSkillLineFieldsExcludeRace);
  R get flags => _emit(_Id.modulesSkillLineFieldsFlags);
  R get id => _emit(_Id.modulesSkillLineFieldsId);
  R get minLevel => _emit(_Id.modulesSkillLineFieldsMinLevel);
  R get minSkillLineRank => _emit(_Id.modulesSkillLineFieldsMinSkillLineRank);
  R get raceMask => _emit(_Id.modulesSkillLineFieldsRaceMask);
  R get skillCostIndex => _emit(_Id.modulesSkillLineFieldsSkillCostIndex);
  R get skillCostsID => _emit(_Id.modulesSkillLineFieldsSkillCostsID);
  R get skillId => _emit(_Id.modulesSkillLineFieldsSkillId);
  R get skillLine => _emit(_Id.modulesSkillLineFieldsSkillLine);
  R get skillTierId => _emit(_Id.modulesSkillLineFieldsSkillTierId);
  R get spell => _emit(_Id.modulesSkillLineFieldsSpell);
  R get spellIconId => _emit(_Id.modulesSkillLineFieldsSpellIconId);
  R get supercededBySpell => _emit(_Id.modulesSkillLineFieldsSupercededBySpell);
  R get trivialSkillLineRankHigh => _emit(_Id.modulesSkillLineFieldsTrivialSkillLineRankHigh);
  R get trivialSkillLineRankLow => _emit(_Id.modulesSkillLineFieldsTrivialSkillLineRankLow);
}

extension type ModulesSkillLineTitlesTerms<R>._(_Emit<R> _emit) {
  R get addAssociationTrick => _emit(_Id.modulesSkillLineTitlesAddAssociationTrick);
  R get alternativeVerbLocalisation => _emit(_Id.modulesSkillLineTitlesAlternativeVerbLocalisation);
  R get editAssociation => _emit(_Id.modulesSkillLineTitlesEditAssociation);
  R get editEthnicAndProfessionalLimitations => _emit(_Id.modulesSkillLineTitlesEditEthnicAndProfessionalLimitations);
  R get localisedText => _emit(_Id.modulesSkillLineTitlesLocalisedText);
  R get localizationOfSkillLines => _emit(_Id.modulesSkillLineTitlesLocalizationOfSkillLines);
  R get localizationOfSkillLines2 => _emit(_Id.modulesSkillLineTitlesLocalizationOfSkillLines2);
  R get newRacialAndProfessionalRestrictions => _emit(_Id.modulesSkillLineTitlesNewRacialAndProfessionalRestrictions);
}

extension type ModulesSmartScriptTerms<R>._(_Emit<R> _emit) {
  ModulesSmartScriptColumnsTerms<R> get columns => ModulesSmartScriptColumnsTerms._(_emit);
  ModulesSmartScriptFieldsTerms<R> get fields => ModulesSmartScriptFieldsTerms._(_emit);
  ModulesSmartScriptTitlesTerms<R> get titles => ModulesSmartScriptTitlesTerms._(_emit);
}

extension type ModulesSmartScriptColumnsTerms<R>._(_Emit<R> _emit) {
  R get actionType => _emit(_Id.modulesSmartScriptColumnsActionType);
  R get actions => _emit(_Id.modulesSmartScriptColumnsActions);
  R get comment => _emit(_Id.modulesSmartScriptColumnsComment);
  R get eventType => _emit(_Id.modulesSmartScriptColumnsEventType);
  R get events => _emit(_Id.modulesSmartScriptColumnsEvents);
  R get objective => _emit(_Id.modulesSmartScriptColumnsObjective);
  R get serialNumber => _emit(_Id.modulesSmartScriptColumnsSerialNumber);
  R get targetType => _emit(_Id.modulesSmartScriptColumnsTargetType);
}

extension type ModulesSmartScriptFieldsTerms<R>._(_Emit<R> _emit) {
  R get actionType => _emit(_Id.modulesSmartScriptFieldsActionType);
  R get comment => _emit(_Id.modulesSmartScriptFieldsComment);
  R get entityNumber => _emit(_Id.modulesSmartScriptFieldsEntityNumber);
  R get eventFlags => _emit(_Id.modulesSmartScriptFieldsEventFlags);
  R get eventPhaseMask => _emit(_Id.modulesSmartScriptFieldsEventPhaseMask);
  R get eventType => _emit(_Id.modulesSmartScriptFieldsEventType);
  R get linkEventId => _emit(_Id.modulesSmartScriptFieldsLinkEventId);
  R get orientation => _emit(_Id.modulesSmartScriptFieldsOrientation);
  R get sourceType => _emit(_Id.modulesSmartScriptFieldsSourceType);
  R get targetType => _emit(_Id.modulesSmartScriptFieldsTargetType);
  R get triggerProbability => _emit(_Id.modulesSmartScriptFieldsTriggerProbability);
  R get xCoordinates => _emit(_Id.modulesSmartScriptFieldsXCoordinates);
  R get yCoordinates => _emit(_Id.modulesSmartScriptFieldsYCoordinates);
  R get zCoordinates => _emit(_Id.modulesSmartScriptFieldsZCoordinates);
}

extension type ModulesSmartScriptTitlesTerms<R>._(_Emit<R> _emit) {
  R get actionParameters => _emit(_Id.modulesSmartScriptTitlesActionParameters);
  R get eventParameters => _emit(_Id.modulesSmartScriptTitlesEventParameters);
  R get eventPhaseMask => _emit(_Id.modulesSmartScriptTitlesEventPhaseMask);
  R get targetParameters => _emit(_Id.modulesSmartScriptTitlesTargetParameters);
}

extension type ModulesSpellTerms<R>._(_Emit<R> _emit) {
  ModulesSpellColumnsTerms<R> get columns => ModulesSpellColumnsTerms._(_emit);
  ModulesSpellFieldsTerms<R> get fields => ModulesSpellFieldsTerms._(_emit);
  R get no => _emit(_Id.modulesSpellNo);
  R quoteDropTemplate(String reference) => _emit(_Id.modulesSpellQuoteDropTemplate, [reference]);
  ModulesSpellTitlesTerms<R> get titles => ModulesSpellTitlesTerms._(_emit);
  R get yes => _emit(_Id.modulesSpellYes);
}

extension type ModulesSpellColumnsTerms<R>._(_Emit<R> _emit) {
  R get area => _emit(_Id.modulesSpellColumnsArea);
  R get aura => _emit(_Id.modulesSpellColumnsAura);
  R get chance => _emit(_Id.modulesSpellColumnsChance);
  R get comment => _emit(_Id.modulesSpellColumnsComment);
  R get count => _emit(_Id.modulesSpellColumnsCount);
  R get currentSpell => _emit(_Id.modulesSpellColumnsCurrentSpell);
  R get endOfAssignment => _emit(_Id.modulesSpellColumnsEndOfAssignment);
  R get endOfTaskMask => _emit(_Id.modulesSpellColumnsEndOfTaskMask);
  R get firstSteps => _emit(_Id.modulesSpellColumnsFirstSteps);
  R get group => _emit(_Id.modulesSpellColumnsGroup);
  R get haloDescription => _emit(_Id.modulesSpellColumnsHaloDescription);
  R get haloName => _emit(_Id.modulesSpellColumnsHaloName);
  R get itemId => _emit(_Id.modulesSpellColumnsItemId);
  R get itemName => _emit(_Id.modulesSpellColumnsItemName);
  R get linkedSpells => _emit(_Id.modulesSpellColumnsLinkedSpells);
  R get magicName => _emit(_Id.modulesSpellColumnsMagicName);
  R get quest => _emit(_Id.modulesSpellColumnsQuest);
  R get spellRanks => _emit(_Id.modulesSpellColumnsSpellRanks);
  R get startTaskMask => _emit(_Id.modulesSpellColumnsStartTaskMask);
  R get startTheMission => _emit(_Id.modulesSpellColumnsStartTheMission);
  R get subname => _emit(_Id.modulesSpellColumnsSubname);
  R get type => _emit(_Id.modulesSpellColumnsType);
}

extension type ModulesSpellFieldsTerms<R>._(_Emit<R> _emit) {
  R get activeIconID => _emit(_Id.modulesSpellFieldsActiveIconID);
  R get adToEaPoOfCo => _emit(_Id.modulesSpellFieldsAdToEaPoOfCo);
  R get addEachGrade => _emit(_Id.modulesSpellFieldsAddEachGrade);
  R get apBonus => _emit(_Id.modulesSpellFieldsApBonus);
  R get apDotBonus => _emit(_Id.modulesSpellFieldsApDotBonus);
  R get area => _emit(_Id.modulesSpellFieldsArea);
  R get attributes => _emit(_Id.modulesSpellFieldsAttributes);
  R get attributesEx => _emit(_Id.modulesSpellFieldsAttributesEx);
  R get attributesExB => _emit(_Id.modulesSpellFieldsAttributesExB);
  R get attributesExC => _emit(_Id.modulesSpellFieldsAttributesExC);
  R get attributesExD => _emit(_Id.modulesSpellFieldsAttributesExD);
  R get attributesExE => _emit(_Id.modulesSpellFieldsAttributesExE);
  R get attributesExF => _emit(_Id.modulesSpellFieldsAttributesExF);
  R get attributesExG => _emit(_Id.modulesSpellFieldsAttributesExG);
  R get attributesMask => _emit(_Id.modulesSpellFieldsAttributesMask);
  R get aura => _emit(_Id.modulesSpellFieldsAura);
  R get auraDescriptionLangZhCN => _emit(_Id.modulesSpellFieldsAuraDescriptionLangZhCN);
  R get auraDescriptionlangFlags => _emit(_Id.modulesSpellFieldsAuraDescriptionlangFlags);
  R get auraInterruptFlags => _emit(_Id.modulesSpellFieldsAuraInterruptFlags);
  R get auraSpell => _emit(_Id.modulesSpellFieldsAuraSpell);
  R get autocast => _emit(_Id.modulesSpellFieldsAutocast);
  R get baseLevel => _emit(_Id.modulesSpellFieldsBaseLevel);
  R get baseValue => _emit(_Id.modulesSpellFieldsBaseValue);
  R get casterAuraSpell => _emit(_Id.modulesSpellFieldsCasterAuraSpell);
  R get casterAuraState => _emit(_Id.modulesSpellFieldsCasterAuraState);
  R get castingTimeIndex => _emit(_Id.modulesSpellFieldsCastingTimeIndex);
  R get category => _emit(_Id.modulesSpellFieldsCategory);
  R get categoryRecoveryTime => _emit(_Id.modulesSpellFieldsCategoryRecoveryTime);
  R get chance => _emit(_Id.modulesSpellFieldsChance);
  R get chance2 => _emit(_Id.modulesSpellFieldsChance2);
  R get channelInterruptFlags => _emit(_Id.modulesSpellFieldsChannelInterruptFlags);
  R get charges => _emit(_Id.modulesSpellFieldsCharges);
  R get comment => _emit(_Id.modulesSpellFieldsComment);
  R get comments => _emit(_Id.modulesSpellFieldsComments);
  R get cooldown => _emit(_Id.modulesSpellFieldsCooldown);
  R get cumulativeAura => _emit(_Id.modulesSpellFieldsCumulativeAura);
  R get defenseType => _emit(_Id.modulesSpellFieldsDefenseType);
  R get descriptionLangZhCN => _emit(_Id.modulesSpellFieldsDescriptionLangZhCN);
  R get descriptionVariablesID => _emit(_Id.modulesSpellFieldsDescriptionVariablesID);
  R get descriptionlangFlags => _emit(_Id.modulesSpellFieldsDescriptionlangFlags);
  R get difficulty => _emit(_Id.modulesSpellFieldsDifficulty);
  R get directBonus => _emit(_Id.modulesSpellFieldsDirectBonus);
  R get disableEffectsMask => _emit(_Id.modulesSpellFieldsDisableEffectsMask);
  R get dispelType => _emit(_Id.modulesSpellFieldsDispelType);
  R get dotBonus => _emit(_Id.modulesSpellFieldsDotBonus);
  R get durationIndex => _emit(_Id.modulesSpellFieldsDurationIndex);
  R get effInMultip => _emit(_Id.modulesSpellFieldsEffInMultip);
  R get effectMult => _emit(_Id.modulesSpellFieldsEffectMult);
  R get entry => _emit(_Id.modulesSpellFieldsEntry);
  R get equippedItemClass => _emit(_Id.modulesSpellFieldsEquippedItemClass);
  R get equippedItemInvTypes => _emit(_Id.modulesSpellFieldsEquippedItemInvTypes);
  R get excludeCasterAuraSpell => _emit(_Id.modulesSpellFieldsExcludeCasterAuraSpell);
  R get excludeCasterAuraState => _emit(_Id.modulesSpellFieldsExcludeCasterAuraState);
  R get excludeTargetAuraSpell => _emit(_Id.modulesSpellFieldsExcludeTargetAuraSpell);
  R get excludeTargetAuraState => _emit(_Id.modulesSpellFieldsExcludeTargetAuraState);
  R get facingCasterFlags => _emit(_Id.modulesSpellFieldsFacingCasterFlags);
  R get firstSpellId => _emit(_Id.modulesSpellFieldsFirstSpellId);
  R get gender => _emit(_Id.modulesSpellFieldsGender);
  R get goalA => _emit(_Id.modulesSpellFieldsGoalA);
  R get groupId => _emit(_Id.modulesSpellFieldsGroupId);
  R get hitMask => _emit(_Id.modulesSpellFieldsHitMask);
  R get id => _emit(_Id.modulesSpellFieldsId);
  R get interruptFlags => _emit(_Id.modulesSpellFieldsInterruptFlags);
  R get item => _emit(_Id.modulesSpellFieldsItem);
  R get item2 => _emit(_Id.modulesSpellFieldsItem2);
  R get lootMode => _emit(_Id.modulesSpellFieldsLootMode);
  R get manaCost => _emit(_Id.modulesSpellFieldsManaCost);
  R get manaCostPct => _emit(_Id.modulesSpellFieldsManaCostPct);
  R get manaCostPerLevel => _emit(_Id.modulesSpellFieldsManaCostPerLevel);
  R get manaPerSecond => _emit(_Id.modulesSpellFieldsManaPerSecond);
  R get manaPerSecondPerLevel => _emit(_Id.modulesSpellFieldsManaPerSecondPerLevel);
  R get manufaArticl => _emit(_Id.modulesSpellFieldsManufaArticl);
  R mask(String part) => _emit(_Id.modulesSpellFieldsMask, [part]);
  R get maxCount => _emit(_Id.modulesSpellFieldsMaxCount);
  R get maxLevel => _emit(_Id.modulesSpellFieldsMaxLevel);
  R get maxTargetLevel => _emit(_Id.modulesSpellFieldsMaxTargetLevel);
  R get maxTargets => _emit(_Id.modulesSpellFieldsMaxTargets);
  R get mechanic => _emit(_Id.modulesSpellFieldsMechanic);
  R get mechanisms => _emit(_Id.modulesSpellFieldsMechanisms);
  R get minCount => _emit(_Id.modulesSpellFieldsMinCount);
  R get minFactionID => _emit(_Id.modulesSpellFieldsMinFactionID);
  R get minReputation => _emit(_Id.modulesSpellFieldsMinReputation);
  R get modalNextSpell => _emit(_Id.modulesSpellFieldsModalNextSpell);
  R get multEffect => _emit(_Id.modulesSpellFieldsMultEffect);
  R get nameLangZhCN => _emit(_Id.modulesSpellFieldsNameLangZhCN);
  R get nameSubtextLangZhCN => _emit(_Id.modulesSpellFieldsNameSubtextLangZhCN);
  R get nameSubtextlangFlags => _emit(_Id.modulesSpellFieldsNameSubtextlangFlags);
  R get namelangFlags => _emit(_Id.modulesSpellFieldsNamelangFlags);
  R get powerDisplayID => _emit(_Id.modulesSpellFieldsPowerDisplayID);
  R get powerType => _emit(_Id.modulesSpellFieldsPowerType);
  R get preventionType => _emit(_Id.modulesSpellFieldsPreventionType);
  R get procChance => _emit(_Id.modulesSpellFieldsProcChance);
  R get procCharges => _emit(_Id.modulesSpellFieldsProcCharges);
  R get procFlags => _emit(_Id.modulesSpellFieldsProcFlags);
  R get procTypeMask => _emit(_Id.modulesSpellFieldsProcTypeMask);
  R get procsPerMinute => _emit(_Id.modulesSpellFieldsProcsPerMinute);
  R get questEnd => _emit(_Id.modulesSpellFieldsQuestEnd);
  R get questEndStatus => _emit(_Id.modulesSpellFieldsQuestEndStatus);
  R get questRequired => _emit(_Id.modulesSpellFieldsQuestRequired);
  R get questStart => _emit(_Id.modulesSpellFieldsQuestStart);
  R get questStartStatus => _emit(_Id.modulesSpellFieldsQuestStartStatus);
  R get racemask => _emit(_Id.modulesSpellFieldsRacemask);
  R get radius => _emit(_Id.modulesSpellFieldsRadius);
  R get rangeIndex => _emit(_Id.modulesSpellFieldsRangeIndex);
  R get rank => _emit(_Id.modulesSpellFieldsRank);
  R get reagent0 => _emit(_Id.modulesSpellFieldsReagent0);
  R get reagent1 => _emit(_Id.modulesSpellFieldsReagent1);
  R get reagent2 => _emit(_Id.modulesSpellFieldsReagent2);
  R get reagent3 => _emit(_Id.modulesSpellFieldsReagent3);
  R get reagent4 => _emit(_Id.modulesSpellFieldsReagent4);
  R get reagent5 => _emit(_Id.modulesSpellFieldsReagent5);
  R get reagent6 => _emit(_Id.modulesSpellFieldsReagent6);
  R get reagent7 => _emit(_Id.modulesSpellFieldsReagent7);
  R get reagentCount0 => _emit(_Id.modulesSpellFieldsReagentCount0);
  R get reagentCount1 => _emit(_Id.modulesSpellFieldsReagentCount1);
  R get reagentCount2 => _emit(_Id.modulesSpellFieldsReagentCount2);
  R get reagentCount3 => _emit(_Id.modulesSpellFieldsReagentCount3);
  R get reagentCount4 => _emit(_Id.modulesSpellFieldsReagentCount4);
  R get reagentCount5 => _emit(_Id.modulesSpellFieldsReagentCount5);
  R get reagentCount6 => _emit(_Id.modulesSpellFieldsReagentCount6);
  R get reagentCount7 => _emit(_Id.modulesSpellFieldsReagentCount7);
  R get recoveryTime => _emit(_Id.modulesSpellFieldsRecoveryTime);
  R get reference => _emit(_Id.modulesSpellFieldsReference);
  R get requiredAreasID => _emit(_Id.modulesSpellFieldsRequiredAreasID);
  R get requiredAuraVision => _emit(_Id.modulesSpellFieldsRequiredAuraVision);
  R get requiredTotemCategoryID0 => _emit(_Id.modulesSpellFieldsRequiredTotemCategoryID0);
  R get requiredTotemCategoryID1 => _emit(_Id.modulesSpellFieldsRequiredTotemCategoryID1);
  R get requiresSpellFocus => _emit(_Id.modulesSpellFieldsRequiresSpellFocus);
  R get runeCostID => _emit(_Id.modulesSpellFieldsRuneCostID);
  R get schoolMask => _emit(_Id.modulesSpellFieldsSchoolMask);
  R get serialTarget => _emit(_Id.modulesSpellFieldsSerialTarget);
  R get shapeshiftExclude0 => _emit(_Id.modulesSpellFieldsShapeshiftExclude0);
  R get shapeshiftExclude1 => _emit(_Id.modulesSpellFieldsShapeshiftExclude1);
  R get shapeshiftMask0 => _emit(_Id.modulesSpellFieldsShapeshiftMask0);
  R get shapeshiftMask1 => _emit(_Id.modulesSpellFieldsShapeshiftMask1);
  R get speed => _emit(_Id.modulesSpellFieldsSpeed);
  R get spell => _emit(_Id.modulesSpellFieldsSpell);
  R get spellClassMask0 => _emit(_Id.modulesSpellFieldsSpellClassMask0);
  R get spellClassMask1 => _emit(_Id.modulesSpellFieldsSpellClassMask1);
  R get spellClassMask2 => _emit(_Id.modulesSpellFieldsSpellClassMask2);
  R get spellClassSet => _emit(_Id.modulesSpellFieldsSpellClassSet);
  R get spellEffect => _emit(_Id.modulesSpellFieldsSpellEffect);
  R get spellFamilyMask0 => _emit(_Id.modulesSpellFieldsSpellFamilyMask0);
  R get spellFamilyMask1 => _emit(_Id.modulesSpellFieldsSpellFamilyMask1);
  R get spellFamilyMask2 => _emit(_Id.modulesSpellFieldsSpellFamilyMask2);
  R get spellFamilyName => _emit(_Id.modulesSpellFieldsSpellFamilyName);
  R get spellIconID => _emit(_Id.modulesSpellFieldsSpellIconID);
  R get spellId => _emit(_Id.modulesSpellFieldsSpellId);
  R get spellId2 => _emit(_Id.modulesSpellFieldsSpellId2);
  R get spellId3 => _emit(_Id.modulesSpellFieldsSpellId3);
  R get spellLevel => _emit(_Id.modulesSpellFieldsSpellLevel);
  R get spellMissileID => _emit(_Id.modulesSpellFieldsSpellMissileID);
  R get spellPhaseMask => _emit(_Id.modulesSpellFieldsSpellPhaseMask);
  R get spellPriority => _emit(_Id.modulesSpellFieldsSpellPriority);
  R get spellTrigger => _emit(_Id.modulesSpellFieldsSpellTrigger);
  R get spellTypeMask => _emit(_Id.modulesSpellFieldsSpellTypeMask);
  R get spellVisualID0 => _emit(_Id.modulesSpellFieldsSpellVisualID0);
  R get spellVisualID1 => _emit(_Id.modulesSpellFieldsSpellVisualID1);
  R get stanceBarOrder => _emit(_Id.modulesSpellFieldsStanceBarOrder);
  R get startRecoveryCategory => _emit(_Id.modulesSpellFieldsStartRecoveryCategory);
  R get startRecoveryTime => _emit(_Id.modulesSpellFieldsStartRecoveryTime);
  R get subcaOfEquip => _emit(_Id.modulesSpellFieldsSubcaOfEquip);
  R get targetAuraSpell => _emit(_Id.modulesSpellFieldsTargetAuraSpell);
  R get targetAuraState => _emit(_Id.modulesSpellFieldsTargetAuraState);
  R get targetB => _emit(_Id.modulesSpellFieldsTargetB);
  R get targetCreatureType => _emit(_Id.modulesSpellFieldsTargetCreatureType);
  R get targets => _emit(_Id.modulesSpellFieldsTargets);
  R get totem0 => _emit(_Id.modulesSpellFieldsTotem0);
  R get totem1 => _emit(_Id.modulesSpellFieldsTotem1);
  R get triggerMagic => _emit(_Id.modulesSpellFieldsTriggerMagic);
  R get type => _emit(_Id.modulesSpellFieldsType);
  R get value => _emit(_Id.modulesSpellFieldsValue);
  R get volatile => _emit(_Id.modulesSpellFieldsVolatile);
}

extension type ModulesSpellTitlesTerms<R>._(_Emit<R> _emit) {
  R get addANewSpellToDrop => _emit(_Id.modulesSpellTitlesAddANewSpellToDrop);
  R get addAnEquivalenceOfMagic => _emit(_Id.modulesSpellTitlesAddAnEquivalenceOfMagic);
  R get addAssociationTrick => _emit(_Id.modulesSpellTitlesAddAssociationTrick);
  R get addMagic => _emit(_Id.modulesSpellTitlesAddMagic);
  R get baseFilter => _emit(_Id.modulesSpellTitlesBaseFilter);
  R get categoryType => _emit(_Id.modulesSpellTitlesCategoryType);
  R get chancesAndCooling => _emit(_Id.modulesSpellTitlesChancesAndCooling);
  R classMask(String part) => _emit(_Id.modulesSpellTitlesClassMask, [part]);
  R get customAttributes => _emit(_Id.modulesSpellTitlesCustomAttributes);
  R get deformExclusion => _emit(_Id.modulesSpellTitlesDeformExclusion);
  R get deformationExcludes32Bits => _emit(_Id.modulesSpellTitlesDeformationExcludes32Bits);
  R get deformationMask32BitHigh => _emit(_Id.modulesSpellTitlesDeformationMask32BitHigh);
  R get doItAndCoolIt => _emit(_Id.modulesSpellTitlesDoItAndCoolIt);
  R get editAssociation => _emit(_Id.modulesSpellTitlesEditAssociation);
  R get editLegalEquivalence => _emit(_Id.modulesSpellTitlesEditLegalEquivalence);
  R get editRegionalApplicationConditions => _emit(_Id.modulesSpellTitlesEditRegionalApplicationConditions);
  R get effects0 => _emit(_Id.modulesSpellTitlesEffects0);
  R get effects1 => _emit(_Id.modulesSpellTitlesEffects1);
  R get effects2 => _emit(_Id.modulesSpellTitlesEffects2);
  R halo(String title) => _emit(_Id.modulesSpellTitlesHalo, [title]);
  R get haloDescriptionLocalize => _emit(_Id.modulesSpellTitlesHaloDescriptionLocalize);
  R get iconVisual => _emit(_Id.modulesSpellTitlesIconVisual);
  R get lawEnforcementNeeds => _emit(_Id.modulesSpellTitlesLawEnforcementNeeds);
  R get localizationOfMagicNames => _emit(_Id.modulesSpellTitlesLocalizationOfMagicNames);
  R get localizationOfTechnicalSubtitles => _emit(_Id.modulesSpellTitlesLocalizationOfTechnicalSubtitles);
  R get marker => _emit(_Id.modulesSpellTitlesMarker);
  R mechanisms(String title) => _emit(_Id.modulesSpellTitlesMechanisms, [title]);
  R get newAreaApplicationConditions => _emit(_Id.modulesSpellTitlesNewAreaApplicationConditions);
  R objectiveA(String title) => _emit(_Id.modulesSpellTitlesObjectiveA, [title]);
  R get objectiveAndStatus => _emit(_Id.modulesSpellTitlesObjectiveAndStatus);
  R objectiveB(String title) => _emit(_Id.modulesSpellTitlesObjectiveB, [title]);
  R get otherAdvancedProperties => _emit(_Id.modulesSpellTitlesOtherAdvancedProperties);
  R get otherOrganiser => _emit(_Id.modulesSpellTitlesOtherOrganiser);
  R get otherOrganiser2 => _emit(_Id.modulesSpellTitlesOtherOrganiser2);
  R get resourceConsumption => _emit(_Id.modulesSpellTitlesResourceConsumption);
  R get subcategoryOfEquipment0OpenEnded => _emit(_Id.modulesSpellTitlesSubcategoryOfEquipment0OpenEnded);
  R get theEditingTrickFell => _emit(_Id.modulesSpellTitlesTheEditingTrickFell);
  R get theoremIsLocalized => _emit(_Id.modulesSpellTitlesTheoremIsLocalized);
  R get totemsAndMaterials => _emit(_Id.modulesSpellTitlesTotemsAndMaterials);
  R get transformMask => _emit(_Id.modulesSpellTitlesTransformMask);
  R get trigger => _emit(_Id.modulesSpellTitlesTrigger);
  R get triggerCondition => _emit(_Id.modulesSpellTitlesTriggerCondition);
  R type(String title) => _emit(_Id.modulesSpellTitlesType, [title]);
  R get value => _emit(_Id.modulesSpellTitlesValue);
  R get value2 => _emit(_Id.modulesSpellTitlesValue2);
  R get value3 => _emit(_Id.modulesSpellTitlesValue3);
  R get value4 => _emit(_Id.modulesSpellTitlesValue4);
  R get value5 => _emit(_Id.modulesSpellTitlesValue5);
  R get value6 => _emit(_Id.modulesSpellTitlesValue6);
  R get value7 => _emit(_Id.modulesSpellTitlesValue7);
  R get value8 => _emit(_Id.modulesSpellTitlesValue8);
}

extension type ModulesSpellGroupTerms<R>._(_Emit<R> _emit) {
  ModulesSpellGroupColumnsTerms<R> get columns => ModulesSpellGroupColumnsTerms._(_emit);
  ModulesSpellGroupFieldsTerms<R> get fields => ModulesSpellGroupFieldsTerms._(_emit);
  R get showCreateDialogDescription => _emit(_Id.modulesSpellGroupShowCreateDialogDescription);
  R get showEditDialogDescription => _emit(_Id.modulesSpellGroupShowEditDialogDescription);
  R get spell => _emit(_Id.modulesSpellGroupSpell);
  R get subTechnologyGroup => _emit(_Id.modulesSpellGroupSubTechnologyGroup);
  R get theActSTechnicalTeamCurrently => _emit(_Id.modulesSpellGroupTheActSTechnicalTeamCurrently);
  ModulesSpellGroupTitlesTerms<R> get titles => ModulesSpellGroupTitlesTerms._(_emit);
}

extension type ModulesSpellGroupColumnsTerms<R>._(_Emit<R> _emit) {
  R get groupNumber => _emit(_Id.modulesSpellGroupColumnsGroupNumber);
  R get memberId => _emit(_Id.modulesSpellGroupColumnsMemberId);
  R get membership => _emit(_Id.modulesSpellGroupColumnsMembership);
  R get overlayingRules => _emit(_Id.modulesSpellGroupColumnsOverlayingRules);
  R get type => _emit(_Id.modulesSpellGroupColumnsType);
}

extension type ModulesSpellGroupFieldsTerms<R>._(_Emit<R> _emit) {
  R get description => _emit(_Id.modulesSpellGroupFieldsDescription);
  R get groupid => _emit(_Id.modulesSpellGroupFieldsGroupid);
  R get id => _emit(_Id.modulesSpellGroupFieldsId);
  R get spellId => _emit(_Id.modulesSpellGroupFieldsSpellId);
  R get stackRule => _emit(_Id.modulesSpellGroupFieldsStackRule);
}

extension type ModulesSpellGroupTitlesTerms<R>._(_Emit<R> _emit) {
  R get addNewGroupMembers => _emit(_Id.modulesSpellGroupTitlesAddNewGroupMembers);
  R get editorialGroupMembers => _emit(_Id.modulesSpellGroupTitlesEditorialGroupMembers);
}

extension type ModulesSpellItemEnchantmentTerms<R>._(_Emit<R> _emit) {
  ModulesSpellItemEnchantmentColumnsTerms<R> get columns => ModulesSpellItemEnchantmentColumnsTerms._(_emit);
  ModulesSpellItemEnchantmentFieldsTerms<R> get fields => ModulesSpellItemEnchantmentFieldsTerms._(_emit);
  ModulesSpellItemEnchantmentTitlesTerms<R> get titles => ModulesSpellItemEnchantmentTitlesTerms._(_emit);
}

extension type ModulesSpellItemEnchantmentColumnsTerms<R>._(_Emit<R> _emit) {
  R get effects => _emit(_Id.modulesSpellItemEnchantmentColumnsEffects);
  R get fill => _emit(_Id.modulesSpellItemEnchantmentColumnsFill);
}

extension type ModulesSpellItemEnchantmentFieldsTerms<R>._(_Emit<R> _emit) {
  R get attributeMask => _emit(_Id.modulesSpellItemEnchantmentFieldsAttributeMask);
  R attributeValue(String slot) => _emit(_Id.modulesSpellItemEnchantmentFieldsAttributeValue, [slot]);
  R get charges => _emit(_Id.modulesSpellItemEnchantmentFieldsCharges);
  R clientEffects(String slot) => _emit(_Id.modulesSpellItemEnchantmentFieldsClientEffects, [slot]);
  R get conditionId => _emit(_Id.modulesSpellItemEnchantmentFieldsConditionId);
  R get customChance => _emit(_Id.modulesSpellItemEnchantmentFieldsCustomChance);
  R effectType(String slot) => _emit(_Id.modulesSpellItemEnchantmentFieldsEffectType, [slot]);
  R effectValue(String slot) => _emit(_Id.modulesSpellItemEnchantmentFieldsEffectValue, [slot]);
  R get entry => _emit(_Id.modulesSpellItemEnchantmentFieldsEntry);
  R get flags => _emit(_Id.modulesSpellItemEnchantmentFieldsFlags);
  R get id => _emit(_Id.modulesSpellItemEnchantmentFieldsId);
  R get itemVisual => _emit(_Id.modulesSpellItemEnchantmentFieldsItemVisual);
  R get minLevel => _emit(_Id.modulesSpellItemEnchantmentFieldsMinLevel);
  R get name => _emit(_Id.modulesSpellItemEnchantmentFieldsName);
  R get namelangFlags => _emit(_Id.modulesSpellItemEnchantmentFieldsNamelangFlags);
  R parameter(String slot) => _emit(_Id.modulesSpellItemEnchantmentFieldsParameter, [slot]);
  R get ppmChance => _emit(_Id.modulesSpellItemEnchantmentFieldsPpmChance);
  R get procEx => _emit(_Id.modulesSpellItemEnchantmentFieldsProcEx);
  R get requiredSkillId => _emit(_Id.modulesSpellItemEnchantmentFieldsRequiredSkillId);
  R get requiredSkillRank => _emit(_Id.modulesSpellItemEnchantmentFieldsRequiredSkillRank);
  R resistance(String slot) => _emit(_Id.modulesSpellItemEnchantmentFieldsResistance, [slot]);
  R resistanceType(String slot) => _emit(_Id.modulesSpellItemEnchantmentFieldsResistanceType, [slot]);
  R spell(String slot) => _emit(_Id.modulesSpellItemEnchantmentFieldsSpell, [slot]);
  R spellValue(String slot) => _emit(_Id.modulesSpellItemEnchantmentFieldsSpellValue, [slot]);
  R get srcItemId => _emit(_Id.modulesSpellItemEnchantmentFieldsSrcItemId);
  R stat(String slot) => _emit(_Id.modulesSpellItemEnchantmentFieldsStat, [slot]);
  R triggerProbability(String slot) => _emit(_Id.modulesSpellItemEnchantmentFieldsTriggerProbability, [slot]);
  R weaponDamage(String slot) => _emit(_Id.modulesSpellItemEnchantmentFieldsWeaponDamage, [slot]);
  R weaponDps(String slot) => _emit(_Id.modulesSpellItemEnchantmentFieldsWeaponDps, [slot]);
}

extension type ModulesSpellItemEnchantmentTitlesTerms<R>._(_Emit<R> _emit) {
  R auxiliaryProperties(String slot) => _emit(_Id.modulesSpellItemEnchantmentTitlesAuxiliaryProperties, [slot]);
  R get auxiliaryTriggerConfiguration => _emit(_Id.modulesSpellItemEnchantmentTitlesAuxiliaryTriggerConfiguration);
  R get effectInformation => _emit(_Id.modulesSpellItemEnchantmentTitlesEffectInformation);
  R effectType(String slot) => _emit(_Id.modulesSpellItemEnchantmentTitlesEffectType, [slot]);
  R get localizeTheApproximationName => _emit(_Id.modulesSpellItemEnchantmentTitlesLocalizeTheApproximationName);
  R get other => _emit(_Id.modulesSpellItemEnchantmentTitlesOther);
  R theResistanceIsDifferent(String slot) => _emit(_Id.modulesSpellItemEnchantmentTitlesTheResistanceIsDifferent, [slot]);
}

extension type ModulesTalentTerms<R>._(_Emit<R> _emit) {
  ModulesTalentColumnsTerms<R> get columns => ModulesTalentColumnsTerms._(_emit);
  ModulesTalentFieldsTerms<R> get fields => ModulesTalentFieldsTerms._(_emit);
  ModulesTalentTitlesTerms<R> get titles => ModulesTalentTitlesTerms._(_emit);
}

extension type ModulesTalentColumnsTerms<R>._(_Emit<R> _emit) {
  R get columns => _emit(_Id.modulesTalentColumnsColumns);
  R get layer => _emit(_Id.modulesTalentColumnsLayer);
  R get magicDescription => _emit(_Id.modulesTalentColumnsMagicDescription);
  R get spell => _emit(_Id.modulesTalentColumnsSpell);
  R get talentPage => _emit(_Id.modulesTalentColumnsTalentPage);
}

extension type ModulesTalentFieldsTerms<R>._(_Emit<R> _emit) {
  R get categoryMask0 => _emit(_Id.modulesTalentFieldsCategoryMask0);
  R get categoryMask1 => _emit(_Id.modulesTalentFieldsCategoryMask1);
  R get columnIndex => _emit(_Id.modulesTalentFieldsColumnIndex);
  R get flags => _emit(_Id.modulesTalentFieldsFlags);
  R get id => _emit(_Id.modulesTalentFieldsId);
  R get prereqRank0 => _emit(_Id.modulesTalentFieldsPrereqRank0);
  R get prereqRank1 => _emit(_Id.modulesTalentFieldsPrereqRank1);
  R get prereqRank2 => _emit(_Id.modulesTalentFieldsPrereqRank2);
  R get prereqTalent0 => _emit(_Id.modulesTalentFieldsPrereqTalent0);
  R get prereqTalent1 => _emit(_Id.modulesTalentFieldsPrereqTalent1);
  R get prereqTalent2 => _emit(_Id.modulesTalentFieldsPrereqTalent2);
  R get requiredSpellID => _emit(_Id.modulesTalentFieldsRequiredSpellID);
  R get spellRank0 => _emit(_Id.modulesTalentFieldsSpellRank0);
  R get spellRank1 => _emit(_Id.modulesTalentFieldsSpellRank1);
  R get spellRank2 => _emit(_Id.modulesTalentFieldsSpellRank2);
  R get spellRank3 => _emit(_Id.modulesTalentFieldsSpellRank3);
  R get spellRank4 => _emit(_Id.modulesTalentFieldsSpellRank4);
  R get spellRank5 => _emit(_Id.modulesTalentFieldsSpellRank5);
  R get spellRank6 => _emit(_Id.modulesTalentFieldsSpellRank6);
  R get spellRank7 => _emit(_Id.modulesTalentFieldsSpellRank7);
  R get spellRank8 => _emit(_Id.modulesTalentFieldsSpellRank8);
  R get tabID => _emit(_Id.modulesTalentFieldsTabID);
  R get tierID => _emit(_Id.modulesTalentFieldsTierID);
}

extension type ModulesTalentTitlesTerms<R>._(_Emit<R> _emit) {
  R get aClassOfMagic => _emit(_Id.modulesTalentTitlesAClassOfMagic);
  R get classMask => _emit(_Id.modulesTalentTitlesClassMask);
  R get preconditions => _emit(_Id.modulesTalentTitlesPreconditions);
}

extension type ModulesTrainerTerms<R>._(_Emit<R> _emit) {
  ModulesTrainerColumnsTerms<R> get columns => ModulesTrainerColumnsTerms._(_emit);
  ModulesTrainerFieldsTerms<R> get fields => ModulesTrainerFieldsTerms._(_emit);
  R get requirements => _emit(_Id.modulesTrainerRequirements);
  ModulesTrainerTitlesTerms<R> get titles => ModulesTrainerTitlesTerms._(_emit);
}

extension type ModulesTrainerColumnsTerms<R>._(_Emit<R> _emit) {
  R get costOfCopper => _emit(_Id.modulesTrainerColumnsCostOfCopper);
  R get learningRequirements => _emit(_Id.modulesTrainerColumnsLearningRequirements);
  R get levelRequirements => _emit(_Id.modulesTrainerColumnsLevelRequirements);
  R get skillId => _emit(_Id.modulesTrainerColumnsSkillId);
  R get skillsLineId => _emit(_Id.modulesTrainerColumnsSkillsLineId);
  R get skillsLineName => _emit(_Id.modulesTrainerColumnsSkillsLineName);
  R get skillsName => _emit(_Id.modulesTrainerColumnsSkillsName);
  R get tribute => _emit(_Id.modulesTrainerColumnsTribute);
  R get type => _emit(_Id.modulesTrainerColumnsType);
}

extension type ModulesTrainerFieldsTerms<R>._(_Emit<R> _emit) {
  R get greeting => _emit(_Id.modulesTrainerFieldsGreeting);
  R get id => _emit(_Id.modulesTrainerFieldsId);
  R get moneyCost => _emit(_Id.modulesTrainerFieldsMoneyCost);
  R get reqAbility1 => _emit(_Id.modulesTrainerFieldsReqAbility1);
  R get reqAbility2 => _emit(_Id.modulesTrainerFieldsReqAbility2);
  R get reqAbility3 => _emit(_Id.modulesTrainerFieldsReqAbility3);
  R get reqLevel => _emit(_Id.modulesTrainerFieldsReqLevel);
  R get reqSkillLine => _emit(_Id.modulesTrainerFieldsReqSkillLine);
  R get reqSkillRank => _emit(_Id.modulesTrainerFieldsReqSkillRank);
  R get spellId => _emit(_Id.modulesTrainerFieldsSpellId);
  R get trainerId => _emit(_Id.modulesTrainerFieldsTrainerId);
  R get type => _emit(_Id.modulesTrainerFieldsType);
  R get verifiedBuild => _emit(_Id.modulesTrainerFieldsVerifiedBuild);
}

extension type ModulesTrainerTitlesTerms<R>._(_Emit<R> _emit) {
  R get editorialTrainerSkills => _emit(_Id.modulesTrainerTitlesEditorialTrainerSkills);
  R get newTrainerSkills => _emit(_Id.modulesTrainerTitlesNewTrainerSkills);
  R get typeOfTrainee => _emit(_Id.modulesTrainerTitlesTypeOfTrainee);
}

extension type ModulesWaypointDataTerms<R>._(_Emit<R> _emit) {
  ModulesWaypointDataColumnsTerms<R> get columns => ModulesWaypointDataColumnsTerms._(_emit);
  ModulesWaypointDataFieldsTerms<R> get fields => ModulesWaypointDataFieldsTerms._(_emit);
  ModulesWaypointDataTitlesTerms<R> get titles => ModulesWaypointDataTitlesTerms._(_emit);
}

extension type ModulesWaypointDataColumnsTerms<R>._(_Emit<R> _emit) {
  R get actions => _emit(_Id.modulesWaypointDataColumnsActions);
  R get movement => _emit(_Id.modulesWaypointDataColumnsMovement);
  R get pathId => _emit(_Id.modulesWaypointDataColumnsPathId);
  R get pointNumber => _emit(_Id.modulesWaypointDataColumnsPointNumber);
  R get value => _emit(_Id.modulesWaypointDataColumnsValue);
  R get value2 => _emit(_Id.modulesWaypointDataColumnsValue2);
}

extension type ModulesWaypointDataFieldsTerms<R>._(_Emit<R> _emit) {
  R get action => _emit(_Id.modulesWaypointDataFieldsAction);
  R get actionChance => _emit(_Id.modulesWaypointDataFieldsActionChance);
  R get delay => _emit(_Id.modulesWaypointDataFieldsDelay);
  R get id => _emit(_Id.modulesWaypointDataFieldsId);
  R get moveType => _emit(_Id.modulesWaypointDataFieldsMoveType);
  R get orientation => _emit(_Id.modulesWaypointDataFieldsOrientation);
  R get point => _emit(_Id.modulesWaypointDataFieldsPoint);
  R get positionX => _emit(_Id.modulesWaypointDataFieldsPositionX);
  R get positionY => _emit(_Id.modulesWaypointDataFieldsPositionY);
  R get positionZ => _emit(_Id.modulesWaypointDataFieldsPositionZ);
  R get smoothTransition => _emit(_Id.modulesWaypointDataFieldsSmoothTransition);
  R get velocity => _emit(_Id.modulesWaypointDataFieldsVelocity);
  R get wpguid => _emit(_Id.modulesWaypointDataFieldsWpguid);
}

extension type ModulesWaypointDataTitlesTerms<R>._(_Emit<R> _emit) {
  R get addPathPoint => _emit(_Id.modulesWaypointDataTitlesAddPathPoint);
  R get editPathPoints => _emit(_Id.modulesWaypointDataTitlesEditPathPoints);
  R get moveAndTrigger => _emit(_Id.modulesWaypointDataTitlesMoveAndTrigger);
  R get spaceCoordinates => _emit(_Id.modulesWaypointDataTitlesSpaceCoordinates);
}

extension type NavigationTerms<R>._(_Emit<R> _emit) {
  R details(FoxyMessage title) => _emit(_Id.navigationDetails, [title]);
  R list(FoxyMessage title) => _emit(_Id.navigationList, [title]);
}

extension type SharedTerms<R>._(_Emit<R> _emit) {
  SharedConditionEntityTerms<R> get conditionEntity => SharedConditionEntityTerms._(_emit);
  SharedConditionFieldSemanticsTerms<R> get conditionFieldSemantics => SharedConditionFieldSemanticsTerms._(_emit);
  SharedCreatureFormationLinkedListTerms<R> get creatureFormationLinkedList => SharedCreatureFormationLinkedListTerms._(_emit);
  SharedDatabaseLocaleEditorTerms<R> get databaseLocaleEditor => SharedDatabaseLocaleEditorTerms._(_emit);
  SharedDbcLocaleFieldEditorTerms<R> get dbcLocaleFieldEditor => SharedDbcLocaleFieldEditorTerms._(_emit);
  SharedDialogTerms<R> get dialog => SharedDialogTerms._(_emit);
  SharedDialogUtilTerms<R> get dialogUtil => SharedDialogUtilTerms._(_emit);
  SharedDisableFieldSemanticsTerms<R> get disableFieldSemantics => SharedDisableFieldSemanticsTerms._(_emit);
  SharedEntityPickerTerms<R> get entityPicker => SharedEntityPickerTerms._(_emit);
  SharedEnumPickerTerms<R> get enumPicker => SharedEnumPickerTerms._(_emit);
  SharedFlagPickerTerms<R> get flagPicker => SharedFlagPickerTerms._(_emit);
  SharedFormDialogTerms<R> get formDialog => SharedFormDialogTerms._(_emit);
  SharedItemFieldSemanticsTerms<R> get itemFieldSemantics => SharedItemFieldSemanticsTerms._(_emit);
  SharedLocalePickerTerms<R> get localePicker => SharedLocalePickerTerms._(_emit);
  SharedLootEntityPickerDelegatesTerms<R> get lootEntityPickerDelegates => SharedLootEntityPickerDelegatesTerms._(_emit);
  SharedMarkdownTerms<R> get markdown => SharedMarkdownTerms._(_emit);
  SharedNpcVendorEntityTerms<R> get npcVendorEntity => SharedNpcVendorEntityTerms._(_emit);
  SharedNpcVendorPickerSourcesTerms<R> get npcVendorPickerSources => SharedNpcVendorPickerSourcesTerms._(_emit);
  SharedQuestFactionRewardListTerms<R> get questFactionRewardList => SharedQuestFactionRewardListTerms._(_emit);
  SharedSignedEntityPickerTerms<R> get signedEntityPicker => SharedSignedEntityPickerTerms._(_emit);
  SharedSpellFieldSemanticsTerms<R> get spellFieldSemantics => SharedSpellFieldSemanticsTerms._(_emit);
  SharedSpellGroupEntityTerms<R> get spellGroupEntity => SharedSpellGroupEntityTerms._(_emit);
  SharedTableDisplayNamesTerms<R> get tableDisplayNames => SharedTableDisplayNamesTerms._(_emit);
  SharedWindowButtonTerms<R> get windowButton => SharedWindowButtonTerms._(_emit);
}

extension type SharedConditionEntityTerms<R>._(_Emit<R> _emit) {
  R reference(String id) => _emit(_Id.sharedConditionEntityReference, [id]);
}

extension type SharedConditionFieldSemanticsTerms<R>._(_Emit<R> _emit) {
  R source(String label) => _emit(_Id.sharedConditionFieldSemanticsSource, [label]);
  R sourceTemplate(String label) => _emit(_Id.sharedConditionFieldSemanticsSourceTemplate, [label]);
}

extension type SharedCreatureFormationLinkedListTerms<R>._(_Emit<R> _emit) {
  R failedToLoadFormation(FoxyMessage reason) => _emit(_Id.sharedCreatureFormationLinkedListFailedToLoadFormation, [reason]);
}

extension type SharedDatabaseLocaleEditorTerms<R>._(_Emit<R> _emit) {
  R get buildTableChildren => _emit(_Id.sharedDatabaseLocaleEditorBuildTableChildren);
  R get likeZhcn => _emit(_Id.sharedDatabaseLocaleEditorLikeZhcn);
}

extension type SharedDbcLocaleFieldEditorTerms<R>._(_Emit<R> _emit) {
  R get locale => _emit(_Id.sharedDbcLocaleFieldEditorLocale);
}

extension type SharedDialogTerms<R>._(_Emit<R> _emit) {
  R get progress => _emit(_Id.sharedDialogProgress);
}

extension type SharedDialogUtilTerms<R>._(_Emit<R> _emit) {
  R get confirmDeleteDescription => _emit(_Id.sharedDialogUtilConfirmDeleteDescription);
  R get copyThisRecord => _emit(_Id.sharedDialogUtilCopyThisRecord);
  R failed({required String action, required FoxyMessage reason}) => _emit(_Id.sharedDialogUtilFailed, [action, reason]);
  R get picker => _emit(_Id.sharedDialogUtilPicker);
  R picker2(String label) => _emit(_Id.sharedDialogUtilPicker2, [label]);
  R succeeded(String action) => _emit(_Id.sharedDialogUtilSucceeded, [action]);
}

extension type SharedDisableFieldSemanticsTerms<R>._(_Emit<R> _emit) {
  R disableSign(String value) => _emit(_Id.sharedDisableFieldSemanticsDisableSign, [value]);
}

extension type SharedEntityPickerTerms<R>._(_Emit<R> _emit) {
  R invalidInput(FoxyMessage reason) => _emit(_Id.sharedEntityPickerInvalidInput, [reason]);
  R get searchAndSelect => _emit(_Id.sharedEntityPickerSearchAndSelect);
  R searchError({required FoxyMessage label, required FoxyMessage reason}) => _emit(_Id.sharedEntityPickerSearchError, [label, reason]);
}

extension type SharedEnumPickerTerms<R>._(_Emit<R> _emit) {
  R get clear => _emit(_Id.sharedEnumPickerClear);
  R get nameOrValue => _emit(_Id.sharedEnumPickerNameOrValue);
  R get noMatchingOptions => _emit(_Id.sharedEnumPickerNoMatchingOptions);
  R get value => _emit(_Id.sharedEnumPickerValue);
}

extension type SharedFlagPickerTerms<R>._(_Emit<R> _emit) {
  R get clear => _emit(_Id.sharedFlagPickerClear);
  R get editFlags => _emit(_Id.sharedFlagPickerEditFlags);
  R get flagNameOrValue => _emit(_Id.sharedFlagPickerFlagNameOrValue);
  R get flagValue => _emit(_Id.sharedFlagPickerFlagValue);
  R get noMatchingFlags => _emit(_Id.sharedFlagPickerNoMatchingFlags);
}

extension type SharedFormDialogTerms<R>._(_Emit<R> _emit) {
  R get updating => _emit(_Id.sharedFormDialogUpdating);
}

extension type SharedItemFieldSemanticsTerms<R>._(_Emit<R> _emit) {
  R subclass(String value) => _emit(_Id.sharedItemFieldSemanticsSubclass, [value]);
}

extension type SharedLocalePickerTerms<R>._(_Emit<R> _emit) {
  R get editTranslations => _emit(_Id.sharedLocalePickerEditTranslations);
  R get saveTheRecordBeforeEditingTranslations => _emit(_Id.sharedLocalePickerSaveTheRecordBeforeEditingTranslations);
}

extension type SharedLootEntityPickerDelegatesTerms<R>._(_Emit<R> _emit) {
  R reference(String reference) => _emit(_Id.sharedLootEntityPickerDelegatesReference, [reference]);
}

extension type SharedMarkdownTerms<R>._(_Emit<R> _emit) {
  R get code => _emit(_Id.sharedMarkdownCode);
  R get copyCode => _emit(_Id.sharedMarkdownCopyCode);
  R get couldNotCopyTheCode => _emit(_Id.sharedMarkdownCouldNotCopyTheCode);
}

extension type SharedNpcVendorEntityTerms<R>._(_Emit<R> _emit) {
  R listOfCommodities(String item) => _emit(_Id.sharedNpcVendorEntityListOfCommodities, [item]);
}

extension type SharedNpcVendorPickerSourcesTerms<R>._(_Emit<R> _emit) {
  R commodityListRecord({required String entry, required String rows}) => _emit(_Id.sharedNpcVendorPickerSourcesCommodityListRecord, [entry, rows]);
}

extension type SharedQuestFactionRewardListTerms<R>._(_Emit<R> _emit) {
  R failedToRefreshList(FoxyMessage reason) => _emit(_Id.sharedQuestFactionRewardListFailedToRefreshList, [reason]);
}

extension type SharedSignedEntityPickerTerms<R>._(_Emit<R> _emit) {
  R invalidInput(FoxyMessage reason) => _emit(_Id.sharedSignedEntityPickerInvalidInput, [reason]);
  R get searchAndSelect => _emit(_Id.sharedSignedEntityPickerSearchAndSelect);
  R get writeNegativeValuesAfterSelection => _emit(_Id.sharedSignedEntityPickerWriteNegativeValuesAfterSelection);
  R get writePositiveValueAfterSelection => _emit(_Id.sharedSignedEntityPickerWritePositiveValueAfterSelection);
}

extension type SharedSpellFieldSemanticsTerms<R>._(_Emit<R> _emit) {
  R subclassMask(String value) => _emit(_Id.sharedSpellFieldSemanticsSubclassMask, [value]);
}

extension type SharedSpellGroupEntityTerms<R>._(_Emit<R> _emit) {
  R subTechnology(String spellId) => _emit(_Id.sharedSpellGroupEntitySubTechnology, [spellId]);
}

extension type SharedTableDisplayNamesTerms<R>._(_Emit<R> _emit) {
  R localize(String baseLabel) => _emit(_Id.sharedTableDisplayNamesLocalize, [baseLabel]);
}

extension type SharedWindowButtonTerms<R>._(_Emit<R> _emit) {
  R get maximize => _emit(_Id.sharedWindowButtonMaximize);
  R get minimize => _emit(_Id.sharedWindowButtonMinimize);
  R get restore => _emit(_Id.sharedWindowButtonRestore);
}

extension type ShellTerms<R>._(_Emit<R> _emit) {
  ShellBootstrapTerms<R> get bootstrap => ShellBootstrapTerms._(_emit);
  ShellBootstrapSimulatorFormTerms<R> get bootstrapSimulatorForm => ShellBootstrapSimulatorFormTerms._(_emit);
  ShellBootstrapWorkflowTerms<R> get bootstrapWorkflow => ShellBootstrapWorkflowTerms._(_emit);
  ShellDashboardTerms<R> get dashboard => ShellDashboardTerms._(_emit);
  ShellDbcReminderDialogTerms<R> get dbcReminderDialog => ShellDbcReminderDialogTerms._(_emit);
  ShellDirectorySettingRowTerms<R> get directorySettingRow => ShellDirectorySettingRowTerms._(_emit);
  ShellFeatureCardTerms<R> get featureCard => ShellFeatureCardTerms._(_emit);
  ShellFontFamilyPickerDialogTerms<R> get fontFamilyPickerDialog => ShellFontFamilyPickerDialogTerms._(_emit);
  ShellFrequentModuleTerms<R> get frequentModule => ShellFrequentModuleTerms._(_emit);
  ShellIntroductionTerms<R> get introduction => ShellIntroductionTerms._(_emit);
  ShellMoreTerms<R> get more => ShellMoreTerms._(_emit);
  ShellQuickJumpDialogTerms<R> get quickJumpDialog => ShellQuickJumpDialogTerms._(_emit);
  ShellScaffoldTerms<R> get scaffold => ShellScaffoldTerms._(_emit);
  ShellServerDirReminderDialogTerms<R> get serverDirReminderDialog => ShellServerDirReminderDialogTerms._(_emit);
  ShellSettingTerms<R> get setting => ShellSettingTerms._(_emit);
  ShellSetupStatusTerms<R> get setupStatus => ShellSetupStatusTerms._(_emit);
  ShellSetupWizardDialogTerms<R> get setupWizardDialog => ShellSetupWizardDialogTerms._(_emit);
  ShellShortcutGuideTerms<R> get shortcutGuide => ShellShortcutGuideTerms._(_emit);
  ShellTrendTerms<R> get trend => ShellTrendTerms._(_emit);
  ShellUpdateDialogTerms<R> get updateDialog => ShellUpdateDialogTerms._(_emit);
  ShellVersionTerms<R> get version => ShellVersionTerms._(_emit);
  ShellWelcomeTerms<R> get welcome => ShellWelcomeTerms._(_emit);
}

extension type ShellBootstrapTerms<R>._(_Emit<R> _emit) {
  R get connectMessage => _emit(_Id.shellBootstrapConnectMessage);
  R get connectingToDatabase => _emit(_Id.shellBootstrapConnectingToDatabase);
  R get loadingConnectionConfigurationFailed => _emit(_Id.shellBootstrapLoadingConnectionConfigurationFailed);
  R get showNightlyNoticeMessage => _emit(_Id.shellBootstrapShowNightlyNoticeMessage);
  R get showNightlyNoticeTitle => _emit(_Id.shellBootstrapShowNightlyNoticeTitle);
  R get warning => _emit(_Id.shellBootstrapWarning);
}

extension type ShellBootstrapSimulatorFormTerms<R>._(_Emit<R> _emit) {
  R get connect => _emit(_Id.shellBootstrapSimulatorFormConnect);
  R get connectToAzerothcoreMysqlDatabase => _emit(_Id.shellBootstrapSimulatorFormConnectToAzerothcoreMysqlDatabase);
  R get enterDatabasePassword => _emit(_Id.shellBootstrapSimulatorFormEnterDatabasePassword);
  R get hidePassword => _emit(_Id.shellBootstrapSimulatorFormHidePassword);
  R get host => _emit(_Id.shellBootstrapSimulatorFormHost);
  R get password => _emit(_Id.shellBootstrapSimulatorFormPassword);
  R get port => _emit(_Id.shellBootstrapSimulatorFormPort);
  R get showPassword => _emit(_Id.shellBootstrapSimulatorFormShowPassword);
  R get username => _emit(_Id.shellBootstrapSimulatorFormUsername);
  R get welcomeToFoxy => _emit(_Id.shellBootstrapSimulatorFormWelcomeToFoxy);
  R get worldDatabase => _emit(_Id.shellBootstrapSimulatorFormWorldDatabase);
}

extension type ShellBootstrapWorkflowTerms<R>._(_Emit<R> _emit) {
  R failedToLoadConnectionConfiguration(FoxyMessage reason) => _emit(_Id.shellBootstrapWorkflowFailedToLoadConnectionConfiguration, [reason]);
}

extension type ShellDashboardTerms<R>._(_Emit<R> _emit) {
  R get dashboard => _emit(_Id.shellDashboardDashboard);
  R failedToLoadDashboardData(FoxyMessage reason) => _emit(_Id.shellDashboardFailedToLoadDashboardData, [reason]);
}

extension type ShellDbcReminderDialogTerms<R>._(_Emit<R> _emit) {
  R get goToImport => _emit(_Id.shellDbcReminderDialogGoToImport);
  R get goToSetupDataToolTo => _emit(_Id.shellDbcReminderDialogGoToSetupDataToolTo);
  R get remindMeLater => _emit(_Id.shellDbcReminderDialogRemindMeLater);
  R theDbcTableHasNotBeen(String value) => _emit(_Id.shellDbcReminderDialogTheDbcTableHasNotBeen, [value]);
  R get unimportedDbcDataFound => _emit(_Id.shellDbcReminderDialogUnimportedDbcDataFound);
  R waitTable(String value) => _emit(_Id.shellDbcReminderDialogWaitTable, [value]);
}

extension type ShellDirectorySettingRowTerms<R>._(_Emit<R> _emit) {
  R get browse => _emit(_Id.shellDirectorySettingRowBrowse);
  R chooseDirectoryFailed(FoxyMessage reason) => _emit(_Id.shellDirectorySettingRowChooseDirectoryFailed, [reason]);
  R get directoryMissing => _emit(_Id.shellDirectorySettingRowDirectoryMissing);
  ShellDirectorySettingRowFieldsTerms<R> get fields => ShellDirectorySettingRowFieldsTerms._(_emit);
  R get notConfiguredForImportingAndExporting => _emit(_Id.shellDirectorySettingRowNotConfiguredForImportingAndExporting);
  R get notConfiguredToExtractIconsAnd => _emit(_Id.shellDirectorySettingRowNotConfiguredToExtractIconsAnd);
  R saveDirectoryFailed(FoxyMessage reason) => _emit(_Id.shellDirectorySettingRowSaveDirectoryFailed, [reason]);
  R selectOrEnterPath(String title) => _emit(_Id.shellDirectorySettingRowSelectOrEnterPath, [title]);
}

extension type ShellDirectorySettingRowFieldsTerms<R>._(_Emit<R> _emit) {
  R get directoryPath => _emit(_Id.shellDirectorySettingRowFieldsDirectoryPath);
}

extension type ShellFeatureCardTerms<R>._(_Emit<R> _emit) {
  R get addToFavorites => _emit(_Id.shellFeatureCardAddToFavorites);
  R get pinToSidebar => _emit(_Id.shellFeatureCardPinToSidebar);
  R get removeFromFavorites => _emit(_Id.shellFeatureCardRemoveFromFavorites);
  R get unpin => _emit(_Id.shellFeatureCardUnpin);
}

extension type ShellFontFamilyPickerDialogTerms<R>._(_Emit<R> _emit) {
  R get fontName => _emit(_Id.shellFontFamilyPickerDialogFontName);
  R get noMatchingFonts => _emit(_Id.shellFontFamilyPickerDialogNoMatchingFonts);
  R notInstalled(String family) => _emit(_Id.shellFontFamilyPickerDialogNotInstalled, [family]);
  R notInstalled2(String current) => _emit(_Id.shellFontFamilyPickerDialogNotInstalled2, [current]);
  R get preview => _emit(_Id.shellFontFamilyPickerDialogPreview);
  R get readingSystemFonts => _emit(_Id.shellFontFamilyPickerDialogReadingSystemFonts);
  R get selectInterfaceFont => _emit(_Id.shellFontFamilyPickerDialogSelectInterfaceFont);
  R get system => _emit(_Id.shellFontFamilyPickerDialogSystem);
}

extension type ShellFrequentModuleTerms<R>._(_Emit<R> _emit) {
  R get commonFunctions => _emit(_Id.shellFrequentModuleCommonFunctions);
  R get noFavorites => _emit(_Id.shellFrequentModuleNoFavorites);
}

extension type ShellIntroductionTerms<R>._(_Emit<R> _emit) {
  R get description => _emit(_Id.shellIntroductionDescription);
  R get introduction => _emit(_Id.shellIntroductionIntroduction);
}

extension type ShellMoreTerms<R>._(_Emit<R> _emit) {
  R get addToFavorites => _emit(_Id.shellMoreAddToFavorites);
  R get all => _emit(_Id.shellMoreAll);
  R get moreFeatures => _emit(_Id.shellMoreMoreFeatures);
  R get noMatchingModules => _emit(_Id.shellMoreNoMatchingModules);
  R get pinToSidebar => _emit(_Id.shellMorePinToSidebar);
  R get removeFromFavorites => _emit(_Id.shellMoreRemoveFromFavorites);
  R get searchByModuleNameOrDescription => _emit(_Id.shellMoreSearchByModuleNameOrDescription);
  R get unpin => _emit(_Id.shellMoreUnpin);
  R updateFavoritesFailed(FoxyMessage reason) => _emit(_Id.shellMoreUpdateFavoritesFailed, [reason]);
  R updatePinFailed(FoxyMessage reason) => _emit(_Id.shellMoreUpdatePinFailed, [reason]);
  R get world => _emit(_Id.shellMoreWorld);
}

extension type ShellQuickJumpDialogTerms<R>._(_Emit<R> _emit) {
  R get buildSearchHeader => _emit(_Id.shellQuickJumpDialogBuildSearchHeader);
  R get continueToFindMoreMatchingEntities => _emit(_Id.shellQuickJumpDialogContinueToFindMoreMatchingEntities);
  R get current => _emit(_Id.shellQuickJumpDialogCurrent);
  R get emptyMessage => _emit(_Id.shellQuickJumpDialogEmptyMessage);
  R emptyMessage2(String minAsciiQueryLength) => _emit(_Id.shellQuickJumpDialogEmptyMessage2, [minAsciiQueryLength]);
  R footerSummary(String value) => _emit(_Id.shellQuickJumpDialogFooterSummary, [value]);
  R footerSummary2({required String suffix, required String value, required String visibleResultCount}) => _emit(_Id.shellQuickJumpDialogFooterSummary2, [suffix, value, visibleResultCount]);
  R get goTo => _emit(_Id.shellQuickJumpDialogGoTo);
  R get loadingMore => _emit(_Id.shellQuickJumpDialogLoadingMore);
  R get loadingMore2 => _emit(_Id.shellQuickJumpDialogLoadingMore2);
  R get moreQuery => _emit(_Id.shellQuickJumpDialogMoreQuery);
  R get noMatchingModules => _emit(_Id.shellQuickJumpDialogNoMatchingModules);
  R get noModulesOrEntitiesMatched => _emit(_Id.shellQuickJumpDialogNoModulesOrEntitiesMatched);
  R get searchByModuleNameOrIdentifier => _emit(_Id.shellQuickJumpDialogSearchByModuleNameOrIdentifier);
  R get searchingEntity => _emit(_Id.shellQuickJumpDialogSearchingEntity);
  R totalItem({required String suffix, required String visibleResultCount}) => _emit(_Id.shellQuickJumpDialogTotalItem, [suffix, visibleResultCount]);
}

extension type ShellScaffoldTerms<R>._(_Emit<R> _emit) {
  R get collapse => _emit(_Id.shellScaffoldCollapse);
  R get collapseSidebar => _emit(_Id.shellScaffoldCollapseSidebar);
  R get confirmLeaveDescription => _emit(_Id.shellScaffoldConfirmLeaveDescription);
  R get discardChanges => _emit(_Id.shellScaffoldDiscardChanges);
  R get expand => _emit(_Id.shellScaffoldExpand);
  R get expandSidebar => _emit(_Id.shellScaffoldExpandSidebar);
  R get quickJump => _emit(_Id.shellScaffoldQuickJump);
  R get requestExitApp => _emit(_Id.shellScaffoldRequestExitApp);
  R get stay => _emit(_Id.shellScaffoldStay);
  R get unsavedChanges => _emit(_Id.shellScaffoldUnsavedChanges);
}

extension type ShellServerDirReminderDialogTerms<R>._(_Emit<R> _emit) {
  R get goToTheSettingsGameEnvironment => _emit(_Id.shellServerDirReminderDialogGoToTheSettingsGameEnvironment);
  R get remindMeLater => _emit(_Id.shellServerDirReminderDialogRemindMeLater);
  R get serverDirectoryMissing => _emit(_Id.shellServerDirReminderDialogServerDirectoryMissing);
  R get theServerDbcDirectoryConfigurationHas => _emit(_Id.shellServerDirReminderDialogTheServerDbcDirectoryConfigurationHas);
}

extension type ShellSettingTerms<R>._(_Emit<R> _emit) {
  R get anotherSyncTaskIsRunning => _emit(_Id.shellSettingAnotherSyncTaskIsRunning);
  R get buildAppearanceSectionDescription => _emit(_Id.shellSettingBuildAppearanceSectionDescription);
  R get buildAppearanceSectionDescription2 => _emit(_Id.shellSettingBuildAppearanceSectionDescription2);
  R get buildAppearanceSectionDescription3 => _emit(_Id.shellSettingBuildAppearanceSectionDescription3);
  R get buildDataSectionDescription => _emit(_Id.shellSettingBuildDataSectionDescription);
  R get buildDataSectionDescription2 => _emit(_Id.shellSettingBuildDataSectionDescription2);
  R get buildDataSectionDescription3 => _emit(_Id.shellSettingBuildDataSectionDescription3);
  R get buildDataSectionDescription4 => _emit(_Id.shellSettingBuildDataSectionDescription4);
  R get buildDataSectionDescription5 => _emit(_Id.shellSettingBuildDataSectionDescription5);
  R get buildDatabaseSectionDisabledTooltip => _emit(_Id.shellSettingBuildDatabaseSectionDisabledTooltip);
  R get buildIconSectionDescription => _emit(_Id.shellSettingBuildIconSectionDescription);
  R get buildPreferencesSectionDescription => _emit(_Id.shellSettingBuildPreferencesSectionDescription);
  R get buildPreferencesSectionDescription2 => _emit(_Id.shellSettingBuildPreferencesSectionDescription2);
  R get buildUpdateSectionDescription => _emit(_Id.shellSettingBuildUpdateSectionDescription);
  R get buildUpdateSectionDescription2 => _emit(_Id.shellSettingBuildUpdateSectionDescription2);
  R get buildUpdateSectionDescription3 => _emit(_Id.shellSettingBuildUpdateSectionDescription3);
  R get buildUpdateSectionDescription4 => _emit(_Id.shellSettingBuildUpdateSectionDescription4);
  R get buildUpdateSectionDescription5 => _emit(_Id.shellSettingBuildUpdateSectionDescription5);
  R get couldNotOpenUpdateLog => _emit(_Id.shellSettingCouldNotOpenUpdateLog);
  R currentVersion(String version) => _emit(_Id.shellSettingCurrentVersion, [version]);
  R get dataEditing => _emit(_Id.shellSettingDataEditing);
  R get database => _emit(_Id.shellSettingDatabase);
  R get disconnect => _emit(_Id.shellSettingDisconnect);
  R get disconnectDatabaseDescription => _emit(_Id.shellSettingDisconnectDatabaseDescription);
  R exitingConnectionFailed(FoxyMessage reason) => _emit(_Id.shellSettingExitingConnectionFailed, [reason]);
  R get extractGameIcons => _emit(_Id.shellSettingExtractGameIcons);
  R get extractingGameIcons => _emit(_Id.shellSettingExtractingGameIcons);
  R failedToSaveColourSettings(FoxyMessage reason) => _emit(_Id.shellSettingFailedToSaveColourSettings, [reason]);
  R get gameIcons => _emit(_Id.shellSettingGameIcons);
  R get importDbcFiles => _emit(_Id.shellSettingImportDbcFiles);
  R get importReminders => _emit(_Id.shellSettingImportReminders);
  R get individualImportsAndExports => _emit(_Id.shellSettingIndividualImportsAndExports);
  R get lorekeeper => _emit(_Id.shellSettingLorekeeper);
  R modelServerConfigurationFailed(FoxyMessage reason) => _emit(_Id.shellSettingModelServerConfigurationFailed, [reason]);
  R get modelServerConfigurationSaved => _emit(_Id.shellSettingModelServerConfigurationSaved);
  R get noDatabaseConnection => _emit(_Id.shellSettingNoDatabaseConnection);
  R get noLocaleTablesWereFoundIn => _emit(_Id.shellSettingNoLocaleTablesWereFoundIn);
  R get openHomepageFailed => _emit(_Id.shellSettingOpenHomepageFailed);
  R get quickExport => _emit(_Id.shellSettingQuickExport);
  R get quitTheCurrentConnection => _emit(_Id.shellSettingQuitTheCurrentConnection);
  R saveLocaleSettingsFailed(FoxyMessage reason) => _emit(_Id.shellSettingSaveLocaleSettingsFailed, [reason]);
  R saveReminderFailed(FoxyMessage reason) => _emit(_Id.shellSettingSaveReminderFailed, [reason]);
  R saveUpdateChannelFailed(FoxyMessage reason) => _emit(_Id.shellSettingSaveUpdateChannelFailed, [reason]);
  R saveUpdateSettingsFailed(FoxyMessage reason) => _emit(_Id.shellSettingSaveUpdateSettingsFailed, [reason]);
  R savingFontSettingsFailed(FoxyMessage reason) => _emit(_Id.shellSettingSavingFontSettingsFailed, [reason]);
  R savingThemeSettingsFailed(FoxyMessage reason) => _emit(_Id.shellSettingSavingThemeSettingsFailed, [reason]);
  R get setUpdateChannel => _emit(_Id.shellSettingSetUpdateChannel);
  R setUpdateChannelDescription(String warning) => _emit(_Id.shellSettingSetUpdateChannelDescription, [warning]);
  R get settings => _emit(_Id.shellSettingSettings);
  R get showIconExtractDialogDescription => _emit(_Id.shellSettingShowIconExtractDialogDescription);
  R get showImportDialogDescription => _emit(_Id.shellSettingShowImportDialogDescription);
  R get stable => _emit(_Id.shellSettingStable);
  R get startExtraction => _emit(_Id.shellSettingStartExtraction);
  R get startImport => _emit(_Id.shellSettingStartImport);
  R switchingTheUpdatedChannelTo(String label) => _emit(_Id.shellSettingSwitchingTheUpdatedChannelTo, [label]);
  R get updates => _emit(_Id.shellSettingUpdates);
}

extension type ShellSetupStatusTerms<R>._(_Emit<R> _emit) {
  R directoryDoesNotExist(String trimmed) => _emit(_Id.shellSetupStatusDirectoryDoesNotExist, [trimmed]);
  R pleaseChoose(FoxyMessage label) => _emit(_Id.shellSetupStatusPleaseChoose, [label]);
}

extension type ShellSetupWizardDialogTerms<R>._(_Emit<R> _emit) {
  R get back => _emit(_Id.shellSetupWizardDialogBack);
  R get buildStep3Children => _emit(_Id.shellSetupWizardDialogBuildStep3Children);
  R get buildStep3Children2 => _emit(_Id.shellSetupWizardDialogBuildStep3Children2);
  R get checkingDbcData => _emit(_Id.shellSetupWizardDialogCheckingDbcData);
  R get clientDirectory => _emit(_Id.shellSetupWizardDialogClientDirectory);
  R get drawsTheGameIconFromThe => _emit(_Id.shellSetupWizardDialogDrawsTheGameIconFromThe);
  R get extractingIcons => _emit(_Id.shellSetupWizardDialogExtractingIcons);
  R get finishSetup => _emit(_Id.shellSetupWizardDialogFinishSetup);
  R get firstTimeSetup => _emit(_Id.shellSetupWizardDialogFirstTimeSetup);
  R get importingDbc => _emit(_Id.shellSetupWizardDialogImportingDbc);
  R get next => _emit(_Id.shellSetupWizardDialogNext);
  R get openFoxy => _emit(_Id.shellSetupWizardDialogOpenFoxy);
  R prepareGameDataBuilder(String n) => _emit(_Id.shellSetupWizardDialogPrepareGameDataBuilder, [n]);
  R ruleStepSettings({required String stepIndex, required String title}) => _emit(_Id.shellSetupWizardDialogRuleStepSettings, [stepIndex, title]);
  R get serverDirectory => _emit(_Id.shellSetupWizardDialogServerDirectory);
  R get skip => _emit(_Id.shellSetupWizardDialogSkip);
  R get step3CompleteSettings => _emit(_Id.shellSetupWizardDialogStep3CompleteSettings);
}

extension type ShellShortcutGuideTerms<R>._(_Emit<R> _emit) {
  R get quickAction => _emit(_Id.shellShortcutGuideQuickAction);
}

extension type ShellTrendTerms<R>._(_Emit<R> _emit) {
  R get developments => _emit(_Id.shellTrendDevelopments);
  R fields(String changes) => _emit(_Id.shellTrendFields, [changes]);
  R get noActivity => _emit(_Id.shellTrendNoActivity);
  R get theRecordsOfChangesThatEdit => _emit(_Id.shellTrendTheRecordsOfChangesThatEdit);
}

extension type ShellUpdateDialogTerms<R>._(_Emit<R> _emit) {
  R get cancelDownload => _emit(_Id.shellUpdateDialogCancelDownload);
  R get checkForUpdates => _emit(_Id.shellUpdateDialogCheckForUpdates);
  R get checkingForUpdates => _emit(_Id.shellUpdateDialogCheckingForUpdates);
  R currentVersion(String value) => _emit(_Id.shellUpdateDialogCurrentVersion, [value]);
  R currentVersionChangesToTheShared({required String notice, required String value, required String versionText}) => _emit(_Id.shellUpdateDialogCurrentVersionChangesToTheShared, [notice, value, versionText]);
  R currentVersionValue({required String value, required String versionText}) => _emit(_Id.shellUpdateDialogCurrentVersionValue, [value, versionText]);
  R get downloadAndSwitch => _emit(_Id.shellUpdateDialogDownloadAndSwitch);
  R get downloadAndUpdate => _emit(_Id.shellUpdateDialogDownloadAndUpdate);
  R downloadingFoxy(String displayVersion) => _emit(_Id.shellUpdateDialogDownloadingFoxy, [displayVersion]);
  R get downloadingUpdate => _emit(_Id.shellUpdateDialogDownloadingUpdate);
  R get itSTheLatestVersion => _emit(_Id.shellUpdateDialogItSTheLatestVersion);
  R get later => _emit(_Id.shellUpdateDialogLater);
  R newVersionFound(String displayVersion) => _emit(_Id.shellUpdateDialogNewVersionFound, [displayVersion]);
  R get notSpecifiedInThisUpdate => _emit(_Id.shellUpdateDialogNotSpecifiedInThisUpdate);
  R get rebootApplicationToCompleteUpdateAfter => _emit(_Id.shellUpdateDialogRebootApplicationToCompleteUpdateAfter);
  R get rebootImmediately => _emit(_Id.shellUpdateDialogRebootImmediately);
  R get restarting => _emit(_Id.shellUpdateDialogRestarting);
  R get stable => _emit(_Id.shellUpdateDialogStable);
  R switchTo(String target) => _emit(_Id.shellUpdateDialogSwitchTo, [target]);
  R get theCurrentVersionIsTheLatest => _emit(_Id.shellUpdateDialogTheCurrentVersionIsTheLatest);
  R theNewVersionHasBeenDownloaded(String displayVersion) => _emit(_Id.shellUpdateDialogTheNewVersionHasBeenDownloaded, [displayVersion]);
  R get updateReady => _emit(_Id.shellUpdateDialogUpdateReady);
  R get useTheFoxyLibraryAfterRestart => _emit(_Id.shellUpdateDialogUseTheFoxyLibraryAfterRestart);
  R get useTheFoxyNightlyLibraryAfter => _emit(_Id.shellUpdateDialogUseTheFoxyNightlyLibraryAfter);
}

extension type ShellVersionTerms<R>._(_Emit<R> _emit) {
  R get coreRevision => _emit(_Id.shellVersionCoreRevision);
  R get coreVersion => _emit(_Id.shellVersionCoreVersion);
  R get databaseVersion => _emit(_Id.shellVersionDatabaseVersion);
  R get softwareVersion => _emit(_Id.shellVersionSoftwareVersion);
  R get versionInformation => _emit(_Id.shellVersionVersionInformation);
}

extension type ShellWelcomeTerms<R>._(_Emit<R> _emit) {
  R get numberOfModules => _emit(_Id.shellWelcomeNumberOfModules);
  R get numberOfUses => _emit(_Id.shellWelcomeNumberOfUses);
  R get welcomeToFoxy => _emit(_Id.shellWelcomeWelcomeToFoxy);
}

extension type SyncTerms<R>._(_Emit<R> _emit) {
  SyncCombinedExportDialogTerms<R> get combinedExportDialog => SyncCombinedExportDialogTerms._(_emit);
  SyncCombinedExportWorkflowTerms<R> get combinedExportWorkflow => SyncCombinedExportWorkflowTerms._(_emit);
  SyncDbcExportDialogTerms<R> get dbcExportDialog => SyncDbcExportDialogTerms._(_emit);
  SyncDbcExportItemTerms<R> get dbcExportItem => SyncDbcExportItemTerms._(_emit);
  SyncDbcExportSelectionMixinTerms<R> get dbcExportSelectionMixin => SyncDbcExportSelectionMixinTerms._(_emit);
  SyncDbcExportWorkerTerms<R> get dbcExportWorker => SyncDbcExportWorkerTerms._(_emit);
  SyncDbcExportWorkflowTerms<R> get dbcExportWorkflow => SyncDbcExportWorkflowTerms._(_emit);
  SyncDbcImportDialogTerms<R> get dbcImportDialog => SyncDbcImportDialogTerms._(_emit);
  SyncDbcImportWorkerTerms<R> get dbcImportWorker => SyncDbcImportWorkerTerms._(_emit);
  SyncDbcImportWorkflowTerms<R> get dbcImportWorkflow => SyncDbcImportWorkflowTerms._(_emit);
  SyncDbcSyncSummaryTerms<R> get dbcSyncSummary => SyncDbcSyncSummaryTerms._(_emit);
  SyncDbcSyncUtilTerms<R> get dbcSyncUtil => SyncDbcSyncUtilTerms._(_emit);
  SyncDbcTableSelectListTerms<R> get dbcTableSelectList => SyncDbcTableSelectListTerms._(_emit);
  SyncIconExtractDialogTerms<R> get iconExtractDialog => SyncIconExtractDialogTerms._(_emit);
  SyncIconExtractWorkflowTerms<R> get iconExtractWorkflow => SyncIconExtractWorkflowTerms._(_emit);
  SyncMpqExportDialogTerms<R> get mpqExportDialog => SyncMpqExportDialogTerms._(_emit);
  SyncMpqExportWorkerTerms<R> get mpqExportWorker => SyncMpqExportWorkerTerms._(_emit);
  SyncMpqExportWorkflowTerms<R> get mpqExportWorkflow => SyncMpqExportWorkflowTerms._(_emit);
  SyncSkippedTerms<R> get skipped => SyncSkippedTerms._(_emit);
}

extension type SyncCombinedExportDialogTerms<R>._(_Emit<R> _emit) {
  R get configureDirectories => _emit(_Id.syncCombinedExportDialogConfigureDirectories);
  R copiedFiles(String copied) => _emit(_Id.syncCombinedExportDialogCopiedFiles, [copied]);
  R defaultFilename(String defaultPatchFileName) => _emit(_Id.syncCombinedExportDialogDefaultFilename, [defaultPatchFileName]);
  R get emptySelection => _emit(_Id.syncCombinedExportDialogEmptySelection);
  R get export => _emit(_Id.syncCombinedExportDialogExport);
  R get exportCancelled => _emit(_Id.syncCombinedExportDialogExportCancelled);
  R get exportComplete => _emit(_Id.syncCombinedExportDialogExportComplete);
  R get exportDbcAndMpq => _emit(_Id.syncCombinedExportDialogExportDbcAndMpq);
  R get exportingDbcAndMpq => _emit(_Id.syncCombinedExportDialogExportingDbcAndMpq);
  SyncCombinedExportDialogFieldsTerms<R> get fields => SyncCombinedExportDialogFieldsTerms._(_emit);
  R filesAndPatchCreated({required String completed, required String name, required String skipped}) => _emit(_Id.syncCombinedExportDialogFilesAndPatchCreated, [completed, name, skipped]);
  R get invalidFilename => _emit(_Id.syncCombinedExportDialogInvalidFilename);
  R get noMatchingTables => _emit(_Id.syncCombinedExportDialogNoMatchingTables);
  R get noTablesToExport => _emit(_Id.syncCombinedExportDialogNoTablesToExport);
  R get oneKeyExportCancelled => _emit(_Id.syncCombinedExportDialogOneKeyExportCancelled);
  R get readingTableStatistics => _emit(_Id.syncCombinedExportDialogReadingTableStatistics);
  R get reselect => _emit(_Id.syncCombinedExportDialogReselect);
  R get selectTables => _emit(_Id.syncCombinedExportDialogSelectTables);
  R get table => _emit(_Id.syncCombinedExportDialogTable);
}

extension type SyncCombinedExportDialogFieldsTerms<R>._(_Emit<R> _emit) {
  R get mpqFilename => _emit(_Id.syncCombinedExportDialogFieldsMpqFilename);
}

extension type SyncCombinedExportWorkflowTerms<R>._(_Emit<R> _emit) {
  R exportError(FoxyMessage reason) => _emit(_Id.syncCombinedExportWorkflowExportError, [reason]);
  R prepare(FoxyMessage reason) => _emit(_Id.syncCombinedExportWorkflowPrepare, [reason]);
}

extension type SyncDbcExportDialogTerms<R>._(_Emit<R> _emit) {
  R get configureServer => _emit(_Id.syncDbcExportDialogConfigureServer);
  R copiedFiles(String copied) => _emit(_Id.syncDbcExportDialogCopiedFiles, [copied]);
  R get dbcExportCancelled => _emit(_Id.syncDbcExportDialogDbcExportCancelled);
  R get export => _emit(_Id.syncDbcExportDialogExport);
  R get exportCancelled => _emit(_Id.syncDbcExportDialogExportCancelled);
  R get exportComplete => _emit(_Id.syncDbcExportDialogExportComplete);
  R get exportDbc => _emit(_Id.syncDbcExportDialogExportDbc);
  R get exportingDbc => _emit(_Id.syncDbcExportDialogExportingDbc);
  R filesExported({required String completed, required String skipped}) => _emit(_Id.syncDbcExportDialogFilesExported, [completed, skipped]);
  R get noMatchingTables => _emit(_Id.syncDbcExportDialogNoMatchingTables);
  R get noTablesToExport => _emit(_Id.syncDbcExportDialogNoTablesToExport);
  R get readingTableStatistics => _emit(_Id.syncDbcExportDialogReadingTableStatistics);
  R get reselect => _emit(_Id.syncDbcExportDialogReselect);
  R get selectTables => _emit(_Id.syncDbcExportDialogSelectTables);
  R get table => _emit(_Id.syncDbcExportDialogTable);
}

extension type SyncDbcExportItemTerms<R>._(_Emit<R> _emit) {
  R rule(String count) => _emit(_Id.syncDbcExportItemRule, [count]);
}

extension type SyncDbcExportSelectionMixinTerms<R>._(_Emit<R> _emit) {
  R applyProgress({required String completedFiles, required String rowText, required String totalFiles}) => _emit(_Id.syncDbcExportSelectionMixinApplyProgress, [completedFiles, rowText, totalFiles]);
  R okay(String processedRows) => _emit(_Id.syncDbcExportSelectionMixinOkay, [processedRows]);
  R selectedList({required String selectableCount, required String selectedCount}) => _emit(_Id.syncDbcExportSelectionMixinSelectedList, [selectableCount, selectedCount]);
  R selectionFor({required String summary, required String value, required String visibleSelected}) => _emit(_Id.syncDbcExportSelectionMixinSelectionFor, [summary, value, visibleSelected]);
}

extension type SyncDbcExportWorkerTerms<R>._(_Emit<R> _emit) {
  R error(String error) => _emit(_Id.syncDbcExportWorkerError, [error]);
}

extension type SyncDbcExportWorkflowTerms<R>._(_Emit<R> _emit) {
  R exportError(FoxyMessage reason) => _emit(_Id.syncDbcExportWorkflowExportError, [reason]);
  R prepare(FoxyMessage reason) => _emit(_Id.syncDbcExportWorkflowPrepare, [reason]);
}

extension type SyncDbcImportDialogTerms<R>._(_Emit<R> _emit) {
  R get chooseServerDirectory => _emit(_Id.syncDbcImportDialogChooseServerDirectory);
  R get dbcImportCancelled => _emit(_Id.syncDbcImportDialogDbcImportCancelled);
  R get importCancelled => _emit(_Id.syncDbcImportDialogImportCancelled);
  R get importComplete => _emit(_Id.syncDbcImportDialogImportComplete);
  R importCompletedWriteFiles({required String completed, required String skipped}) => _emit(_Id.syncDbcImportDialogImportCompletedWriteFiles, [completed, skipped]);
  R get importFailed => _emit(_Id.syncDbcImportDialogImportFailed);
  R get importingDbc => _emit(_Id.syncDbcImportDialogImportingDbc);
  R get noServerDbcDirectoryConfigured => _emit(_Id.syncDbcImportDialogNoServerDbcDirectoryConfigured);
}

extension type SyncDbcImportWorkerTerms<R>._(_Emit<R> _emit) {
  R error(String error) => _emit(_Id.syncDbcImportWorkerError, [error]);
  R presentingDbc(String name) => _emit(_Id.syncDbcImportWorkerPresentingDbc, [name]);
  R processingDbc(String name) => _emit(_Id.syncDbcImportWorkerProcessingDbc, [name]);
  R runDbcImportWorker(String name) => _emit(_Id.syncDbcImportWorkerRunDbcImportWorker, [name]);
  R runDbcImportWorkerMessage(String directory) => _emit(_Id.syncDbcImportWorkerRunDbcImportWorkerMessage, [directory]);
  R verifyingDbc(String name) => _emit(_Id.syncDbcImportWorkerVerifyingDbc, [name]);
}

extension type SyncDbcImportWorkflowTerms<R>._(_Emit<R> _emit) {
  R applyProgress({required String completedFiles, required String rowText, required String totalFiles}) => _emit(_Id.syncDbcImportWorkflowApplyProgress, [completedFiles, rowText, totalFiles]);
  R checkTables(FoxyMessage reason) => _emit(_Id.syncDbcImportWorkflowCheckTables, [reason]);
  R failedToLoadDbcConfiguration(FoxyMessage reason) => _emit(_Id.syncDbcImportWorkflowFailedToLoadDbcConfiguration, [reason]);
  R importError(FoxyMessage reason) => _emit(_Id.syncDbcImportWorkflowImportError, [reason]);
  R line({required String processedRows, required String totalRows}) => _emit(_Id.syncDbcImportWorkflowLine, [processedRows, totalRows]);
  R okay(String processedRows) => _emit(_Id.syncDbcImportWorkflowOkay, [processedRows]);
  R waitTable(String value) => _emit(_Id.syncDbcImportWorkflowWaitTable, [value]);
}

extension type SyncDbcSyncSummaryTerms<R>._(_Emit<R> _emit) {
  R dbcSyncFailureSummary({required String completed, required FoxyMessage operation, required FoxyMessage result, required String skipped}) => _emit(_Id.syncDbcSyncSummaryDbcSyncFailureSummary, [completed, operation, result, skipped]);
  R errorCount(String value) => _emit(_Id.syncDbcSyncSummaryErrorCount, [value]);
  R iconExtractionFailureSummary({required String extracted, required String skipped, required FoxyMessage suffix, required FoxyMessage top}) => _emit(_Id.syncDbcSyncSummaryIconExtractionFailureSummary, [extracted, skipped, suffix, top]);
  R join({required FoxyMessage first, required FoxyMessage second}) => _emit(_Id.syncDbcSyncSummaryJoin, [first, second]);
  R label({required FoxyMessage top, required FoxyMessage value}) => _emit(_Id.syncDbcSyncSummaryLabel, [top, value]);
  R mpqExportFailureSummary(String completed) => _emit(_Id.syncDbcSyncSummaryMpqExportFailureSummary, [completed]);
  R skipAnEmptyTable(String skipped) => _emit(_Id.syncDbcSyncSummarySkipAnEmptyTable, [skipped]);
  R sourceError({required FoxyMessage failure, required String source}) => _emit(_Id.syncDbcSyncSummarySourceError, [failure, source]);
}

extension type SyncDbcSyncUtilTerms<R>._(_Emit<R> _emit) {
  R missingFields(String value) => _emit(_Id.syncDbcSyncUtilMissingFields, [value]);
  R startExportMessage(String n) => _emit(_Id.syncDbcSyncUtilStartExportMessage, [n]);
  R startExportMessage2(String text) => _emit(_Id.syncDbcSyncUtilStartExportMessage2, [text]);
  R startImportMessage(String text) => _emit(_Id.syncDbcSyncUtilStartImportMessage, [text]);
}

extension type SyncDbcTableSelectListTerms<R>._(_Emit<R> _emit) {
  R get file => _emit(_Id.syncDbcTableSelectListFile);
  R get records => _emit(_Id.syncDbcTableSelectListRecords);
  R reportCountErrors({required FoxyMessage details, required String value}) => _emit(_Id.syncDbcTableSelectListReportCountErrors, [details, value]);
}

extension type SyncIconExtractDialogTerms<R>._(_Emit<R> _emit) {
  R get configureClient => _emit(_Id.syncIconExtractDialogConfigureClient);
  R get extractCancelled => _emit(_Id.syncIconExtractDialogExtractCancelled);
  R get extractingIcons => _emit(_Id.syncIconExtractDialogExtractingIcons);
  R get extractionComplete => _emit(_Id.syncIconExtractDialogExtractionComplete);
  R get gameIconExtractionCancelled => _emit(_Id.syncIconExtractDialogGameIconExtractionCancelled);
  R get iconHasFailed => _emit(_Id.syncIconExtractDialogIconHasFailed);
  R iconsExtracted({required String extracted, required String skipped}) => _emit(_Id.syncIconExtractDialogIconsExtracted, [extracted, skipped]);
  R get noClientDirectoryConfigured => _emit(_Id.syncIconExtractDialogNoClientDirectoryConfigured);
}

extension type SyncIconExtractWorkflowTerms<R>._(_Emit<R> _emit) {
  R applyProgress({required String completed, required String total}) => _emit(_Id.syncIconExtractWorkflowApplyProgress, [completed, total]);
  R errorExtracting(FoxyMessage reason) => _emit(_Id.syncIconExtractWorkflowErrorExtracting, [reason]);
  R failedToLoadClientConfiguration(FoxyMessage reason) => _emit(_Id.syncIconExtractWorkflowFailedToLoadClientConfiguration, [reason]);
}

extension type SyncMpqExportDialogTerms<R>._(_Emit<R> _emit) {
  R get configureClient => _emit(_Id.syncMpqExportDialogConfigureClient);
  R defaultFilename(String defaultPatchFileName) => _emit(_Id.syncMpqExportDialogDefaultFilename, [defaultPatchFileName]);
  R get emptySelection => _emit(_Id.syncMpqExportDialogEmptySelection);
  R get export => _emit(_Id.syncMpqExportDialogExport);
  R get exportCancelled => _emit(_Id.syncMpqExportDialogExportCancelled);
  R get exportComplete => _emit(_Id.syncMpqExportDialogExportComplete);
  R get exportMpqPatch => _emit(_Id.syncMpqExportDialogExportMpqPatch);
  R get exportingMpqPatches => _emit(_Id.syncMpqExportDialogExportingMpqPatches);
  SyncMpqExportDialogFieldsTerms<R> get fields => SyncMpqExportDialogFieldsTerms._(_emit);
  R get invalidFilename => _emit(_Id.syncMpqExportDialogInvalidFilename);
  R get noMatchingTables => _emit(_Id.syncMpqExportDialogNoMatchingTables);
  R get noTablesToExport => _emit(_Id.syncMpqExportDialogNoTablesToExport);
  R get patchCancelled => _emit(_Id.syncMpqExportDialogPatchCancelled);
  R patchCreated({required String completed, required String name, required String skipped}) => _emit(_Id.syncMpqExportDialogPatchCreated, [completed, name, skipped]);
  R get readingTableStatistics => _emit(_Id.syncMpqExportDialogReadingTableStatistics);
  R get reselect => _emit(_Id.syncMpqExportDialogReselect);
  R get selectTables => _emit(_Id.syncMpqExportDialogSelectTables);
  R get table => _emit(_Id.syncMpqExportDialogTable);
}

extension type SyncMpqExportDialogFieldsTerms<R>._(_Emit<R> _emit) {
  R get mpqFilename => _emit(_Id.syncMpqExportDialogFieldsMpqFilename);
}

extension type SyncMpqExportWorkerTerms<R>._(_Emit<R> _emit) {
  R error(String error) => _emit(_Id.syncMpqExportWorkerError, [error]);
}

extension type SyncMpqExportWorkflowTerms<R>._(_Emit<R> _emit) {
  R exportError(FoxyMessage reason) => _emit(_Id.syncMpqExportWorkflowExportError, [reason]);
  R prepare(FoxyMessage reason) => _emit(_Id.syncMpqExportWorkflowPrepare, [reason]);
}

extension type SyncSkippedTerms<R>._(_Emit<R> _emit) {
  R emptyTables(int count) => _emit(_Id.syncSkippedEmptyTables, [count]);
  R existing(int count) => _emit(_Id.syncSkippedExisting, [count]);
  R files(int count) => _emit(_Id.syncSkippedFiles, [count]);
}

extension type TabsTerms<R>._(_Emit<R> _emit) {
  R get actionButtons => _emit(_Id.tabsActionButtons);
  R get addon => _emit(_Id.tabsAddon);
  R get areaRequirements => _emit(_Id.tabsAreaRequirements);
  R get bonusCoefficients => _emit(_Id.tabsBonusCoefficients);
  R get completionDialogue => _emit(_Id.tabsCompletionDialogue);
  R get creatureFormation => _emit(_Id.tabsCreatureFormation);
  R get creatureQuests => _emit(_Id.tabsCreatureQuests);
  R get creatureSpells => _emit(_Id.tabsCreatureSpells);
  R get creatureText => _emit(_Id.tabsCreatureText);
  R get creatures => _emit(_Id.tabsCreatures);
  R get criteria => _emit(_Id.tabsCriteria);
  R get customAttributes => _emit(_Id.tabsCustomAttributes);
  R get customSpells => _emit(_Id.tabsCustomSpells);
  R get deliveryNpc => _emit(_Id.tabsDeliveryNpc);
  R get destination => _emit(_Id.tabsDestination);
  R get endingObjects => _emit(_Id.tabsEndingObjects);
  R get equipment => _emit(_Id.tabsEquipment);
  R get eventCreatures => _emit(_Id.tabsEventCreatures);
  R get eventItems => _emit(_Id.tabsEventItems);
  R get eventObjects => _emit(_Id.tabsEventObjects);
  R get factionTemplate => _emit(_Id.tabsFactionTemplate);
  R get fetchingNpc => _emit(_Id.tabsFetchingNpc);
  R get fishingLoot => _emit(_Id.tabsFishingLoot);
  R get inn => _emit(_Id.tabsInn);
  R get itemLoot => _emit(_Id.tabsItemLoot);
  R get killLoot => _emit(_Id.tabsKillLoot);
  R get killReputation => _emit(_Id.tabsKillReputation);
  R get linkedQuests => _emit(_Id.tabsLinkedQuests);
  R get linkedSpells => _emit(_Id.tabsLinkedSpells);
  R get loginSpells => _emit(_Id.tabsLoginSpells);
  R get members => _emit(_Id.tabsMembers);
  R get millingLoot => _emit(_Id.tabsMillingLoot);
  R get models => _emit(_Id.tabsModels);
  R get movement => _emit(_Id.tabsMovement);
  R get movementOverrides => _emit(_Id.tabsMovementOverrides);
  R get objectLoot => _emit(_Id.tabsObjectLoot);
  R get objectQuests => _emit(_Id.tabsObjectQuests);
  R get objects => _emit(_Id.tabsObjects);
  R get offerEmotes => _emit(_Id.tabsOfferEmotes);
  R get options => _emit(_Id.tabsOptions);
  R get pickpocketingLoot => _emit(_Id.tabsPickpocketingLoot);
  R get prerequisites => _emit(_Id.tabsPrerequisites);
  R get procSettings => _emit(_Id.tabsProcSettings);
  R get prospectingLoot => _emit(_Id.tabsProspectingLoot);
  R get questItems => _emit(_Id.tabsQuestItems);
  R get questRelations => _emit(_Id.tabsQuestRelations);
  R get quests => _emit(_Id.tabsQuests);
  R get raceAndClassRestrictions => _emit(_Id.tabsRaceAndClassRestrictions);
  R get requirements => _emit(_Id.tabsRequirements);
  R get resistances => _emit(_Id.tabsResistances);
  R get rewardDialogue => _emit(_Id.tabsRewardDialogue);
  R get rewards => _emit(_Id.tabsRewards);
  R get seasonalQuests => _emit(_Id.tabsSeasonalQuests);
  R get skinningLoot => _emit(_Id.tabsSkinningLoot);
  R get smartaiScripts => _emit(_Id.tabsSmartaiScripts);
  R get spawnPool => _emit(_Id.tabsSpawnPool);
  R get spawns => _emit(_Id.tabsSpawns);
  R get spellLoot => _emit(_Id.tabsSpellLoot);
  R get spellRanks => _emit(_Id.tabsSpellRanks);
  R get startingItems => _emit(_Id.tabsStartingItems);
  R get startingObjects => _emit(_Id.tabsStartingObjects);
  R get startingSkills => _emit(_Id.tabsStartingSkills);
  R get subpools => _emit(_Id.tabsSubpools);
  R get taughtSkills => _emit(_Id.tabsTaughtSkills);
  R get text => _emit(_Id.tabsText);
  R get trainer => _emit(_Id.tabsTrainer);
  R get vendor => _emit(_Id.tabsVendor);
  R get waypoints => _emit(_Id.tabsWaypoints);
}
