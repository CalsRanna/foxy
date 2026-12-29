// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
part of 'foxy_terms.dart';

class FoxyTerms<R> {
  static const msg = FoxyTerms<FoxyMessage>.forRenderer(FoxyMessage.create);
  final _Emit<R> _emit;
  const FoxyTerms.forRenderer(this._emit);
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
  R get after => _emit(FoxyTextId.activityActivityLogDetailAfter);
  R get before => _emit(FoxyTextId.activityActivityLogDetailBefore);
  R get changeUndone => _emit(FoxyTextId.activityActivityLogDetailChangeUndone);
  R get confirmUndo => _emit(FoxyTextId.activityActivityLogDetailConfirmUndo);
  R get copySource => _emit(FoxyTextId.activityActivityLogDetailCopySource);
  R get deleted => _emit(FoxyTextId.activityActivityLogDetailDeleted);
  R get discrepanciesNotAvailable => _emit(FoxyTextId.activityActivityLogDetailDiscrepanciesNotAvailable);
  R expandLineUnchanged(String count) => _emit(FoxyTextId.activityActivityLogDetailExpandLineUnchanged, [count]);
  R get exportSql => _emit(FoxyTextId.activityActivityLogDetailExportSql);
  R get field => _emit(FoxyTextId.activityActivityLogDetailField);
  R fields(String fieldCount) => _emit(FoxyTextId.activityActivityLogDetailFields, [fieldCount]);
  R impactLog(String value) => _emit(FoxyTextId.activityActivityLogDetailImpactLog, [value]);
  R get newRecordWithoutInitialValues => _emit(FoxyTextId.activityActivityLogDetailNewRecordWithoutInitialValues);
  R get noChanges => _emit(FoxyTextId.activityActivityLogDetailNoChanges);
  R get noFieldLevelDetails => _emit(FoxyTextId.activityActivityLogDetailNoFieldLevelDetails);
  R get primaryKeyChanged => _emit(FoxyTextId.activityActivityLogDetailPrimaryKeyChanged);
  R rollbackDescription(String label) => _emit(FoxyTextId.activityActivityLogDetailRollbackDescription, [label]);
  R get sourceWorldBankUnknown => _emit(FoxyTextId.activityActivityLogDetailSourceWorldBankUnknown);
  R get undo => _emit(FoxyTextId.activityActivityLogDetailUndo);
  R get undoChange => _emit(FoxyTextId.activityActivityLogDetailUndoChange);
  R get undoing => _emit(FoxyTextId.activityActivityLogDetailUndoing);
  R undoingFailed(FoxyMessage reason) => _emit(FoxyTextId.activityActivityLogDetailUndoingFailed, [reason]);
  R get untitledRecord => _emit(FoxyTextId.activityActivityLogDetailUntitledRecord);
}

extension type ActivityActivityLogPresentationTerms<R>._(_Emit<R> _emit) {
  R daysAgo(String inDays) => _emit(FoxyTextId.activityActivityLogPresentationDaysAgo, [inDays]);
  R get emptyString => _emit(FoxyTextId.activityActivityLogPresentationEmptyString);
  R hoursAgo(String inHours) => _emit(FoxyTextId.activityActivityLogPresentationHoursAgo, [inHours]);
  R get justNow => _emit(FoxyTextId.activityActivityLogPresentationJustNow);
  R minutesAgo(String inMinutes) => _emit(FoxyTextId.activityActivityLogPresentationMinutesAgo, [inMinutes]);
}

extension type ActivityActivitySqlExportDialogTerms<R>._(_Emit<R> _emit) {
  R get allChangesSkipped => _emit(FoxyTextId.activityActivitySqlExportDialogAllChangesSkipped);
  R get copiedSqlToClipboard => _emit(FoxyTextId.activityActivitySqlExportDialogCopiedSqlToClipboard);
  R get copySql => _emit(FoxyTextId.activityActivitySqlExportDialogCopySql);
  R get excludeDbcTables => _emit(FoxyTextId.activityActivitySqlExportDialogExcludeDbcTables);
  R get exportSql => _emit(FoxyTextId.activityActivitySqlExportDialogExportSql);
  R exportWarnings(String value) => _emit(FoxyTextId.activityActivitySqlExportDialogExportWarnings, [value]);
  R generateSqlFailed(FoxyMessage reason) => _emit(FoxyTextId.activityActivitySqlExportDialogGenerateSqlFailed, [reason]);
  R get generatingSql => _emit(FoxyTextId.activityActivitySqlExportDialogGeneratingSql);
  R get noExportableSql => _emit(FoxyTextId.activityActivitySqlExportDialogNoExportableSql);
  R get noSqlForRecord => _emit(FoxyTextId.activityActivitySqlExportDialogNoSqlForRecord);
  R get noWorldSqlForFilters => _emit(FoxyTextId.activityActivitySqlExportDialogNoWorldSqlForFilters);
  R get prefixDeleteStatements => _emit(FoxyTextId.activityActivitySqlExportDialogPrefixDeleteStatements);
  R get saveAs => _emit(FoxyTextId.activityActivitySqlExportDialogSaveAs);
  R skippedWithStatements({required String skippedCount, required String statementCount}) => _emit(FoxyTextId.activityActivitySqlExportDialogSkippedWithStatements, [skippedCount, statementCount]);
  R skippedWithoutStatements(String skippedCount) => _emit(FoxyTextId.activityActivitySqlExportDialogSkippedWithoutStatements, [skippedCount]);
  R get sqlFileSaved => _emit(FoxyTextId.activityActivitySqlExportDialogSqlFileSaved);
  R get sqlGenerationFailed => _emit(FoxyTextId.activityActivitySqlExportDialogSqlGenerationFailed);
  R get sqlScript => _emit(FoxyTextId.activityActivitySqlExportDialogSqlScript);
}

extension type ActivityActivitySqlExporterTerms<R>._(_Emit<R> _emit) {
  R skippedMissingRowDetails({required String id, required String name}) => _emit(FoxyTextId.activityActivitySqlExporterSkippedMissingRowDetails, [id, name]);
  R skippedMissingSnapshot({required String keyDesc, required String table}) => _emit(FoxyTextId.activityActivitySqlExporterSkippedMissingSnapshot, [keyDesc, table]);
}

extension type ActivityRollbackActivityLogUseCaseTerms<R>._(_Emit<R> _emit) {
  R undo(String suffix) => _emit(FoxyTextId.activityRollbackActivityLogUseCaseUndo, [suffix]);
}

extension type AssetsTerms<R>._(_Emit<R> _emit) {
  R diagnostic(String detail) => _emit(FoxyTextId.assetsDiagnostic, [detail]);
  R emptyData(String clientDir) => _emit(FoxyTextId.assetsEmptyData, [clientDir]);
  R emptyFile(String path) => _emit(FoxyTextId.assetsEmptyFile, [path]);
  R get extracting => _emit(FoxyTextId.assetsExtracting);
  R missingData(String clientDir) => _emit(FoxyTextId.assetsMissingData, [clientDir]);
  R noArchives(String path) => _emit(FoxyTextId.assetsNoArchives, [path]);
  R noLocaleArchives({required String clientDir, required String folders}) => _emit(FoxyTextId.assetsNoLocaleArchives, [clientDir, folders]);
  R get omitted => _emit(FoxyTextId.assetsOmitted);
  R get packing => _emit(FoxyTextId.assetsPacking);
  R scanning(String locale) => _emit(FoxyTextId.assetsScanning, [locale]);
  R unreadableData({required String clientDir, required String error}) => _emit(FoxyTextId.assetsUnreadableData, [clientDir, error]);
  R workerFailed(String error) => _emit(FoxyTextId.assetsWorkerFailed, [error]);
}

extension type AssistantTerms<R>._(_Emit<R> _emit) {
  AssistantAgentTerms<R> get agent => AssistantAgentTerms._(_emit);
  AssistantAgentComposerTerms<R> get agentComposer => AssistantAgentComposerTerms._(_emit);
  AssistantAgentMessageWidgetsTerms<R> get agentMessageWidgets => AssistantAgentMessageWidgetsTerms._(_emit);
  AssistantAgentProviderDialogTerms<R> get agentProviderDialog => AssistantAgentProviderDialogTerms._(_emit);
}

extension type AssistantAgentTerms<R>._(_Emit<R> _emit) {
  R call({required String arguments, required String name}) => _emit(FoxyTextId.assistantAgentCall, [arguments, name]);
  R get configureAiModel => _emit(FoxyTextId.assistantAgentConfigureAiModel);
  R confirmDeleteChat(String title) => _emit(FoxyTextId.assistantAgentConfirmDeleteChat, [title]);
  R get conversation => _emit(FoxyTextId.assistantAgentConversation);
  R get deleteChat => _emit(FoxyTextId.assistantAgentDeleteChat);
  R emptyStateConfigureModel(String label) => _emit(FoxyTextId.assistantAgentEmptyStateConfigureModel, [label]);
  R get emptyStateDescription => _emit(FoxyTextId.assistantAgentEmptyStateDescription);
  R failedToDeleteSession(FoxyMessage reason) => _emit(FoxyTextId.assistantAgentFailedToDeleteSession, [reason]);
  R foxyRunDiagnostic(String text) => _emit(FoxyTextId.assistantAgentFoxyRunDiagnostic, [text]);
  R get generating => _emit(FoxyTextId.assistantAgentGenerating);
  R handleMarkdownLinkTap(String label) => _emit(FoxyTextId.assistantAgentHandleMarkdownLinkTap, [label]);
  R get newChat => _emit(FoxyTextId.assistantAgentNewChat);
  R get noCallResultsRecorded => _emit(FoxyTextId.assistantAgentNoCallResultsRecorded);
  R get noPreviousChats => _emit(FoxyTextId.assistantAgentNoPreviousChats);
  R get noReply => _emit(FoxyTextId.assistantAgentNoReply);
  R get noReturnContent => _emit(FoxyTextId.assistantAgentNoReturnContent);
  R openLinkFailed(String uri) => _emit(FoxyTextId.assistantAgentOpenLinkFailed, [uri]);
  R roundNotCompleted(FoxyMessage reason) => _emit(FoxyTextId.assistantAgentRoundNotCompleted, [reason]);
  R get scrollToBottom => _emit(FoxyTextId.assistantAgentScrollToBottom);
  R secondFailure(String failureCount) => _emit(FoxyTextId.assistantAgentSecondFailure, [failureCount]);
  R get thinking => _emit(FoxyTextId.assistantAgentThinking);
  R get thinkingDone => _emit(FoxyTextId.assistantAgentThinkingDone);
  R thinkingMin(String minutes) => _emit(FoxyTextId.assistantAgentThinkingMin, [minutes]);
  R thinkingMinSec({required String minutes, required String remainder}) => _emit(FoxyTextId.assistantAgentThinkingMinSec, [minutes, remainder]);
  R thinkingSeconds(String seconds) => _emit(FoxyTextId.assistantAgentThinkingSeconds, [seconds]);
  R toolsCallNumbers({required String callCount, required String failureSummary}) => _emit(FoxyTextId.assistantAgentToolsCallNumbers, [callCount, failureSummary]);
  R get toolsUnderImplementation => _emit(FoxyTextId.assistantAgentToolsUnderImplementation);
  R get welcomePrompt => _emit(FoxyTextId.assistantAgentWelcomePrompt);
}

extension type AssistantAgentComposerTerms<R>._(_Emit<R> _emit) {
  R askAboutCurrentRecord(String displayLabel) => _emit(FoxyTextId.assistantAgentComposerAskAboutCurrentRecord, [displayLabel]);
  R get clearRecordContext => _emit(FoxyTextId.assistantAgentComposerClearRecordContext);
  R get configureModelFirst => _emit(FoxyTextId.assistantAgentComposerConfigureModelFirst);
  R get configureModelProvider => _emit(FoxyTextId.assistantAgentComposerConfigureModelProvider);
  R get currentRecord => _emit(FoxyTextId.assistantAgentComposerCurrentRecord);
  R get generatingCanContinueAsking => _emit(FoxyTextId.assistantAgentComposerGeneratingCanContinueAsking);
  R get loadingModelConfiguration => _emit(FoxyTextId.assistantAgentComposerLoadingModelConfiguration);
  R get loadingModelConfigurationEllipsis => _emit(FoxyTextId.assistantAgentComposerLoadingModelConfigurationEllipsis);
  R get questionExamples => _emit(FoxyTextId.assistantAgentComposerQuestionExamples);
  R get sendEnter => _emit(FoxyTextId.assistantAgentComposerSendEnter);
  R get sendHint => _emit(FoxyTextId.assistantAgentComposerSendHint);
  R get stop => _emit(FoxyTextId.assistantAgentComposerStop);
  R get stopHint => _emit(FoxyTextId.assistantAgentComposerStopHint);
}

extension type AssistantAgentMessageWidgetsTerms<R>._(_Emit<R> _emit) {
  R get copyReplyFailed => _emit(FoxyTextId.assistantAgentMessageWidgetsCopyReplyFailed);
  R get copyResponse => _emit(FoxyTextId.assistantAgentMessageWidgetsCopyResponse);
}

extension type AssistantAgentProviderDialogTerms<R>._(_Emit<R> _emit) {
  AssistantAgentProviderDialogFieldsTerms<R> get fields => AssistantAgentProviderDialogFieldsTerms._(_emit);
  R get invalidBaseUrl => _emit(FoxyTextId.assistantAgentProviderDialogInvalidBaseUrl);
  R get localServiceOptional => _emit(FoxyTextId.assistantAgentProviderDialogLocalServiceOptional);
  R get missingRequiredFields => _emit(FoxyTextId.assistantAgentProviderDialogMissingRequiredFields);
  R get modelExample => _emit(FoxyTextId.assistantAgentProviderDialogModelExample);
  R get modelProvider => _emit(FoxyTextId.assistantAgentProviderDialogModelProvider);
  R get reasoningSummary => _emit(FoxyTextId.assistantAgentProviderDialogReasoningSummary);
  R responsesApiHint(String baseUrl) => _emit(FoxyTextId.assistantAgentProviderDialogResponsesApiHint, [baseUrl]);
}

extension type AssistantAgentProviderDialogFieldsTerms<R>._(_Emit<R> _emit) {
  R get modelName => _emit(FoxyTextId.assistantAgentProviderDialogFieldsModelName);
  R get reasoningSummary => _emit(FoxyTextId.assistantAgentProviderDialogFieldsReasoningSummary);
}

extension type CommonTerms<R>._(_Emit<R> _emit) {
  R get add => _emit(FoxyTextId.commonAdd);
  R get basicInfo => _emit(FoxyTextId.commonBasicInfo);
  R get cancel => _emit(FoxyTextId.commonCancel);
  R get cancelExport => _emit(FoxyTextId.commonCancelExport);
  R get cancelExtraction => _emit(FoxyTextId.commonCancelExtraction);
  R get cancelImport => _emit(FoxyTextId.commonCancelImport);
  R get canceling => _emit(FoxyTextId.commonCanceling);
  R get clear => _emit(FoxyTextId.commonClear);
  R get close => _emit(FoxyTextId.commonClose);
  R get confirm => _emit(FoxyTextId.commonConfirm);
  R get confirmCopy => _emit(FoxyTextId.commonConfirmCopy);
  R get confirmDeletion => _emit(FoxyTextId.commonConfirmDeletion);
  R get copied => _emit(FoxyTextId.commonCopied);
  R get copy => _emit(FoxyTextId.commonCopy);
  R get create => _emit(FoxyTextId.commonCreate);
  R get delete => _emit(FoxyTextId.commonDelete);
  R get edit => _emit(FoxyTextId.commonEdit);
  R get error => _emit(FoxyTextId.commonError);
  CommonFieldsTerms<R> get fields => CommonFieldsTerms._(_emit);
  R get listSeparator => _emit(FoxyTextId.commonListSeparator);
  R get loading => _emit(FoxyTextId.commonLoading);
  R get newRecord => _emit(FoxyTextId.commonNewRecord);
  R get noData => _emit(FoxyTextId.commonNoData);
  R get openSettings => _emit(FoxyTextId.commonOpenSettings);
  CommonPaginationTerms<R> get pagination => CommonPaginationTerms._(_emit);
  R get preparing => _emit(FoxyTextId.commonPreparing);
  R get reset => _emit(FoxyTextId.commonReset);
  R results(int count) => _emit(FoxyTextId.commonResults, [count]);
  R get save => _emit(FoxyTextId.commonSave);
  R get saveFirst => _emit(FoxyTextId.commonSaveFirst);
  R get saveSuccess => _emit(FoxyTextId.commonSaveSuccess);
  R get saving => _emit(FoxyTextId.commonSaving);
  R get search => _emit(FoxyTextId.commonSearch);
  R get select => _emit(FoxyTextId.commonSelect);
  R get selectAll => _emit(FoxyTextId.commonSelectAll);
  R get unknown => _emit(FoxyTextId.commonUnknown);
  R get unsaved => _emit(FoxyTextId.commonUnsaved);
  R get update => _emit(FoxyTextId.commonUpdate);
}

extension type CommonFieldsTerms<R>._(_Emit<R> _emit) {
  R get description => _emit(FoxyTextId.commonFieldsDescription);
  R get entry => _emit(FoxyTextId.commonFieldsEntry);
  R get name => _emit(FoxyTextId.commonFieldsName);
}

extension type CommonPaginationTerms<R>._(_Emit<R> _emit) {
  R get back => _emit(FoxyTextId.commonPaginationBack);
  R get forward => _emit(FoxyTextId.commonPaginationForward);
  R get jump => _emit(FoxyTextId.commonPaginationJump);
  R get next => _emit(FoxyTextId.commonPaginationNext);
  R get page => _emit(FoxyTextId.commonPaginationPage);
  R get previous => _emit(FoxyTextId.commonPaginationPrevious);
}

extension type ErrorsTerms<R>._(_Emit<R> _emit) {
  R get activityConflict => _emit(FoxyTextId.errorsActivityConflict);
  R get activityDatabase => _emit(FoxyTextId.errorsActivityDatabase);
  R get agentAuth => _emit(FoxyTextId.errorsAgentAuth);
  R get agentEndpoint => _emit(FoxyTextId.errorsAgentEndpoint);
  R get agentFailed => _emit(FoxyTextId.errorsAgentFailed);
  R get agentLimit => _emit(FoxyTextId.errorsAgentLimit);
  R agentRequest(int statusCode) => _emit(FoxyTextId.errorsAgentRequest, [statusCode]);
  R agentUnavailable(int statusCode) => _emit(FoxyTextId.errorsAgentUnavailable, [statusCode]);
  R get argument => _emit(FoxyTextId.errorsArgument);
  R get busy => _emit(FoxyTextId.errorsBusy);
  R get columnMissing => _emit(FoxyTextId.errorsColumnMissing);
  R get connectionLost => _emit(FoxyTextId.errorsConnectionLost);
  R get copyUnsupported => _emit(FoxyTextId.errorsCopyUnsupported);
  R createFailed(FoxyMessage reason) => _emit(FoxyTextId.errorsCreateFailed, [reason]);
  R get dbcInvalid => _emit(FoxyTextId.errorsDbcInvalid);
  R deleteFailed(FoxyMessage reason) => _emit(FoxyTextId.errorsDeleteFailed, [reason]);
  R detail(String value) => _emit(FoxyTextId.errorsDetail, [value]);
  R get disconnected => _emit(FoxyTextId.errorsDisconnected);
  R dungeonConflict(int templateId) => _emit(FoxyTextId.errorsDungeonConflict, [templateId]);
  R get duplicateKey => _emit(FoxyTextId.errorsDuplicateKey);
  R get encoding => _emit(FoxyTextId.errorsEncoding);
  R get file => _emit(FoxyTextId.errorsFile);
  R get format => _emit(FoxyTextId.errorsFormat);
  R formationConflict(int leaderGuid) => _emit(FoxyTextId.errorsFormationConflict, [leaderGuid]);
  R get invalidKey => _emit(FoxyTextId.errorsInvalidKey);
  R get linkMissing => _emit(FoxyTextId.errorsLinkMissing);
  R loadFailed(FoxyMessage reason) => _emit(FoxyTextId.errorsLoadFailed, [reason]);
  R get lockConflict => _emit(FoxyTextId.errorsLockConflict);
  R get lockTimeout => _emit(FoxyTextId.errorsLockTimeout);
  R get missingReference => _emit(FoxyTextId.errorsMissingReference);
  R get noIds => _emit(FoxyTextId.errorsNoIds);
  R get outOfRange => _emit(FoxyTextId.errorsOutOfRange);
  R get permission => _emit(FoxyTextId.errorsPermission);
  R get recordNotFound => _emit(FoxyTextId.errorsRecordNotFound);
  R get referenced => _emit(FoxyTextId.errorsReferenced);
  R refreshFailed(FoxyMessage reason) => _emit(FoxyTextId.errorsRefreshFailed, [reason]);
  R saveFailed(FoxyMessage reason) => _emit(FoxyTextId.errorsSaveFailed, [reason]);
  R get state => _emit(FoxyTextId.errorsState);
  R get tableMissing => _emit(FoxyTextId.errorsTableMissing);
  R get tooLong => _emit(FoxyTextId.errorsTooLong);
  R get updateCanceled => _emit(FoxyTextId.errorsUpdateCanceled);
  R get updateFile => _emit(FoxyTextId.errorsUpdateFile);
  R get updateManifest => _emit(FoxyTextId.errorsUpdateManifest);
  R get updateNetwork => _emit(FoxyTextId.errorsUpdateNetwork);
  R get updateVerification => _emit(FoxyTextId.errorsUpdateVerification);
  R get validation => _emit(FoxyTextId.errorsValidation);
}

extension type FeedbackTerms<R>._(_Emit<R> _emit) {
  R get appLabel => _emit(FoxyTextId.feedbackAppLabel);
  R get cancelButton => _emit(FoxyTextId.feedbackCancelButton);
  R get copiedToast => _emit(FoxyTextId.feedbackCopiedToast);
  R get copyButton => _emit(FoxyTextId.feedbackCopyButton);
  R copyFailed(String error) => _emit(FoxyTextId.feedbackCopyFailed, [error]);
  R get databaseLabel => _emit(FoxyTextId.feedbackDatabaseLabel);
  R get dbcTablesLabel => _emit(FoxyTextId.feedbackDbcTablesLabel);
  R get dialogTitle => _emit(FoxyTextId.feedbackDialogTitle);
  R get environmentHint => _emit(FoxyTextId.feedbackEnvironmentHint);
  R get environmentLoading => _emit(FoxyTextId.feedbackEnvironmentLoading);
  R get errorLogChecking => _emit(FoxyTextId.feedbackErrorLogChecking);
  R get errorLogEmpty => _emit(FoxyTextId.feedbackErrorLogEmpty);
  R errorLogIncluded(int count) => _emit(FoxyTextId.feedbackErrorLogIncluded, [count]);
  FeedbackFieldsTerms<R> get fields => FeedbackFieldsTerms._(_emit);
  R get fillTemplateButton => _emit(FoxyTextId.feedbackFillTemplateButton);
  R get localeTablesLabel => _emit(FoxyTextId.feedbackLocaleTablesLabel);
  R openFailed(String button) => _emit(FoxyTextId.feedbackOpenFailed, [button]);
  R openPageFailed(String error) => _emit(FoxyTextId.feedbackOpenPageFailed, [error]);
  FeedbackReportTerms<R> get report => FeedbackReportTerms._(_emit);
  R get submitButton => _emit(FoxyTextId.feedbackSubmitButton);
  R get systemLabel => _emit(FoxyTextId.feedbackSystemLabel);
  R get titleRequired => _emit(FoxyTextId.feedbackTitleRequired);
  R get unknownSystem => _emit(FoxyTextId.feedbackUnknownSystem);
  R get unknownVersion => _emit(FoxyTextId.feedbackUnknownVersion);
}

extension type FeedbackFieldsTerms<R>._(_Emit<R> _emit) {
  R get descriptionLabel => _emit(FoxyTextId.feedbackFieldsDescriptionLabel);
  R get environmentSection => _emit(FoxyTextId.feedbackFieldsEnvironmentSection);
  R get errorLogSection => _emit(FoxyTextId.feedbackFieldsErrorLogSection);
  R get kindLabel => _emit(FoxyTextId.feedbackFieldsKindLabel);
  R get serverOriginLabel => _emit(FoxyTextId.feedbackFieldsServerOriginLabel);
  R get titleLabel => _emit(FoxyTextId.feedbackFieldsTitleLabel);
}

extension type FeedbackReportTerms<R>._(_Emit<R> _emit) {
  R detailedDescription(String desc) => _emit(FoxyTextId.feedbackReportDetailedDescription, [desc]);
  R get empty => _emit(FoxyTextId.feedbackReportEmpty);
  R environmentSection({required String appVersion, required String channel, required String databaseLabel, required String dbcStatusLabel, required String localeLabel, required String operatingSystem, required String reportText}) => _emit(FoxyTextId.feedbackReportEnvironmentSection, [appVersion, channel, databaseLabel, dbcStatusLabel, localeLabel, operatingSystem, reportText]);
  R errorLogMarkdown(String log) => _emit(FoxyTextId.feedbackReportErrorLogMarkdown, [log]);
  R imported({required String imported, required String total}) => _emit(FoxyTextId.feedbackReportImported, [imported, total]);
  R typeOfFeedback(String label) => _emit(FoxyTextId.feedbackReportTypeOfFeedback, [label]);
}

extension type HelpTerms<R>._(_Emit<R> _emit) {
  R dependsOn(String value) => _emit(FoxyTextId.helpDependsOn, [value]);
  R get fieldUnused => _emit(FoxyTextId.helpFieldUnused);
  R kindOfBranchMeaning(String value) => _emit(FoxyTextId.helpKindOfBranchMeaning, [value]);
  R get meaningDependsOnOtherFields => _emit(FoxyTextId.helpMeaningDependsOnOtherFields);
  R get negative => _emit(FoxyTextId.helpNegative);
  R references(String target) => _emit(FoxyTextId.helpReferences, [target]);
  R get specialValues => _emit(FoxyTextId.helpSpecialValues);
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
  R get askAgent => _emit(FoxyTextId.integrityIntegrityCheckAskAgent);
  R get askTheScholar => _emit(FoxyTextId.integrityIntegrityCheckAskTheScholar);
  R get copyReasonUnusual => _emit(FoxyTextId.integrityIntegrityCheckCopyReasonUnusual);
  R get emptyTableText => _emit(FoxyTextId.integrityIntegrityCheckEmptyTableText);
  R error(String errorCount) => _emit(FoxyTextId.integrityIntegrityCheckError, [errorCount]);
  R get filterPlaceholder => _emit(FoxyTextId.integrityIntegrityCheckFilterPlaceholder);
  R get goToFix => _emit(FoxyTextId.integrityIntegrityCheckGoToFix);
  R get integrityCheck => _emit(FoxyTextId.integrityIntegrityCheckIntegrityCheck);
  R get issue => _emit(FoxyTextId.integrityIntegrityCheckIssue);
  R get issueDetails => _emit(FoxyTextId.integrityIntegrityCheckIssueDetails);
  R get lastScan => _emit(FoxyTextId.integrityIntegrityCheckLastScan);
  R get lastScanNoIssues => _emit(FoxyTextId.integrityIntegrityCheckLastScanNoIssues);
  R get location => _emit(FoxyTextId.integrityIntegrityCheckLocation);
  R get noDetailPageHint => _emit(FoxyTextId.integrityIntegrityCheckNoDetailPageHint);
  R get noMatchingIssues => _emit(FoxyTextId.integrityIntegrityCheckNoMatchingIssues);
  R open(FoxyMessage title) => _emit(FoxyTextId.integrityIntegrityCheckOpen, [title]);
  R queryFailed(FoxyMessage reason) => _emit(FoxyTextId.integrityIntegrityCheckQueryFailed, [reason]);
  R get reason => _emit(FoxyTextId.integrityIntegrityCheckReason);
  R get reasonCopied => _emit(FoxyTextId.integrityIntegrityCheckReasonCopied);
  R get recordKey => _emit(FoxyTextId.integrityIntegrityCheckRecordKey);
  R get rule => _emit(FoxyTextId.integrityIntegrityCheckRule);
  R get severity => _emit(FoxyTextId.integrityIntegrityCheckSeverity);
  R get startScan => _emit(FoxyTextId.integrityIntegrityCheckStartScan);
  R summaryBar({required String dBC, required String scannedRuleCount, required String scannedTableCount}) => _emit(FoxyTextId.integrityIntegrityCheckSummaryBar, [dBC, scannedRuleCount, scannedTableCount]);
  R get table => _emit(FoxyTextId.integrityIntegrityCheckTable);
  R tableWithName({required FoxyMessage label, required String table}) => _emit(FoxyTextId.integrityIntegrityCheckTableWithName, [label, table]);
  R get viewDetails => _emit(FoxyTextId.integrityIntegrityCheckViewDetails);
  R warningsCount(String warningCount) => _emit(FoxyTextId.integrityIntegrityCheckWarningsCount, [warningCount]);
  R get zeroErrors => _emit(FoxyTextId.integrityIntegrityCheckZeroErrors);
  R get zeroIssues => _emit(FoxyTextId.integrityIntegrityCheckZeroIssues);
  R get zeroWarnings => _emit(FoxyTextId.integrityIntegrityCheckZeroWarnings);
}

extension type IntegrityIntegrityCheckDialogTerms<R>._(_Emit<R> _emit) {
  R get cancelScan => _emit(FoxyTextId.integrityIntegrityCheckDialogCancelScan);
  R get cancellingScan => _emit(FoxyTextId.integrityIntegrityCheckDialogCancellingScan);
  R completedNoIssues({required String scannedRuleCount, required String scannedTableCount, required String skippedText}) => _emit(FoxyTextId.integrityIntegrityCheckDialogCompletedNoIssues, [scannedRuleCount, scannedTableCount, skippedText]);
  R completedWithIssues({required String errorCount, required String scannedRuleCount, required String scannedTableCount, required String skippedText, required String warningCount}) => _emit(FoxyTextId.integrityIntegrityCheckDialogCompletedWithIssues, [errorCount, scannedRuleCount, scannedTableCount, skippedText, warningCount]);
  R get preparingScan => _emit(FoxyTextId.integrityIntegrityCheckDialogPreparingScan);
  R get scanCancelledMessage => _emit(FoxyTextId.integrityIntegrityCheckDialogScanCancelledMessage);
  R get scanCancelledTitle => _emit(FoxyTextId.integrityIntegrityCheckDialogScanCancelledTitle);
  R get scanComplete => _emit(FoxyTextId.integrityIntegrityCheckDialogScanComplete);
  R get scanFailedTitle => _emit(FoxyTextId.integrityIntegrityCheckDialogScanFailedTitle);
  R get scanFinishedTitle => _emit(FoxyTextId.integrityIntegrityCheckDialogScanFinishedTitle);
  R scanProgressSummary({required String completedRules, required String errorCount, required String issuesFound, required String tablesScanned, required String totalRules, required String warningCount}) => _emit(FoxyTextId.integrityIntegrityCheckDialogScanProgressSummary, [completedRules, errorCount, issuesFound, tablesScanned, totalRules, warningCount]);
  R scanStartedSummary(String totalRuleCount) => _emit(FoxyTextId.integrityIntegrityCheckDialogScanStartedSummary, [totalRuleCount]);
  R scanning(String currentRuleLabel) => _emit(FoxyTextId.integrityIntegrityCheckDialogScanning, [currentRuleLabel]);
  R get scanningTitle => _emit(FoxyTextId.integrityIntegrityCheckDialogScanningTitle);
  R skipDbcNotImported(String currentRuleLabel) => _emit(FoxyTextId.integrityIntegrityCheckDialogSkipDbcNotImported, [currentRuleLabel]);
  R skippedDbcSuffix(String skipped) => _emit(FoxyTextId.integrityIntegrityCheckDialogSkippedDbcSuffix, [skipped]);
}

extension type IntegrityIntegrityCycleCheckTerms<R>._(_Emit<R> _emit) {
  R generateNestingLoops(String entry) => _emit(FoxyTextId.integrityIntegrityCycleCheckGenerateNestingLoops, [entry]);
}

extension type IntegrityIntegrityScanRulesTerms<R>._(_Emit<R> _emit) {
  R eventCycle(String node) => _emit(FoxyTextId.integrityIntegrityScanRulesEventCycle, [node]);
  R itemNotSyncedDbc(String dbcFile) => _emit(FoxyTextId.integrityIntegrityScanRulesItemNotSyncedDbc, [dbcFile]);
  R lootGroupChanceExceeded({required String formatted, required String group}) => _emit(FoxyTextId.integrityIntegrityScanRulesLootGroupChanceExceeded, [formatted, group]);
  R missingCreatureConfigTarget({required FoxyMessage label, required String sourceColumn, required String targetTable, required String value}) => _emit(FoxyTextId.integrityIntegrityScanRulesMissingCreatureConfigTarget, [label, sourceColumn, targetTable, value]);
  R missingEntranceReference({required FoxyMessage fieldLabel, required String targetTable, required String value}) => _emit(FoxyTextId.integrityIntegrityScanRulesMissingEntranceReference, [fieldLabel, targetTable, value]);
  R missingFormationLeaderSpawn({required FoxyMessage leader, required String value}) => _emit(FoxyTextId.integrityIntegrityScanRulesMissingFormationLeaderSpawn, [leader, value]);
  R missingLootItem({required String targetTable, required String value}) => _emit(FoxyTextId.integrityIntegrityScanRulesMissingLootItem, [targetTable, value]);
  R missingMovementOverrideSpawn(String value) => _emit(FoxyTextId.integrityIntegrityScanRulesMissingMovementOverrideSpawn, [value]);
  R missingPoolReference({required FoxyMessage fieldLabel, required FoxyMessage parent, required String toLowerCase, required String value}) => _emit(FoxyTextId.integrityIntegrityScanRulesMissingPoolReference, [fieldLabel, parent, toLowerCase, value]);
  R missingPoolTarget({required FoxyMessage fieldLabel, required String sourceColumn, required String targetTable, required String value}) => _emit(FoxyTextId.integrityIntegrityScanRulesMissingPoolTarget, [fieldLabel, sourceColumn, targetTable, value]);
  R missingQuestRelationTarget({required FoxyMessage noun, required String targetTable, required String value}) => _emit(FoxyTextId.integrityIntegrityScanRulesMissingQuestRelationTarget, [noun, targetTable, value]);
  R missingReferenceLootGroup({required String targetTable, required String value}) => _emit(FoxyTextId.integrityIntegrityScanRulesMissingReferenceLootGroup, [targetTable, value]);
  R missingSmartScriptSpawn({required String abs, required FoxyMessage targetTableLabel}) => _emit(FoxyTextId.integrityIntegrityScanRulesMissingSmartScriptSpawn, [abs, targetTableLabel]);
  R missingSpawnAddonTarget({required FoxyMessage targetTableLabel, required String value}) => _emit(FoxyTextId.integrityIntegrityScanRulesMissingSpawnAddonTarget, [targetTableLabel, value]);
  R missingTemplate({required FoxyMessage sourceTableLabel, required String value}) => _emit(FoxyTextId.integrityIntegrityScanRulesMissingTemplate, [sourceTableLabel, value]);
  R missingVendorItem({required String targetTable, required String value}) => _emit(FoxyTextId.integrityIntegrityScanRulesMissingVendorItem, [targetTable, value]);
  R missingVendorItemList(String abs) => _emit(FoxyTextId.integrityIntegrityScanRulesMissingVendorItemList, [abs]);
  R missingWaypointNode({required String targetTable, required String value}) => _emit(FoxyTextId.integrityIntegrityScanRulesMissingWaypointNode, [targetTable, value]);
  R missingWorldDbcReference({required FoxyMessage fieldLabel, required String targetFile, required String value}) => _emit(FoxyTextId.integrityIntegrityScanRulesMissingWorldDbcReference, [fieldLabel, targetFile, value]);
  R poolCycle(String node) => _emit(FoxyTextId.integrityIntegrityScanRulesPoolCycle, [node]);
}

extension type IntegrityScanTerms<R>._(_Emit<R> _emit) {
  R get leader => _emit(FoxyTextId.integrityScanLeader);
  R get member => _emit(FoxyTextId.integrityScanMember);
  R skipped(int count) => _emit(FoxyTextId.integrityScanSkipped, [count]);
}

extension type IntegrityWhereUsedSheetTerms<R>._(_Emit<R> _emit) {
  R get checkingAssociationTableStructure => _emit(FoxyTextId.integrityWhereUsedSheetCheckingAssociationTableStructure);
  R get collapseAll => _emit(FoxyTextId.integrityWhereUsedSheetCollapseAll);
  R get expandAll => _emit(FoxyTextId.integrityWhereUsedSheetExpandAll);
  R fieldWithBranch({required FoxyMessage branch, required FoxyMessage field}) => _emit(FoxyTextId.integrityWhereUsedSheetFieldWithBranch, [branch, field]);
  R get noReferences => _emit(FoxyTextId.integrityWhereUsedSheetNoReferences);
  R previewTruncated({required String totalCount, required String value, required String valueOther}) => _emit(FoxyTextId.integrityWhereUsedSheetPreviewTruncated, [totalCount, value, valueOther]);
  R previous({required String totalCount, required String value}) => _emit(FoxyTextId.integrityWhereUsedSheetPrevious, [totalCount, value]);
  R get query => _emit(FoxyTextId.integrityWhereUsedSheetQuery);
  R get queryAnomaly => _emit(FoxyTextId.integrityWhereUsedSheetQueryAnomaly);
  R queryFailed(FoxyMessage message) => _emit(FoxyTextId.integrityWhereUsedSheetQueryFailed, [message]);
  R get queryIncomplete => _emit(FoxyTextId.integrityWhereUsedSheetQueryIncomplete);
  R get queryingReferences => _emit(FoxyTextId.integrityWhereUsedSheetQueryingReferences);
  R get references => _emit(FoxyTextId.integrityWhereUsedSheetReferences);
  R rule(String totalCount) => _emit(FoxyTextId.integrityWhereUsedSheetRule, [totalCount]);
  R safeToModify(String scannedTableCount) => _emit(FoxyTextId.integrityWhereUsedSheetSafeToModify, [scannedTableCount]);
  R scannedTable({required String completedTables, required String currentTableLabel, required String totalTables}) => _emit(FoxyTextId.integrityWhereUsedSheetScannedTable, [completedTables, currentTableLabel, totalTables]);
  R skippedDbcNotice({required String labels, required String suffix, required String value}) => _emit(FoxyTextId.integrityWhereUsedSheetSkippedDbcNotice, [labels, suffix, value]);
  R summary({required String hitTableCount, required String totalHitCount}) => _emit(FoxyTextId.integrityWhereUsedSheetSummary, [hitTableCount, totalHitCount]);
  R summaryWithFailures({required String failedTableCount, required String hitTableCount, required String totalHitCount}) => _emit(FoxyTextId.integrityWhereUsedSheetSummaryWithFailures, [failedTableCount, hitTableCount, totalHitCount]);
  R get wait => _emit(FoxyTextId.integrityWhereUsedSheetWait);
}

extension type LanguageTerms<R>._(_Emit<R> _emit) {
  R get check => _emit(FoxyTextId.languageCheck);
  R get delete => _emit(FoxyTextId.languageDelete);
  R get deleteDescription => _emit(FoxyTextId.languageDeleteDescription);
  R get deleted => _emit(FoxyTextId.languageDeleted);
  R get description => _emit(FoxyTextId.languageDescription);
  R get exportPack => _emit(FoxyTextId.languageExportPack);
  R get exportTemplate => _emit(FoxyTextId.languageExportTemplate);
  R get exported => _emit(FoxyTextId.languageExported);
  R failed(FoxyMessage reason) => _emit(FoxyTextId.languageFailed, [reason]);
  R get install => _emit(FoxyTextId.languageInstall);
  R get invalid => _emit(FoxyTextId.languageInvalid);
  R get issues => _emit(FoxyTextId.languageIssues);
  R get manage => _emit(FoxyTextId.languageManage);
  R get missing => _emit(FoxyTextId.languageMissing);
  R moreNotShown(int count) => _emit(FoxyTextId.languageMoreNotShown, [count]);
  R get officialEn => _emit(FoxyTextId.languageOfficialEn);
  R get officialZh => _emit(FoxyTextId.languageOfficialZh);
  R pluralForms(String forms) => _emit(FoxyTextId.languagePluralForms, [forms]);
  R get pluralFormsTitle => _emit(FoxyTextId.languagePluralFormsTitle);
  R get replace => _emit(FoxyTextId.languageReplace);
  R report({required int current, required int invalid, required int total}) => _emit(FoxyTextId.languageReport, [current, invalid, total]);
  R get system => _emit(FoxyTextId.languageSystem);
  R get title => _emit(FoxyTextId.languageTitle);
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
  R get conditionsAndTiming => _emit(FoxyTextId.modulesAchievementConditionsAndTiming);
  ModulesAchievementFieldsTerms<R> get fields => ModulesAchievementFieldsTerms._(_emit);
  ModulesAchievementTitlesTerms<R> get titles => ModulesAchievementTitlesTerms._(_emit);
}

extension type ModulesAchievementColumnsTerms<R>._(_Emit<R> _emit) {
  R get awards => _emit(FoxyTextId.modulesAchievementColumnsAwards);
  R get count => _emit(FoxyTextId.modulesAchievementColumnsCount);
  R get sort => _emit(FoxyTextId.modulesAchievementColumnsSort);
  R get targetResources => _emit(FoxyTextId.modulesAchievementColumnsTargetResources);
  R get title => _emit(FoxyTextId.modulesAchievementColumnsTitle);
  R get type => _emit(FoxyTextId.modulesAchievementColumnsType);
}

extension type ModulesAchievementFieldsTerms<R>._(_Emit<R> _emit) {
  R get achievementFlags => _emit(FoxyTextId.modulesAchievementFieldsAchievementFlags);
  R get achievementId => _emit(FoxyTextId.modulesAchievementFieldsAchievementId);
  R get assetId => _emit(FoxyTextId.modulesAchievementFieldsAssetId);
  R get body => _emit(FoxyTextId.modulesAchievementFieldsBody);
  R get category => _emit(FoxyTextId.modulesAchievementFieldsCategory);
  R get descriptionLangFlags => _emit(FoxyTextId.modulesAchievementFieldsDescriptionLangFlags);
  R get descriptionLangZhCN => _emit(FoxyTextId.modulesAchievementFieldsDescriptionLangZhCN);
  R get faction => _emit(FoxyTextId.modulesAchievementFieldsFaction);
  R get failAsset => _emit(FoxyTextId.modulesAchievementFieldsFailAsset);
  R get failEvent => _emit(FoxyTextId.modulesAchievementFieldsFailEvent);
  R get flags => _emit(FoxyTextId.modulesAchievementFieldsFlags);
  R get iconID => _emit(FoxyTextId.modulesAchievementFieldsIconID);
  R get id => _emit(FoxyTextId.modulesAchievementFieldsId);
  R get instanceID => _emit(FoxyTextId.modulesAchievementFieldsInstanceID);
  R get itemId => _emit(FoxyTextId.modulesAchievementFieldsItemId);
  R get mailTemplateId => _emit(FoxyTextId.modulesAchievementFieldsMailTemplateId);
  R get minimumcriteria => _emit(FoxyTextId.modulesAchievementFieldsMinimumcriteria);
  R get points => _emit(FoxyTextId.modulesAchievementFieldsPoints);
  R get quantity => _emit(FoxyTextId.modulesAchievementFieldsQuantity);
  R get rewardEntry => _emit(FoxyTextId.modulesAchievementFieldsRewardEntry);
  R get rewardLangZhCN => _emit(FoxyTextId.modulesAchievementFieldsRewardLangZhCN);
  R get sender => _emit(FoxyTextId.modulesAchievementFieldsSender);
  R get sharescriteria => _emit(FoxyTextId.modulesAchievementFieldsSharescriteria);
  R get startAsset => _emit(FoxyTextId.modulesAchievementFieldsStartAsset);
  R get startEvent => _emit(FoxyTextId.modulesAchievementFieldsStartEvent);
  R get subject => _emit(FoxyTextId.modulesAchievementFieldsSubject);
  R get supercedes => _emit(FoxyTextId.modulesAchievementFieldsSupercedes);
  R get timerAssetId => _emit(FoxyTextId.modulesAchievementFieldsTimerAssetId);
  R get timerStartEvent => _emit(FoxyTextId.modulesAchievementFieldsTimerStartEvent);
  R get timerTime => _emit(FoxyTextId.modulesAchievementFieldsTimerTime);
  R get titleA => _emit(FoxyTextId.modulesAchievementFieldsTitleA);
  R get titleH => _emit(FoxyTextId.modulesAchievementFieldsTitleH);
  R get titleLangZhCN => _emit(FoxyTextId.modulesAchievementFieldsTitleLangZhCN);
  R get type => _emit(FoxyTextId.modulesAchievementFieldsType);
  R get uiOrder => _emit(FoxyTextId.modulesAchievementFieldsUiOrder);
}

extension type ModulesAchievementTitlesTerms<R>._(_Emit<R> _emit) {
  R get addReachingConditions => _emit(FoxyTextId.modulesAchievementTitlesAddReachingConditions);
  R get criterionDescriptionTranslations => _emit(FoxyTextId.modulesAchievementTitlesCriterionDescriptionTranslations);
  R get editCondition => _emit(FoxyTextId.modulesAchievementTitlesEditCondition);
  R get localisedText => _emit(FoxyTextId.modulesAchievementTitlesLocalisedText);
  R get localizeDescription => _emit(FoxyTextId.modulesAchievementTitlesLocalizeDescription);
  R get localizingTitles => _emit(FoxyTextId.modulesAchievementTitlesLocalizingTitles);
  R get other => _emit(FoxyTextId.modulesAchievementTitlesOther);
  R get rewardMail => _emit(FoxyTextId.modulesAchievementTitlesRewardMail);
  R get rewardTextTranslations => _emit(FoxyTextId.modulesAchievementTitlesRewardTextTranslations);
  R get titleAndItemRewards => _emit(FoxyTextId.modulesAchievementTitlesTitleAndItemRewards);
}

extension type ModulesAreaTableTerms<R>._(_Emit<R> _emit) {
  ModulesAreaTableColumnsTerms<R> get columns => ModulesAreaTableColumnsTerms._(_emit);
  ModulesAreaTableFieldsTerms<R> get fields => ModulesAreaTableFieldsTerms._(_emit);
  R rQuoteFallingTemplate(String reference) => _emit(FoxyTextId.modulesAreaTableRQuoteFallingTemplate, [reference]);
  ModulesAreaTableTitlesTerms<R> get titles => ModulesAreaTableTitlesTerms._(_emit);
}

extension type ModulesAreaTableColumnsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(FoxyTextId.modulesAreaTableColumnsChance);
  R get continental => _emit(FoxyTextId.modulesAreaTableColumnsContinental);
  R get exploreLevel => _emit(FoxyTextId.modulesAreaTableColumnsExploreLevel);
  R get groupId => _emit(FoxyTextId.modulesAreaTableColumnsGroupId);
  R get itemLineMarking => _emit(FoxyTextId.modulesAreaTableColumnsItemLineMarking);
  R get lowestAltitude => _emit(FoxyTextId.modulesAreaTableColumnsLowestAltitude);
  R get numberRange => _emit(FoxyTextId.modulesAreaTableColumnsNumberRange);
  R get referenceTemplates => _emit(FoxyTextId.modulesAreaTableColumnsReferenceTemplates);
  R get regionalMusic => _emit(FoxyTextId.modulesAreaTableColumnsRegionalMusic);
}

extension type ModulesAreaTableFieldsTerms<R>._(_Emit<R> _emit) {
  R get ambienceID => _emit(FoxyTextId.modulesAreaTableFieldsAmbienceID);
  R get ambientmultiplier => _emit(FoxyTextId.modulesAreaTableFieldsAmbientmultiplier);
  R get areaBit => _emit(FoxyTextId.modulesAreaTableFieldsAreaBit);
  R get areaNamelangFlags => _emit(FoxyTextId.modulesAreaTableFieldsAreaNamelangFlags);
  R get continentID => _emit(FoxyTextId.modulesAreaTableFieldsContinentID);
  R get explorationLevel => _emit(FoxyTextId.modulesAreaTableFieldsExplorationLevel);
  R get factionGroupMask => _emit(FoxyTextId.modulesAreaTableFieldsFactionGroupMask);
  R get flags => _emit(FoxyTextId.modulesAreaTableFieldsFlags);
  R get id => _emit(FoxyTextId.modulesAreaTableFieldsId);
  R get introSound => _emit(FoxyTextId.modulesAreaTableFieldsIntroSound);
  R get lightID => _emit(FoxyTextId.modulesAreaTableFieldsLightID);
  R get liquidTypeID0 => _emit(FoxyTextId.modulesAreaTableFieldsLiquidTypeID0);
  R get liquidTypeID1 => _emit(FoxyTextId.modulesAreaTableFieldsLiquidTypeID1);
  R get liquidTypeID2 => _emit(FoxyTextId.modulesAreaTableFieldsLiquidTypeID2);
  R get liquidTypeID3 => _emit(FoxyTextId.modulesAreaTableFieldsLiquidTypeID3);
  R get minElevation => _emit(FoxyTextId.modulesAreaTableFieldsMinElevation);
  R get name => _emit(FoxyTextId.modulesAreaTableFieldsName);
  R get parentAreaID => _emit(FoxyTextId.modulesAreaTableFieldsParentAreaID);
  R get soundProviderPref => _emit(FoxyTextId.modulesAreaTableFieldsSoundProviderPref);
  R get soundProviderPrefUnderwater => _emit(FoxyTextId.modulesAreaTableFieldsSoundProviderPrefUnderwater);
  R get zoneMusic => _emit(FoxyTextId.modulesAreaTableFieldsZoneMusic);
}

extension type ModulesAreaTableTitlesTerms<R>._(_Emit<R> _emit) {
  R get areaNameTranslations => _emit(FoxyTextId.modulesAreaTableTitlesAreaNameTranslations);
  R get environmentAndSound => _emit(FoxyTextId.modulesAreaTableTitlesEnvironmentAndSound);
  R get liquidType => _emit(FoxyTextId.modulesAreaTableTitlesLiquidType);
}

extension type ModulesAreaTriggerTerms<R>._(_Emit<R> _emit) {
  ModulesAreaTriggerColumnsTerms<R> get columns => ModulesAreaTriggerColumnsTerms._(_emit);
  ModulesAreaTriggerFieldsTerms<R> get fields => ModulesAreaTriggerFieldsTerms._(_emit);
  ModulesAreaTriggerTitlesTerms<R> get titles => ModulesAreaTriggerTitlesTerms._(_emit);
}

extension type ModulesAreaTriggerColumnsTerms<R>._(_Emit<R> _emit) {
  R get map => _emit(FoxyTextId.modulesAreaTriggerColumnsMap);
  R get radius => _emit(FoxyTextId.modulesAreaTriggerColumnsRadius);
  R get xCoordinates => _emit(FoxyTextId.modulesAreaTriggerColumnsXCoordinates);
  R get yCoordinates => _emit(FoxyTextId.modulesAreaTriggerColumnsYCoordinates);
  R get zCoordinates => _emit(FoxyTextId.modulesAreaTriggerColumnsZCoordinates);
}

extension type ModulesAreaTriggerFieldsTerms<R>._(_Emit<R> _emit) {
  R get entry => _emit(FoxyTextId.modulesAreaTriggerFieldsEntry);
  R get faction => _emit(FoxyTextId.modulesAreaTriggerFieldsFaction);
  R get height => _emit(FoxyTextId.modulesAreaTriggerFieldsHeight);
  R get id => _emit(FoxyTextId.modulesAreaTriggerFieldsId);
  R get length => _emit(FoxyTextId.modulesAreaTriggerFieldsLength);
  R get map => _emit(FoxyTextId.modulesAreaTriggerFieldsMap);
  R get name => _emit(FoxyTextId.modulesAreaTriggerFieldsName);
  R get orientation => _emit(FoxyTextId.modulesAreaTriggerFieldsOrientation);
  R get quest => _emit(FoxyTextId.modulesAreaTriggerFieldsQuest);
  R get radius => _emit(FoxyTextId.modulesAreaTriggerFieldsRadius);
  R get targetMap => _emit(FoxyTextId.modulesAreaTriggerFieldsTargetMap);
  R get targetOrientation => _emit(FoxyTextId.modulesAreaTriggerFieldsTargetOrientation);
  R get targetPositionX => _emit(FoxyTextId.modulesAreaTriggerFieldsTargetPositionX);
  R get targetPositionY => _emit(FoxyTextId.modulesAreaTriggerFieldsTargetPositionY);
  R get targetPositionZ => _emit(FoxyTextId.modulesAreaTriggerFieldsTargetPositionZ);
  R get width => _emit(FoxyTextId.modulesAreaTriggerFieldsWidth);
  R get x => _emit(FoxyTextId.modulesAreaTriggerFieldsX);
  R get y => _emit(FoxyTextId.modulesAreaTriggerFieldsY);
  R get z => _emit(FoxyTextId.modulesAreaTriggerFieldsZ);
}

extension type ModulesAreaTriggerTitlesTerms<R>._(_Emit<R> _emit) {
  R get targetCoordinates => _emit(FoxyTextId.modulesAreaTriggerTitlesTargetCoordinates);
  R get triggerRange => _emit(FoxyTextId.modulesAreaTriggerTitlesTriggerRange);
}

extension type ModulesBroadcastTextTerms<R>._(_Emit<R> _emit) {
  ModulesBroadcastTextColumnsTerms<R> get columns => ModulesBroadcastTextColumnsTerms._(_emit);
  ModulesBroadcastTextFieldsTerms<R> get fields => ModulesBroadcastTextFieldsTerms._(_emit);
  ModulesBroadcastTextTitlesTerms<R> get titles => ModulesBroadcastTextTitlesTerms._(_emit);
}

extension type ModulesBroadcastTextColumnsTerms<R>._(_Emit<R> _emit) {
  R get femaleText => _emit(FoxyTextId.modulesBroadcastTextColumnsFemaleText);
  R get language => _emit(FoxyTextId.modulesBroadcastTextColumnsLanguage);
  R get maleText => _emit(FoxyTextId.modulesBroadcastTextColumnsMaleText);
}

extension type ModulesBroadcastTextFieldsTerms<R>._(_Emit<R> _emit) {
  R get delay1 => _emit(FoxyTextId.modulesBroadcastTextFieldsDelay1);
  R get delay2 => _emit(FoxyTextId.modulesBroadcastTextFieldsDelay2);
  R get delay3 => _emit(FoxyTextId.modulesBroadcastTextFieldsDelay3);
  R get emote1 => _emit(FoxyTextId.modulesBroadcastTextFieldsEmote1);
  R get emote2 => _emit(FoxyTextId.modulesBroadcastTextFieldsEmote2);
  R get emote3 => _emit(FoxyTextId.modulesBroadcastTextFieldsEmote3);
  R get emotesId => _emit(FoxyTextId.modulesBroadcastTextFieldsEmotesId);
  R get femaleText => _emit(FoxyTextId.modulesBroadcastTextFieldsFemaleText);
  R get flags => _emit(FoxyTextId.modulesBroadcastTextFieldsFlags);
  R get id => _emit(FoxyTextId.modulesBroadcastTextFieldsId);
  R get languageId => _emit(FoxyTextId.modulesBroadcastTextFieldsLanguageId);
  R get maleText => _emit(FoxyTextId.modulesBroadcastTextFieldsMaleText);
  R get soundEntriesId => _emit(FoxyTextId.modulesBroadcastTextFieldsSoundEntriesId);
  R get verifiedBuild => _emit(FoxyTextId.modulesBroadcastTextFieldsVerifiedBuild);
}

extension type ModulesBroadcastTextTitlesTerms<R>._(_Emit<R> _emit) {
  R get emoticonConfiguration => _emit(FoxyTextId.modulesBroadcastTextTitlesEmoticonConfiguration);
  R get text => _emit(FoxyTextId.modulesBroadcastTextTitlesText);
}

extension type ModulesConditionTerms<R>._(_Emit<R> _emit) {
  ModulesConditionColumnsTerms<R> get columns => ModulesConditionColumnsTerms._(_emit);
  R get creature => _emit(FoxyTextId.modulesConditionCreature);
  ModulesConditionFieldsTerms<R> get fields => ModulesConditionFieldsTerms._(_emit);
  R get firstTarget => _emit(FoxyTextId.modulesConditionFirstTarget);
  R get secondTarget => _emit(FoxyTextId.modulesConditionSecondTarget);
  R get thirdTarget => _emit(FoxyTextId.modulesConditionThirdTarget);
  ModulesConditionTitlesTerms<R> get titles => ModulesConditionTitlesTerms._(_emit);
}

extension type ModulesConditionColumnsTerms<R>._(_Emit<R> _emit) {
  R get annotations => _emit(FoxyTextId.modulesConditionColumnsAnnotations);
  R get condition => _emit(FoxyTextId.modulesConditionColumnsCondition);
  R get conditionValue => _emit(FoxyTextId.modulesConditionColumnsConditionValue);
  R get sourceEntry => _emit(FoxyTextId.modulesConditionColumnsSourceEntry);
  R get sourceType => _emit(FoxyTextId.modulesConditionColumnsSourceType);
}

extension type ModulesConditionFieldsTerms<R>._(_Emit<R> _emit) {
  R get comment => _emit(FoxyTextId.modulesConditionFieldsComment);
  R get conditionMode => _emit(FoxyTextId.modulesConditionFieldsConditionMode);
  R get conditionReferenceId => _emit(FoxyTextId.modulesConditionFieldsConditionReferenceId);
  R get conditionSourceTypeSmartEvent => _emit(FoxyTextId.modulesConditionFieldsConditionSourceTypeSmartEvent);
  R get conditionTarget => _emit(FoxyTextId.modulesConditionFieldsConditionTarget);
  R get conditionType => _emit(FoxyTextId.modulesConditionFieldsConditionType);
  R get creatureId => _emit(FoxyTextId.modulesConditionFieldsCreatureId);
  R get defaultSourceGroup => _emit(FoxyTextId.modulesConditionFieldsDefaultSourceGroup);
  R get defaultSourceId => _emit(FoxyTextId.modulesConditionFieldsDefaultSourceId);
  R get dialogueMenuId => _emit(FoxyTextId.modulesConditionFieldsDialogueMenuId);
  R get effectMask => _emit(FoxyTextId.modulesConditionFieldsEffectMask);
  R get errorTextId => _emit(FoxyTextId.modulesConditionFieldsErrorTextId);
  R get errorType => _emit(FoxyTextId.modulesConditionFieldsErrorType);
  R get gameObject => _emit(FoxyTextId.modulesConditionFieldsGameObject);
  R get generateGuid => _emit(FoxyTextId.modulesConditionFieldsGenerateGuid);
  R get itemId => _emit(FoxyTextId.modulesConditionFieldsItemId);
  R get itemOrReference => _emit(FoxyTextId.modulesConditionFieldsItemOrReference);
  R get logicalGrouping => _emit(FoxyTextId.modulesConditionFieldsLogicalGrouping);
  R get lootTemplates => _emit(FoxyTextId.modulesConditionFieldsLootTemplates);
  R get negativeCondition => _emit(FoxyTextId.modulesConditionFieldsNegativeCondition);
  R get npcTextId => _emit(FoxyTextId.modulesConditionFieldsNpcTextId);
  R get optionId => _emit(FoxyTextId.modulesConditionFieldsOptionId);
  R get questId => _emit(FoxyTextId.modulesConditionFieldsQuestId);
  R get scriptName => _emit(FoxyTextId.modulesConditionFieldsScriptName);
  R get sourceEntry => _emit(FoxyTextId.modulesConditionFieldsSourceEntry);
  R get sourceGroup => _emit(FoxyTextId.modulesConditionFieldsSourceGroup);
  R get sourceId => _emit(FoxyTextId.modulesConditionFieldsSourceId);
  R get sourceMode => _emit(FoxyTextId.modulesConditionFieldsSourceMode);
  R get sourceReferenceId => _emit(FoxyTextId.modulesConditionFieldsSourceReferenceId);
  R get sourceType => _emit(FoxyTextId.modulesConditionFieldsSourceType);
  R get spellId => _emit(FoxyTextId.modulesConditionFieldsSpellId);
  R get value => _emit(FoxyTextId.modulesConditionFieldsValue);
  R get vendorCreatureId => _emit(FoxyTextId.modulesConditionFieldsVendorCreatureId);
}

extension type ModulesConditionTitlesTerms<R>._(_Emit<R> _emit) {
  R get conditionalInformation => _emit(FoxyTextId.modulesConditionTitlesConditionalInformation);
  R get errorsAndScripts => _emit(FoxyTextId.modulesConditionTitlesErrorsAndScripts);
}

extension type ModulesCreatureTerms<R>._(_Emit<R> _emit) {
  ModulesCreatureColumnsTerms<R> get columns => ModulesCreatureColumnsTerms._(_emit);
  R get disabledTabTooltips => _emit(FoxyTextId.modulesCreatureDisabledTabTooltips);
  R get dismissingFormations => _emit(FoxyTextId.modulesCreatureDismissingFormations);
  R get exampleOverwrite => _emit(FoxyTextId.modulesCreatureExampleOverwrite);
  R failed({required String action, required FoxyMessage reason}) => _emit(FoxyTextId.modulesCreatureFailed, [action, reason]);
  ModulesCreatureFieldsTerms<R> get fields => ModulesCreatureFieldsTerms._(_emit);
  R get reload => _emit(FoxyTextId.modulesCreatureReload);
  R removeDescription(String leaderGuid) => _emit(FoxyTextId.modulesCreatureRemoveDescription, [leaderGuid]);
  R removeFromFormationDescription(String memberGuid) => _emit(FoxyTextId.modulesCreatureRemoveFromFormationDescription, [memberGuid]);
  R get removeMember => _emit(FoxyTextId.modulesCreatureRemoveMember);
  R get respawnAndMovement => _emit(FoxyTextId.modulesCreatureRespawnAndMovement);
  R succeeded(String action) => _emit(FoxyTextId.modulesCreatureSucceeded, [action]);
  R template(String id) => _emit(FoxyTextId.modulesCreatureTemplate, [id]);
  ModulesCreatureTitlesTerms<R> get titles => ModulesCreatureTitlesTerms._(_emit);
}

extension type ModulesCreatureColumnsTerms<R>._(_Emit<R> _emit) {
  R get angle => _emit(FoxyTextId.modulesCreatureColumnsAngle);
  R get area => _emit(FoxyTextId.modulesCreatureColumnsArea);
  R get coordinatesXYZ => _emit(FoxyTextId.modulesCreatureColumnsCoordinatesXYZ);
  R get firstTurnPoint => _emit(FoxyTextId.modulesCreatureColumnsFirstTurnPoint);
  R get followDistance => _emit(FoxyTextId.modulesCreatureColumnsFollowDistance);
  R get lineUp => _emit(FoxyTextId.modulesCreatureColumnsLineUp);
  R get map => _emit(FoxyTextId.modulesCreatureColumnsMap);
  R get refreshTimeSecs => _emit(FoxyTextId.modulesCreatureColumnsRefreshTimeSecs);
  R get secondTurnPoint => _emit(FoxyTextId.modulesCreatureColumnsSecondTurnPoint);
  R get subregion => _emit(FoxyTextId.modulesCreatureColumnsSubregion);
  R get templateName => _emit(FoxyTextId.modulesCreatureColumnsTemplateName);
}

extension type ModulesCreatureFieldsTerms<R>._(_Emit<R> _emit) {
  R get angle => _emit(FoxyTextId.modulesCreatureFieldsAngle);
  R get areaId => _emit(FoxyTextId.modulesCreatureFieldsAreaId);
  R get auras => _emit(FoxyTextId.modulesCreatureFieldsAuras);
  R get bytes1 => _emit(FoxyTextId.modulesCreatureFieldsBytes1);
  R get bytes2 => _emit(FoxyTextId.modulesCreatureFieldsBytes2);
  R get chase => _emit(FoxyTextId.modulesCreatureFieldsChase);
  R get createObject => _emit(FoxyTextId.modulesCreatureFieldsCreateObject);
  R get curHealth => _emit(FoxyTextId.modulesCreatureFieldsCurHealth);
  R get curMana => _emit(FoxyTextId.modulesCreatureFieldsCurMana);
  R get currentWaypoint => _emit(FoxyTextId.modulesCreatureFieldsCurrentWaypoint);
  R get dist => _emit(FoxyTextId.modulesCreatureFieldsDist);
  R get dynamicFlags => _emit(FoxyTextId.modulesCreatureFieldsDynamicFlags);
  R get emote => _emit(FoxyTextId.modulesCreatureFieldsEmote);
  R get equipmentId => _emit(FoxyTextId.modulesCreatureFieldsEquipmentId);
  R get flight => _emit(FoxyTextId.modulesCreatureFieldsFlight);
  R get ground => _emit(FoxyTextId.modulesCreatureFieldsGround);
  R get groupAI => _emit(FoxyTextId.modulesCreatureFieldsGroupAI);
  R get id => _emit(FoxyTextId.modulesCreatureFieldsId);
  R get interactionPauseTimer => _emit(FoxyTextId.modulesCreatureFieldsInteractionPauseTimer);
  R get leaderGuid => _emit(FoxyTextId.modulesCreatureFieldsLeaderGuid);
  R get mapId => _emit(FoxyTextId.modulesCreatureFieldsMapId);
  R get memberGuid => _emit(FoxyTextId.modulesCreatureFieldsMemberGuid);
  R get mount => _emit(FoxyTextId.modulesCreatureFieldsMount);
  R get movementType => _emit(FoxyTextId.modulesCreatureFieldsMovementType);
  R get npcFlag => _emit(FoxyTextId.modulesCreatureFieldsNpcFlag);
  R get orientation => _emit(FoxyTextId.modulesCreatureFieldsOrientation);
  R get pathId => _emit(FoxyTextId.modulesCreatureFieldsPathId);
  R get phaseMask => _emit(FoxyTextId.modulesCreatureFieldsPhaseMask);
  R get point1 => _emit(FoxyTextId.modulesCreatureFieldsPoint1);
  R get point2 => _emit(FoxyTextId.modulesCreatureFieldsPoint2);
  R get positionX => _emit(FoxyTextId.modulesCreatureFieldsPositionX);
  R get positionY => _emit(FoxyTextId.modulesCreatureFieldsPositionY);
  R get positionZ => _emit(FoxyTextId.modulesCreatureFieldsPositionZ);
  R get random => _emit(FoxyTextId.modulesCreatureFieldsRandom);
  R get rooted => _emit(FoxyTextId.modulesCreatureFieldsRooted);
  R get scriptName => _emit(FoxyTextId.modulesCreatureFieldsScriptName);
  R get spawnComment => _emit(FoxyTextId.modulesCreatureFieldsSpawnComment);
  R get spawnMask => _emit(FoxyTextId.modulesCreatureFieldsSpawnMask);
  R get spawnTimeSecs => _emit(FoxyTextId.modulesCreatureFieldsSpawnTimeSecs);
  R get swim => _emit(FoxyTextId.modulesCreatureFieldsSwim);
  R get unitFlags => _emit(FoxyTextId.modulesCreatureFieldsUnitFlags);
  R get visibilityDistanceType => _emit(FoxyTextId.modulesCreatureFieldsVisibilityDistanceType);
  R get wanderDistance => _emit(FoxyTextId.modulesCreatureFieldsWanderDistance);
  R get zoneId => _emit(FoxyTextId.modulesCreatureFieldsZoneId);
}

extension type ModulesCreatureTitlesTerms<R>._(_Emit<R> _emit) {
  R get addCreatureFormation => _emit(FoxyTextId.modulesCreatureTitlesAddCreatureFormation);
  R get addCreatureSpawn => _emit(FoxyTextId.modulesCreatureTitlesAddCreatureSpawn);
  R get editCreatureFormation => _emit(FoxyTextId.modulesCreatureTitlesEditCreatureFormation);
  R get editCreatureSpawn => _emit(FoxyTextId.modulesCreatureTitlesEditCreatureSpawn);
  R get exampleOverwrite => _emit(FoxyTextId.modulesCreatureTitlesExampleOverwrite);
  R get overwriteData => _emit(FoxyTextId.modulesCreatureTitlesOverwriteData);
  R get respawnAndMovement => _emit(FoxyTextId.modulesCreatureTitlesRespawnAndMovement);
}

extension type ModulesCreatureTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesCreatureTemplateColumnsTerms<R> get columns => ModulesCreatureTemplateColumnsTerms._(_emit);
  R get disabledTabTooltipLoot => _emit(FoxyTextId.modulesCreatureTemplateDisabledTabTooltipLoot);
  R get disabledTabTooltipPickpocketLoot => _emit(FoxyTextId.modulesCreatureTemplateDisabledTabTooltipPickpocketLoot);
  R get disabledTabTooltipSkinningLoot => _emit(FoxyTextId.modulesCreatureTemplateDisabledTabTooltipSkinningLoot);
  R get disabledTabTooltips => _emit(FoxyTextId.modulesCreatureTemplateDisabledTabTooltips);
  ModulesCreatureTemplateFieldsTerms<R> get fields => ModulesCreatureTemplateFieldsTerms._(_emit);
  R get no => _emit(FoxyTextId.modulesCreatureTemplateNo);
  R quoteDropTemplate(String reference) => _emit(FoxyTextId.modulesCreatureTemplateQuoteDropTemplate, [reference]);
  R get textAndPresentation => _emit(FoxyTextId.modulesCreatureTemplateTextAndPresentation);
  ModulesCreatureTemplateTitlesTerms<R> get titles => ModulesCreatureTemplateTitlesTerms._(_emit);
  R unknown(String school) => _emit(FoxyTextId.modulesCreatureTemplateUnknown, [school]);
  R get unlimited => _emit(FoxyTextId.modulesCreatureTemplateUnlimited);
  R get yes => _emit(FoxyTextId.modulesCreatureTemplateYes);
}

extension type ModulesCreatureTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get build => _emit(FoxyTextId.modulesCreatureTemplateColumnsBuild);
  R get chance => _emit(FoxyTextId.modulesCreatureTemplateColumnsChance);
  R get chatType => _emit(FoxyTextId.modulesCreatureTemplateColumnsChatType);
  R get comment => _emit(FoxyTextId.modulesCreatureTemplateColumnsComment);
  R get count => _emit(FoxyTextId.modulesCreatureTemplateColumnsCount);
  R get extendedCostId => _emit(FoxyTextId.modulesCreatureTemplateColumnsExtendedCostId);
  R get group => _emit(FoxyTextId.modulesCreatureTemplateColumnsGroup);
  R get groupId => _emit(FoxyTextId.modulesCreatureTemplateColumnsGroupId);
  R get inventoryCeiling => _emit(FoxyTextId.modulesCreatureTemplateColumnsInventoryCeiling);
  R get itemId => _emit(FoxyTextId.modulesCreatureTemplateColumnsItemId);
  R get itemName => _emit(FoxyTextId.modulesCreatureTemplateColumnsItemName);
  R get itemOrList => _emit(FoxyTextId.modulesCreatureTemplateColumnsItemOrList);
  R get labelIndex => _emit(FoxyTextId.modulesCreatureTemplateColumnsLabelIndex);
  R get lineText => _emit(FoxyTextId.modulesCreatureTemplateColumnsLineText);
  R get longRangeWeapons => _emit(FoxyTextId.modulesCreatureTemplateColumnsLongRangeWeapons);
  R get magicName => _emit(FoxyTextId.modulesCreatureTemplateColumnsMagicName);
  R get masterWeapon => _emit(FoxyTextId.modulesCreatureTemplateColumnsMasterWeapon);
  R get maxLevel => _emit(FoxyTextId.modulesCreatureTemplateColumnsMaxLevel);
  R get minLevel => _emit(FoxyTextId.modulesCreatureTemplateColumnsMinLevel);
  R get modelName => _emit(FoxyTextId.modulesCreatureTemplateColumnsModelName);
  R get quest => _emit(FoxyTextId.modulesCreatureTemplateColumnsQuest);
  R get resistance => _emit(FoxyTextId.modulesCreatureTemplateColumnsResistance);
  R get scale => _emit(FoxyTextId.modulesCreatureTemplateColumnsScale);
  R get school => _emit(FoxyTextId.modulesCreatureTemplateColumnsSchool);
  R get secondHandWeapons => _emit(FoxyTextId.modulesCreatureTemplateColumnsSecondHandWeapons);
  R get showId => _emit(FoxyTextId.modulesCreatureTemplateColumnsShowId);
  R get sortingCommodities => _emit(FoxyTextId.modulesCreatureTemplateColumnsSortingCommodities);
  R get title => _emit(FoxyTextId.modulesCreatureTemplateColumnsTitle);
  R get value => _emit(FoxyTextId.modulesCreatureTemplateColumnsValue);
  R get weight => _emit(FoxyTextId.modulesCreatureTemplateColumnsWeight);
}

extension type ModulesCreatureTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get addonCreatureId => _emit(FoxyTextId.modulesCreatureTemplateFieldsAddonCreatureId);
  R get aiName => _emit(FoxyTextId.modulesCreatureTemplateFieldsAiName);
  R get armorModifier => _emit(FoxyTextId.modulesCreatureTemplateFieldsArmorModifier);
  R get auras => _emit(FoxyTextId.modulesCreatureTemplateFieldsAuras);
  R get baseAttackTime => _emit(FoxyTextId.modulesCreatureTemplateFieldsBaseAttackTime);
  R get baseVariance => _emit(FoxyTextId.modulesCreatureTemplateFieldsBaseVariance);
  R get broadcastTextId => _emit(FoxyTextId.modulesCreatureTemplateFieldsBroadcastTextId);
  R get bytes1 => _emit(FoxyTextId.modulesCreatureTemplateFieldsBytes1);
  R get bytes2 => _emit(FoxyTextId.modulesCreatureTemplateFieldsBytes2);
  R get chance => _emit(FoxyTextId.modulesCreatureTemplateFieldsChance);
  R get chase => _emit(FoxyTextId.modulesCreatureTemplateFieldsChase);
  R get clientBuild => _emit(FoxyTextId.modulesCreatureTemplateFieldsClientBuild);
  R get comment => _emit(FoxyTextId.modulesCreatureTemplateFieldsComment);
  R get creatureDisplayID => _emit(FoxyTextId.modulesCreatureTemplateFieldsCreatureDisplayID);
  R get creatureEntry => _emit(FoxyTextId.modulesCreatureTemplateFieldsCreatureEntry);
  R get creatureId => _emit(FoxyTextId.modulesCreatureTemplateFieldsCreatureId);
  R get creatureImmunitiesId => _emit(FoxyTextId.modulesCreatureTemplateFieldsCreatureImmunitiesId);
  R get creatureType => _emit(FoxyTextId.modulesCreatureTemplateFieldsCreatureType);
  R get damageModifier => _emit(FoxyTextId.modulesCreatureTemplateFieldsDamageModifier);
  R get damageSchool => _emit(FoxyTextId.modulesCreatureTemplateFieldsDamageSchool);
  R get detectionRange => _emit(FoxyTextId.modulesCreatureTemplateFieldsDetectionRange);
  R get difficultyEntry1 => _emit(FoxyTextId.modulesCreatureTemplateFieldsDifficultyEntry1);
  R get difficultyEntry2 => _emit(FoxyTextId.modulesCreatureTemplateFieldsDifficultyEntry2);
  R get difficultyEntry3 => _emit(FoxyTextId.modulesCreatureTemplateFieldsDifficultyEntry3);
  R get displayScale => _emit(FoxyTextId.modulesCreatureTemplateFieldsDisplayScale);
  R get duration => _emit(FoxyTextId.modulesCreatureTemplateFieldsDuration);
  R get dynamicFlags => _emit(FoxyTextId.modulesCreatureTemplateFieldsDynamicFlags);
  R get emote => _emit(FoxyTextId.modulesCreatureTemplateFieldsEmote);
  R get entry => _emit(FoxyTextId.modulesCreatureTemplateFieldsEntry);
  R get exp => _emit(FoxyTextId.modulesCreatureTemplateFieldsExp);
  R get experienceModifier => _emit(FoxyTextId.modulesCreatureTemplateFieldsExperienceModifier);
  R get extendedCost => _emit(FoxyTextId.modulesCreatureTemplateFieldsExtendedCost);
  R get faction => _emit(FoxyTextId.modulesCreatureTemplateFieldsFaction);
  R get family => _emit(FoxyTextId.modulesCreatureTemplateFieldsFamily);
  R get flagsExtra => _emit(FoxyTextId.modulesCreatureTemplateFieldsFlagsExtra);
  R get flight => _emit(FoxyTextId.modulesCreatureTemplateFieldsFlight);
  R get gossipMenuId => _emit(FoxyTextId.modulesCreatureTemplateFieldsGossipMenuId);
  R get ground => _emit(FoxyTextId.modulesCreatureTemplateFieldsGround);
  R get groupId => _emit(FoxyTextId.modulesCreatureTemplateFieldsGroupId);
  R get healthModifier => _emit(FoxyTextId.modulesCreatureTemplateFieldsHealthModifier);
  R get hoverHeight => _emit(FoxyTextId.modulesCreatureTemplateFieldsHoverHeight);
  R get iconName => _emit(FoxyTextId.modulesCreatureTemplateFieldsIconName);
  R get id => _emit(FoxyTextId.modulesCreatureTemplateFieldsId);
  R get idx => _emit(FoxyTextId.modulesCreatureTemplateFieldsIdx);
  R get incrtime => _emit(FoxyTextId.modulesCreatureTemplateFieldsIncrtime);
  R get interactionPauseTimer => _emit(FoxyTextId.modulesCreatureTemplateFieldsInteractionPauseTimer);
  R get isTeamAward1 => _emit(FoxyTextId.modulesCreatureTemplateFieldsIsTeamAward1);
  R get isTeamAward2 => _emit(FoxyTextId.modulesCreatureTemplateFieldsIsTeamAward2);
  R get item => _emit(FoxyTextId.modulesCreatureTemplateFieldsItem);
  R get itemID1 => _emit(FoxyTextId.modulesCreatureTemplateFieldsItemID1);
  R get itemID2 => _emit(FoxyTextId.modulesCreatureTemplateFieldsItemID2);
  R get itemID3 => _emit(FoxyTextId.modulesCreatureTemplateFieldsItemID3);
  R get itemId => _emit(FoxyTextId.modulesCreatureTemplateFieldsItemId);
  R get killCredit1 => _emit(FoxyTextId.modulesCreatureTemplateFieldsKillCredit1);
  R get killCredit2 => _emit(FoxyTextId.modulesCreatureTemplateFieldsKillCredit2);
  R get labelIndex => _emit(FoxyTextId.modulesCreatureTemplateFieldsLabelIndex);
  R get language => _emit(FoxyTextId.modulesCreatureTemplateFieldsLanguage);
  R get lootId => _emit(FoxyTextId.modulesCreatureTemplateFieldsLootId);
  R get lootItemId => _emit(FoxyTextId.modulesCreatureTemplateFieldsLootItemId);
  R get lootMode => _emit(FoxyTextId.modulesCreatureTemplateFieldsLootMode);
  R get manaModifier => _emit(FoxyTextId.modulesCreatureTemplateFieldsManaModifier);
  R get maxCount => _emit(FoxyTextId.modulesCreatureTemplateFieldsMaxCount);
  R get maxGold => _emit(FoxyTextId.modulesCreatureTemplateFieldsMaxGold);
  R get maxLevel => _emit(FoxyTextId.modulesCreatureTemplateFieldsMaxLevel);
  R get maxStanding1 => _emit(FoxyTextId.modulesCreatureTemplateFieldsMaxStanding1);
  R get maxStanding2 => _emit(FoxyTextId.modulesCreatureTemplateFieldsMaxStanding2);
  R get maxStock => _emit(FoxyTextId.modulesCreatureTemplateFieldsMaxStock);
  R get minCount => _emit(FoxyTextId.modulesCreatureTemplateFieldsMinCount);
  R get minGold => _emit(FoxyTextId.modulesCreatureTemplateFieldsMinGold);
  R get minLevel => _emit(FoxyTextId.modulesCreatureTemplateFieldsMinLevel);
  R get mount => _emit(FoxyTextId.modulesCreatureTemplateFieldsMount);
  R get movementId => _emit(FoxyTextId.modulesCreatureTemplateFieldsMovementId);
  R get movementType => _emit(FoxyTextId.modulesCreatureTemplateFieldsMovementType);
  R get name => _emit(FoxyTextId.modulesCreatureTemplateFieldsName);
  R get npcFlag => _emit(FoxyTextId.modulesCreatureTemplateFieldsNpcFlag);
  R get pathId => _emit(FoxyTextId.modulesCreatureTemplateFieldsPathId);
  R get petSpellDataId => _emit(FoxyTextId.modulesCreatureTemplateFieldsPetSpellDataId);
  R get pickpocketLoot => _emit(FoxyTextId.modulesCreatureTemplateFieldsPickpocketLoot);
  R get probability => _emit(FoxyTextId.modulesCreatureTemplateFieldsProbability);
  R get questRequired => _emit(FoxyTextId.modulesCreatureTemplateFieldsQuestRequired);
  R get racialLeader => _emit(FoxyTextId.modulesCreatureTemplateFieldsRacialLeader);
  R get random => _emit(FoxyTextId.modulesCreatureTemplateFieldsRandom);
  R get rangeAttackTime => _emit(FoxyTextId.modulesCreatureTemplateFieldsRangeAttackTime);
  R get rangeVariance => _emit(FoxyTextId.modulesCreatureTemplateFieldsRangeVariance);
  R get rank => _emit(FoxyTextId.modulesCreatureTemplateFieldsRank);
  R get reference => _emit(FoxyTextId.modulesCreatureTemplateFieldsReference);
  R get referencedCreatureEntry => _emit(FoxyTextId.modulesCreatureTemplateFieldsReferencedCreatureEntry);
  R get regenHealth => _emit(FoxyTextId.modulesCreatureTemplateFieldsRegenHealth);
  R get resistance => _emit(FoxyTextId.modulesCreatureTemplateFieldsResistance);
  R get rewOnKillRepFaction1 => _emit(FoxyTextId.modulesCreatureTemplateFieldsRewOnKillRepFaction1);
  R get rewOnKillRepFaction2 => _emit(FoxyTextId.modulesCreatureTemplateFieldsRewOnKillRepFaction2);
  R get rewOnKillRepValue1 => _emit(FoxyTextId.modulesCreatureTemplateFieldsRewOnKillRepValue1);
  R get rewOnKillRepValue2 => _emit(FoxyTextId.modulesCreatureTemplateFieldsRewOnKillRepValue2);
  R get rooted => _emit(FoxyTextId.modulesCreatureTemplateFieldsRooted);
  R get school => _emit(FoxyTextId.modulesCreatureTemplateFieldsSchool);
  R get scriptName => _emit(FoxyTextId.modulesCreatureTemplateFieldsScriptName);
  R get skinLoot => _emit(FoxyTextId.modulesCreatureTemplateFieldsSkinLoot);
  R get slot => _emit(FoxyTextId.modulesCreatureTemplateFieldsSlot);
  R get sound => _emit(FoxyTextId.modulesCreatureTemplateFieldsSound);
  R get speedFlight => _emit(FoxyTextId.modulesCreatureTemplateFieldsSpeedFlight);
  R get speedRun => _emit(FoxyTextId.modulesCreatureTemplateFieldsSpeedRun);
  R get speedSwim => _emit(FoxyTextId.modulesCreatureTemplateFieldsSpeedSwim);
  R get speedWalk => _emit(FoxyTextId.modulesCreatureTemplateFieldsSpeedWalk);
  R get spell => _emit(FoxyTextId.modulesCreatureTemplateFieldsSpell);
  R get subName => _emit(FoxyTextId.modulesCreatureTemplateFieldsSubName);
  R get swim => _emit(FoxyTextId.modulesCreatureTemplateFieldsSwim);
  R get teamDependent => _emit(FoxyTextId.modulesCreatureTemplateFieldsTeamDependent);
  R get templateEntry => _emit(FoxyTextId.modulesCreatureTemplateFieldsTemplateEntry);
  R get text => _emit(FoxyTextId.modulesCreatureTemplateFieldsText);
  R get textGroupId => _emit(FoxyTextId.modulesCreatureTemplateFieldsTextGroupId);
  R get textProbability => _emit(FoxyTextId.modulesCreatureTemplateFieldsTextProbability);
  R get textRange => _emit(FoxyTextId.modulesCreatureTemplateFieldsTextRange);
  R get trainerId => _emit(FoxyTextId.modulesCreatureTemplateFieldsTrainerId);
  R get type => _emit(FoxyTextId.modulesCreatureTemplateFieldsType);
  R get typeFlags => _emit(FoxyTextId.modulesCreatureTemplateFieldsTypeFlags);
  R get unitClass => _emit(FoxyTextId.modulesCreatureTemplateFieldsUnitClass);
  R get unitFlags => _emit(FoxyTextId.modulesCreatureTemplateFieldsUnitFlags);
  R get unitFlags2 => _emit(FoxyTextId.modulesCreatureTemplateFieldsUnitFlags2);
  R get vehicleId => _emit(FoxyTextId.modulesCreatureTemplateFieldsVehicleId);
  R get vendorItemOrList => _emit(FoxyTextId.modulesCreatureTemplateFieldsVendorItemOrList);
  R get verifiedBuild => _emit(FoxyTextId.modulesCreatureTemplateFieldsVerifiedBuild);
  R get visibilityDistanceType => _emit(FoxyTextId.modulesCreatureTemplateFieldsVisibilityDistanceType);
}

extension type ModulesCreatureTemplateTitlesTerms<R>._(_Emit<R> _emit) {
  R get addCreatureSpell => _emit(FoxyTextId.modulesCreatureTemplateTitlesAddCreatureSpell);
  R get addCreatureText => _emit(FoxyTextId.modulesCreatureTemplateTitlesAddCreatureText);
  R get addDrop => _emit(FoxyTextId.modulesCreatureTemplateTitlesAddDrop);
  R get addResistance => _emit(FoxyTextId.modulesCreatureTemplateTitlesAddResistance);
  R get combatProperties => _emit(FoxyTextId.modulesCreatureTemplateTitlesCombatProperties);
  R get defaultTrainerBinding => _emit(FoxyTextId.modulesCreatureTemplateTitlesDefaultTrainerBinding);
  R get difficultyAndScripts => _emit(FoxyTextId.modulesCreatureTemplateTitlesDifficultyAndScripts);
  R get drop => _emit(FoxyTextId.modulesCreatureTemplateTitlesDrop);
  R get editCommodities => _emit(FoxyTextId.modulesCreatureTemplateTitlesEditCommodities);
  R get editCreatureSpell => _emit(FoxyTextId.modulesCreatureTemplateTitlesEditCreatureSpell);
  R get editCreatureText => _emit(FoxyTextId.modulesCreatureTemplateTitlesEditCreatureText);
  R get editDeviceTemplate => _emit(FoxyTextId.modulesCreatureTemplateTitlesEditDeviceTemplate);
  R get editFall => _emit(FoxyTextId.modulesCreatureTemplateTitlesEditFall);
  R get editResistance => _emit(FoxyTextId.modulesCreatureTemplateTitlesEditResistance);
  R get editSkinModel => _emit(FoxyTextId.modulesCreatureTemplateTitlesEditSkinModel);
  R get editTaskItems => _emit(FoxyTextId.modulesCreatureTemplateTitlesEditTaskItems);
  R get flagsAndImmunities => _emit(FoxyTextId.modulesCreatureTemplateTitlesFlagsAndImmunities);
  R get killReputation => _emit(FoxyTextId.modulesCreatureTemplateTitlesKillReputation);
  R get moveProperties => _emit(FoxyTextId.modulesCreatureTemplateTitlesMoveProperties);
  R get movement => _emit(FoxyTextId.modulesCreatureTemplateTitlesMovement);
  R get newAppearanceModel => _emit(FoxyTextId.modulesCreatureTemplateTitlesNewAppearanceModel);
  R get newCommodities => _emit(FoxyTextId.modulesCreatureTemplateTitlesNewCommodities);
  R get newDeviceTemplate => _emit(FoxyTextId.modulesCreatureTemplateTitlesNewDeviceTemplate);
  R get newTaskItems => _emit(FoxyTextId.modulesCreatureTemplateTitlesNewTaskItems);
  R get overwriteData => _emit(FoxyTextId.modulesCreatureTemplateTitlesOverwriteData);
  R get serviceendExtraMarker => _emit(FoxyTextId.modulesCreatureTemplateTitlesServiceendExtraMarker);
  R get typeAndFaction => _emit(FoxyTextId.modulesCreatureTemplateTitlesTypeAndFaction);
}

extension type ModulesCreatureTextTerms<R>._(_Emit<R> _emit) {
  ModulesCreatureTextColumnsTerms<R> get columns => ModulesCreatureTextColumnsTerms._(_emit);
  ModulesCreatureTextFieldsTerms<R> get fields => ModulesCreatureTextFieldsTerms._(_emit);
  ModulesCreatureTextTitlesTerms<R> get titles => ModulesCreatureTextTitlesTerms._(_emit);
}

extension type ModulesCreatureTextColumnsTerms<R>._(_Emit<R> _emit) {
  R get biologicalId => _emit(FoxyTextId.modulesCreatureTextColumnsBiologicalId);
  R get biologicalName => _emit(FoxyTextId.modulesCreatureTextColumnsBiologicalName);
  R get chatType => _emit(FoxyTextId.modulesCreatureTextColumnsChatType);
  R get comment => _emit(FoxyTextId.modulesCreatureTextColumnsComment);
  R get groupId => _emit(FoxyTextId.modulesCreatureTextColumnsGroupId);
  R get lineText => _emit(FoxyTextId.modulesCreatureTextColumnsLineText);
}

extension type ModulesCreatureTextFieldsTerms<R>._(_Emit<R> _emit) {
  R get broadcastTextId => _emit(FoxyTextId.modulesCreatureTextFieldsBroadcastTextId);
  R get comment => _emit(FoxyTextId.modulesCreatureTextFieldsComment);
  R get creatureId => _emit(FoxyTextId.modulesCreatureTextFieldsCreatureId);
  R get duration => _emit(FoxyTextId.modulesCreatureTextFieldsDuration);
  R get emote => _emit(FoxyTextId.modulesCreatureTextFieldsEmote);
  R get groupId => _emit(FoxyTextId.modulesCreatureTextFieldsGroupId);
  R get language => _emit(FoxyTextId.modulesCreatureTextFieldsLanguage);
  R get probability => _emit(FoxyTextId.modulesCreatureTextFieldsProbability);
  R get sound => _emit(FoxyTextId.modulesCreatureTextFieldsSound);
  R get text => _emit(FoxyTextId.modulesCreatureTextFieldsText);
  R get textRange => _emit(FoxyTextId.modulesCreatureTextFieldsTextRange);
  R get type => _emit(FoxyTextId.modulesCreatureTextFieldsType);
}

extension type ModulesCreatureTextTitlesTerms<R>._(_Emit<R> _emit) {
  R get textAndPresentation => _emit(FoxyTextId.modulesCreatureTextTitlesTextAndPresentation);
}

extension type ModulesCurrencyTypeTerms<R>._(_Emit<R> _emit) {
  ModulesCurrencyTypeColumnsTerms<R> get columns => ModulesCurrencyTypeColumnsTerms._(_emit);
  ModulesCurrencyTypeFieldsTerms<R> get fields => ModulesCurrencyTypeFieldsTerms._(_emit);
}

extension type ModulesCurrencyTypeColumnsTerms<R>._(_Emit<R> _emit) {
  R get bitIndex => _emit(FoxyTextId.modulesCurrencyTypeColumnsBitIndex);
  R get category => _emit(FoxyTextId.modulesCurrencyTypeColumnsCategory);
}

extension type ModulesCurrencyTypeFieldsTerms<R>._(_Emit<R> _emit) {
  R get bitIndex => _emit(FoxyTextId.modulesCurrencyTypeFieldsBitIndex);
  R get categoryID => _emit(FoxyTextId.modulesCurrencyTypeFieldsCategoryID);
  R get id => _emit(FoxyTextId.modulesCurrencyTypeFieldsId);
  R get itemID => _emit(FoxyTextId.modulesCurrencyTypeFieldsItemID);
}

extension type ModulesDbcFactionTerms<R>._(_Emit<R> _emit) {
  ModulesDbcFactionColumnsTerms<R> get columns => ModulesDbcFactionColumnsTerms._(_emit);
  ModulesDbcFactionFieldsTerms<R> get fields => ModulesDbcFactionFieldsTerms._(_emit);
  ModulesDbcFactionTitlesTerms<R> get titles => ModulesDbcFactionTitlesTerms._(_emit);
}

extension type ModulesDbcFactionColumnsTerms<R>._(_Emit<R> _emit) {
  R get flags => _emit(FoxyTextId.modulesDbcFactionColumnsFlags);
  R get friendshipGroup => _emit(FoxyTextId.modulesDbcFactionColumnsFriendshipGroup);
  R get group => _emit(FoxyTextId.modulesDbcFactionColumnsGroup);
  R get groupName => _emit(FoxyTextId.modulesDbcFactionColumnsGroupName);
  R get hostileGroup => _emit(FoxyTextId.modulesDbcFactionColumnsHostileGroup);
  R get templateNumbering => _emit(FoxyTextId.modulesDbcFactionColumnsTemplateNumbering);
}

extension type ModulesDbcFactionFieldsTerms<R>._(_Emit<R> _emit) {
  R get classMask0 => _emit(FoxyTextId.modulesDbcFactionFieldsClassMask0);
  R get classMask1 => _emit(FoxyTextId.modulesDbcFactionFieldsClassMask1);
  R get classMask2 => _emit(FoxyTextId.modulesDbcFactionFieldsClassMask2);
  R get classMask3 => _emit(FoxyTextId.modulesDbcFactionFieldsClassMask3);
  R get descriptionLangZhCN => _emit(FoxyTextId.modulesDbcFactionFieldsDescriptionLangZhCN);
  R get id => _emit(FoxyTextId.modulesDbcFactionFieldsId);
  R get nameLangZhCN => _emit(FoxyTextId.modulesDbcFactionFieldsNameLangZhCN);
  R get parentFactionCap0 => _emit(FoxyTextId.modulesDbcFactionFieldsParentFactionCap0);
  R get parentFactionCap1 => _emit(FoxyTextId.modulesDbcFactionFieldsParentFactionCap1);
  R get parentFactionId => _emit(FoxyTextId.modulesDbcFactionFieldsParentFactionId);
  R get parentFactionMod0 => _emit(FoxyTextId.modulesDbcFactionFieldsParentFactionMod0);
  R get parentFactionMod1 => _emit(FoxyTextId.modulesDbcFactionFieldsParentFactionMod1);
  R get raceMask0 => _emit(FoxyTextId.modulesDbcFactionFieldsRaceMask0);
  R get raceMask1 => _emit(FoxyTextId.modulesDbcFactionFieldsRaceMask1);
  R get raceMask2 => _emit(FoxyTextId.modulesDbcFactionFieldsRaceMask2);
  R get raceMask3 => _emit(FoxyTextId.modulesDbcFactionFieldsRaceMask3);
  R get reputationIndex => _emit(FoxyTextId.modulesDbcFactionFieldsReputationIndex);
  R get value0 => _emit(FoxyTextId.modulesDbcFactionFieldsValue0);
  R get value02 => _emit(FoxyTextId.modulesDbcFactionFieldsValue02);
  R get value1 => _emit(FoxyTextId.modulesDbcFactionFieldsValue1);
  R get value12 => _emit(FoxyTextId.modulesDbcFactionFieldsValue12);
  R get value2 => _emit(FoxyTextId.modulesDbcFactionFieldsValue2);
  R get value22 => _emit(FoxyTextId.modulesDbcFactionFieldsValue22);
  R get value3 => _emit(FoxyTextId.modulesDbcFactionFieldsValue3);
  R get value32 => _emit(FoxyTextId.modulesDbcFactionFieldsValue32);
}

extension type ModulesDbcFactionTitlesTerms<R>._(_Emit<R> _emit) {
  R get factionDescriptionTranslations => _emit(FoxyTextId.modulesDbcFactionTitlesFactionDescriptionTranslations);
  R get fatherCamping => _emit(FoxyTextId.modulesDbcFactionTitlesFatherCamping);
  R get initialRevealConfiguration => _emit(FoxyTextId.modulesDbcFactionTitlesInitialRevealConfiguration);
  R get localizeCampNames => _emit(FoxyTextId.modulesDbcFactionTitlesLocalizeCampNames);
}

extension type ModulesDbcFactionTemplateTerms<R>._(_Emit<R> _emit) {
  R array(String faction) => _emit(FoxyTextId.modulesDbcFactionTemplateArray, [faction]);
  ModulesDbcFactionTemplateColumnsTerms<R> get columns => ModulesDbcFactionTemplateColumnsTerms._(_emit);
  ModulesDbcFactionTemplateFieldsTerms<R> get fields => ModulesDbcFactionTemplateFieldsTerms._(_emit);
  ModulesDbcFactionTemplateTitlesTerms<R> get titles => ModulesDbcFactionTemplateTitlesTerms._(_emit);
}

extension type ModulesDbcFactionTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get friendshipGroup => _emit(FoxyTextId.modulesDbcFactionTemplateColumnsFriendshipGroup);
  R get groupName => _emit(FoxyTextId.modulesDbcFactionTemplateColumnsGroupName);
  R get hostileGroup => _emit(FoxyTextId.modulesDbcFactionTemplateColumnsHostileGroup);
  R get organisation => _emit(FoxyTextId.modulesDbcFactionTemplateColumnsOrganisation);
}

extension type ModulesDbcFactionTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get enemies0 => _emit(FoxyTextId.modulesDbcFactionTemplateFieldsEnemies0);
  R get enemies1 => _emit(FoxyTextId.modulesDbcFactionTemplateFieldsEnemies1);
  R get enemies2 => _emit(FoxyTextId.modulesDbcFactionTemplateFieldsEnemies2);
  R get enemies3 => _emit(FoxyTextId.modulesDbcFactionTemplateFieldsEnemies3);
  R get enemyGroup => _emit(FoxyTextId.modulesDbcFactionTemplateFieldsEnemyGroup);
  R get faction => _emit(FoxyTextId.modulesDbcFactionTemplateFieldsFaction);
  R get factionGroup => _emit(FoxyTextId.modulesDbcFactionTemplateFieldsFactionGroup);
  R get flags => _emit(FoxyTextId.modulesDbcFactionTemplateFieldsFlags);
  R get friend0 => _emit(FoxyTextId.modulesDbcFactionTemplateFieldsFriend0);
  R get friend1 => _emit(FoxyTextId.modulesDbcFactionTemplateFieldsFriend1);
  R get friend2 => _emit(FoxyTextId.modulesDbcFactionTemplateFieldsFriend2);
  R get friend3 => _emit(FoxyTextId.modulesDbcFactionTemplateFieldsFriend3);
  R get friendGroup => _emit(FoxyTextId.modulesDbcFactionTemplateFieldsFriendGroup);
  R get id => _emit(FoxyTextId.modulesDbcFactionTemplateFieldsId);
}

extension type ModulesDbcFactionTemplateTitlesTerms<R>._(_Emit<R> _emit) {
  R get arrayTemplateMark => _emit(FoxyTextId.modulesDbcFactionTemplateTitlesArrayTemplateMark);
  R get groupMask => _emit(FoxyTextId.modulesDbcFactionTemplateTitlesGroupMask);
  R get prominentFriendlyCamp => _emit(FoxyTextId.modulesDbcFactionTemplateTitlesProminentFriendlyCamp);
  R get prominentHostileCamp => _emit(FoxyTextId.modulesDbcFactionTemplateTitlesProminentHostileCamp);
}

extension type ModulesDisableTerms<R>._(_Emit<R> _emit) {
  ModulesDisableColumnsTerms<R> get columns => ModulesDisableColumnsTerms._(_emit);
  ModulesDisableFieldsTerms<R> get fields => ModulesDisableFieldsTerms._(_emit);
  ModulesDisableTitlesTerms<R> get titles => ModulesDisableTitlesTerms._(_emit);
}

extension type ModulesDisableColumnsTerms<R>._(_Emit<R> _emit) {
  R get comment => _emit(FoxyTextId.modulesDisableColumnsComment);
  R get disableType => _emit(FoxyTextId.modulesDisableColumnsDisableType);
  R get firstParam => _emit(FoxyTextId.modulesDisableColumnsFirstParam);
  R get flags => _emit(FoxyTextId.modulesDisableColumnsFlags);
  R get objectiveId => _emit(FoxyTextId.modulesDisableColumnsObjectiveId);
  R get secondParam => _emit(FoxyTextId.modulesDisableColumnsSecondParam);
}

extension type ModulesDisableFieldsTerms<R>._(_Emit<R> _emit) {
  R get comment => _emit(FoxyTextId.modulesDisableFieldsComment);
  R get conditionsOfAchievementId => _emit(FoxyTextId.modulesDisableFieldsConditionsOfAchievementId);
  R get entry => _emit(FoxyTextId.modulesDisableFieldsEntry);
  R get fieldId => _emit(FoxyTextId.modulesDisableFieldsFieldId);
  R get flags => _emit(FoxyTextId.modulesDisableFieldsFlags);
  R get gameEventId => _emit(FoxyTextId.modulesDisableFieldsGameEventId);
  R get gameObjectId => _emit(FoxyTextId.modulesDisableFieldsGameObjectId);
  R get mapId => _emit(FoxyTextId.modulesDisableFieldsMapId);
  R get objectiveId => _emit(FoxyTextId.modulesDisableFieldsObjectiveId);
  R get outdoorPvpId => _emit(FoxyTextId.modulesDisableFieldsOutdoorPvpId);
  R get params0 => _emit(FoxyTextId.modulesDisableFieldsParams0);
  R get params02 => _emit(FoxyTextId.modulesDisableFieldsParams02);
  R get params1 => _emit(FoxyTextId.modulesDisableFieldsParams1);
  R get params12 => _emit(FoxyTextId.modulesDisableFieldsParams12);
  R get questId => _emit(FoxyTextId.modulesDisableFieldsQuestId);
  R get sourceType => _emit(FoxyTextId.modulesDisableFieldsSourceType);
  R get spellId => _emit(FoxyTextId.modulesDisableFieldsSpellId);
}

extension type ModulesDisableTitlesTerms<R>._(_Emit<R> _emit) {
  R get disableSign => _emit(FoxyTextId.modulesDisableTitlesDisableSign);
}

extension type ModulesDisenchantLootTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesDisenchantLootTemplateColumnsTerms<R> get columns => ModulesDisenchantLootTemplateColumnsTerms._(_emit);
  ModulesDisenchantLootTemplateFieldsTerms<R> get fields => ModulesDisenchantLootTemplateFieldsTerms._(_emit);
  R rQuoteFallingTemplate(String reference) => _emit(FoxyTextId.modulesDisenchantLootTemplateRQuoteFallingTemplate, [reference]);
}

extension type ModulesDisenchantLootTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(FoxyTextId.modulesDisenchantLootTemplateColumnsChance);
  R get decompositionTemplateId => _emit(FoxyTextId.modulesDisenchantLootTemplateColumnsDecompositionTemplateId);
  R get itemLineMarking => _emit(FoxyTextId.modulesDisenchantLootTemplateColumnsItemLineMarking);
  R get maxCount => _emit(FoxyTextId.modulesDisenchantLootTemplateColumnsMaxCount);
  R get minCount => _emit(FoxyTextId.modulesDisenchantLootTemplateColumnsMinCount);
  R get referenceTemplates => _emit(FoxyTextId.modulesDisenchantLootTemplateColumnsReferenceTemplates);
}

extension type ModulesDisenchantLootTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(FoxyTextId.modulesDisenchantLootTemplateFieldsChance);
  R get comment => _emit(FoxyTextId.modulesDisenchantLootTemplateFieldsComment);
  R get entry => _emit(FoxyTextId.modulesDisenchantLootTemplateFieldsEntry);
  R get groupId => _emit(FoxyTextId.modulesDisenchantLootTemplateFieldsGroupId);
  R get item => _emit(FoxyTextId.modulesDisenchantLootTemplateFieldsItem);
  R get lootItemId => _emit(FoxyTextId.modulesDisenchantLootTemplateFieldsLootItemId);
  R get lootMode => _emit(FoxyTextId.modulesDisenchantLootTemplateFieldsLootMode);
  R get maxCount => _emit(FoxyTextId.modulesDisenchantLootTemplateFieldsMaxCount);
  R get minCount => _emit(FoxyTextId.modulesDisenchantLootTemplateFieldsMinCount);
  R get questRequired => _emit(FoxyTextId.modulesDisenchantLootTemplateFieldsQuestRequired);
  R get reference => _emit(FoxyTextId.modulesDisenchantLootTemplateFieldsReference);
}

extension type ModulesDungeonAccessTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesDungeonAccessTemplateColumnsTerms<R> get columns => ModulesDungeonAccessTemplateColumnsTerms._(_emit);
  ModulesDungeonAccessTemplateFieldsTerms<R> get fields => ModulesDungeonAccessTemplateFieldsTerms._(_emit);
  ModulesDungeonAccessTemplateTitlesTerms<R> get titles => ModulesDungeonAccessTemplateTitlesTerms._(_emit);
}

extension type ModulesDungeonAccessTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get comment => _emit(FoxyTextId.modulesDungeonAccessTemplateColumnsComment);
  R get condition => _emit(FoxyTextId.modulesDungeonAccessTemplateColumnsCondition);
  R get conditionDifficultyId => _emit(FoxyTextId.modulesDungeonAccessTemplateColumnsConditionDifficultyId);
  R get faction => _emit(FoxyTextId.modulesDungeonAccessTemplateColumnsFaction);
  R get leaderOnly => _emit(FoxyTextId.modulesDungeonAccessTemplateColumnsLeaderOnly);
  R get map => _emit(FoxyTextId.modulesDungeonAccessTemplateColumnsMap);
  R get maxLevel => _emit(FoxyTextId.modulesDungeonAccessTemplateColumnsMaxLevel);
  R get minLevel => _emit(FoxyTextId.modulesDungeonAccessTemplateColumnsMinLevel);
  R get minimumEquivalent => _emit(FoxyTextId.modulesDungeonAccessTemplateColumnsMinimumEquivalent);
  R get priority => _emit(FoxyTextId.modulesDungeonAccessTemplateColumnsPriority);
  R get targetNumber => _emit(FoxyTextId.modulesDungeonAccessTemplateColumnsTargetNumber);
}

extension type ModulesDungeonAccessTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get comment => _emit(FoxyTextId.modulesDungeonAccessTemplateFieldsComment);
  R get difficulty => _emit(FoxyTextId.modulesDungeonAccessTemplateFieldsDifficulty);
  R get dungeonAccessId => _emit(FoxyTextId.modulesDungeonAccessTemplateFieldsDungeonAccessId);
  R get faction => _emit(FoxyTextId.modulesDungeonAccessTemplateFieldsFaction);
  R get id => _emit(FoxyTextId.modulesDungeonAccessTemplateFieldsId);
  R get leaderOnly => _emit(FoxyTextId.modulesDungeonAccessTemplateFieldsLeaderOnly);
  R get mapId => _emit(FoxyTextId.modulesDungeonAccessTemplateFieldsMapId);
  R get maxLevel => _emit(FoxyTextId.modulesDungeonAccessTemplateFieldsMaxLevel);
  R get minAvgItemLevel => _emit(FoxyTextId.modulesDungeonAccessTemplateFieldsMinAvgItemLevel);
  R get minLevel => _emit(FoxyTextId.modulesDungeonAccessTemplateFieldsMinLevel);
  R get priority => _emit(FoxyTextId.modulesDungeonAccessTemplateFieldsPriority);
  R get requirementId => _emit(FoxyTextId.modulesDungeonAccessTemplateFieldsRequirementId);
  R get requirementNote => _emit(FoxyTextId.modulesDungeonAccessTemplateFieldsRequirementNote);
  R get requirementType => _emit(FoxyTextId.modulesDungeonAccessTemplateFieldsRequirementType);
}

extension type ModulesDungeonAccessTemplateTitlesTerms<R>._(_Emit<R> _emit) {
  R get editAccessConditions => _emit(FoxyTextId.modulesDungeonAccessTemplateTitlesEditAccessConditions);
  R get levelLimit => _emit(FoxyTextId.modulesDungeonAccessTemplateTitlesLevelLimit);
  R get newAccessConditions => _emit(FoxyTextId.modulesDungeonAccessTemplateTitlesNewAccessConditions);
}

extension type ModulesEmoteTextTerms<R>._(_Emit<R> _emit) {
  R get clearSlot => _emit(FoxyTextId.modulesEmoteTextClearSlot);
  ModulesEmoteTextColumnsTerms<R> get columns => ModulesEmoteTextColumnsTerms._(_emit);
  R get deleteSuccess => _emit(FoxyTextId.modulesEmoteTextDeleteSuccess);
  ModulesEmoteTextFieldsTerms<R> get fields => ModulesEmoteTextFieldsTerms._(_emit);
  R get openSlotDialog => _emit(FoxyTextId.modulesEmoteTextOpenSlotDialog);
  ModulesEmoteTextTitlesTerms<R> get titles => ModulesEmoteTextTitlesTerms._(_emit);
}

extension type ModulesEmoteTextColumnsTerms<R>._(_Emit<R> _emit) {
  R get chineseText => _emit(FoxyTextId.modulesEmoteTextColumnsChineseText);
  R get emoticons => _emit(FoxyTextId.modulesEmoteTextColumnsEmoticons);
  R get english => _emit(FoxyTextId.modulesEmoteTextColumnsEnglish);
  R get slots => _emit(FoxyTextId.modulesEmoteTextColumnsSlots);
  R get textId => _emit(FoxyTextId.modulesEmoteTextColumnsTextId);
}

extension type ModulesEmoteTextFieldsTerms<R>._(_Emit<R> _emit) {
  R get emoteID => _emit(FoxyTextId.modulesEmoteTextFieldsEmoteID);
  R get emoteText0 => _emit(FoxyTextId.modulesEmoteTextFieldsEmoteText0);
  R get emoteText1 => _emit(FoxyTextId.modulesEmoteTextFieldsEmoteText1);
  R get emoteText10 => _emit(FoxyTextId.modulesEmoteTextFieldsEmoteText10);
  R get emoteText11 => _emit(FoxyTextId.modulesEmoteTextFieldsEmoteText11);
  R get emoteText12 => _emit(FoxyTextId.modulesEmoteTextFieldsEmoteText12);
  R get emoteText13 => _emit(FoxyTextId.modulesEmoteTextFieldsEmoteText13);
  R get emoteText14 => _emit(FoxyTextId.modulesEmoteTextFieldsEmoteText14);
  R get emoteText15 => _emit(FoxyTextId.modulesEmoteTextFieldsEmoteText15);
  R get emoteText2 => _emit(FoxyTextId.modulesEmoteTextFieldsEmoteText2);
  R get emoteText3 => _emit(FoxyTextId.modulesEmoteTextFieldsEmoteText3);
  R get emoteText4 => _emit(FoxyTextId.modulesEmoteTextFieldsEmoteText4);
  R get emoteText5 => _emit(FoxyTextId.modulesEmoteTextFieldsEmoteText5);
  R get emoteText6 => _emit(FoxyTextId.modulesEmoteTextFieldsEmoteText6);
  R get emoteText7 => _emit(FoxyTextId.modulesEmoteTextFieldsEmoteText7);
  R get emoteText8 => _emit(FoxyTextId.modulesEmoteTextFieldsEmoteText8);
  R get emoteText9 => _emit(FoxyTextId.modulesEmoteTextFieldsEmoteText9);
  R get id => _emit(FoxyTextId.modulesEmoteTextFieldsId);
  R get name => _emit(FoxyTextId.modulesEmoteTextFieldsName);
  R get textLangZhCN => _emit(FoxyTextId.modulesEmoteTextFieldsTextLangZhCN);
  R get textlangFlags => _emit(FoxyTextId.modulesEmoteTextFieldsTextlangFlags);
}

extension type ModulesEmoteTextTitlesTerms<R>._(_Emit<R> _emit) {
  R editSlotTextTitle(String slotIndex) => _emit(FoxyTextId.modulesEmoteTextTitlesEditSlotTextTitle, [slotIndex]);
  R get emoteText => _emit(FoxyTextId.modulesEmoteTextTitlesEmoteText);
  R get localizeEmoticonText => _emit(FoxyTextId.modulesEmoteTextTitlesLocalizeEmoticonText);
  R openSlotDialogTitle(String slotIndex) => _emit(FoxyTextId.modulesEmoteTextTitlesOpenSlotDialogTitle, [slotIndex]);
}

extension type ModulesFishingLootTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesFishingLootTemplateColumnsTerms<R> get columns => ModulesFishingLootTemplateColumnsTerms._(_emit);
  ModulesFishingLootTemplateFieldsTerms<R> get fields => ModulesFishingLootTemplateFieldsTerms._(_emit);
  R rQuoteFallingTemplate(String reference) => _emit(FoxyTextId.modulesFishingLootTemplateRQuoteFallingTemplate, [reference]);
}

extension type ModulesFishingLootTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get area => _emit(FoxyTextId.modulesFishingLootTemplateColumnsArea);
  R get chance => _emit(FoxyTextId.modulesFishingLootTemplateColumnsChance);
  R get itemLineMarking => _emit(FoxyTextId.modulesFishingLootTemplateColumnsItemLineMarking);
  R get maxCount => _emit(FoxyTextId.modulesFishingLootTemplateColumnsMaxCount);
  R get minCount => _emit(FoxyTextId.modulesFishingLootTemplateColumnsMinCount);
  R get referenceTemplates => _emit(FoxyTextId.modulesFishingLootTemplateColumnsReferenceTemplates);
}

extension type ModulesFishingLootTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(FoxyTextId.modulesFishingLootTemplateFieldsChance);
  R get comment => _emit(FoxyTextId.modulesFishingLootTemplateFieldsComment);
  R get entry => _emit(FoxyTextId.modulesFishingLootTemplateFieldsEntry);
  R get groupId => _emit(FoxyTextId.modulesFishingLootTemplateFieldsGroupId);
  R get item => _emit(FoxyTextId.modulesFishingLootTemplateFieldsItem);
  R get lootItemId => _emit(FoxyTextId.modulesFishingLootTemplateFieldsLootItemId);
  R get lootMode => _emit(FoxyTextId.modulesFishingLootTemplateFieldsLootMode);
  R get maxCount => _emit(FoxyTextId.modulesFishingLootTemplateFieldsMaxCount);
  R get minCount => _emit(FoxyTextId.modulesFishingLootTemplateFieldsMinCount);
  R get questRequired => _emit(FoxyTextId.modulesFishingLootTemplateFieldsQuestRequired);
  R get reference => _emit(FoxyTextId.modulesFishingLootTemplateFieldsReference);
}

extension type ModulesGameEventTerms<R>._(_Emit<R> _emit) {
  ModulesGameEventColumnsTerms<R> get columns => ModulesGameEventColumnsTerms._(_emit);
  R createPoolDescription(String eventEntry) => _emit(FoxyTextId.modulesGameEventCreatePoolDescription, [eventEntry]);
  R createSpawnDescription(String eventEntry) => _emit(FoxyTextId.modulesGameEventCreateSpawnDescription, [eventEntry]);
  R disablePeriod(String eventEntry) => _emit(FoxyTextId.modulesGameEventDisablePeriod, [eventEntry]);
  R editPoolDescription(String eventEntry) => _emit(FoxyTextId.modulesGameEventEditPoolDescription, [eventEntry]);
  R editSpawnDescription(String eventEntry) => _emit(FoxyTextId.modulesGameEventEditSpawnDescription, [eventEntry]);
  R enableDuringPeriod(String eventEntry) => _emit(FoxyTextId.modulesGameEventEnableDuringPeriod, [eventEntry]);
  ModulesGameEventFieldsTerms<R> get fields => ModulesGameEventFieldsTerms._(_emit);
  R periodHide(String eventEntry) => _emit(FoxyTextId.modulesGameEventPeriodHide, [eventEntry]);
  R periodUpdate(String eventEntry) => _emit(FoxyTextId.modulesGameEventPeriodUpdate, [eventEntry]);
  R showCreateDialogDescription(String eventEntry) => _emit(FoxyTextId.modulesGameEventShowCreateDialogDescription, [eventEntry]);
  R showEditDialogDescription(String eventEntry) => _emit(FoxyTextId.modulesGameEventShowEditDialogDescription, [eventEntry]);
  ModulesGameEventTitlesTerms<R> get titles => ModulesGameEventTitlesTerms._(_emit);
  R get unlimited => _emit(FoxyTextId.modulesGameEventUnlimited);
}

extension type ModulesGameEventColumnsTerms<R>._(_Emit<R> _emit) {
  R get biologicalGuid => _emit(FoxyTextId.modulesGameEventColumnsBiologicalGuid);
  R get businessmanGuid => _emit(FoxyTextId.modulesGameEventColumnsBusinessmanGuid);
  R get creatureTemplate => _emit(FoxyTextId.modulesGameEventColumnsCreatureTemplate);
  R get durationMinutes => _emit(FoxyTextId.modulesGameEventColumnsDurationMinutes);
  R get eventType => _emit(FoxyTextId.modulesGameEventColumnsEventType);
  R get extendedCostId => _emit(FoxyTextId.modulesGameEventColumnsExtendedCostId);
  R get holidayId => _emit(FoxyTextId.modulesGameEventColumnsHolidayId);
  R get inventoryCeiling => _emit(FoxyTextId.modulesGameEventColumnsInventoryCeiling);
  R get item => _emit(FoxyTextId.modulesGameEventColumnsItem);
  R get objectGuid => _emit(FoxyTextId.modulesGameEventColumnsObjectGuid);
  R get objectTemplate => _emit(FoxyTextId.modulesGameEventColumnsObjectTemplate);
  R get preEventDescription => _emit(FoxyTextId.modulesGameEventColumnsPreEventDescription);
  R get preEventId => _emit(FoxyTextId.modulesGameEventColumnsPreEventId);
  R get questId => _emit(FoxyTextId.modulesGameEventColumnsQuestId);
  R get refreshPoolDescription => _emit(FoxyTextId.modulesGameEventColumnsRefreshPoolDescription);
  R get refreshPoolId => _emit(FoxyTextId.modulesGameEventColumnsRefreshPoolId);
  R get synchronisingFolder => _emit(FoxyTextId.modulesGameEventColumnsSynchronisingFolder);
  R get taskName => _emit(FoxyTextId.modulesGameEventColumnsTaskName);
  R get triggerBehavior => _emit(FoxyTextId.modulesGameEventColumnsTriggerBehavior);
  R get value => _emit(FoxyTextId.modulesGameEventColumnsValue);
  R get vendorName => _emit(FoxyTextId.modulesGameEventColumnsVendorName);
}

extension type ModulesGameEventFieldsTerms<R>._(_Emit<R> _emit) {
  R get announce => _emit(FoxyTextId.modulesGameEventFieldsAnnounce);
  R get description => _emit(FoxyTextId.modulesGameEventFieldsDescription);
  R get endTime => _emit(FoxyTextId.modulesGameEventFieldsEndTime);
  R get eventEntry => _emit(FoxyTextId.modulesGameEventFieldsEventEntry);
  R get extendedCost => _emit(FoxyTextId.modulesGameEventFieldsExtendedCost);
  R get gameObjectGuid => _emit(FoxyTextId.modulesGameEventFieldsGameObjectGuid);
  R get gameObjectId => _emit(FoxyTextId.modulesGameEventFieldsGameObjectId);
  R get guid => _emit(FoxyTextId.modulesGameEventFieldsGuid);
  R get holiday => _emit(FoxyTextId.modulesGameEventFieldsHoliday);
  R get holidayStage => _emit(FoxyTextId.modulesGameEventFieldsHolidayStage);
  R get id => _emit(FoxyTextId.modulesGameEventFieldsId);
  R get incrtime => _emit(FoxyTextId.modulesGameEventFieldsIncrtime);
  R get item => _emit(FoxyTextId.modulesGameEventFieldsItem);
  R get length => _emit(FoxyTextId.modulesGameEventFieldsLength);
  R get maxcount => _emit(FoxyTextId.modulesGameEventFieldsMaxcount);
  R get occurence => _emit(FoxyTextId.modulesGameEventFieldsOccurence);
  R get poolEntry => _emit(FoxyTextId.modulesGameEventFieldsPoolEntry);
  R get prerequisiteEvent => _emit(FoxyTextId.modulesGameEventFieldsPrerequisiteEvent);
  R get quest => _emit(FoxyTextId.modulesGameEventFieldsQuest);
  R get questId => _emit(FoxyTextId.modulesGameEventFieldsQuestId);
  R get slot => _emit(FoxyTextId.modulesGameEventFieldsSlot);
  R get startTime => _emit(FoxyTextId.modulesGameEventFieldsStartTime);
  R get vendorGuid => _emit(FoxyTextId.modulesGameEventFieldsVendorGuid);
  R get worldEvent => _emit(FoxyTextId.modulesGameEventFieldsWorldEvent);
}

extension type ModulesGameEventTitlesTerms<R>._(_Emit<R> _emit) {
  R get addCreatureQuest => _emit(FoxyTextId.modulesGameEventTitlesAddCreatureQuest);
  R get addEventGameObject => _emit(FoxyTextId.modulesGameEventTitlesAddEventGameObject);
  R get addPreEvents => _emit(FoxyTextId.modulesGameEventTitlesAddPreEvents);
  R get additionalSeasonalTasks => _emit(FoxyTextId.modulesGameEventTitlesAdditionalSeasonalTasks);
  R get editCreatureQuest => _emit(FoxyTextId.modulesGameEventTitlesEditCreatureQuest);
  R get editEventCommodities => _emit(FoxyTextId.modulesGameEventTitlesEditEventCommodities);
  R get editEventObject => _emit(FoxyTextId.modulesGameEventTitlesEditEventObject);
  R get editEventOrganism => _emit(FoxyTextId.modulesGameEventTitlesEditEventOrganism);
  R get editEventRefreshPool => _emit(FoxyTextId.modulesGameEventTitlesEditEventRefreshPool);
  R get editObjectTasks => _emit(FoxyTextId.modulesGameEventTitlesEditObjectTasks);
  R get editPreEvents => _emit(FoxyTextId.modulesGameEventTitlesEditPreEvents);
  R get editSeasonTasks => _emit(FoxyTextId.modulesGameEventTitlesEditSeasonTasks);
  R get newEventCommodity => _emit(FoxyTextId.modulesGameEventTitlesNewEventCommodity);
  R get newEventOrganism => _emit(FoxyTextId.modulesGameEventTitlesNewEventOrganism);
  R get newEventRefreshPool => _emit(FoxyTextId.modulesGameEventTitlesNewEventRefreshPool);
  R get newObjectTask => _emit(FoxyTextId.modulesGameEventTitlesNewObjectTask);
  R get timeAndCycle => _emit(FoxyTextId.modulesGameEventTitlesTimeAndCycle);
}

extension type ModulesGameObjectTerms<R>._(_Emit<R> _emit) {
  ModulesGameObjectColumnsTerms<R> get columns => ModulesGameObjectColumnsTerms._(_emit);
  ModulesGameObjectFieldsTerms<R> get fields => ModulesGameObjectFieldsTerms._(_emit);
  R get positionRotate => _emit(FoxyTextId.modulesGameObjectPositionRotate);
  R get respawnAndScripts => _emit(FoxyTextId.modulesGameObjectRespawnAndScripts);
  R template(String templateId) => _emit(FoxyTextId.modulesGameObjectTemplate, [templateId]);
  ModulesGameObjectTitlesTerms<R> get titles => ModulesGameObjectTitlesTerms._(_emit);
}

extension type ModulesGameObjectColumnsTerms<R>._(_Emit<R> _emit) {
  R get area => _emit(FoxyTextId.modulesGameObjectColumnsArea);
  R get coordinatesXYZ => _emit(FoxyTextId.modulesGameObjectColumnsCoordinatesXYZ);
  R get map => _emit(FoxyTextId.modulesGameObjectColumnsMap);
  R get refreshTimeSecs => _emit(FoxyTextId.modulesGameObjectColumnsRefreshTimeSecs);
  R get subregion => _emit(FoxyTextId.modulesGameObjectColumnsSubregion);
  R get templateName => _emit(FoxyTextId.modulesGameObjectColumnsTemplateName);
}

extension type ModulesGameObjectFieldsTerms<R>._(_Emit<R> _emit) {
  R get animProgress => _emit(FoxyTextId.modulesGameObjectFieldsAnimProgress);
  R get areaId => _emit(FoxyTextId.modulesGameObjectFieldsAreaId);
  R get id => _emit(FoxyTextId.modulesGameObjectFieldsId);
  R get invisibilityType => _emit(FoxyTextId.modulesGameObjectFieldsInvisibilityType);
  R get invisibilityValue => _emit(FoxyTextId.modulesGameObjectFieldsInvisibilityValue);
  R get mapId => _emit(FoxyTextId.modulesGameObjectFieldsMapId);
  R get orientation => _emit(FoxyTextId.modulesGameObjectFieldsOrientation);
  R get parentRotation0 => _emit(FoxyTextId.modulesGameObjectFieldsParentRotation0);
  R get parentRotation1 => _emit(FoxyTextId.modulesGameObjectFieldsParentRotation1);
  R get parentRotation2 => _emit(FoxyTextId.modulesGameObjectFieldsParentRotation2);
  R get parentRotation3 => _emit(FoxyTextId.modulesGameObjectFieldsParentRotation3);
  R get phaseMask => _emit(FoxyTextId.modulesGameObjectFieldsPhaseMask);
  R get positionX => _emit(FoxyTextId.modulesGameObjectFieldsPositionX);
  R get positionY => _emit(FoxyTextId.modulesGameObjectFieldsPositionY);
  R get positionZ => _emit(FoxyTextId.modulesGameObjectFieldsPositionZ);
  R get rotation0 => _emit(FoxyTextId.modulesGameObjectFieldsRotation0);
  R get rotation1 => _emit(FoxyTextId.modulesGameObjectFieldsRotation1);
  R get rotation2 => _emit(FoxyTextId.modulesGameObjectFieldsRotation2);
  R get rotation3 => _emit(FoxyTextId.modulesGameObjectFieldsRotation3);
  R get scriptName => _emit(FoxyTextId.modulesGameObjectFieldsScriptName);
  R get spawnComment => _emit(FoxyTextId.modulesGameObjectFieldsSpawnComment);
  R get spawnMask => _emit(FoxyTextId.modulesGameObjectFieldsSpawnMask);
  R get spawnTimeSecs => _emit(FoxyTextId.modulesGameObjectFieldsSpawnTimeSecs);
  R get state => _emit(FoxyTextId.modulesGameObjectFieldsState);
  R get zoneId => _emit(FoxyTextId.modulesGameObjectFieldsZoneId);
}

extension type ModulesGameObjectTitlesTerms<R>._(_Emit<R> _emit) {
  R get addGameObjectSpawn => _emit(FoxyTextId.modulesGameObjectTitlesAddGameObjectSpawn);
  R get editGameObjectSpawn => _emit(FoxyTextId.modulesGameObjectTitlesEditGameObjectSpawn);
  R get parentRotate => _emit(FoxyTextId.modulesGameObjectTitlesParentRotate);
  R get positionRotate => _emit(FoxyTextId.modulesGameObjectTitlesPositionRotate);
  R get respawnAndScripts => _emit(FoxyTextId.modulesGameObjectTitlesRespawnAndScripts);
}

extension type ModulesGameObjectTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesGameObjectTemplateColumnsTerms<R> get columns => ModulesGameObjectTemplateColumnsTerms._(_emit);
  R get disabledTabTooltips => _emit(FoxyTextId.modulesGameObjectTemplateDisabledTabTooltips);
  ModulesGameObjectTemplateFieldsTerms<R> get fields => ModulesGameObjectTemplateFieldsTerms._(_emit);
  R get no => _emit(FoxyTextId.modulesGameObjectTemplateNo);
  R get onlyChestsAndFishingHoles => _emit(FoxyTextId.modulesGameObjectTemplateOnlyChestsAndFishingHoles);
  R quoteDropTemplate(String reference) => _emit(FoxyTextId.modulesGameObjectTemplateQuoteDropTemplate, [reference]);
  ModulesGameObjectTemplateTitlesTerms<R> get titles => ModulesGameObjectTemplateTitlesTerms._(_emit);
  R get yes => _emit(FoxyTextId.modulesGameObjectTemplateYes);
}

extension type ModulesGameObjectTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get build => _emit(FoxyTextId.modulesGameObjectTemplateColumnsBuild);
  R get chance => _emit(FoxyTextId.modulesGameObjectTemplateColumnsChance);
  R get count => _emit(FoxyTextId.modulesGameObjectTemplateColumnsCount);
  R get dimensions => _emit(FoxyTextId.modulesGameObjectTemplateColumnsDimensions);
  R get group => _emit(FoxyTextId.modulesGameObjectTemplateColumnsGroup);
  R get itemId => _emit(FoxyTextId.modulesGameObjectTemplateColumnsItemId);
  R get itemName => _emit(FoxyTextId.modulesGameObjectTemplateColumnsItemName);
  R get labelIndex => _emit(FoxyTextId.modulesGameObjectTemplateColumnsLabelIndex);
  R get quest => _emit(FoxyTextId.modulesGameObjectTemplateColumnsQuest);
  R get type => _emit(FoxyTextId.modulesGameObjectTemplateColumnsType);
}

extension type ModulesGameObjectTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get castBarCaption => _emit(FoxyTextId.modulesGameObjectTemplateFieldsCastBarCaption);
  R get chance => _emit(FoxyTextId.modulesGameObjectTemplateFieldsChance);
  R get comment => _emit(FoxyTextId.modulesGameObjectTemplateFieldsComment);
  R display(String labelIndex) => _emit(FoxyTextId.modulesGameObjectTemplateFieldsDisplay, [labelIndex]);
  R get displayId => _emit(FoxyTextId.modulesGameObjectTemplateFieldsDisplayId);
  R get entry => _emit(FoxyTextId.modulesGameObjectTemplateFieldsEntry);
  R get faction => _emit(FoxyTextId.modulesGameObjectTemplateFieldsFaction);
  R get flags => _emit(FoxyTextId.modulesGameObjectTemplateFieldsFlags);
  R get gameObjectEntry => _emit(FoxyTextId.modulesGameObjectTemplateFieldsGameObjectEntry);
  R get groupId => _emit(FoxyTextId.modulesGameObjectTemplateFieldsGroupId);
  R get iconName => _emit(FoxyTextId.modulesGameObjectTemplateFieldsIconName);
  R get idx => _emit(FoxyTextId.modulesGameObjectTemplateFieldsIdx);
  R get item => _emit(FoxyTextId.modulesGameObjectTemplateFieldsItem);
  R get itemId => _emit(FoxyTextId.modulesGameObjectTemplateFieldsItemId);
  R get lootItemId => _emit(FoxyTextId.modulesGameObjectTemplateFieldsLootItemId);
  R get lootMode => _emit(FoxyTextId.modulesGameObjectTemplateFieldsLootMode);
  R get maxCount => _emit(FoxyTextId.modulesGameObjectTemplateFieldsMaxCount);
  R get maxgold => _emit(FoxyTextId.modulesGameObjectTemplateFieldsMaxgold);
  R get minCount => _emit(FoxyTextId.modulesGameObjectTemplateFieldsMinCount);
  R get mingold => _emit(FoxyTextId.modulesGameObjectTemplateFieldsMingold);
  R get name => _emit(FoxyTextId.modulesGameObjectTemplateFieldsName);
  R get questRequired => _emit(FoxyTextId.modulesGameObjectTemplateFieldsQuestRequired);
  R get reference => _emit(FoxyTextId.modulesGameObjectTemplateFieldsReference);
  R get scriptName => _emit(FoxyTextId.modulesGameObjectTemplateFieldsScriptName);
  R get size => _emit(FoxyTextId.modulesGameObjectTemplateFieldsSize);
  R get templateEntry => _emit(FoxyTextId.modulesGameObjectTemplateFieldsTemplateEntry);
  R get type => _emit(FoxyTextId.modulesGameObjectTemplateFieldsType);
  R get unk1 => _emit(FoxyTextId.modulesGameObjectTemplateFieldsUnk1);
  R get verifiedBuild => _emit(FoxyTextId.modulesGameObjectTemplateFieldsVerifiedBuild);
}

extension type ModulesGameObjectTemplateTitlesTerms<R>._(_Emit<R> _emit) {
  R get addDrop => _emit(FoxyTextId.modulesGameObjectTemplateTitlesAddDrop);
  R get aiScript => _emit(FoxyTextId.modulesGameObjectTemplateTitlesAiScript);
  R get dynamicData => _emit(FoxyTextId.modulesGameObjectTemplateTitlesDynamicData);
  R get editFall => _emit(FoxyTextId.modulesGameObjectTemplateTitlesEditFall);
  R get editTaskItems => _emit(FoxyTextId.modulesGameObjectTemplateTitlesEditTaskItems);
  R get gameObjectMarker => _emit(FoxyTextId.modulesGameObjectTemplateTitlesGameObjectMarker);
  R get moneyAndDecoration => _emit(FoxyTextId.modulesGameObjectTemplateTitlesMoneyAndDecoration);
  R get newTaskItems => _emit(FoxyTextId.modulesGameObjectTemplateTitlesNewTaskItems);
  R get typeAndAppearance => _emit(FoxyTextId.modulesGameObjectTemplateTitlesTypeAndAppearance);
}

extension type ModulesGameTeleTerms<R>._(_Emit<R> _emit) {
  ModulesGameTeleColumnsTerms<R> get columns => ModulesGameTeleColumnsTerms._(_emit);
  ModulesGameTeleFieldsTerms<R> get fields => ModulesGameTeleFieldsTerms._(_emit);
  ModulesGameTeleTitlesTerms<R> get titles => ModulesGameTeleTitlesTerms._(_emit);
}

extension type ModulesGameTeleColumnsTerms<R>._(_Emit<R> _emit) {
  R get map => _emit(FoxyTextId.modulesGameTeleColumnsMap);
  R get orientation => _emit(FoxyTextId.modulesGameTeleColumnsOrientation);
  R get xCoordinates => _emit(FoxyTextId.modulesGameTeleColumnsXCoordinates);
  R get yCoordinates => _emit(FoxyTextId.modulesGameTeleColumnsYCoordinates);
  R get zCoordinates => _emit(FoxyTextId.modulesGameTeleColumnsZCoordinates);
}

extension type ModulesGameTeleFieldsTerms<R>._(_Emit<R> _emit) {
  R get id => _emit(FoxyTextId.modulesGameTeleFieldsId);
  R get map => _emit(FoxyTextId.modulesGameTeleFieldsMap);
  R get name => _emit(FoxyTextId.modulesGameTeleFieldsName);
  R get orientation => _emit(FoxyTextId.modulesGameTeleFieldsOrientation);
  R get positionX => _emit(FoxyTextId.modulesGameTeleFieldsPositionX);
  R get positionY => _emit(FoxyTextId.modulesGameTeleFieldsPositionY);
  R get positionZ => _emit(FoxyTextId.modulesGameTeleFieldsPositionZ);
}

extension type ModulesGameTeleTitlesTerms<R>._(_Emit<R> _emit) {
  R get targetCoordinates => _emit(FoxyTextId.modulesGameTeleTitlesTargetCoordinates);
}

extension type ModulesGemPropertyTerms<R>._(_Emit<R> _emit) {
  ModulesGemPropertyColumnsTerms<R> get columns => ModulesGemPropertyColumnsTerms._(_emit);
  ModulesGemPropertyFieldsTerms<R> get fields => ModulesGemPropertyFieldsTerms._(_emit);
}

extension type ModulesGemPropertyColumnsTerms<R>._(_Emit<R> _emit) {
  R get itemEnchantment => _emit(FoxyTextId.modulesGemPropertyColumnsItemEnchantment);
  R get jewelColour => _emit(FoxyTextId.modulesGemPropertyColumnsJewelColour);
}

extension type ModulesGemPropertyFieldsTerms<R>._(_Emit<R> _emit) {
  R get enchantID => _emit(FoxyTextId.modulesGemPropertyFieldsEnchantID);
  R get id => _emit(FoxyTextId.modulesGemPropertyFieldsId);
  R get maxcountinv => _emit(FoxyTextId.modulesGemPropertyFieldsMaxcountinv);
  R get maxcountitem => _emit(FoxyTextId.modulesGemPropertyFieldsMaxcountitem);
  R get type => _emit(FoxyTextId.modulesGemPropertyFieldsType);
}

extension type ModulesGlyphPropertyTerms<R>._(_Emit<R> _emit) {
  ModulesGlyphPropertyColumnsTerms<R> get columns => ModulesGlyphPropertyColumnsTerms._(_emit);
  ModulesGlyphPropertyFieldsTerms<R> get fields => ModulesGlyphPropertyFieldsTerms._(_emit);
}

extension type ModulesGlyphPropertyColumnsTerms<R>._(_Emit<R> _emit) {
  R get magicDescription => _emit(FoxyTextId.modulesGlyphPropertyColumnsMagicDescription);
  R get sculptureType => _emit(FoxyTextId.modulesGlyphPropertyColumnsSculptureType);
  R get spell => _emit(FoxyTextId.modulesGlyphPropertyColumnsSpell);
}

extension type ModulesGlyphPropertyFieldsTerms<R>._(_Emit<R> _emit) {
  R get glyphSlotFlags => _emit(FoxyTextId.modulesGlyphPropertyFieldsGlyphSlotFlags);
  R get id => _emit(FoxyTextId.modulesGlyphPropertyFieldsId);
  R get spellID => _emit(FoxyTextId.modulesGlyphPropertyFieldsSpellID);
  R get spellIconID => _emit(FoxyTextId.modulesGlyphPropertyFieldsSpellIconID);
}

extension type ModulesGossipMenuTerms<R>._(_Emit<R> _emit) {
  ModulesGossipMenuColumnsTerms<R> get columns => ModulesGossipMenuColumnsTerms._(_emit);
  ModulesGossipMenuFieldsTerms<R> get fields => ModulesGossipMenuFieldsTerms._(_emit);
  R get optionsAndConfirmationText => _emit(FoxyTextId.modulesGossipMenuOptionsAndConfirmationText);
  ModulesGossipMenuTitlesTerms<R> get titles => ModulesGossipMenuTitlesTerms._(_emit);
}

extension type ModulesGossipMenuColumnsTerms<R>._(_Emit<R> _emit) {
  R get icon => _emit(FoxyTextId.modulesGossipMenuColumnsIcon);
  R get optionId => _emit(FoxyTextId.modulesGossipMenuColumnsOptionId);
  R get requiredNpcLogo => _emit(FoxyTextId.modulesGossipMenuColumnsRequiredNpcLogo);
  R get targetMenuId => _emit(FoxyTextId.modulesGossipMenuColumnsTargetMenuId);
  R get text => _emit(FoxyTextId.modulesGossipMenuColumnsText);
  R get textNumbering => _emit(FoxyTextId.modulesGossipMenuColumnsTextNumbering);
  R get type => _emit(FoxyTextId.modulesGossipMenuColumnsType);
}

extension type ModulesGossipMenuFieldsTerms<R>._(_Emit<R> _emit) {
  R get actionPoiId => _emit(FoxyTextId.modulesGossipMenuFieldsActionPoiId);
  R get boxBroadcastTextId => _emit(FoxyTextId.modulesGossipMenuFieldsBoxBroadcastTextId);
  R get boxCoded => _emit(FoxyTextId.modulesGossipMenuFieldsBoxCoded);
  R get boxMoney => _emit(FoxyTextId.modulesGossipMenuFieldsBoxMoney);
  R get boxText => _emit(FoxyTextId.modulesGossipMenuFieldsBoxText);
  R get menuId => _emit(FoxyTextId.modulesGossipMenuFieldsMenuId);
  R get optionBroadcastTextId => _emit(FoxyTextId.modulesGossipMenuFieldsOptionBroadcastTextId);
  R get optionIcon => _emit(FoxyTextId.modulesGossipMenuFieldsOptionIcon);
  R get optionId => _emit(FoxyTextId.modulesGossipMenuFieldsOptionId);
  R get optionNpcFlag => _emit(FoxyTextId.modulesGossipMenuFieldsOptionNpcFlag);
  R get optionText => _emit(FoxyTextId.modulesGossipMenuFieldsOptionText);
  R get optionType => _emit(FoxyTextId.modulesGossipMenuFieldsOptionType);
  R get textId => _emit(FoxyTextId.modulesGossipMenuFieldsTextId);
  R get verifiedBuild => _emit(FoxyTextId.modulesGossipMenuFieldsVerifiedBuild);
}

extension type ModulesGossipMenuTitlesTerms<R>._(_Emit<R> _emit) {
  R get editOptions => _emit(FoxyTextId.modulesGossipMenuTitlesEditOptions);
  R get newOptions => _emit(FoxyTextId.modulesGossipMenuTitlesNewOptions);
}

extension type ModulesGossipMenuOptionTerms<R>._(_Emit<R> _emit) {
  ModulesGossipMenuOptionColumnsTerms<R> get columns => ModulesGossipMenuOptionColumnsTerms._(_emit);
  ModulesGossipMenuOptionFieldsTerms<R> get fields => ModulesGossipMenuOptionFieldsTerms._(_emit);
  ModulesGossipMenuOptionTitlesTerms<R> get titles => ModulesGossipMenuOptionTitlesTerms._(_emit);
}

extension type ModulesGossipMenuOptionColumnsTerms<R>._(_Emit<R> _emit) {
  R get menuId => _emit(FoxyTextId.modulesGossipMenuOptionColumnsMenuId);
  R get optionId => _emit(FoxyTextId.modulesGossipMenuOptionColumnsOptionId);
  R get optionText => _emit(FoxyTextId.modulesGossipMenuOptionColumnsOptionText);
  R get targetMenuId => _emit(FoxyTextId.modulesGossipMenuOptionColumnsTargetMenuId);
  R get type => _emit(FoxyTextId.modulesGossipMenuOptionColumnsType);
}

extension type ModulesGossipMenuOptionFieldsTerms<R>._(_Emit<R> _emit) {
  R get actionMenuId => _emit(FoxyTextId.modulesGossipMenuOptionFieldsActionMenuId);
  R get actionParameter => _emit(FoxyTextId.modulesGossipMenuOptionFieldsActionParameter);
  R get actionPoiId => _emit(FoxyTextId.modulesGossipMenuOptionFieldsActionPoiId);
  R get boxBroadcastTextId => _emit(FoxyTextId.modulesGossipMenuOptionFieldsBoxBroadcastTextId);
  R get boxCoded => _emit(FoxyTextId.modulesGossipMenuOptionFieldsBoxCoded);
  R get boxMoney => _emit(FoxyTextId.modulesGossipMenuOptionFieldsBoxMoney);
  R get boxText => _emit(FoxyTextId.modulesGossipMenuOptionFieldsBoxText);
  R get menuId => _emit(FoxyTextId.modulesGossipMenuOptionFieldsMenuId);
  R get optionBroadcastTextId => _emit(FoxyTextId.modulesGossipMenuOptionFieldsOptionBroadcastTextId);
  R get optionIcon => _emit(FoxyTextId.modulesGossipMenuOptionFieldsOptionIcon);
  R get optionId => _emit(FoxyTextId.modulesGossipMenuOptionFieldsOptionId);
  R get optionNpcFlag => _emit(FoxyTextId.modulesGossipMenuOptionFieldsOptionNpcFlag);
  R get optionText => _emit(FoxyTextId.modulesGossipMenuOptionFieldsOptionText);
  R get optionType => _emit(FoxyTextId.modulesGossipMenuOptionFieldsOptionType);
  R get vendorListId => _emit(FoxyTextId.modulesGossipMenuOptionFieldsVendorListId);
  R get verifiedBuild => _emit(FoxyTextId.modulesGossipMenuOptionFieldsVerifiedBuild);
}

extension type ModulesGossipMenuOptionTitlesTerms<R>._(_Emit<R> _emit) {
  R get optionsAndConfirmationText => _emit(FoxyTextId.modulesGossipMenuOptionTitlesOptionsAndConfirmationText);
}

extension type ModulesHolidayTerms<R>._(_Emit<R> _emit) {
  ModulesHolidayColumnsTerms<R> get columns => ModulesHolidayColumnsTerms._(_emit);
  ModulesHolidayFieldsTerms<R> get fields => ModulesHolidayFieldsTerms._(_emit);
  ModulesHolidayTitlesTerms<R> get titles => ModulesHolidayTitlesTerms._(_emit);
}

extension type ModulesHolidayColumnsTerms<R>._(_Emit<R> _emit) {
  R get calendarTextureFile => _emit(FoxyTextId.modulesHolidayColumnsCalendarTextureFile);
  R get holidayNameId => _emit(FoxyTextId.modulesHolidayColumnsHolidayNameId);
}

extension type ModulesHolidayFieldsTerms<R>._(_Emit<R> _emit) {
  R get calendarFilterType => _emit(FoxyTextId.modulesHolidayFieldsCalendarFilterType);
  R get flags => _emit(FoxyTextId.modulesHolidayFieldsFlags);
  R get flags0 => _emit(FoxyTextId.modulesHolidayFieldsFlags0);
  R get flags1 => _emit(FoxyTextId.modulesHolidayFieldsFlags1);
  R get flags2 => _emit(FoxyTextId.modulesHolidayFieldsFlags2);
  R get flags3 => _emit(FoxyTextId.modulesHolidayFieldsFlags3);
  R get flags4 => _emit(FoxyTextId.modulesHolidayFieldsFlags4);
  R get flags5 => _emit(FoxyTextId.modulesHolidayFieldsFlags5);
  R get flags6 => _emit(FoxyTextId.modulesHolidayFieldsFlags6);
  R get flags7 => _emit(FoxyTextId.modulesHolidayFieldsFlags7);
  R get flags8 => _emit(FoxyTextId.modulesHolidayFieldsFlags8);
  R get flags9 => _emit(FoxyTextId.modulesHolidayFieldsFlags9);
  R get holidayDescriptionId => _emit(FoxyTextId.modulesHolidayFieldsHolidayDescriptionId);
  R get holidayNameId => _emit(FoxyTextId.modulesHolidayFieldsHolidayNameId);
  R get id => _emit(FoxyTextId.modulesHolidayFieldsId);
  R get looping => _emit(FoxyTextId.modulesHolidayFieldsLooping);
  R get priority => _emit(FoxyTextId.modulesHolidayFieldsPriority);
  R get region => _emit(FoxyTextId.modulesHolidayFieldsRegion);
  R get textureFileName => _emit(FoxyTextId.modulesHolidayFieldsTextureFileName);
  R get value0 => _emit(FoxyTextId.modulesHolidayFieldsValue0);
  R get value02 => _emit(FoxyTextId.modulesHolidayFieldsValue02);
  R get value1 => _emit(FoxyTextId.modulesHolidayFieldsValue1);
  R get value10 => _emit(FoxyTextId.modulesHolidayFieldsValue10);
  R get value11 => _emit(FoxyTextId.modulesHolidayFieldsValue11);
  R get value110 => _emit(FoxyTextId.modulesHolidayFieldsValue110);
  R get value12 => _emit(FoxyTextId.modulesHolidayFieldsValue12);
  R get value13 => _emit(FoxyTextId.modulesHolidayFieldsValue13);
  R get value14 => _emit(FoxyTextId.modulesHolidayFieldsValue14);
  R get value15 => _emit(FoxyTextId.modulesHolidayFieldsValue15);
  R get value16 => _emit(FoxyTextId.modulesHolidayFieldsValue16);
  R get value17 => _emit(FoxyTextId.modulesHolidayFieldsValue17);
  R get value18 => _emit(FoxyTextId.modulesHolidayFieldsValue18);
  R get value19 => _emit(FoxyTextId.modulesHolidayFieldsValue19);
  R get value2 => _emit(FoxyTextId.modulesHolidayFieldsValue2);
  R get value20 => _emit(FoxyTextId.modulesHolidayFieldsValue20);
  R get value21 => _emit(FoxyTextId.modulesHolidayFieldsValue21);
  R get value22 => _emit(FoxyTextId.modulesHolidayFieldsValue22);
  R get value23 => _emit(FoxyTextId.modulesHolidayFieldsValue23);
  R get value24 => _emit(FoxyTextId.modulesHolidayFieldsValue24);
  R get value25 => _emit(FoxyTextId.modulesHolidayFieldsValue25);
  R get value26 => _emit(FoxyTextId.modulesHolidayFieldsValue26);
  R get value3 => _emit(FoxyTextId.modulesHolidayFieldsValue3);
  R get value32 => _emit(FoxyTextId.modulesHolidayFieldsValue32);
  R get value4 => _emit(FoxyTextId.modulesHolidayFieldsValue4);
  R get value42 => _emit(FoxyTextId.modulesHolidayFieldsValue42);
  R get value5 => _emit(FoxyTextId.modulesHolidayFieldsValue5);
  R get value52 => _emit(FoxyTextId.modulesHolidayFieldsValue52);
  R get value6 => _emit(FoxyTextId.modulesHolidayFieldsValue6);
  R get value62 => _emit(FoxyTextId.modulesHolidayFieldsValue62);
  R get value7 => _emit(FoxyTextId.modulesHolidayFieldsValue7);
  R get value72 => _emit(FoxyTextId.modulesHolidayFieldsValue72);
  R get value8 => _emit(FoxyTextId.modulesHolidayFieldsValue8);
  R get value82 => _emit(FoxyTextId.modulesHolidayFieldsValue82);
  R get value9 => _emit(FoxyTextId.modulesHolidayFieldsValue9);
  R get value92 => _emit(FoxyTextId.modulesHolidayFieldsValue92);
}

extension type ModulesHolidayTitlesTerms<R>._(_Emit<R> _emit) {
  R get organisation => _emit(FoxyTextId.modulesHolidayTitlesOrganisation);
  R get periodDurationHours => _emit(FoxyTextId.modulesHolidayTitlesPeriodDurationHours);
  R get triggerDateEncoding => _emit(FoxyTextId.modulesHolidayTitlesTriggerDateEncoding);
}

extension type ModulesInstanceTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesInstanceTemplateColumnsTerms<R> get columns => ModulesInstanceTemplateColumnsTerms._(_emit);
  ModulesInstanceTemplateFieldsTerms<R> get fields => ModulesInstanceTemplateFieldsTerms._(_emit);
}

extension type ModulesInstanceTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get allowMounts => _emit(FoxyTextId.modulesInstanceTemplateColumnsAllowMounts);
  R get fatherMap => _emit(FoxyTextId.modulesInstanceTemplateColumnsFatherMap);
  R get mapName => _emit(FoxyTextId.modulesInstanceTemplateColumnsMapName);
  R get mapNumber => _emit(FoxyTextId.modulesInstanceTemplateColumnsMapNumber);
  R get script => _emit(FoxyTextId.modulesInstanceTemplateColumnsScript);
}

extension type ModulesInstanceTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get allowMount => _emit(FoxyTextId.modulesInstanceTemplateFieldsAllowMount);
  R get map => _emit(FoxyTextId.modulesInstanceTemplateFieldsMap);
  R get parent => _emit(FoxyTextId.modulesInstanceTemplateFieldsParent);
  R get script => _emit(FoxyTextId.modulesInstanceTemplateFieldsScript);
}

extension type ModulesItemDisplayInfoTerms<R>._(_Emit<R> _emit) {
  ModulesItemDisplayInfoColumnsTerms<R> get columns => ModulesItemDisplayInfoColumnsTerms._(_emit);
  ModulesItemDisplayInfoFieldsTerms<R> get fields => ModulesItemDisplayInfoFieldsTerms._(_emit);
  ModulesItemDisplayInfoTitlesTerms<R> get titles => ModulesItemDisplayInfoTitlesTerms._(_emit);
}

extension type ModulesItemDisplayInfoColumnsTerms<R>._(_Emit<R> _emit) {
  R get modelName => _emit(FoxyTextId.modulesItemDisplayInfoColumnsModelName);
  R get objectIcon => _emit(FoxyTextId.modulesItemDisplayInfoColumnsObjectIcon);
}

extension type ModulesItemDisplayInfoFieldsTerms<R>._(_Emit<R> _emit) {
  R get femaleHelmVisible => _emit(FoxyTextId.modulesItemDisplayInfoFieldsFemaleHelmVisible);
  R get flags => _emit(FoxyTextId.modulesItemDisplayInfoFieldsFlags);
  R get footpad => _emit(FoxyTextId.modulesItemDisplayInfoFieldsFootpad);
  R get groupSoundIndex => _emit(FoxyTextId.modulesItemDisplayInfoFieldsGroupSoundIndex);
  R get handpad => _emit(FoxyTextId.modulesItemDisplayInfoFieldsHandpad);
  R get helmetSVisible => _emit(FoxyTextId.modulesItemDisplayInfoFieldsHelmetSVisible);
  R get id => _emit(FoxyTextId.modulesItemDisplayInfoFieldsId);
  R get itemVisual => _emit(FoxyTextId.modulesItemDisplayInfoFieldsItemVisual);
  R get leftModel => _emit(FoxyTextId.modulesItemDisplayInfoFieldsLeftModel);
  R get leftModelSticker => _emit(FoxyTextId.modulesItemDisplayInfoFieldsLeftModelSticker);
  R get lowerArmPap => _emit(FoxyTextId.modulesItemDisplayInfoFieldsLowerArmPap);
  R get lowerLegPixmap => _emit(FoxyTextId.modulesItemDisplayInfoFieldsLowerLegPixmap);
  R get lowerTorsoTexture => _emit(FoxyTextId.modulesItemDisplayInfoFieldsLowerTorsoTexture);
  R get mainIcon => _emit(FoxyTextId.modulesItemDisplayInfoFieldsMainIcon);
  R get particleColorId => _emit(FoxyTextId.modulesItemDisplayInfoFieldsParticleColorId);
  R get rightModel => _emit(FoxyTextId.modulesItemDisplayInfoFieldsRightModel);
  R get rightModelTab => _emit(FoxyTextId.modulesItemDisplayInfoFieldsRightModelTab);
  R get spellVisualId => _emit(FoxyTextId.modulesItemDisplayInfoFieldsSpellVisualId);
  R get subIcon => _emit(FoxyTextId.modulesItemDisplayInfoFieldsSubIcon);
  R get topArmMap => _emit(FoxyTextId.modulesItemDisplayInfoFieldsTopArmMap);
  R get topLegSticker => _emit(FoxyTextId.modulesItemDisplayInfoFieldsTopLegSticker);
  R get upperTorsoTexture => _emit(FoxyTextId.modulesItemDisplayInfoFieldsUpperTorsoTexture);
  R get value0 => _emit(FoxyTextId.modulesItemDisplayInfoFieldsValue0);
  R get value1 => _emit(FoxyTextId.modulesItemDisplayInfoFieldsValue1);
  R get value2 => _emit(FoxyTextId.modulesItemDisplayInfoFieldsValue2);
}

extension type ModulesItemDisplayInfoTitlesTerms<R>._(_Emit<R> _emit) {
  R get armourPatches => _emit(FoxyTextId.modulesItemDisplayInfoTitlesArmourPatches);
  R get geometryAndHelmets => _emit(FoxyTextId.modulesItemDisplayInfoTitlesGeometryAndHelmets);
  R get iconsAndModels => _emit(FoxyTextId.modulesItemDisplayInfoTitlesIconsAndModels);
}

extension type ModulesItemEnchantmentTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesItemEnchantmentTemplateColumnsTerms<R> get columns => ModulesItemEnchantmentTemplateColumnsTerms._(_emit);
  ModulesItemEnchantmentTemplateFieldsTerms<R> get fields => ModulesItemEnchantmentTemplateFieldsTerms._(_emit);
}

extension type ModulesItemEnchantmentTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(FoxyTextId.modulesItemEnchantmentTemplateColumnsChance);
  R get iD => _emit(FoxyTextId.modulesItemEnchantmentTemplateColumnsID);
  R get phraseId => _emit(FoxyTextId.modulesItemEnchantmentTemplateColumnsPhraseId);
  R get referenceType => _emit(FoxyTextId.modulesItemEnchantmentTemplateColumnsReferenceType);
  R get threadName => _emit(FoxyTextId.modulesItemEnchantmentTemplateColumnsThreadName);
}

extension type ModulesItemEnchantmentTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get affixId => _emit(FoxyTextId.modulesItemEnchantmentTemplateFieldsAffixId);
  R get chance => _emit(FoxyTextId.modulesItemEnchantmentTemplateFieldsChance);
  R get ench => _emit(FoxyTextId.modulesItemEnchantmentTemplateFieldsEnch);
  R get entry => _emit(FoxyTextId.modulesItemEnchantmentTemplateFieldsEntry);
  R get randomSuffix => _emit(FoxyTextId.modulesItemEnchantmentTemplateFieldsRandomSuffix);
}

extension type ModulesItemExtendedCostTerms<R>._(_Emit<R> _emit) {
  ModulesItemExtendedCostColumnsTerms<R> get columns => ModulesItemExtendedCostColumnsTerms._(_emit);
  ModulesItemExtendedCostFieldsTerms<R> get fields => ModulesItemExtendedCostFieldsTerms._(_emit);
  R get firstItem => _emit(FoxyTextId.modulesItemExtendedCostFirstItem);
  R get secondItem => _emit(FoxyTextId.modulesItemExtendedCostSecondItem);
  ModulesItemExtendedCostTitlesTerms<R> get titles => ModulesItemExtendedCostTitlesTerms._(_emit);
}

extension type ModulesItemExtendedCostColumnsTerms<R>._(_Emit<R> _emit) {
  R get arenaPoints => _emit(FoxyTextId.modulesItemExtendedCostColumnsArenaPoints);
  R get firstItemCount => _emit(FoxyTextId.modulesItemExtendedCostColumnsFirstItemCount);
  R get honours => _emit(FoxyTextId.modulesItemExtendedCostColumnsHonours);
  R get secondItemCount => _emit(FoxyTextId.modulesItemExtendedCostColumnsSecondItemCount);
}

extension type ModulesItemExtendedCostFieldsTerms<R>._(_Emit<R> _emit) {
  R get arenaBracket => _emit(FoxyTextId.modulesItemExtendedCostFieldsArenaBracket);
  R get arenaPoints => _emit(FoxyTextId.modulesItemExtendedCostFieldsArenaPoints);
  R get honorPoints => _emit(FoxyTextId.modulesItemExtendedCostFieldsHonorPoints);
  R get id => _emit(FoxyTextId.modulesItemExtendedCostFieldsId);
  R get itemCount0 => _emit(FoxyTextId.modulesItemExtendedCostFieldsItemCount0);
  R get itemCount1 => _emit(FoxyTextId.modulesItemExtendedCostFieldsItemCount1);
  R get itemCount2 => _emit(FoxyTextId.modulesItemExtendedCostFieldsItemCount2);
  R get itemCount3 => _emit(FoxyTextId.modulesItemExtendedCostFieldsItemCount3);
  R get itemCount4 => _emit(FoxyTextId.modulesItemExtendedCostFieldsItemCount4);
  R get itemID0 => _emit(FoxyTextId.modulesItemExtendedCostFieldsItemID0);
  R get itemID1 => _emit(FoxyTextId.modulesItemExtendedCostFieldsItemID1);
  R get itemID2 => _emit(FoxyTextId.modulesItemExtendedCostFieldsItemID2);
  R get itemID3 => _emit(FoxyTextId.modulesItemExtendedCostFieldsItemID3);
  R get itemID4 => _emit(FoxyTextId.modulesItemExtendedCostFieldsItemID4);
  R get itemPurchaseGroup => _emit(FoxyTextId.modulesItemExtendedCostFieldsItemPurchaseGroup);
  R get requiredArenaRating => _emit(FoxyTextId.modulesItemExtendedCostFieldsRequiredArenaRating);
}

extension type ModulesItemExtendedCostTitlesTerms<R>._(_Emit<R> _emit) {
  R get itemsRequired => _emit(FoxyTextId.modulesItemExtendedCostTitlesItemsRequired);
  R get restrictionsAndPurchaseGroup => _emit(FoxyTextId.modulesItemExtendedCostTitlesRestrictionsAndPurchaseGroup);
}

extension type ModulesItemRandomPropertiesTerms<R>._(_Emit<R> _emit) {
  ModulesItemRandomPropertiesColumnsTerms<R> get columns => ModulesItemRandomPropertiesColumnsTerms._(_emit);
  ModulesItemRandomPropertiesFieldsTerms<R> get fields => ModulesItemRandomPropertiesFieldsTerms._(_emit);
  ModulesItemRandomPropertiesTitlesTerms<R> get titles => ModulesItemRandomPropertiesTitlesTerms._(_emit);
}

extension type ModulesItemRandomPropertiesColumnsTerms<R>._(_Emit<R> _emit) {
  R get internalName => _emit(FoxyTextId.modulesItemRandomPropertiesColumnsInternalName);
}

extension type ModulesItemRandomPropertiesFieldsTerms<R>._(_Emit<R> _emit) {
  R get enchanting0 => _emit(FoxyTextId.modulesItemRandomPropertiesFieldsEnchanting0);
  R get enchanting1 => _emit(FoxyTextId.modulesItemRandomPropertiesFieldsEnchanting1);
  R get enchanting2 => _emit(FoxyTextId.modulesItemRandomPropertiesFieldsEnchanting2);
  R get enchanting3 => _emit(FoxyTextId.modulesItemRandomPropertiesFieldsEnchanting3);
  R get enchanting4 => _emit(FoxyTextId.modulesItemRandomPropertiesFieldsEnchanting4);
  R get id => _emit(FoxyTextId.modulesItemRandomPropertiesFieldsId);
  R get name => _emit(FoxyTextId.modulesItemRandomPropertiesFieldsName);
  R get nameLangZhCN => _emit(FoxyTextId.modulesItemRandomPropertiesFieldsNameLangZhCN);
}

extension type ModulesItemRandomPropertiesTitlesTerms<R>._(_Emit<R> _emit) {
  R get auxiliaryEffect => _emit(FoxyTextId.modulesItemRandomPropertiesTitlesAuxiliaryEffect);
  R get randomPropertyNameTranslations => _emit(FoxyTextId.modulesItemRandomPropertiesTitlesRandomPropertyNameTranslations);
}

extension type ModulesItemRandomSuffixTerms<R>._(_Emit<R> _emit) {
  ModulesItemRandomSuffixColumnsTerms<R> get columns => ModulesItemRandomSuffixColumnsTerms._(_emit);
  ModulesItemRandomSuffixFieldsTerms<R> get fields => ModulesItemRandomSuffixFieldsTerms._(_emit);
  ModulesItemRandomSuffixTitlesTerms<R> get titles => ModulesItemRandomSuffixTitlesTerms._(_emit);
}

extension type ModulesItemRandomSuffixColumnsTerms<R>._(_Emit<R> _emit) {
  R get internalName => _emit(FoxyTextId.modulesItemRandomSuffixColumnsInternalName);
}

extension type ModulesItemRandomSuffixFieldsTerms<R>._(_Emit<R> _emit) {
  R get enchanting0 => _emit(FoxyTextId.modulesItemRandomSuffixFieldsEnchanting0);
  R get enchanting1 => _emit(FoxyTextId.modulesItemRandomSuffixFieldsEnchanting1);
  R get enchanting2 => _emit(FoxyTextId.modulesItemRandomSuffixFieldsEnchanting2);
  R get enchanting3 => _emit(FoxyTextId.modulesItemRandomSuffixFieldsEnchanting3);
  R get enchanting4 => _emit(FoxyTextId.modulesItemRandomSuffixFieldsEnchanting4);
  R get id => _emit(FoxyTextId.modulesItemRandomSuffixFieldsId);
  R get internalName => _emit(FoxyTextId.modulesItemRandomSuffixFieldsInternalName);
  R get nameLangZhCN => _emit(FoxyTextId.modulesItemRandomSuffixFieldsNameLangZhCN);
  R get value0 => _emit(FoxyTextId.modulesItemRandomSuffixFieldsValue0);
  R get value1 => _emit(FoxyTextId.modulesItemRandomSuffixFieldsValue1);
  R get value2 => _emit(FoxyTextId.modulesItemRandomSuffixFieldsValue2);
  R get value3 => _emit(FoxyTextId.modulesItemRandomSuffixFieldsValue3);
  R get value4 => _emit(FoxyTextId.modulesItemRandomSuffixFieldsValue4);
}

extension type ModulesItemRandomSuffixTitlesTerms<R>._(_Emit<R> _emit) {
  R get enchantmentsAndWeights => _emit(FoxyTextId.modulesItemRandomSuffixTitlesEnchantmentsAndWeights);
  R get randomSuffixNameLocalizes => _emit(FoxyTextId.modulesItemRandomSuffixTitlesRandomSuffixNameLocalizes);
}

extension type ModulesItemSetTerms<R>._(_Emit<R> _emit) {
  ModulesItemSetColumnsTerms<R> get columns => ModulesItemSetColumnsTerms._(_emit);
  ModulesItemSetFieldsTerms<R> get fields => ModulesItemSetFieldsTerms._(_emit);
  ModulesItemSetTitlesTerms<R> get titles => ModulesItemSetTitlesTerms._(_emit);
}

extension type ModulesItemSetColumnsTerms<R>._(_Emit<R> _emit) {
  R get needsSkills => _emit(FoxyTextId.modulesItemSetColumnsNeedsSkills);
  R get reqLevel => _emit(FoxyTextId.modulesItemSetColumnsReqLevel);
}

extension type ModulesItemSetFieldsTerms<R>._(_Emit<R> _emit) {
  R get id => _emit(FoxyTextId.modulesItemSetFieldsId);
  R get item0 => _emit(FoxyTextId.modulesItemSetFieldsItem0);
  R get item1 => _emit(FoxyTextId.modulesItemSetFieldsItem1);
  R get item10 => _emit(FoxyTextId.modulesItemSetFieldsItem10);
  R get item11 => _emit(FoxyTextId.modulesItemSetFieldsItem11);
  R get item12 => _emit(FoxyTextId.modulesItemSetFieldsItem12);
  R get item13 => _emit(FoxyTextId.modulesItemSetFieldsItem13);
  R get item14 => _emit(FoxyTextId.modulesItemSetFieldsItem14);
  R get item15 => _emit(FoxyTextId.modulesItemSetFieldsItem15);
  R get item16 => _emit(FoxyTextId.modulesItemSetFieldsItem16);
  R get item2 => _emit(FoxyTextId.modulesItemSetFieldsItem2);
  R get item3 => _emit(FoxyTextId.modulesItemSetFieldsItem3);
  R get item4 => _emit(FoxyTextId.modulesItemSetFieldsItem4);
  R get item5 => _emit(FoxyTextId.modulesItemSetFieldsItem5);
  R get item6 => _emit(FoxyTextId.modulesItemSetFieldsItem6);
  R get item7 => _emit(FoxyTextId.modulesItemSetFieldsItem7);
  R get item8 => _emit(FoxyTextId.modulesItemSetFieldsItem8);
  R get item9 => _emit(FoxyTextId.modulesItemSetFieldsItem9);
  R get nameLangZhCN => _emit(FoxyTextId.modulesItemSetFieldsNameLangZhCN);
  R get requiredSkill => _emit(FoxyTextId.modulesItemSetFieldsRequiredSkill);
  R get requiredSkillRank => _emit(FoxyTextId.modulesItemSetFieldsRequiredSkillRank);
  R get spell0 => _emit(FoxyTextId.modulesItemSetFieldsSpell0);
  R get spell1 => _emit(FoxyTextId.modulesItemSetFieldsSpell1);
  R get spell2 => _emit(FoxyTextId.modulesItemSetFieldsSpell2);
  R get spell3 => _emit(FoxyTextId.modulesItemSetFieldsSpell3);
  R get spell4 => _emit(FoxyTextId.modulesItemSetFieldsSpell4);
  R get spell5 => _emit(FoxyTextId.modulesItemSetFieldsSpell5);
  R get spell6 => _emit(FoxyTextId.modulesItemSetFieldsSpell6);
  R get spell7 => _emit(FoxyTextId.modulesItemSetFieldsSpell7);
  R get value0 => _emit(FoxyTextId.modulesItemSetFieldsValue0);
  R get value1 => _emit(FoxyTextId.modulesItemSetFieldsValue1);
  R get value2 => _emit(FoxyTextId.modulesItemSetFieldsValue2);
  R get value3 => _emit(FoxyTextId.modulesItemSetFieldsValue3);
  R get value4 => _emit(FoxyTextId.modulesItemSetFieldsValue4);
  R get value5 => _emit(FoxyTextId.modulesItemSetFieldsValue5);
  R get value6 => _emit(FoxyTextId.modulesItemSetFieldsValue6);
  R get value7 => _emit(FoxyTextId.modulesItemSetFieldsValue7);
}

extension type ModulesItemSetTitlesTerms<R>._(_Emit<R> _emit) {
  R get localizePackageNames => _emit(FoxyTextId.modulesItemSetTitlesLocalizePackageNames);
  R get packageEffects => _emit(FoxyTextId.modulesItemSetTitlesPackageEffects);
  R get packages => _emit(FoxyTextId.modulesItemSetTitlesPackages);
}

extension type ModulesItemTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesItemTemplateColumnsTerms<R> get columns => ModulesItemTemplateColumnsTerms._(_emit);
  ModulesItemTemplateFieldsTerms<R> get fields => ModulesItemTemplateFieldsTerms._(_emit);
  R get no => _emit(FoxyTextId.modulesItemTemplateNo);
  R quoteDropTemplate(String reference) => _emit(FoxyTextId.modulesItemTemplateQuoteDropTemplate, [reference]);
  ModulesItemTemplateTitlesTerms<R> get titles => ModulesItemTemplateTitlesTerms._(_emit);
  R get unknown => _emit(FoxyTextId.modulesItemTemplateUnknown);
  R get yes => _emit(FoxyTextId.modulesItemTemplateYes);
}

extension type ModulesItemTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(FoxyTextId.modulesItemTemplateColumnsChance);
  R get count => _emit(FoxyTextId.modulesItemTemplateColumnsCount);
  R get group => _emit(FoxyTextId.modulesItemTemplateColumnsGroup);
  R get itemId => _emit(FoxyTextId.modulesItemTemplateColumnsItemId);
  R get itemLevel => _emit(FoxyTextId.modulesItemTemplateColumnsItemLevel);
  R get itemName => _emit(FoxyTextId.modulesItemTemplateColumnsItemName);
  R get labelClass => _emit(FoxyTextId.modulesItemTemplateColumnsLabelClass);
  R get quest => _emit(FoxyTextId.modulesItemTemplateColumnsQuest);
  R get reqLevel => _emit(FoxyTextId.modulesItemTemplateColumnsReqLevel);
  R get slot => _emit(FoxyTextId.modulesItemTemplateColumnsSlot);
  R get subclass => _emit(FoxyTextId.modulesItemTemplateColumnsSubclass);
}

extension type ModulesItemTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get allowableClass => _emit(FoxyTextId.modulesItemTemplateFieldsAllowableClass);
  R get allowableRace => _emit(FoxyTextId.modulesItemTemplateFieldsAllowableRace);
  R get ammoType => _emit(FoxyTextId.modulesItemTemplateFieldsAmmoType);
  R get arcaneres => _emit(FoxyTextId.modulesItemTemplateFieldsArcaneres);
  R get area => _emit(FoxyTextId.modulesItemTemplateFieldsArea);
  R get armor => _emit(FoxyTextId.modulesItemTemplateFieldsArmor);
  R get armorDamageModifier => _emit(FoxyTextId.modulesItemTemplateFieldsArmorDamageModifier);
  R get bagFamily => _emit(FoxyTextId.modulesItemTemplateFieldsBagFamily);
  R get block => _emit(FoxyTextId.modulesItemTemplateFieldsBlock);
  R get bonding => _emit(FoxyTextId.modulesItemTemplateFieldsBonding);
  R get buyCount => _emit(FoxyTextId.modulesItemTemplateFieldsBuyCount);
  R get buyPrice => _emit(FoxyTextId.modulesItemTemplateFieldsBuyPrice);
  R get category => _emit(FoxyTextId.modulesItemTemplateFieldsCategory);
  R get categoryCooldown => _emit(FoxyTextId.modulesItemTemplateFieldsCategoryCooldown);
  R get chance => _emit(FoxyTextId.modulesItemTemplateFieldsChance);
  R get charges => _emit(FoxyTextId.modulesItemTemplateFieldsCharges);
  R get className => _emit(FoxyTextId.modulesItemTemplateFieldsClassName);
  R get comment => _emit(FoxyTextId.modulesItemTemplateFieldsComment);
  R get containerSlots => _emit(FoxyTextId.modulesItemTemplateFieldsContainerSlots);
  R get cooldown => _emit(FoxyTextId.modulesItemTemplateFieldsCooldown);
  R get delay => _emit(FoxyTextId.modulesItemTemplateFieldsDelay);
  R get description => _emit(FoxyTextId.modulesItemTemplateFieldsDescription);
  R get disenchantID => _emit(FoxyTextId.modulesItemTemplateFieldsDisenchantID);
  R get displayId => _emit(FoxyTextId.modulesItemTemplateFieldsDisplayId);
  R get dmgType1 => _emit(FoxyTextId.modulesItemTemplateFieldsDmgType1);
  R get dmgType2 => _emit(FoxyTextId.modulesItemTemplateFieldsDmgType2);
  R get dmgmax1 => _emit(FoxyTextId.modulesItemTemplateFieldsDmgmax1);
  R get dmgmax2 => _emit(FoxyTextId.modulesItemTemplateFieldsDmgmax2);
  R get dmgmin1 => _emit(FoxyTextId.modulesItemTemplateFieldsDmgmin1);
  R get dmgmin2 => _emit(FoxyTextId.modulesItemTemplateFieldsDmgmin2);
  R get duration => _emit(FoxyTextId.modulesItemTemplateFieldsDuration);
  R get entry => _emit(FoxyTextId.modulesItemTemplateFieldsEntry);
  R get fireres => _emit(FoxyTextId.modulesItemTemplateFieldsFireres);
  R firstType(String firstNumber) => _emit(FoxyTextId.modulesItemTemplateFieldsFirstType, [firstNumber]);
  R firstValue(String firstNumber) => _emit(FoxyTextId.modulesItemTemplateFieldsFirstValue, [firstNumber]);
  R get flags => _emit(FoxyTextId.modulesItemTemplateFieldsFlags);
  R get flagsCustom => _emit(FoxyTextId.modulesItemTemplateFieldsFlagsCustom);
  R get flagsExtra => _emit(FoxyTextId.modulesItemTemplateFieldsFlagsExtra);
  R get foodType => _emit(FoxyTextId.modulesItemTemplateFieldsFoodType);
  R get frostres => _emit(FoxyTextId.modulesItemTemplateFieldsFrostres);
  R get gemProperties => _emit(FoxyTextId.modulesItemTemplateFieldsGemProperties);
  R get groupId => _emit(FoxyTextId.modulesItemTemplateFieldsGroupId);
  R get holidayId => _emit(FoxyTextId.modulesItemTemplateFieldsHolidayId);
  R get holyres => _emit(FoxyTextId.modulesItemTemplateFieldsHolyres);
  R get inventoryType => _emit(FoxyTextId.modulesItemTemplateFieldsInventoryType);
  R get item => _emit(FoxyTextId.modulesItemTemplateFieldsItem);
  R get itemLevel => _emit(FoxyTextId.modulesItemTemplateFieldsItemLevel);
  R get itemLimitCategory => _emit(FoxyTextId.modulesItemTemplateFieldsItemLimitCategory);
  R get itemset => _emit(FoxyTextId.modulesItemTemplateFieldsItemset);
  R get languageId => _emit(FoxyTextId.modulesItemTemplateFieldsLanguageId);
  R get lockid => _emit(FoxyTextId.modulesItemTemplateFieldsLockid);
  R get lootEntry => _emit(FoxyTextId.modulesItemTemplateFieldsLootEntry);
  R get lootItemId => _emit(FoxyTextId.modulesItemTemplateFieldsLootItemId);
  R get lootMode => _emit(FoxyTextId.modulesItemTemplateFieldsLootMode);
  R get mapId => _emit(FoxyTextId.modulesItemTemplateFieldsMapId);
  R get material => _emit(FoxyTextId.modulesItemTemplateFieldsMaterial);
  R get maxCount => _emit(FoxyTextId.modulesItemTemplateFieldsMaxCount);
  R get maxDurability => _emit(FoxyTextId.modulesItemTemplateFieldsMaxDurability);
  R get maxMoneyLoot => _emit(FoxyTextId.modulesItemTemplateFieldsMaxMoneyLoot);
  R get maxOwned => _emit(FoxyTextId.modulesItemTemplateFieldsMaxOwned);
  R get minCount => _emit(FoxyTextId.modulesItemTemplateFieldsMinCount);
  R get minMoneyLoot => _emit(FoxyTextId.modulesItemTemplateFieldsMinMoneyLoot);
  R get name => _emit(FoxyTextId.modulesItemTemplateFieldsName);
  R get natureres => _emit(FoxyTextId.modulesItemTemplateFieldsNatureres);
  R get pageMaterial => _emit(FoxyTextId.modulesItemTemplateFieldsPageMaterial);
  R get pageText => _emit(FoxyTextId.modulesItemTemplateFieldsPageText);
  R get ppmRate => _emit(FoxyTextId.modulesItemTemplateFieldsPpmRate);
  R get quality => _emit(FoxyTextId.modulesItemTemplateFieldsQuality);
  R get questRequired => _emit(FoxyTextId.modulesItemTemplateFieldsQuestRequired);
  R get randomProperty => _emit(FoxyTextId.modulesItemTemplateFieldsRandomProperty);
  R get randomSuffix => _emit(FoxyTextId.modulesItemTemplateFieldsRandomSuffix);
  R get rangedModRange => _emit(FoxyTextId.modulesItemTemplateFieldsRangedModRange);
  R get reference => _emit(FoxyTextId.modulesItemTemplateFieldsReference);
  R get requiredCityRank => _emit(FoxyTextId.modulesItemTemplateFieldsRequiredCityRank);
  R get requiredDisenchantSkill => _emit(FoxyTextId.modulesItemTemplateFieldsRequiredDisenchantSkill);
  R get requiredLevel => _emit(FoxyTextId.modulesItemTemplateFieldsRequiredLevel);
  R get requiredReputationFaction => _emit(FoxyTextId.modulesItemTemplateFieldsRequiredReputationFaction);
  R get requiredReputationRank => _emit(FoxyTextId.modulesItemTemplateFieldsRequiredReputationRank);
  R get requiredSkill => _emit(FoxyTextId.modulesItemTemplateFieldsRequiredSkill);
  R get requiredSkillRank => _emit(FoxyTextId.modulesItemTemplateFieldsRequiredSkillRank);
  R get requiredSpell => _emit(FoxyTextId.modulesItemTemplateFieldsRequiredSpell);
  R get requiredhonorrank => _emit(FoxyTextId.modulesItemTemplateFieldsRequiredhonorrank);
  R get scalingStatDistribution => _emit(FoxyTextId.modulesItemTemplateFieldsScalingStatDistribution);
  R get scalingStatValue => _emit(FoxyTextId.modulesItemTemplateFieldsScalingStatValue);
  R get scriptName => _emit(FoxyTextId.modulesItemTemplateFieldsScriptName);
  R secondType(String secondNumber) => _emit(FoxyTextId.modulesItemTemplateFieldsSecondType, [secondNumber]);
  R secondValue(String secondNumber) => _emit(FoxyTextId.modulesItemTemplateFieldsSecondValue, [secondNumber]);
  R get sellPrice => _emit(FoxyTextId.modulesItemTemplateFieldsSellPrice);
  R get shadowres => _emit(FoxyTextId.modulesItemTemplateFieldsShadowres);
  R get sheath => _emit(FoxyTextId.modulesItemTemplateFieldsSheath);
  R get socketBonus => _emit(FoxyTextId.modulesItemTemplateFieldsSocketBonus);
  R get socketColor1 => _emit(FoxyTextId.modulesItemTemplateFieldsSocketColor1);
  R get socketColor2 => _emit(FoxyTextId.modulesItemTemplateFieldsSocketColor2);
  R get socketColor3 => _emit(FoxyTextId.modulesItemTemplateFieldsSocketColor3);
  R get socketContent1 => _emit(FoxyTextId.modulesItemTemplateFieldsSocketContent1);
  R get socketContent2 => _emit(FoxyTextId.modulesItemTemplateFieldsSocketContent2);
  R get socketContent3 => _emit(FoxyTextId.modulesItemTemplateFieldsSocketContent3);
  R get soundOverrideSubclass => _emit(FoxyTextId.modulesItemTemplateFieldsSoundOverrideSubclass);
  R spellNumber(String number) => _emit(FoxyTextId.modulesItemTemplateFieldsSpellNumber, [number]);
  R get stackable => _emit(FoxyTextId.modulesItemTemplateFieldsStackable);
  R get startquest => _emit(FoxyTextId.modulesItemTemplateFieldsStartquest);
  R get subclass => _emit(FoxyTextId.modulesItemTemplateFieldsSubclass);
  R get totemCategory => _emit(FoxyTextId.modulesItemTemplateFieldsTotemCategory);
  R get trigger => _emit(FoxyTextId.modulesItemTemplateFieldsTrigger);
  R get verifiedBuild => _emit(FoxyTextId.modulesItemTemplateFieldsVerifiedBuild);
}

extension type ModulesItemTemplateTitlesTerms<R>._(_Emit<R> _emit) {
  R get addDrop => _emit(FoxyTextId.modulesItemTemplateTitlesAddDrop);
  R get booksAndScripts => _emit(FoxyTextId.modulesItemTemplateTitlesBooksAndScripts);
  R get containersAndMiscellaneous => _emit(FoxyTextId.modulesItemTemplateTitlesContainersAndMiscellaneous);
  R get damageAndArmor => _emit(FoxyTextId.modulesItemTemplateTitlesDamageAndArmor);
  R get editFall => _emit(FoxyTextId.modulesItemTemplateTitlesEditFall);
  R get flags => _emit(FoxyTextId.modulesItemTemplateTitlesFlags);
  R magicTriggerType(String number) => _emit(FoxyTextId.modulesItemTemplateTitlesMagicTriggerType, [number]);
  R get needs => _emit(FoxyTextId.modulesItemTemplateTitlesNeeds);
  R get pricesAndQuantities => _emit(FoxyTextId.modulesItemTemplateTitlesPricesAndQuantities);
  R propertiesType(String firstNumber) => _emit(FoxyTextId.modulesItemTemplateTitlesPropertiesType, [firstNumber]);
  R get resistances => _emit(FoxyTextId.modulesItemTemplateTitlesResistances);
  R secondStatType(String secondNumber) => _emit(FoxyTextId.modulesItemTemplateTitlesSecondStatType, [secondNumber]);
  R get setsAndRandomEnchantments => _emit(FoxyTextId.modulesItemTemplateTitlesSetsAndRandomEnchantments);
  R get socketsAndGems => _emit(FoxyTextId.modulesItemTemplateTitlesSocketsAndGems);
  R get spell => _emit(FoxyTextId.modulesItemTemplateTitlesSpell);
  R get statsAndScaling => _emit(FoxyTextId.modulesItemTemplateTitlesStatsAndScaling);
}

extension type ModulesLootTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesLootTemplateColumnsTerms<R> get columns => ModulesLootTemplateColumnsTerms._(_emit);
  ModulesLootTemplateFieldsTerms<R> get fields => ModulesLootTemplateFieldsTerms._(_emit);
  R rQuoteFallingTemplate(String reference) => _emit(FoxyTextId.modulesLootTemplateRQuoteFallingTemplate, [reference]);
}

extension type ModulesLootTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(FoxyTextId.modulesLootTemplateColumnsChance);
  R get groupId => _emit(FoxyTextId.modulesLootTemplateColumnsGroupId);
  R get itemLineMarking => _emit(FoxyTextId.modulesLootTemplateColumnsItemLineMarking);
  R get numberRange => _emit(FoxyTextId.modulesLootTemplateColumnsNumberRange);
  R get referenceTemplates => _emit(FoxyTextId.modulesLootTemplateColumnsReferenceTemplates);
  R get templateId => _emit(FoxyTextId.modulesLootTemplateColumnsTemplateId);
}

extension type ModulesLootTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(FoxyTextId.modulesLootTemplateFieldsChance);
  R get comment => _emit(FoxyTextId.modulesLootTemplateFieldsComment);
  R get entry => _emit(FoxyTextId.modulesLootTemplateFieldsEntry);
  R get groupId => _emit(FoxyTextId.modulesLootTemplateFieldsGroupId);
  R get item => _emit(FoxyTextId.modulesLootTemplateFieldsItem);
  R get lootItemId => _emit(FoxyTextId.modulesLootTemplateFieldsLootItemId);
  R get lootMode => _emit(FoxyTextId.modulesLootTemplateFieldsLootMode);
  R get maxCount => _emit(FoxyTextId.modulesLootTemplateFieldsMaxCount);
  R get minCount => _emit(FoxyTextId.modulesLootTemplateFieldsMinCount);
  R get questRequired => _emit(FoxyTextId.modulesLootTemplateFieldsQuestRequired);
  R get reference => _emit(FoxyTextId.modulesLootTemplateFieldsReference);
}

extension type ModulesMailLootTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesMailLootTemplateColumnsTerms<R> get columns => ModulesMailLootTemplateColumnsTerms._(_emit);
  ModulesMailLootTemplateFieldsTerms<R> get fields => ModulesMailLootTemplateFieldsTerms._(_emit);
  R rQuoteFallingTemplate(String reference) => _emit(FoxyTextId.modulesMailLootTemplateRQuoteFallingTemplate, [reference]);
}

extension type ModulesMailLootTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(FoxyTextId.modulesMailLootTemplateColumnsChance);
  R get itemLineMarking => _emit(FoxyTextId.modulesMailLootTemplateColumnsItemLineMarking);
  R get mailTheme => _emit(FoxyTextId.modulesMailLootTemplateColumnsMailTheme);
  R get maxCount => _emit(FoxyTextId.modulesMailLootTemplateColumnsMaxCount);
  R get minCount => _emit(FoxyTextId.modulesMailLootTemplateColumnsMinCount);
  R get referenceTemplates => _emit(FoxyTextId.modulesMailLootTemplateColumnsReferenceTemplates);
}

extension type ModulesMailLootTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(FoxyTextId.modulesMailLootTemplateFieldsChance);
  R get comment => _emit(FoxyTextId.modulesMailLootTemplateFieldsComment);
  R get entry => _emit(FoxyTextId.modulesMailLootTemplateFieldsEntry);
  R get groupId => _emit(FoxyTextId.modulesMailLootTemplateFieldsGroupId);
  R get item => _emit(FoxyTextId.modulesMailLootTemplateFieldsItem);
  R get lootItemId => _emit(FoxyTextId.modulesMailLootTemplateFieldsLootItemId);
  R get lootMode => _emit(FoxyTextId.modulesMailLootTemplateFieldsLootMode);
  R get maxCount => _emit(FoxyTextId.modulesMailLootTemplateFieldsMaxCount);
  R get minCount => _emit(FoxyTextId.modulesMailLootTemplateFieldsMinCount);
  R get questRequired => _emit(FoxyTextId.modulesMailLootTemplateFieldsQuestRequired);
  R get reference => _emit(FoxyTextId.modulesMailLootTemplateFieldsReference);
}

extension type ModulesNpcTextTerms<R>._(_Emit<R> _emit) {
  ModulesNpcTextColumnsTerms<R> get columns => ModulesNpcTextColumnsTerms._(_emit);
  ModulesNpcTextFieldsTerms<R> get fields => ModulesNpcTextFieldsTerms._(_emit);
  ModulesNpcTextTitlesTerms<R> get titles => ModulesNpcTextTitlesTerms._(_emit);
}

extension type ModulesNpcTextColumnsTerms<R>._(_Emit<R> _emit) {
  R get firstText => _emit(FoxyTextId.modulesNpcTextColumnsFirstText);
  R get secondText => _emit(FoxyTextId.modulesNpcTextColumnsSecondText);
}

extension type ModulesNpcTextFieldsTerms<R>._(_Emit<R> _emit) {
  R get broadcast => _emit(FoxyTextId.modulesNpcTextFieldsBroadcast);
  R get delay1 => _emit(FoxyTextId.modulesNpcTextFieldsDelay1);
  R get delay2 => _emit(FoxyTextId.modulesNpcTextFieldsDelay2);
  R get delay3 => _emit(FoxyTextId.modulesNpcTextFieldsDelay3);
  R get emote1 => _emit(FoxyTextId.modulesNpcTextFieldsEmote1);
  R get emote2 => _emit(FoxyTextId.modulesNpcTextFieldsEmote2);
  R get emote3 => _emit(FoxyTextId.modulesNpcTextFieldsEmote3);
  R get id => _emit(FoxyTextId.modulesNpcTextFieldsId);
  R get language => _emit(FoxyTextId.modulesNpcTextFieldsLanguage);
  R get probability => _emit(FoxyTextId.modulesNpcTextFieldsProbability);
  R get text0 => _emit(FoxyTextId.modulesNpcTextFieldsText0);
  R get text1 => _emit(FoxyTextId.modulesNpcTextFieldsText1);
  R get verifiedBuild => _emit(FoxyTextId.modulesNpcTextFieldsVerifiedBuild);
}

extension type ModulesNpcTextTitlesTerms<R>._(_Emit<R> _emit) {
  R firstVariantText(String labelIndex) => _emit(FoxyTextId.modulesNpcTextTitlesFirstVariantText, [labelIndex]);
  R group(String labelIndex) => _emit(FoxyTextId.modulesNpcTextTitlesGroup, [labelIndex]);
  R secondVariantText(String labelIndex) => _emit(FoxyTextId.modulesNpcTextTitlesSecondVariantText, [labelIndex]);
  R textLanguage(String labelIndex) => _emit(FoxyTextId.modulesNpcTextTitlesTextLanguage, [labelIndex]);
}

extension type ModulesNpcVendorTerms<R>._(_Emit<R> _emit) {
  ModulesNpcVendorColumnsTerms<R> get columns => ModulesNpcVendorColumnsTerms._(_emit);
  ModulesNpcVendorFieldsTerms<R> get fields => ModulesNpcVendorFieldsTerms._(_emit);
  R get openCreatureTemplate => _emit(FoxyTextId.modulesNpcVendorOpenCreatureTemplate);
  R get unlimited => _emit(FoxyTextId.modulesNpcVendorUnlimited);
}

extension type ModulesNpcVendorColumnsTerms<R>._(_Emit<R> _emit) {
  R get biologicalTemplateId => _emit(FoxyTextId.modulesNpcVendorColumnsBiologicalTemplateId);
  R get extendedCostId => _emit(FoxyTextId.modulesNpcVendorColumnsExtendedCostId);
  R get inventoryCeiling => _emit(FoxyTextId.modulesNpcVendorColumnsInventoryCeiling);
  R get itemOrList => _emit(FoxyTextId.modulesNpcVendorColumnsItemOrList);
  R get sortingCommodities => _emit(FoxyTextId.modulesNpcVendorColumnsSortingCommodities);
  R get vendorName => _emit(FoxyTextId.modulesNpcVendorColumnsVendorName);
}

extension type ModulesNpcVendorFieldsTerms<R>._(_Emit<R> _emit) {
  R get entry => _emit(FoxyTextId.modulesNpcVendorFieldsEntry);
  R get extendedCost => _emit(FoxyTextId.modulesNpcVendorFieldsExtendedCost);
  R get incrtime => _emit(FoxyTextId.modulesNpcVendorFieldsIncrtime);
  R get item => _emit(FoxyTextId.modulesNpcVendorFieldsItem);
  R get maxcount => _emit(FoxyTextId.modulesNpcVendorFieldsMaxcount);
  R get slot => _emit(FoxyTextId.modulesNpcVendorFieldsSlot);
  R get verifiedBuild => _emit(FoxyTextId.modulesNpcVendorFieldsVerifiedBuild);
}

extension type ModulesPageTextTerms<R>._(_Emit<R> _emit) {
  ModulesPageTextColumnsTerms<R> get columns => ModulesPageTextColumnsTerms._(_emit);
  ModulesPageTextFieldsTerms<R> get fields => ModulesPageTextFieldsTerms._(_emit);
}

extension type ModulesPageTextColumnsTerms<R>._(_Emit<R> _emit) {
  R get nextPageId => _emit(FoxyTextId.modulesPageTextColumnsNextPageId);
  R get text => _emit(FoxyTextId.modulesPageTextColumnsText);
}

extension type ModulesPageTextFieldsTerms<R>._(_Emit<R> _emit) {
  R get id => _emit(FoxyTextId.modulesPageTextFieldsId);
  R get nextPageID => _emit(FoxyTextId.modulesPageTextFieldsNextPageID);
  R get text => _emit(FoxyTextId.modulesPageTextFieldsText);
  R get verifiedBuild => _emit(FoxyTextId.modulesPageTextFieldsVerifiedBuild);
}

extension type ModulesPlayerCreateInfoTerms<R>._(_Emit<R> _emit) {
  R get addLoginApplication => _emit(FoxyTextId.modulesPlayerCreateInfoAddLoginApplication);
  ModulesPlayerCreateInfoColumnsTerms<R> get columns => ModulesPlayerCreateInfoColumnsTerms._(_emit);
  R get editLoginApplication => _emit(FoxyTextId.modulesPlayerCreateInfoEditLoginApplication);
  R get editorialSkills => _emit(FoxyTextId.modulesPlayerCreateInfoEditorialSkills);
  ModulesPlayerCreateInfoFieldsTerms<R> get fields => ModulesPlayerCreateInfoFieldsTerms._(_emit);
  R get newSkills => _emit(FoxyTextId.modulesPlayerCreateInfoNewSkills);
  ModulesPlayerCreateInfoTitlesTerms<R> get titles => ModulesPlayerCreateInfoTitlesTerms._(_emit);
}

extension type ModulesPlayerCreateInfoColumnsTerms<R>._(_Emit<R> _emit) {
  R get actions => _emit(FoxyTextId.modulesPlayerCreateInfoColumnsActions);
  R get area => _emit(FoxyTextId.modulesPlayerCreateInfoColumnsArea);
  R get button => _emit(FoxyTextId.modulesPlayerCreateInfoColumnsButton);
  R get classMask => _emit(FoxyTextId.modulesPlayerCreateInfoColumnsClassMask);
  R get comment => _emit(FoxyTextId.modulesPlayerCreateInfoColumnsComment);
  R get coordinates => _emit(FoxyTextId.modulesPlayerCreateInfoColumnsCoordinates);
  R get count => _emit(FoxyTextId.modulesPlayerCreateInfoColumnsCount);
  R get itemId => _emit(FoxyTextId.modulesPlayerCreateInfoColumnsItemId);
  R get itemName => _emit(FoxyTextId.modulesPlayerCreateInfoColumnsItemName);
  R get labelClass => _emit(FoxyTextId.modulesPlayerCreateInfoColumnsLabelClass);
  R get magicName => _emit(FoxyTextId.modulesPlayerCreateInfoColumnsMagicName);
  R get map => _emit(FoxyTextId.modulesPlayerCreateInfoColumnsMap);
  R get order => _emit(FoxyTextId.modulesPlayerCreateInfoColumnsOrder);
  R get race => _emit(FoxyTextId.modulesPlayerCreateInfoColumnsRace);
  R get raceMask => _emit(FoxyTextId.modulesPlayerCreateInfoColumnsRaceMask);
  R get skill => _emit(FoxyTextId.modulesPlayerCreateInfoColumnsSkill);
  R get skillsName => _emit(FoxyTextId.modulesPlayerCreateInfoColumnsSkillsName);
  R get spell => _emit(FoxyTextId.modulesPlayerCreateInfoColumnsSpell);
  R get type => _emit(FoxyTextId.modulesPlayerCreateInfoColumnsType);
}

extension type ModulesPlayerCreateInfoFieldsTerms<R>._(_Emit<R> _emit) {
  R get actions => _emit(FoxyTextId.modulesPlayerCreateInfoFieldsActions);
  R get amount => _emit(FoxyTextId.modulesPlayerCreateInfoFieldsAmount);
  R get button => _emit(FoxyTextId.modulesPlayerCreateInfoFieldsButton);
  R get classMask => _emit(FoxyTextId.modulesPlayerCreateInfoFieldsClassMask);
  R get comment => _emit(FoxyTextId.modulesPlayerCreateInfoFieldsComment);
  R get itemid => _emit(FoxyTextId.modulesPlayerCreateInfoFieldsItemid);
  R get labelClass => _emit(FoxyTextId.modulesPlayerCreateInfoFieldsLabelClass);
  R get map => _emit(FoxyTextId.modulesPlayerCreateInfoFieldsMap);
  R get note => _emit(FoxyTextId.modulesPlayerCreateInfoFieldsNote);
  R get orientation => _emit(FoxyTextId.modulesPlayerCreateInfoFieldsOrientation);
  R get positionx => _emit(FoxyTextId.modulesPlayerCreateInfoFieldsPositionx);
  R get positiony => _emit(FoxyTextId.modulesPlayerCreateInfoFieldsPositiony);
  R get positionz => _emit(FoxyTextId.modulesPlayerCreateInfoFieldsPositionz);
  R get race => _emit(FoxyTextId.modulesPlayerCreateInfoFieldsRace);
  R get raceMask => _emit(FoxyTextId.modulesPlayerCreateInfoFieldsRaceMask);
  R get rank => _emit(FoxyTextId.modulesPlayerCreateInfoFieldsRank);
  R get skill => _emit(FoxyTextId.modulesPlayerCreateInfoFieldsSkill);
  R get spell => _emit(FoxyTextId.modulesPlayerCreateInfoFieldsSpell);
  R get type => _emit(FoxyTextId.modulesPlayerCreateInfoFieldsType);
  R get zone => _emit(FoxyTextId.modulesPlayerCreateInfoFieldsZone);
}

extension type ModulesPlayerCreateInfoTitlesTerms<R>._(_Emit<R> _emit) {
  R get addAction => _emit(FoxyTextId.modulesPlayerCreateInfoTitlesAddAction);
  R get addCustomSpell => _emit(FoxyTextId.modulesPlayerCreateInfoTitlesAddCustomSpell);
  R get addStartItem => _emit(FoxyTextId.modulesPlayerCreateInfoTitlesAddStartItem);
  R get editActions => _emit(FoxyTextId.modulesPlayerCreateInfoTitlesEditActions);
  R get editCustomSpell => _emit(FoxyTextId.modulesPlayerCreateInfoTitlesEditCustomSpell);
  R get editStartItem => _emit(FoxyTextId.modulesPlayerCreateInfoTitlesEditStartItem);
}

extension type ModulesPoolTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesPoolTemplateColumnsTerms<R> get columns => ModulesPoolTemplateColumnsTerms._(_emit);
  ModulesPoolTemplateFieldsTerms<R> get fields => ModulesPoolTemplateFieldsTerms._(_emit);
  ModulesPoolTemplateTitlesTerms<R> get titles => ModulesPoolTemplateTitlesTerms._(_emit);
  R get unlimited => _emit(FoxyTextId.modulesPoolTemplateUnlimited);
  R get value => _emit(FoxyTextId.modulesPoolTemplateValue);
}

extension type ModulesPoolTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get annotations => _emit(FoxyTextId.modulesPoolTemplateColumnsAnnotations);
  R get biologicalGuid => _emit(FoxyTextId.modulesPoolTemplateColumnsBiologicalGuid);
  R get creatureTemplate => _emit(FoxyTextId.modulesPoolTemplateColumnsCreatureTemplate);
  R get koizumiDescription => _emit(FoxyTextId.modulesPoolTemplateColumnsKoizumiDescription);
  R get objectGuid => _emit(FoxyTextId.modulesPoolTemplateColumnsObjectGuid);
  R get objectTemplate => _emit(FoxyTextId.modulesPoolTemplateColumnsObjectTemplate);
  R get questId => _emit(FoxyTextId.modulesPoolTemplateColumnsQuestId);
  R get refreshCaps => _emit(FoxyTextId.modulesPoolTemplateColumnsRefreshCaps);
  R get strengthProbability => _emit(FoxyTextId.modulesPoolTemplateColumnsStrengthProbability);
  R get subpool => _emit(FoxyTextId.modulesPoolTemplateColumnsSubpool);
  R get taskName => _emit(FoxyTextId.modulesPoolTemplateColumnsTaskName);
}

extension type ModulesPoolTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(FoxyTextId.modulesPoolTemplateFieldsChance);
  R get description => _emit(FoxyTextId.modulesPoolTemplateFieldsDescription);
  R get entry => _emit(FoxyTextId.modulesPoolTemplateFieldsEntry);
  R get gameObjectGuid => _emit(FoxyTextId.modulesPoolTemplateFieldsGameObjectGuid);
  R get guid => _emit(FoxyTextId.modulesPoolTemplateFieldsGuid);
  R get maxLimit => _emit(FoxyTextId.modulesPoolTemplateFieldsMaxLimit);
  R get motherPool => _emit(FoxyTextId.modulesPoolTemplateFieldsMotherPool);
  R get poolEntry => _emit(FoxyTextId.modulesPoolTemplateFieldsPoolEntry);
  R get poolId => _emit(FoxyTextId.modulesPoolTemplateFieldsPoolId);
  R get templateEntry => _emit(FoxyTextId.modulesPoolTemplateFieldsTemplateEntry);
}

extension type ModulesPoolTemplateTitlesTerms<R>._(_Emit<R> _emit) {
  R get addCreatureMember => _emit(FoxyTextId.modulesPoolTemplateTitlesAddCreatureMember);
  R get addGameObjectMember => _emit(FoxyTextId.modulesPoolTemplateTitlesAddGameObjectMember);
  R get addSubpoolMember => _emit(FoxyTextId.modulesPoolTemplateTitlesAddSubpoolMember);
  R get editCreatureMember => _emit(FoxyTextId.modulesPoolTemplateTitlesEditCreatureMember);
  R get editObjectMembers => _emit(FoxyTextId.modulesPoolTemplateTitlesEditObjectMembers);
  R get editSubpoolMember => _emit(FoxyTextId.modulesPoolTemplateTitlesEditSubpoolMember);
  R get editTaskMember => _emit(FoxyTextId.modulesPoolTemplateTitlesEditTaskMember);
  R get newTaskMembers => _emit(FoxyTextId.modulesPoolTemplateTitlesNewTaskMembers);
}

extension type ModulesQuestFactionRewardTerms<R>._(_Emit<R> _emit) {
  ModulesQuestFactionRewardColumnsTerms<R> get columns => ModulesQuestFactionRewardColumnsTerms._(_emit);
  ModulesQuestFactionRewardFieldsTerms<R> get fields => ModulesQuestFactionRewardFieldsTerms._(_emit);
  ModulesQuestFactionRewardTitlesTerms<R> get titles => ModulesQuestFactionRewardTitlesTerms._(_emit);
}

extension type ModulesQuestFactionRewardColumnsTerms<R>._(_Emit<R> _emit) {
  R get conditionDifficultyId0 => _emit(FoxyTextId.modulesQuestFactionRewardColumnsConditionDifficultyId0);
  R get conditionDifficultyId1 => _emit(FoxyTextId.modulesQuestFactionRewardColumnsConditionDifficultyId1);
  R get conditionDifficultyId2 => _emit(FoxyTextId.modulesQuestFactionRewardColumnsConditionDifficultyId2);
  R get conditionDifficultyId3 => _emit(FoxyTextId.modulesQuestFactionRewardColumnsConditionDifficultyId3);
  R get conditionDifficultyId4 => _emit(FoxyTextId.modulesQuestFactionRewardColumnsConditionDifficultyId4);
  R get conditionDifficultyId5 => _emit(FoxyTextId.modulesQuestFactionRewardColumnsConditionDifficultyId5);
  R get conditionDifficultyId6 => _emit(FoxyTextId.modulesQuestFactionRewardColumnsConditionDifficultyId6);
  R get conditionDifficultyId7 => _emit(FoxyTextId.modulesQuestFactionRewardColumnsConditionDifficultyId7);
  R get conditionDifficultyId8 => _emit(FoxyTextId.modulesQuestFactionRewardColumnsConditionDifficultyId8);
  R get conditionDifficultyId9 => _emit(FoxyTextId.modulesQuestFactionRewardColumnsConditionDifficultyId9);
}

extension type ModulesQuestFactionRewardFieldsTerms<R>._(_Emit<R> _emit) {
  R get difficulty0 => _emit(FoxyTextId.modulesQuestFactionRewardFieldsDifficulty0);
  R get difficulty1 => _emit(FoxyTextId.modulesQuestFactionRewardFieldsDifficulty1);
  R get difficulty2 => _emit(FoxyTextId.modulesQuestFactionRewardFieldsDifficulty2);
  R get difficulty3 => _emit(FoxyTextId.modulesQuestFactionRewardFieldsDifficulty3);
  R get difficulty4 => _emit(FoxyTextId.modulesQuestFactionRewardFieldsDifficulty4);
  R get difficulty5 => _emit(FoxyTextId.modulesQuestFactionRewardFieldsDifficulty5);
  R get difficulty6 => _emit(FoxyTextId.modulesQuestFactionRewardFieldsDifficulty6);
  R get difficulty7 => _emit(FoxyTextId.modulesQuestFactionRewardFieldsDifficulty7);
  R get difficulty8 => _emit(FoxyTextId.modulesQuestFactionRewardFieldsDifficulty8);
  R get difficulty9 => _emit(FoxyTextId.modulesQuestFactionRewardFieldsDifficulty9);
  R get id => _emit(FoxyTextId.modulesQuestFactionRewardFieldsId);
}

extension type ModulesQuestFactionRewardTitlesTerms<R>._(_Emit<R> _emit) {
  R get honourRewardValue => _emit(FoxyTextId.modulesQuestFactionRewardTitlesHonourRewardValue);
}

extension type ModulesQuestInfoTerms<R>._(_Emit<R> _emit) {
  ModulesQuestInfoFieldsTerms<R> get fields => ModulesQuestInfoFieldsTerms._(_emit);
  ModulesQuestInfoTitlesTerms<R> get titles => ModulesQuestInfoTitlesTerms._(_emit);
}

extension type ModulesQuestInfoFieldsTerms<R>._(_Emit<R> _emit) {
  R get id => _emit(FoxyTextId.modulesQuestInfoFieldsId);
  R get infoNamelangFlags => _emit(FoxyTextId.modulesQuestInfoFieldsInfoNamelangFlags);
  R get name => _emit(FoxyTextId.modulesQuestInfoFieldsName);
}

extension type ModulesQuestInfoTitlesTerms<R>._(_Emit<R> _emit) {
  R get questTypeNameTranslations => _emit(FoxyTextId.modulesQuestInfoTitlesQuestTypeNameTranslations);
}

extension type ModulesQuestSortTerms<R>._(_Emit<R> _emit) {
  ModulesQuestSortFieldsTerms<R> get fields => ModulesQuestSortFieldsTerms._(_emit);
  ModulesQuestSortTitlesTerms<R> get titles => ModulesQuestSortTitlesTerms._(_emit);
}

extension type ModulesQuestSortFieldsTerms<R>._(_Emit<R> _emit) {
  R get id => _emit(FoxyTextId.modulesQuestSortFieldsId);
  R get name => _emit(FoxyTextId.modulesQuestSortFieldsName);
  R get sortNamelangFlags => _emit(FoxyTextId.modulesQuestSortFieldsSortNamelangFlags);
}

extension type ModulesQuestSortTitlesTerms<R>._(_Emit<R> _emit) {
  R get localizeTaskCatalogueNames => _emit(FoxyTextId.modulesQuestSortTitlesLocalizeTaskCatalogueNames);
}

extension type ModulesQuestTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesQuestTemplateColumnsTerms<R> get columns => ModulesQuestTemplateColumnsTerms._(_emit);
  ModulesQuestTemplateFieldsTerms<R> get fields => ModulesQuestTemplateFieldsTerms._(_emit);
  ModulesQuestTemplateTitlesTerms<R> get titles => ModulesQuestTemplateTitlesTerms._(_emit);
}

extension type ModulesQuestTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get level => _emit(FoxyTextId.modulesQuestTemplateColumnsLevel);
  R get linkage => _emit(FoxyTextId.modulesQuestTemplateColumnsLinkage);
  R get minLevel => _emit(FoxyTextId.modulesQuestTemplateColumnsMinLevel);
  R get questId => _emit(FoxyTextId.modulesQuestTemplateColumnsQuestId);
  R get taskTitle => _emit(FoxyTextId.modulesQuestTemplateColumnsTaskTitle);
  R get title => _emit(FoxyTextId.modulesQuestTemplateColumnsTitle);
}

extension type ModulesQuestTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get allowableClasses => _emit(FoxyTextId.modulesQuestTemplateFieldsAllowableClasses);
  R get allowableRaces => _emit(FoxyTextId.modulesQuestTemplateFieldsAllowableRaces);
  R get areaDescription => _emit(FoxyTextId.modulesQuestTemplateFieldsAreaDescription);
  R get breadcrumbForQuestId => _emit(FoxyTextId.modulesQuestTemplateFieldsBreadcrumbForQuestId);
  R get completionText => _emit(FoxyTextId.modulesQuestTemplateFieldsCompletionText);
  R get emote1 => _emit(FoxyTextId.modulesQuestTemplateFieldsEmote1);
  R get emote2 => _emit(FoxyTextId.modulesQuestTemplateFieldsEmote2);
  R get emote3 => _emit(FoxyTextId.modulesQuestTemplateFieldsEmote3);
  R get emote4 => _emit(FoxyTextId.modulesQuestTemplateFieldsEmote4);
  R get emoteDelay1 => _emit(FoxyTextId.modulesQuestTemplateFieldsEmoteDelay1);
  R get emoteDelay2 => _emit(FoxyTextId.modulesQuestTemplateFieldsEmoteDelay2);
  R get emoteDelay3 => _emit(FoxyTextId.modulesQuestTemplateFieldsEmoteDelay3);
  R get emoteDelay4 => _emit(FoxyTextId.modulesQuestTemplateFieldsEmoteDelay4);
  R get emoteOnComplete => _emit(FoxyTextId.modulesQuestTemplateFieldsEmoteOnComplete);
  R get emoteOnIncomplete => _emit(FoxyTextId.modulesQuestTemplateFieldsEmoteOnIncomplete);
  R get exclusiveGroup => _emit(FoxyTextId.modulesQuestTemplateFieldsExclusiveGroup);
  R get flags => _emit(FoxyTextId.modulesQuestTemplateFieldsFlags);
  R get gameObjectId => _emit(FoxyTextId.modulesQuestTemplateFieldsGameObjectId);
  R get id => _emit(FoxyTextId.modulesQuestTemplateFieldsId);
  R get itemDrop1 => _emit(FoxyTextId.modulesQuestTemplateFieldsItemDrop1);
  R get itemDrop2 => _emit(FoxyTextId.modulesQuestTemplateFieldsItemDrop2);
  R get itemDrop3 => _emit(FoxyTextId.modulesQuestTemplateFieldsItemDrop3);
  R get itemDrop4 => _emit(FoxyTextId.modulesQuestTemplateFieldsItemDrop4);
  R get itemDropQuantity1 => _emit(FoxyTextId.modulesQuestTemplateFieldsItemDropQuantity1);
  R get itemDropQuantity2 => _emit(FoxyTextId.modulesQuestTemplateFieldsItemDropQuantity2);
  R get itemDropQuantity3 => _emit(FoxyTextId.modulesQuestTemplateFieldsItemDropQuantity3);
  R get itemDropQuantity4 => _emit(FoxyTextId.modulesQuestTemplateFieldsItemDropQuantity4);
  R get itemEntry => _emit(FoxyTextId.modulesQuestTemplateFieldsItemEntry);
  R get logDescription => _emit(FoxyTextId.modulesQuestTemplateFieldsLogDescription);
  R get logTitle => _emit(FoxyTextId.modulesQuestTemplateFieldsLogTitle);
  R get maxLevel => _emit(FoxyTextId.modulesQuestTemplateFieldsMaxLevel);
  R get minLevel => _emit(FoxyTextId.modulesQuestTemplateFieldsMinLevel);
  R get nextQuestID => _emit(FoxyTextId.modulesQuestTemplateFieldsNextQuestID);
  R get objectiveText1 => _emit(FoxyTextId.modulesQuestTemplateFieldsObjectiveText1);
  R get objectiveText2 => _emit(FoxyTextId.modulesQuestTemplateFieldsObjectiveText2);
  R get objectiveText3 => _emit(FoxyTextId.modulesQuestTemplateFieldsObjectiveText3);
  R get objectiveText4 => _emit(FoxyTextId.modulesQuestTemplateFieldsObjectiveText4);
  R get pOIContinent => _emit(FoxyTextId.modulesQuestTemplateFieldsPOIContinent);
  R get pOIPriority => _emit(FoxyTextId.modulesQuestTemplateFieldsPOIPriority);
  R get prevQuestID => _emit(FoxyTextId.modulesQuestTemplateFieldsPrevQuestID);
  R get providedItemCount => _emit(FoxyTextId.modulesQuestTemplateFieldsProvidedItemCount);
  R get quest => _emit(FoxyTextId.modulesQuestTemplateFieldsQuest);
  R get questCompletionLog => _emit(FoxyTextId.modulesQuestTemplateFieldsQuestCompletionLog);
  R get questDescription => _emit(FoxyTextId.modulesQuestTemplateFieldsQuestDescription);
  R get questId => _emit(FoxyTextId.modulesQuestTemplateFieldsQuestId);
  R get questInfoID => _emit(FoxyTextId.modulesQuestTemplateFieldsQuestInfoID);
  R get questLevel => _emit(FoxyTextId.modulesQuestTemplateFieldsQuestLevel);
  R get questSortID => _emit(FoxyTextId.modulesQuestTemplateFieldsQuestSortID);
  R get questType => _emit(FoxyTextId.modulesQuestTemplateFieldsQuestType);
  R get requiredFactionId1 => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredFactionId1);
  R get requiredFactionId2 => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredFactionId2);
  R get requiredFactionValue1 => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredFactionValue1);
  R get requiredFactionValue2 => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredFactionValue2);
  R get requiredItemCount1 => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredItemCount1);
  R get requiredItemCount2 => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredItemCount2);
  R get requiredItemCount3 => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredItemCount3);
  R get requiredItemCount4 => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredItemCount4);
  R get requiredItemCount5 => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredItemCount5);
  R get requiredItemCount6 => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredItemCount6);
  R get requiredItemId1 => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredItemId1);
  R get requiredItemId2 => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredItemId2);
  R get requiredItemId3 => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredItemId3);
  R get requiredItemId4 => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredItemId4);
  R get requiredItemId5 => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredItemId5);
  R get requiredItemId6 => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredItemId6);
  R get requiredMaxRepFaction => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredMaxRepFaction);
  R get requiredMaxRepValue => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredMaxRepValue);
  R get requiredMinRepFaction => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredMinRepFaction);
  R get requiredMinRepValue => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredMinRepValue);
  R get requiredNpcOrGo1 => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredNpcOrGo1);
  R get requiredNpcOrGo2 => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredNpcOrGo2);
  R get requiredNpcOrGo3 => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredNpcOrGo3);
  R get requiredNpcOrGo4 => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredNpcOrGo4);
  R get requiredNpcOrGoCount1 => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredNpcOrGoCount1);
  R get requiredNpcOrGoCount2 => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredNpcOrGoCount2);
  R get requiredNpcOrGoCount3 => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredNpcOrGoCount3);
  R get requiredNpcOrGoCount4 => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredNpcOrGoCount4);
  R get requiredPlayerKills => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredPlayerKills);
  R get requiredSkillID => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredSkillID);
  R get requiredSkillPoints => _emit(FoxyTextId.modulesQuestTemplateFieldsRequiredSkillPoints);
  R get rewardAmount1 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardAmount1);
  R get rewardAmount2 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardAmount2);
  R get rewardAmount3 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardAmount3);
  R get rewardAmount4 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardAmount4);
  R get rewardArenaPoints => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardArenaPoints);
  R get rewardChoiceItemID1 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardChoiceItemID1);
  R get rewardChoiceItemID2 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardChoiceItemID2);
  R get rewardChoiceItemID3 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardChoiceItemID3);
  R get rewardChoiceItemID4 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardChoiceItemID4);
  R get rewardChoiceItemID5 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardChoiceItemID5);
  R get rewardChoiceItemID6 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardChoiceItemID6);
  R get rewardChoiceItemQuantity1 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardChoiceItemQuantity1);
  R get rewardChoiceItemQuantity2 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardChoiceItemQuantity2);
  R get rewardChoiceItemQuantity3 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardChoiceItemQuantity3);
  R get rewardChoiceItemQuantity4 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardChoiceItemQuantity4);
  R get rewardChoiceItemQuantity5 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardChoiceItemQuantity5);
  R get rewardChoiceItemQuantity6 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardChoiceItemQuantity6);
  R get rewardDisplaySpell => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardDisplaySpell);
  R get rewardFactionID1 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardFactionID1);
  R get rewardFactionID2 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardFactionID2);
  R get rewardFactionID3 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardFactionID3);
  R get rewardFactionID4 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardFactionID4);
  R get rewardFactionID5 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardFactionID5);
  R get rewardFactionOverride1 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardFactionOverride1);
  R get rewardFactionOverride2 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardFactionOverride2);
  R get rewardFactionOverride3 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardFactionOverride3);
  R get rewardFactionOverride4 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardFactionOverride4);
  R get rewardFactionOverride5 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardFactionOverride5);
  R get rewardFactionValue1 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardFactionValue1);
  R get rewardFactionValue2 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardFactionValue2);
  R get rewardFactionValue3 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardFactionValue3);
  R get rewardFactionValue4 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardFactionValue4);
  R get rewardFactionValue5 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardFactionValue5);
  R get rewardHonor => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardHonor);
  R get rewardItem1 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardItem1);
  R get rewardItem2 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardItem2);
  R get rewardItem3 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardItem3);
  R get rewardItem4 => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardItem4);
  R get rewardKillHonor => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardKillHonor);
  R get rewardMailDelay => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardMailDelay);
  R get rewardMailTemplateID => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardMailTemplateID);
  R get rewardMoney => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardMoney);
  R get rewardMoneyDifficulty => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardMoneyDifficulty);
  R get rewardNextQuest => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardNextQuest);
  R get rewardSpell => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardSpell);
  R get rewardTalents => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardTalents);
  R get rewardText => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardText);
  R get rewardTitle => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardTitle);
  R get rewardXPDifficulty => _emit(FoxyTextId.modulesQuestTemplateFieldsRewardXPDifficulty);
  R get role => _emit(FoxyTextId.modulesQuestTemplateFieldsRole);
  R get sourceSpellID => _emit(FoxyTextId.modulesQuestTemplateFieldsSourceSpellID);
  R get specialFlags => _emit(FoxyTextId.modulesQuestTemplateFieldsSpecialFlags);
  R get startItem => _emit(FoxyTextId.modulesQuestTemplateFieldsStartItem);
  R get suggestedGroupNum => _emit(FoxyTextId.modulesQuestTemplateFieldsSuggestedGroupNum);
  R get timeAllowed => _emit(FoxyTextId.modulesQuestTemplateFieldsTimeAllowed);
  R get unknown0 => _emit(FoxyTextId.modulesQuestTemplateFieldsUnknown0);
  R get verifiedBuild => _emit(FoxyTextId.modulesQuestTemplateFieldsVerifiedBuild);
}

extension type ModulesQuestTemplateTitlesTerms<R>._(_Emit<R> _emit) {
  R get accessConditions => _emit(FoxyTextId.modulesQuestTemplateTitlesAccessConditions);
  R get addDeliveryNpc => _emit(FoxyTextId.modulesQuestTemplateTitlesAddDeliveryNpc);
  R get addQuestStarterNpc => _emit(FoxyTextId.modulesQuestTemplateTitlesAddQuestStarterNpc);
  R get addQuestStarterObject => _emit(FoxyTextId.modulesQuestTemplateTitlesAddQuestStarterObject);
  R get addTaskAssociate => _emit(FoxyTextId.modulesQuestTemplateTitlesAddTaskAssociate);
  R get basicIncentives => _emit(FoxyTextId.modulesQuestTemplateTitlesBasicIncentives);
  R get editDeliveryObject => _emit(FoxyTextId.modulesQuestTemplateTitlesEditDeliveryObject);
  R get editQuestEnderNpc => _emit(FoxyTextId.modulesQuestTemplateTitlesEditQuestEnderNpc);
  R get editReceiveNpc => _emit(FoxyTextId.modulesQuestTemplateTitlesEditReceiveNpc);
  R get editReceiveObject => _emit(FoxyTextId.modulesQuestTemplateTitlesEditReceiveObject);
  R get emotesAndCompletionText => _emit(FoxyTextId.modulesQuestTemplateTitlesEmotesAndCompletionText);
  R get emotesAndRewardText => _emit(FoxyTextId.modulesQuestTemplateTitlesEmotesAndRewardText);
  R get incentives => _emit(FoxyTextId.modulesQuestTemplateTitlesIncentives);
  R get locationAndOther => _emit(FoxyTextId.modulesQuestTemplateTitlesLocationAndOther);
  R get missionChain => _emit(FoxyTextId.modulesQuestTemplateTitlesMissionChain);
  R get missionObjective => _emit(FoxyTextId.modulesQuestTemplateTitlesMissionObjective);
  R get missionSDown => _emit(FoxyTextId.modulesQuestTemplateTitlesMissionSDown);
  R get newDeliveryObject => _emit(FoxyTextId.modulesQuestTemplateTitlesNewDeliveryObject);
  R get offerEmotes => _emit(FoxyTextId.modulesQuestTemplateTitlesOfferEmotes);
  R get reputationRewards => _emit(FoxyTextId.modulesQuestTemplateTitlesReputationRewards);
  R get rewardsAndSpecialFlags => _emit(FoxyTextId.modulesQuestTemplateTitlesRewardsAndSpecialFlags);
  R get taskMarker => _emit(FoxyTextId.modulesQuestTemplateTitlesTaskMarker);
  R get taskSpecialMarks => _emit(FoxyTextId.modulesQuestTemplateTitlesTaskSpecialMarks);
  R get taskText => _emit(FoxyTextId.modulesQuestTemplateTitlesTaskText);
}

extension type ModulesReferenceLootTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesReferenceLootTemplateColumnsTerms<R> get columns => ModulesReferenceLootTemplateColumnsTerms._(_emit);
  ModulesReferenceLootTemplateFieldsTerms<R> get fields => ModulesReferenceLootTemplateFieldsTerms._(_emit);
  R get no => _emit(FoxyTextId.modulesReferenceLootTemplateNo);
  R rQuoteFallingTemplate(String reference) => _emit(FoxyTextId.modulesReferenceLootTemplateRQuoteFallingTemplate, [reference]);
  R get yes => _emit(FoxyTextId.modulesReferenceLootTemplateYes);
}

extension type ModulesReferenceLootTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(FoxyTextId.modulesReferenceLootTemplateColumnsChance);
  R get itemLineMarking => _emit(FoxyTextId.modulesReferenceLootTemplateColumnsItemLineMarking);
  R get maxCount => _emit(FoxyTextId.modulesReferenceLootTemplateColumnsMaxCount);
  R get minCount => _emit(FoxyTextId.modulesReferenceLootTemplateColumnsMinCount);
  R get questOnly => _emit(FoxyTextId.modulesReferenceLootTemplateColumnsQuestOnly);
  R get referenceTemplates => _emit(FoxyTextId.modulesReferenceLootTemplateColumnsReferenceTemplates);
  R get templateId => _emit(FoxyTextId.modulesReferenceLootTemplateColumnsTemplateId);
}

extension type ModulesReferenceLootTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(FoxyTextId.modulesReferenceLootTemplateFieldsChance);
  R get comment => _emit(FoxyTextId.modulesReferenceLootTemplateFieldsComment);
  R get entry => _emit(FoxyTextId.modulesReferenceLootTemplateFieldsEntry);
  R get groupId => _emit(FoxyTextId.modulesReferenceLootTemplateFieldsGroupId);
  R get item => _emit(FoxyTextId.modulesReferenceLootTemplateFieldsItem);
  R get lootItemId => _emit(FoxyTextId.modulesReferenceLootTemplateFieldsLootItemId);
  R get lootMode => _emit(FoxyTextId.modulesReferenceLootTemplateFieldsLootMode);
  R get maxCount => _emit(FoxyTextId.modulesReferenceLootTemplateFieldsMaxCount);
  R get minCount => _emit(FoxyTextId.modulesReferenceLootTemplateFieldsMinCount);
  R get questRequired => _emit(FoxyTextId.modulesReferenceLootTemplateFieldsQuestRequired);
  R get reference => _emit(FoxyTextId.modulesReferenceLootTemplateFieldsReference);
}

extension type ModulesScalingStatDistributionTerms<R>._(_Emit<R> _emit) {
  ModulesScalingStatDistributionColumnsTerms<R> get columns => ModulesScalingStatDistributionColumnsTerms._(_emit);
  ModulesScalingStatDistributionFieldsTerms<R> get fields => ModulesScalingStatDistributionFieldsTerms._(_emit);
  ModulesScalingStatDistributionTitlesTerms<R> get titles => ModulesScalingStatDistributionTitlesTerms._(_emit);
}

extension type ModulesScalingStatDistributionColumnsTerms<R>._(_Emit<R> _emit) {
  R get propertiesDistribution => _emit(FoxyTextId.modulesScalingStatDistributionColumnsPropertiesDistribution);
}

extension type ModulesScalingStatDistributionFieldsTerms<R>._(_Emit<R> _emit) {
  R get bonus0 => _emit(FoxyTextId.modulesScalingStatDistributionFieldsBonus0);
  R get bonus1 => _emit(FoxyTextId.modulesScalingStatDistributionFieldsBonus1);
  R get bonus2 => _emit(FoxyTextId.modulesScalingStatDistributionFieldsBonus2);
  R get bonus3 => _emit(FoxyTextId.modulesScalingStatDistributionFieldsBonus3);
  R get bonus4 => _emit(FoxyTextId.modulesScalingStatDistributionFieldsBonus4);
  R get bonus5 => _emit(FoxyTextId.modulesScalingStatDistributionFieldsBonus5);
  R get bonus6 => _emit(FoxyTextId.modulesScalingStatDistributionFieldsBonus6);
  R get bonus7 => _emit(FoxyTextId.modulesScalingStatDistributionFieldsBonus7);
  R get bonus8 => _emit(FoxyTextId.modulesScalingStatDistributionFieldsBonus8);
  R get bonus9 => _emit(FoxyTextId.modulesScalingStatDistributionFieldsBonus9);
  R get id => _emit(FoxyTextId.modulesScalingStatDistributionFieldsId);
  R get maxlevel => _emit(FoxyTextId.modulesScalingStatDistributionFieldsMaxlevel);
  R get statId0 => _emit(FoxyTextId.modulesScalingStatDistributionFieldsStatId0);
  R get statId1 => _emit(FoxyTextId.modulesScalingStatDistributionFieldsStatId1);
  R get statId2 => _emit(FoxyTextId.modulesScalingStatDistributionFieldsStatId2);
  R get statId3 => _emit(FoxyTextId.modulesScalingStatDistributionFieldsStatId3);
  R get statId4 => _emit(FoxyTextId.modulesScalingStatDistributionFieldsStatId4);
  R get statId5 => _emit(FoxyTextId.modulesScalingStatDistributionFieldsStatId5);
  R get statId6 => _emit(FoxyTextId.modulesScalingStatDistributionFieldsStatId6);
  R get statId7 => _emit(FoxyTextId.modulesScalingStatDistributionFieldsStatId7);
  R get statId8 => _emit(FoxyTextId.modulesScalingStatDistributionFieldsStatId8);
  R get statId9 => _emit(FoxyTextId.modulesScalingStatDistributionFieldsStatId9);
}

extension type ModulesScalingStatDistributionTitlesTerms<R>._(_Emit<R> _emit) {
  R get zoomProperties => _emit(FoxyTextId.modulesScalingStatDistributionTitlesZoomProperties);
}

extension type ModulesScalingStatValueTerms<R>._(_Emit<R> _emit) {
  ModulesScalingStatValueColumnsTerms<R> get columns => ModulesScalingStatValueColumnsTerms._(_emit);
  ModulesScalingStatValueFieldsTerms<R> get fields => ModulesScalingStatValueFieldsTerms._(_emit);
  ModulesScalingStatValueTitlesTerms<R> get titles => ModulesScalingStatValueTitlesTerms._(_emit);
}

extension type ModulesScalingStatValueColumnsTerms<R>._(_Emit<R> _emit) {
  R get apparelBudget => _emit(FoxyTextId.modulesScalingStatValueColumnsApparelBudget);
  R get levelIiiBudget => _emit(FoxyTextId.modulesScalingStatValueColumnsLevelIiiBudget);
  R get longRangeWeaponsBudget => _emit(FoxyTextId.modulesScalingStatValueColumnsLongRangeWeaponsBudget);
  R get mainBudget => _emit(FoxyTextId.modulesScalingStatValueColumnsMainBudget);
  R get roleLevel => _emit(FoxyTextId.modulesScalingStatValueColumnsRoleLevel);
  R get shoulderBudget => _emit(FoxyTextId.modulesScalingStatValueColumnsShoulderBudget);
  R get singleArmBudget => _emit(FoxyTextId.modulesScalingStatValueColumnsSingleArmBudget);
}

extension type ModulesScalingStatValueFieldsTerms<R>._(_Emit<R> _emit) {
  R get charlevel => _emit(FoxyTextId.modulesScalingStatValueFieldsCharlevel);
  R get clothChestArmor => _emit(FoxyTextId.modulesScalingStatValueFieldsClothChestArmor);
  R get clothCloakArmor => _emit(FoxyTextId.modulesScalingStatValueFieldsClothCloakArmor);
  R get clothShoulderArmor => _emit(FoxyTextId.modulesScalingStatValueFieldsClothShoulderArmor);
  R get id => _emit(FoxyTextId.modulesScalingStatValueFieldsId);
  R get leatherChestArmor => _emit(FoxyTextId.modulesScalingStatValueFieldsLeatherChestArmor);
  R get leatherShoulderArmor => _emit(FoxyTextId.modulesScalingStatValueFieldsLeatherShoulderArmor);
  R get mailChestArmor => _emit(FoxyTextId.modulesScalingStatValueFieldsMailChestArmor);
  R get mailShoulderArmor => _emit(FoxyTextId.modulesScalingStatValueFieldsMailShoulderArmor);
  R get plateChestArmor => _emit(FoxyTextId.modulesScalingStatValueFieldsPlateChestArmor);
  R get plateShoulderArmor => _emit(FoxyTextId.modulesScalingStatValueFieldsPlateShoulderArmor);
  R get primaryBudget => _emit(FoxyTextId.modulesScalingStatValueFieldsPrimaryBudget);
  R get rangedBudget => _emit(FoxyTextId.modulesScalingStatValueFieldsRangedBudget);
  R get rangedDPS => _emit(FoxyTextId.modulesScalingStatValueFieldsRangedDPS);
  R get shoulderBudget => _emit(FoxyTextId.modulesScalingStatValueFieldsShoulderBudget);
  R get spellPower => _emit(FoxyTextId.modulesScalingStatValueFieldsSpellPower);
  R get spellcasterDPS1H => _emit(FoxyTextId.modulesScalingStatValueFieldsSpellcasterDPS1H);
  R get spellcasterDPS2H => _emit(FoxyTextId.modulesScalingStatValueFieldsSpellcasterDPS2H);
  R get tertiaryBudget => _emit(FoxyTextId.modulesScalingStatValueFieldsTertiaryBudget);
  R get trinketBudget => _emit(FoxyTextId.modulesScalingStatValueFieldsTrinketBudget);
  R get wandDPS => _emit(FoxyTextId.modulesScalingStatValueFieldsWandDPS);
  R get weaponBudget1H => _emit(FoxyTextId.modulesScalingStatValueFieldsWeaponBudget1H);
  R get weaponDPS1H => _emit(FoxyTextId.modulesScalingStatValueFieldsWeaponDPS1H);
  R get weaponDPS2H => _emit(FoxyTextId.modulesScalingStatValueFieldsWeaponDPS2H);
}

extension type ModulesScalingStatValueTitlesTerms<R>._(_Emit<R> _emit) {
  R get armorValue => _emit(FoxyTextId.modulesScalingStatValueTitlesArmorValue);
  R get budgetValue => _emit(FoxyTextId.modulesScalingStatValueTitlesBudgetValue);
  R get dpsValue => _emit(FoxyTextId.modulesScalingStatValueTitlesDpsValue);
}

extension type ModulesSkillLineTerms<R>._(_Emit<R> _emit) {
  R get all => _emit(FoxyTextId.modulesSkillLineAll);
  ModulesSkillLineColumnsTerms<R> get columns => ModulesSkillLineColumnsTerms._(_emit);
  ModulesSkillLineFieldsTerms<R> get fields => ModulesSkillLineFieldsTerms._(_emit);
  R get levelCapsAndPoints => _emit(FoxyTextId.modulesSkillLineLevelCapsAndPoints);
  ModulesSkillLineTitlesTerms<R> get titles => ModulesSkillLineTitlesTerms._(_emit);
}

extension type ModulesSkillLineColumnsTerms<R>._(_Emit<R> _emit) {
  R get access => _emit(FoxyTextId.modulesSkillLineColumnsAccess);
  R get category => _emit(FoxyTextId.modulesSkillLineColumnsCategory);
  R get classMask => _emit(FoxyTextId.modulesSkillLineColumnsClassMask);
  R get costId => _emit(FoxyTextId.modulesSkillLineColumnsCostId);
  R get minLevel => _emit(FoxyTextId.modulesSkillLineColumnsMinLevel);
  R get minimumSkillLevel => _emit(FoxyTextId.modulesSkillLineColumnsMinimumSkillLevel);
  R get raceMask => _emit(FoxyTextId.modulesSkillLineColumnsRaceMask);
  R get skillLevelId => _emit(FoxyTextId.modulesSkillLineColumnsSkillLevelId);
  R get spell => _emit(FoxyTextId.modulesSkillLineColumnsSpell);
}

extension type ModulesSkillLineFieldsTerms<R>._(_Emit<R> _emit) {
  R get acquireMethod => _emit(FoxyTextId.modulesSkillLineFieldsAcquireMethod);
  R get alternateVerbLangZhCN => _emit(FoxyTextId.modulesSkillLineFieldsAlternateVerbLangZhCN);
  R get alternateVerblangFlags => _emit(FoxyTextId.modulesSkillLineFieldsAlternateVerblangFlags);
  R get canLink => _emit(FoxyTextId.modulesSkillLineFieldsCanLink);
  R get categoryId => _emit(FoxyTextId.modulesSkillLineFieldsCategoryId);
  R get characterPoints0 => _emit(FoxyTextId.modulesSkillLineFieldsCharacterPoints0);
  R get characterPoints1 => _emit(FoxyTextId.modulesSkillLineFieldsCharacterPoints1);
  R get classMask => _emit(FoxyTextId.modulesSkillLineFieldsClassMask);
  R get descriptionLangZhCN => _emit(FoxyTextId.modulesSkillLineFieldsDescriptionLangZhCN);
  R get descriptionlangFlags => _emit(FoxyTextId.modulesSkillLineFieldsDescriptionlangFlags);
  R get displayNameLangZhCN => _emit(FoxyTextId.modulesSkillLineFieldsDisplayNameLangZhCN);
  R get displayNamelangFlags => _emit(FoxyTextId.modulesSkillLineFieldsDisplayNamelangFlags);
  R get excludeClass => _emit(FoxyTextId.modulesSkillLineFieldsExcludeClass);
  R get excludeRace => _emit(FoxyTextId.modulesSkillLineFieldsExcludeRace);
  R get flags => _emit(FoxyTextId.modulesSkillLineFieldsFlags);
  R get id => _emit(FoxyTextId.modulesSkillLineFieldsId);
  R get minLevel => _emit(FoxyTextId.modulesSkillLineFieldsMinLevel);
  R get minSkillLineRank => _emit(FoxyTextId.modulesSkillLineFieldsMinSkillLineRank);
  R get raceMask => _emit(FoxyTextId.modulesSkillLineFieldsRaceMask);
  R get skillCostIndex => _emit(FoxyTextId.modulesSkillLineFieldsSkillCostIndex);
  R get skillCostsID => _emit(FoxyTextId.modulesSkillLineFieldsSkillCostsID);
  R get skillId => _emit(FoxyTextId.modulesSkillLineFieldsSkillId);
  R get skillLine => _emit(FoxyTextId.modulesSkillLineFieldsSkillLine);
  R get skillTierId => _emit(FoxyTextId.modulesSkillLineFieldsSkillTierId);
  R get spell => _emit(FoxyTextId.modulesSkillLineFieldsSpell);
  R get spellIconId => _emit(FoxyTextId.modulesSkillLineFieldsSpellIconId);
  R get supercededBySpell => _emit(FoxyTextId.modulesSkillLineFieldsSupercededBySpell);
  R get trivialSkillLineRankHigh => _emit(FoxyTextId.modulesSkillLineFieldsTrivialSkillLineRankHigh);
  R get trivialSkillLineRankLow => _emit(FoxyTextId.modulesSkillLineFieldsTrivialSkillLineRankLow);
}

extension type ModulesSkillLineTitlesTerms<R>._(_Emit<R> _emit) {
  R get addLinkedSpell => _emit(FoxyTextId.modulesSkillLineTitlesAddLinkedSpell);
  R get addRaceClassRestrictions => _emit(FoxyTextId.modulesSkillLineTitlesAddRaceClassRestrictions);
  R get alternativeVerbLocalisation => _emit(FoxyTextId.modulesSkillLineTitlesAlternativeVerbLocalisation);
  R get editAssociation => _emit(FoxyTextId.modulesSkillLineTitlesEditAssociation);
  R get editRaceClassRestrictions => _emit(FoxyTextId.modulesSkillLineTitlesEditRaceClassRestrictions);
  R get localisedText => _emit(FoxyTextId.modulesSkillLineTitlesLocalisedText);
  R get skillLineDescriptionTranslations => _emit(FoxyTextId.modulesSkillLineTitlesSkillLineDescriptionTranslations);
  R get skillLineNameTranslations => _emit(FoxyTextId.modulesSkillLineTitlesSkillLineNameTranslations);
}

extension type ModulesSmartScriptTerms<R>._(_Emit<R> _emit) {
  ModulesSmartScriptColumnsTerms<R> get columns => ModulesSmartScriptColumnsTerms._(_emit);
  ModulesSmartScriptFieldsTerms<R> get fields => ModulesSmartScriptFieldsTerms._(_emit);
  ModulesSmartScriptTitlesTerms<R> get titles => ModulesSmartScriptTitlesTerms._(_emit);
}

extension type ModulesSmartScriptColumnsTerms<R>._(_Emit<R> _emit) {
  R get actionType => _emit(FoxyTextId.modulesSmartScriptColumnsActionType);
  R get actions => _emit(FoxyTextId.modulesSmartScriptColumnsActions);
  R get comment => _emit(FoxyTextId.modulesSmartScriptColumnsComment);
  R get eventType => _emit(FoxyTextId.modulesSmartScriptColumnsEventType);
  R get events => _emit(FoxyTextId.modulesSmartScriptColumnsEvents);
  R get objective => _emit(FoxyTextId.modulesSmartScriptColumnsObjective);
  R get serialNumber => _emit(FoxyTextId.modulesSmartScriptColumnsSerialNumber);
  R get targetType => _emit(FoxyTextId.modulesSmartScriptColumnsTargetType);
}

extension type ModulesSmartScriptFieldsTerms<R>._(_Emit<R> _emit) {
  R get actionType => _emit(FoxyTextId.modulesSmartScriptFieldsActionType);
  R get comment => _emit(FoxyTextId.modulesSmartScriptFieldsComment);
  R get entityNumber => _emit(FoxyTextId.modulesSmartScriptFieldsEntityNumber);
  R get eventFlags => _emit(FoxyTextId.modulesSmartScriptFieldsEventFlags);
  R get eventPhaseMask => _emit(FoxyTextId.modulesSmartScriptFieldsEventPhaseMask);
  R get eventType => _emit(FoxyTextId.modulesSmartScriptFieldsEventType);
  R get linkEventId => _emit(FoxyTextId.modulesSmartScriptFieldsLinkEventId);
  R get orientation => _emit(FoxyTextId.modulesSmartScriptFieldsOrientation);
  R get sourceType => _emit(FoxyTextId.modulesSmartScriptFieldsSourceType);
  R get targetType => _emit(FoxyTextId.modulesSmartScriptFieldsTargetType);
  R get triggerProbability => _emit(FoxyTextId.modulesSmartScriptFieldsTriggerProbability);
  R get xCoordinates => _emit(FoxyTextId.modulesSmartScriptFieldsXCoordinates);
  R get yCoordinates => _emit(FoxyTextId.modulesSmartScriptFieldsYCoordinates);
  R get zCoordinates => _emit(FoxyTextId.modulesSmartScriptFieldsZCoordinates);
}

extension type ModulesSmartScriptTitlesTerms<R>._(_Emit<R> _emit) {
  R get actionParameters => _emit(FoxyTextId.modulesSmartScriptTitlesActionParameters);
  R get eventParameters => _emit(FoxyTextId.modulesSmartScriptTitlesEventParameters);
  R get eventPhaseMask => _emit(FoxyTextId.modulesSmartScriptTitlesEventPhaseMask);
  R get targetParameters => _emit(FoxyTextId.modulesSmartScriptTitlesTargetParameters);
}

extension type ModulesSpellTerms<R>._(_Emit<R> _emit) {
  ModulesSpellColumnsTerms<R> get columns => ModulesSpellColumnsTerms._(_emit);
  ModulesSpellFieldsTerms<R> get fields => ModulesSpellFieldsTerms._(_emit);
  R get no => _emit(FoxyTextId.modulesSpellNo);
  R quoteDropTemplate(String reference) => _emit(FoxyTextId.modulesSpellQuoteDropTemplate, [reference]);
  ModulesSpellTitlesTerms<R> get titles => ModulesSpellTitlesTerms._(_emit);
  R get yes => _emit(FoxyTextId.modulesSpellYes);
}

extension type ModulesSpellColumnsTerms<R>._(_Emit<R> _emit) {
  R get area => _emit(FoxyTextId.modulesSpellColumnsArea);
  R get aura => _emit(FoxyTextId.modulesSpellColumnsAura);
  R get chance => _emit(FoxyTextId.modulesSpellColumnsChance);
  R get comment => _emit(FoxyTextId.modulesSpellColumnsComment);
  R get count => _emit(FoxyTextId.modulesSpellColumnsCount);
  R get currentSpell => _emit(FoxyTextId.modulesSpellColumnsCurrentSpell);
  R get endQuest => _emit(FoxyTextId.modulesSpellColumnsEndQuest);
  R get endQuestMask => _emit(FoxyTextId.modulesSpellColumnsEndQuestMask);
  R get firstSteps => _emit(FoxyTextId.modulesSpellColumnsFirstSteps);
  R get group => _emit(FoxyTextId.modulesSpellColumnsGroup);
  R get haloDescription => _emit(FoxyTextId.modulesSpellColumnsHaloDescription);
  R get haloName => _emit(FoxyTextId.modulesSpellColumnsHaloName);
  R get itemId => _emit(FoxyTextId.modulesSpellColumnsItemId);
  R get itemName => _emit(FoxyTextId.modulesSpellColumnsItemName);
  R get linkedSpells => _emit(FoxyTextId.modulesSpellColumnsLinkedSpells);
  R get magicName => _emit(FoxyTextId.modulesSpellColumnsMagicName);
  R get quest => _emit(FoxyTextId.modulesSpellColumnsQuest);
  R get spellRanks => _emit(FoxyTextId.modulesSpellColumnsSpellRanks);
  R get startQuest => _emit(FoxyTextId.modulesSpellColumnsStartQuest);
  R get startTaskMask => _emit(FoxyTextId.modulesSpellColumnsStartTaskMask);
  R get subname => _emit(FoxyTextId.modulesSpellColumnsSubname);
  R get type => _emit(FoxyTextId.modulesSpellColumnsType);
}

extension type ModulesSpellFieldsTerms<R>._(_Emit<R> _emit) {
  R get activeIconID => _emit(FoxyTextId.modulesSpellFieldsActiveIconID);
  R get apBonus => _emit(FoxyTextId.modulesSpellFieldsApBonus);
  R get apDotBonus => _emit(FoxyTextId.modulesSpellFieldsApDotBonus);
  R get area => _emit(FoxyTextId.modulesSpellFieldsArea);
  R get attributes => _emit(FoxyTextId.modulesSpellFieldsAttributes);
  R get attributesEx => _emit(FoxyTextId.modulesSpellFieldsAttributesEx);
  R get attributesExB => _emit(FoxyTextId.modulesSpellFieldsAttributesExB);
  R get attributesExC => _emit(FoxyTextId.modulesSpellFieldsAttributesExC);
  R get attributesExD => _emit(FoxyTextId.modulesSpellFieldsAttributesExD);
  R get attributesExE => _emit(FoxyTextId.modulesSpellFieldsAttributesExE);
  R get attributesExF => _emit(FoxyTextId.modulesSpellFieldsAttributesExF);
  R get attributesExG => _emit(FoxyTextId.modulesSpellFieldsAttributesExG);
  R get attributesMask => _emit(FoxyTextId.modulesSpellFieldsAttributesMask);
  R get aura => _emit(FoxyTextId.modulesSpellFieldsAura);
  R get auraDescriptionLangZhCN => _emit(FoxyTextId.modulesSpellFieldsAuraDescriptionLangZhCN);
  R get auraDescriptionlangFlags => _emit(FoxyTextId.modulesSpellFieldsAuraDescriptionlangFlags);
  R get auraInterruptFlags => _emit(FoxyTextId.modulesSpellFieldsAuraInterruptFlags);
  R get auraSpell => _emit(FoxyTextId.modulesSpellFieldsAuraSpell);
  R get autocast => _emit(FoxyTextId.modulesSpellFieldsAutocast);
  R get baseLevel => _emit(FoxyTextId.modulesSpellFieldsBaseLevel);
  R get baseValue => _emit(FoxyTextId.modulesSpellFieldsBaseValue);
  R get casterAuraSpell => _emit(FoxyTextId.modulesSpellFieldsCasterAuraSpell);
  R get casterAuraState => _emit(FoxyTextId.modulesSpellFieldsCasterAuraState);
  R get castingTimeIndex => _emit(FoxyTextId.modulesSpellFieldsCastingTimeIndex);
  R get category => _emit(FoxyTextId.modulesSpellFieldsCategory);
  R get categoryRecoveryTime => _emit(FoxyTextId.modulesSpellFieldsCategoryRecoveryTime);
  R get chance => _emit(FoxyTextId.modulesSpellFieldsChance);
  R get channelInterruptFlags => _emit(FoxyTextId.modulesSpellFieldsChannelInterruptFlags);
  R get charges => _emit(FoxyTextId.modulesSpellFieldsCharges);
  R get comment => _emit(FoxyTextId.modulesSpellFieldsComment);
  R get comments => _emit(FoxyTextId.modulesSpellFieldsComments);
  R get cooldown => _emit(FoxyTextId.modulesSpellFieldsCooldown);
  R get cumulativeAura => _emit(FoxyTextId.modulesSpellFieldsCumulativeAura);
  R get defenseType => _emit(FoxyTextId.modulesSpellFieldsDefenseType);
  R get descriptionLangZhCN => _emit(FoxyTextId.modulesSpellFieldsDescriptionLangZhCN);
  R get descriptionVariablesID => _emit(FoxyTextId.modulesSpellFieldsDescriptionVariablesID);
  R get descriptionlangFlags => _emit(FoxyTextId.modulesSpellFieldsDescriptionlangFlags);
  R get difficulty => _emit(FoxyTextId.modulesSpellFieldsDifficulty);
  R get directBonus => _emit(FoxyTextId.modulesSpellFieldsDirectBonus);
  R get disableEffectsMask => _emit(FoxyTextId.modulesSpellFieldsDisableEffectsMask);
  R get dispelType => _emit(FoxyTextId.modulesSpellFieldsDispelType);
  R get dotBonus => _emit(FoxyTextId.modulesSpellFieldsDotBonus);
  R get durationIndex => _emit(FoxyTextId.modulesSpellFieldsDurationIndex);
  R get effInMultip => _emit(FoxyTextId.modulesSpellFieldsEffInMultip);
  R get effectMult => _emit(FoxyTextId.modulesSpellFieldsEffectMult);
  R get entry => _emit(FoxyTextId.modulesSpellFieldsEntry);
  R get equippedItemClass => _emit(FoxyTextId.modulesSpellFieldsEquippedItemClass);
  R get equippedItemInvTypes => _emit(FoxyTextId.modulesSpellFieldsEquippedItemInvTypes);
  R get excludeCasterAuraSpell => _emit(FoxyTextId.modulesSpellFieldsExcludeCasterAuraSpell);
  R get excludeCasterAuraState => _emit(FoxyTextId.modulesSpellFieldsExcludeCasterAuraState);
  R get excludeTargetAuraSpell => _emit(FoxyTextId.modulesSpellFieldsExcludeTargetAuraSpell);
  R get excludeTargetAuraState => _emit(FoxyTextId.modulesSpellFieldsExcludeTargetAuraState);
  R get facingCasterFlags => _emit(FoxyTextId.modulesSpellFieldsFacingCasterFlags);
  R get firstSpellId => _emit(FoxyTextId.modulesSpellFieldsFirstSpellId);
  R get fixedChance => _emit(FoxyTextId.modulesSpellFieldsFixedChance);
  R get gender => _emit(FoxyTextId.modulesSpellFieldsGender);
  R get goalA => _emit(FoxyTextId.modulesSpellFieldsGoalA);
  R get groupId => _emit(FoxyTextId.modulesSpellFieldsGroupId);
  R get hitMask => _emit(FoxyTextId.modulesSpellFieldsHitMask);
  R get id => _emit(FoxyTextId.modulesSpellFieldsId);
  R get interruptFlags => _emit(FoxyTextId.modulesSpellFieldsInterruptFlags);
  R get item => _emit(FoxyTextId.modulesSpellFieldsItem);
  R get lootItemId => _emit(FoxyTextId.modulesSpellFieldsLootItemId);
  R get lootMode => _emit(FoxyTextId.modulesSpellFieldsLootMode);
  R get manaCost => _emit(FoxyTextId.modulesSpellFieldsManaCost);
  R get manaCostPct => _emit(FoxyTextId.modulesSpellFieldsManaCostPct);
  R get manaCostPerLevel => _emit(FoxyTextId.modulesSpellFieldsManaCostPerLevel);
  R get manaPerSecond => _emit(FoxyTextId.modulesSpellFieldsManaPerSecond);
  R get manaPerSecondPerLevel => _emit(FoxyTextId.modulesSpellFieldsManaPerSecondPerLevel);
  R get manufaArticl => _emit(FoxyTextId.modulesSpellFieldsManufaArticl);
  R mask(String part) => _emit(FoxyTextId.modulesSpellFieldsMask, [part]);
  R get maxCount => _emit(FoxyTextId.modulesSpellFieldsMaxCount);
  R get maxLevel => _emit(FoxyTextId.modulesSpellFieldsMaxLevel);
  R get maxTargetLevel => _emit(FoxyTextId.modulesSpellFieldsMaxTargetLevel);
  R get maxTargets => _emit(FoxyTextId.modulesSpellFieldsMaxTargets);
  R get mechanic => _emit(FoxyTextId.modulesSpellFieldsMechanic);
  R get mechanisms => _emit(FoxyTextId.modulesSpellFieldsMechanisms);
  R get minCount => _emit(FoxyTextId.modulesSpellFieldsMinCount);
  R get minFactionID => _emit(FoxyTextId.modulesSpellFieldsMinFactionID);
  R get minReputation => _emit(FoxyTextId.modulesSpellFieldsMinReputation);
  R get modalNextSpell => _emit(FoxyTextId.modulesSpellFieldsModalNextSpell);
  R get multEffect => _emit(FoxyTextId.modulesSpellFieldsMultEffect);
  R get nameLangZhCN => _emit(FoxyTextId.modulesSpellFieldsNameLangZhCN);
  R get nameSubtextLangZhCN => _emit(FoxyTextId.modulesSpellFieldsNameSubtextLangZhCN);
  R get nameSubtextlangFlags => _emit(FoxyTextId.modulesSpellFieldsNameSubtextlangFlags);
  R get namelangFlags => _emit(FoxyTextId.modulesSpellFieldsNamelangFlags);
  R get perComboPointBonus => _emit(FoxyTextId.modulesSpellFieldsPerComboPointBonus);
  R get perLevelBonus => _emit(FoxyTextId.modulesSpellFieldsPerLevelBonus);
  R get powerDisplayID => _emit(FoxyTextId.modulesSpellFieldsPowerDisplayID);
  R get powerType => _emit(FoxyTextId.modulesSpellFieldsPowerType);
  R get preventionType => _emit(FoxyTextId.modulesSpellFieldsPreventionType);
  R get procBaseSpellId => _emit(FoxyTextId.modulesSpellFieldsProcBaseSpellId);
  R get procChance => _emit(FoxyTextId.modulesSpellFieldsProcChance);
  R get procCharges => _emit(FoxyTextId.modulesSpellFieldsProcCharges);
  R get procFlags => _emit(FoxyTextId.modulesSpellFieldsProcFlags);
  R get procTypeMask => _emit(FoxyTextId.modulesSpellFieldsProcTypeMask);
  R get procsPerMinute => _emit(FoxyTextId.modulesSpellFieldsProcsPerMinute);
  R get questEnd => _emit(FoxyTextId.modulesSpellFieldsQuestEnd);
  R get questEndStatus => _emit(FoxyTextId.modulesSpellFieldsQuestEndStatus);
  R get questRequired => _emit(FoxyTextId.modulesSpellFieldsQuestRequired);
  R get questStart => _emit(FoxyTextId.modulesSpellFieldsQuestStart);
  R get questStartStatus => _emit(FoxyTextId.modulesSpellFieldsQuestStartStatus);
  R get racemask => _emit(FoxyTextId.modulesSpellFieldsRacemask);
  R get radius => _emit(FoxyTextId.modulesSpellFieldsRadius);
  R get rangeIndex => _emit(FoxyTextId.modulesSpellFieldsRangeIndex);
  R get rank => _emit(FoxyTextId.modulesSpellFieldsRank);
  R get rankSpellId => _emit(FoxyTextId.modulesSpellFieldsRankSpellId);
  R get reagent0 => _emit(FoxyTextId.modulesSpellFieldsReagent0);
  R get reagent1 => _emit(FoxyTextId.modulesSpellFieldsReagent1);
  R get reagent2 => _emit(FoxyTextId.modulesSpellFieldsReagent2);
  R get reagent3 => _emit(FoxyTextId.modulesSpellFieldsReagent3);
  R get reagent4 => _emit(FoxyTextId.modulesSpellFieldsReagent4);
  R get reagent5 => _emit(FoxyTextId.modulesSpellFieldsReagent5);
  R get reagent6 => _emit(FoxyTextId.modulesSpellFieldsReagent6);
  R get reagent7 => _emit(FoxyTextId.modulesSpellFieldsReagent7);
  R get reagentCount0 => _emit(FoxyTextId.modulesSpellFieldsReagentCount0);
  R get reagentCount1 => _emit(FoxyTextId.modulesSpellFieldsReagentCount1);
  R get reagentCount2 => _emit(FoxyTextId.modulesSpellFieldsReagentCount2);
  R get reagentCount3 => _emit(FoxyTextId.modulesSpellFieldsReagentCount3);
  R get reagentCount4 => _emit(FoxyTextId.modulesSpellFieldsReagentCount4);
  R get reagentCount5 => _emit(FoxyTextId.modulesSpellFieldsReagentCount5);
  R get reagentCount6 => _emit(FoxyTextId.modulesSpellFieldsReagentCount6);
  R get reagentCount7 => _emit(FoxyTextId.modulesSpellFieldsReagentCount7);
  R get recoveryTime => _emit(FoxyTextId.modulesSpellFieldsRecoveryTime);
  R get reference => _emit(FoxyTextId.modulesSpellFieldsReference);
  R get requiredAreasID => _emit(FoxyTextId.modulesSpellFieldsRequiredAreasID);
  R get requiredAuraVision => _emit(FoxyTextId.modulesSpellFieldsRequiredAuraVision);
  R get requiredTotemCategoryID0 => _emit(FoxyTextId.modulesSpellFieldsRequiredTotemCategoryID0);
  R get requiredTotemCategoryID1 => _emit(FoxyTextId.modulesSpellFieldsRequiredTotemCategoryID1);
  R get requiresSpellFocus => _emit(FoxyTextId.modulesSpellFieldsRequiresSpellFocus);
  R get runeCostID => _emit(FoxyTextId.modulesSpellFieldsRuneCostID);
  R get schoolMask => _emit(FoxyTextId.modulesSpellFieldsSchoolMask);
  R get serialTarget => _emit(FoxyTextId.modulesSpellFieldsSerialTarget);
  R get shapeshiftExclude0 => _emit(FoxyTextId.modulesSpellFieldsShapeshiftExclude0);
  R get shapeshiftExclude1 => _emit(FoxyTextId.modulesSpellFieldsShapeshiftExclude1);
  R get shapeshiftMask0 => _emit(FoxyTextId.modulesSpellFieldsShapeshiftMask0);
  R get shapeshiftMask1 => _emit(FoxyTextId.modulesSpellFieldsShapeshiftMask1);
  R get speed => _emit(FoxyTextId.modulesSpellFieldsSpeed);
  R get spell => _emit(FoxyTextId.modulesSpellFieldsSpell);
  R get spellClassMask0 => _emit(FoxyTextId.modulesSpellFieldsSpellClassMask0);
  R get spellClassMask1 => _emit(FoxyTextId.modulesSpellFieldsSpellClassMask1);
  R get spellClassMask2 => _emit(FoxyTextId.modulesSpellFieldsSpellClassMask2);
  R get spellClassSet => _emit(FoxyTextId.modulesSpellFieldsSpellClassSet);
  R get spellEffect => _emit(FoxyTextId.modulesSpellFieldsSpellEffect);
  R get spellFamilyMask0 => _emit(FoxyTextId.modulesSpellFieldsSpellFamilyMask0);
  R get spellFamilyMask1 => _emit(FoxyTextId.modulesSpellFieldsSpellFamilyMask1);
  R get spellFamilyMask2 => _emit(FoxyTextId.modulesSpellFieldsSpellFamilyMask2);
  R get spellFamilyName => _emit(FoxyTextId.modulesSpellFieldsSpellFamilyName);
  R get spellIconID => _emit(FoxyTextId.modulesSpellFieldsSpellIconID);
  R get spellId => _emit(FoxyTextId.modulesSpellFieldsSpellId);
  R get spellLevel => _emit(FoxyTextId.modulesSpellFieldsSpellLevel);
  R get spellMissileID => _emit(FoxyTextId.modulesSpellFieldsSpellMissileID);
  R get spellPhaseMask => _emit(FoxyTextId.modulesSpellFieldsSpellPhaseMask);
  R get spellPriority => _emit(FoxyTextId.modulesSpellFieldsSpellPriority);
  R get spellTrigger => _emit(FoxyTextId.modulesSpellFieldsSpellTrigger);
  R get spellTypeMask => _emit(FoxyTextId.modulesSpellFieldsSpellTypeMask);
  R get spellVisualID0 => _emit(FoxyTextId.modulesSpellFieldsSpellVisualID0);
  R get spellVisualID1 => _emit(FoxyTextId.modulesSpellFieldsSpellVisualID1);
  R get stanceBarOrder => _emit(FoxyTextId.modulesSpellFieldsStanceBarOrder);
  R get startRecoveryCategory => _emit(FoxyTextId.modulesSpellFieldsStartRecoveryCategory);
  R get startRecoveryTime => _emit(FoxyTextId.modulesSpellFieldsStartRecoveryTime);
  R get subcaOfEquip => _emit(FoxyTextId.modulesSpellFieldsSubcaOfEquip);
  R get targetAuraSpell => _emit(FoxyTextId.modulesSpellFieldsTargetAuraSpell);
  R get targetAuraState => _emit(FoxyTextId.modulesSpellFieldsTargetAuraState);
  R get targetB => _emit(FoxyTextId.modulesSpellFieldsTargetB);
  R get targetCreatureType => _emit(FoxyTextId.modulesSpellFieldsTargetCreatureType);
  R get targets => _emit(FoxyTextId.modulesSpellFieldsTargets);
  R get totem0 => _emit(FoxyTextId.modulesSpellFieldsTotem0);
  R get totem1 => _emit(FoxyTextId.modulesSpellFieldsTotem1);
  R get triggerSpell => _emit(FoxyTextId.modulesSpellFieldsTriggerSpell);
  R get type => _emit(FoxyTextId.modulesSpellFieldsType);
  R get value => _emit(FoxyTextId.modulesSpellFieldsValue);
  R get volatile => _emit(FoxyTextId.modulesSpellFieldsVolatile);
}

extension type ModulesSpellTitlesTerms<R>._(_Emit<R> _emit) {
  R get addLinkedSpell => _emit(FoxyTextId.modulesSpellTitlesAddLinkedSpell);
  R get addSpellLoot => _emit(FoxyTextId.modulesSpellTitlesAddSpellLoot);
  R get addSpellRank => _emit(FoxyTextId.modulesSpellTitlesAddSpellRank);
  R get anyEquipmentSubclass => _emit(FoxyTextId.modulesSpellTitlesAnyEquipmentSubclass);
  R get attributesEx => _emit(FoxyTextId.modulesSpellTitlesAttributesEx);
  R get attributesExB => _emit(FoxyTextId.modulesSpellTitlesAttributesExB);
  R get attributesExC => _emit(FoxyTextId.modulesSpellTitlesAttributesExC);
  R get attributesExD => _emit(FoxyTextId.modulesSpellTitlesAttributesExD);
  R get attributesExE => _emit(FoxyTextId.modulesSpellTitlesAttributesExE);
  R get attributesExF => _emit(FoxyTextId.modulesSpellTitlesAttributesExF);
  R get attributesExG => _emit(FoxyTextId.modulesSpellTitlesAttributesExG);
  R get baseFilter => _emit(FoxyTextId.modulesSpellTitlesBaseFilter);
  R get castingAndCooldowns => _emit(FoxyTextId.modulesSpellTitlesCastingAndCooldowns);
  R get categoryType => _emit(FoxyTextId.modulesSpellTitlesCategoryType);
  R get chancesAndCooldowns => _emit(FoxyTextId.modulesSpellTitlesChancesAndCooldowns);
  R classMask(String part) => _emit(FoxyTextId.modulesSpellTitlesClassMask, [part]);
  R get customAttributes => _emit(FoxyTextId.modulesSpellTitlesCustomAttributes);
  R get deformExclusion => _emit(FoxyTextId.modulesSpellTitlesDeformExclusion);
  R get editAssociation => _emit(FoxyTextId.modulesSpellTitlesEditAssociation);
  R get editLegalEquivalence => _emit(FoxyTextId.modulesSpellTitlesEditLegalEquivalence);
  R get editSpellAreaRequirements => _emit(FoxyTextId.modulesSpellTitlesEditSpellAreaRequirements);
  R get editSpellLoot => _emit(FoxyTextId.modulesSpellTitlesEditSpellLoot);
  R get endQuestStatus => _emit(FoxyTextId.modulesSpellTitlesEndQuestStatus);
  R get excludedFormsUpperBits => _emit(FoxyTextId.modulesSpellTitlesExcludedFormsUpperBits);
  R get firstEffect => _emit(FoxyTextId.modulesSpellTitlesFirstEffect);
  R get formMaskUpperBits => _emit(FoxyTextId.modulesSpellTitlesFormMaskUpperBits);
  R halo(String title) => _emit(FoxyTextId.modulesSpellTitlesHalo, [title]);
  R get haloDescriptionLocalize => _emit(FoxyTextId.modulesSpellTitlesHaloDescriptionLocalize);
  R get iconVisual => _emit(FoxyTextId.modulesSpellTitlesIconVisual);
  R get lawEnforcementNeeds => _emit(FoxyTextId.modulesSpellTitlesLawEnforcementNeeds);
  R get marker => _emit(FoxyTextId.modulesSpellTitlesMarker);
  R mechanisms(String title) => _emit(FoxyTextId.modulesSpellTitlesMechanisms, [title]);
  R get newAreaApplicationConditions => _emit(FoxyTextId.modulesSpellTitlesNewAreaApplicationConditions);
  R objectiveB(String title) => _emit(FoxyTextId.modulesSpellTitlesObjectiveB, [title]);
  R get otherAdvancedProperties => _emit(FoxyTextId.modulesSpellTitlesOtherAdvancedProperties);
  R get resourceConsumption => _emit(FoxyTextId.modulesSpellTitlesResourceConsumption);
  R get secondEffect => _emit(FoxyTextId.modulesSpellTitlesSecondEffect);
  R get spellBonuses => _emit(FoxyTextId.modulesSpellTitlesSpellBonuses);
  R get spellDescriptionTranslations => _emit(FoxyTextId.modulesSpellTitlesSpellDescriptionTranslations);
  R get spellNameTranslations => _emit(FoxyTextId.modulesSpellTitlesSpellNameTranslations);
  R get spellSubtitleTranslations => _emit(FoxyTextId.modulesSpellTitlesSpellSubtitleTranslations);
  R get startQuestStatus => _emit(FoxyTextId.modulesSpellTitlesStartQuestStatus);
  R targetA(String title) => _emit(FoxyTextId.modulesSpellTitlesTargetA, [title]);
  R get targetsAndStatus => _emit(FoxyTextId.modulesSpellTitlesTargetsAndStatus);
  R get thirdEffect => _emit(FoxyTextId.modulesSpellTitlesThirdEffect);
  R get totemsAndReagents => _emit(FoxyTextId.modulesSpellTitlesTotemsAndReagents);
  R get transformMask => _emit(FoxyTextId.modulesSpellTitlesTransformMask);
  R get trigger => _emit(FoxyTextId.modulesSpellTitlesTrigger);
  R get triggerCondition => _emit(FoxyTextId.modulesSpellTitlesTriggerCondition);
  R type(String title) => _emit(FoxyTextId.modulesSpellTitlesType, [title]);
  R get value => _emit(FoxyTextId.modulesSpellTitlesValue);
}

extension type ModulesSpellGroupTerms<R>._(_Emit<R> _emit) {
  ModulesSpellGroupColumnsTerms<R> get columns => ModulesSpellGroupColumnsTerms._(_emit);
  ModulesSpellGroupFieldsTerms<R> get fields => ModulesSpellGroupFieldsTerms._(_emit);
  R get noStackRuleConfigured => _emit(FoxyTextId.modulesSpellGroupNoStackRuleConfigured);
  R get showCreateDialogDescription => _emit(FoxyTextId.modulesSpellGroupShowCreateDialogDescription);
  R get showEditDialogDescription => _emit(FoxyTextId.modulesSpellGroupShowEditDialogDescription);
  R get spell => _emit(FoxyTextId.modulesSpellGroupSpell);
  R get subTechnologyGroup => _emit(FoxyTextId.modulesSpellGroupSubTechnologyGroup);
  ModulesSpellGroupTitlesTerms<R> get titles => ModulesSpellGroupTitlesTerms._(_emit);
}

extension type ModulesSpellGroupColumnsTerms<R>._(_Emit<R> _emit) {
  R get groupNumber => _emit(FoxyTextId.modulesSpellGroupColumnsGroupNumber);
  R get memberId => _emit(FoxyTextId.modulesSpellGroupColumnsMemberId);
  R get membership => _emit(FoxyTextId.modulesSpellGroupColumnsMembership);
  R get overlayingRules => _emit(FoxyTextId.modulesSpellGroupColumnsOverlayingRules);
  R get type => _emit(FoxyTextId.modulesSpellGroupColumnsType);
}

extension type ModulesSpellGroupFieldsTerms<R>._(_Emit<R> _emit) {
  R get description => _emit(FoxyTextId.modulesSpellGroupFieldsDescription);
  R get groupid => _emit(FoxyTextId.modulesSpellGroupFieldsGroupid);
  R get id => _emit(FoxyTextId.modulesSpellGroupFieldsId);
  R get spellId => _emit(FoxyTextId.modulesSpellGroupFieldsSpellId);
  R get stackRule => _emit(FoxyTextId.modulesSpellGroupFieldsStackRule);
}

extension type ModulesSpellGroupTitlesTerms<R>._(_Emit<R> _emit) {
  R get addNewGroupMembers => _emit(FoxyTextId.modulesSpellGroupTitlesAddNewGroupMembers);
  R get editorialGroupMembers => _emit(FoxyTextId.modulesSpellGroupTitlesEditorialGroupMembers);
}

extension type ModulesSpellItemEnchantmentTerms<R>._(_Emit<R> _emit) {
  ModulesSpellItemEnchantmentColumnsTerms<R> get columns => ModulesSpellItemEnchantmentColumnsTerms._(_emit);
  ModulesSpellItemEnchantmentFieldsTerms<R> get fields => ModulesSpellItemEnchantmentFieldsTerms._(_emit);
  ModulesSpellItemEnchantmentTitlesTerms<R> get titles => ModulesSpellItemEnchantmentTitlesTerms._(_emit);
}

extension type ModulesSpellItemEnchantmentColumnsTerms<R>._(_Emit<R> _emit) {
  R get effects => _emit(FoxyTextId.modulesSpellItemEnchantmentColumnsEffects);
  R get fill => _emit(FoxyTextId.modulesSpellItemEnchantmentColumnsFill);
}

extension type ModulesSpellItemEnchantmentFieldsTerms<R>._(_Emit<R> _emit) {
  R get attributeMask => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsAttributeMask);
  R attributeValue(String slot) => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsAttributeValue, [slot]);
  R get charges => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsCharges);
  R clientEffects(String slot) => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsClientEffects, [slot]);
  R get conditionId => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsConditionId);
  R get customChance => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsCustomChance);
  R effectType(String slot) => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsEffectType, [slot]);
  R effectValue(String slot) => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsEffectValue, [slot]);
  R get entry => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsEntry);
  R get flags => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsFlags);
  R get id => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsId);
  R get itemVisual => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsItemVisual);
  R get minLevel => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsMinLevel);
  R get name => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsName);
  R get namelangFlags => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsNamelangFlags);
  R parameter(String slot) => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsParameter, [slot]);
  R get ppmChance => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsPpmChance);
  R get procEx => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsProcEx);
  R get requiredSkillId => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsRequiredSkillId);
  R get requiredSkillRank => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsRequiredSkillRank);
  R resistance(String slot) => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsResistance, [slot]);
  R resistanceType(String slot) => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsResistanceType, [slot]);
  R spell(String slot) => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsSpell, [slot]);
  R spellValue(String slot) => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsSpellValue, [slot]);
  R get srcItemId => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsSrcItemId);
  R stat(String slot) => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsStat, [slot]);
  R triggerProbability(String slot) => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsTriggerProbability, [slot]);
  R weaponDamage(String slot) => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsWeaponDamage, [slot]);
  R weaponDps(String slot) => _emit(FoxyTextId.modulesSpellItemEnchantmentFieldsWeaponDps, [slot]);
}

extension type ModulesSpellItemEnchantmentTitlesTerms<R>._(_Emit<R> _emit) {
  R auxiliaryProperties(String slot) => _emit(FoxyTextId.modulesSpellItemEnchantmentTitlesAuxiliaryProperties, [slot]);
  R get auxiliaryTriggerConfiguration => _emit(FoxyTextId.modulesSpellItemEnchantmentTitlesAuxiliaryTriggerConfiguration);
  R get effectInformation => _emit(FoxyTextId.modulesSpellItemEnchantmentTitlesEffectInformation);
  R effectType(String slot) => _emit(FoxyTextId.modulesSpellItemEnchantmentTitlesEffectType, [slot]);
  R get enchantmentNameTranslations => _emit(FoxyTextId.modulesSpellItemEnchantmentTitlesEnchantmentNameTranslations);
  R get other => _emit(FoxyTextId.modulesSpellItemEnchantmentTitlesOther);
  R resistanceSchool(String slot) => _emit(FoxyTextId.modulesSpellItemEnchantmentTitlesResistanceSchool, [slot]);
}

extension type ModulesTalentTerms<R>._(_Emit<R> _emit) {
  ModulesTalentColumnsTerms<R> get columns => ModulesTalentColumnsTerms._(_emit);
  ModulesTalentFieldsTerms<R> get fields => ModulesTalentFieldsTerms._(_emit);
  ModulesTalentTitlesTerms<R> get titles => ModulesTalentTitlesTerms._(_emit);
}

extension type ModulesTalentColumnsTerms<R>._(_Emit<R> _emit) {
  R get columns => _emit(FoxyTextId.modulesTalentColumnsColumns);
  R get layer => _emit(FoxyTextId.modulesTalentColumnsLayer);
  R get magicDescription => _emit(FoxyTextId.modulesTalentColumnsMagicDescription);
  R get spell => _emit(FoxyTextId.modulesTalentColumnsSpell);
  R get talentPage => _emit(FoxyTextId.modulesTalentColumnsTalentPage);
}

extension type ModulesTalentFieldsTerms<R>._(_Emit<R> _emit) {
  R get categoryMask0 => _emit(FoxyTextId.modulesTalentFieldsCategoryMask0);
  R get categoryMask1 => _emit(FoxyTextId.modulesTalentFieldsCategoryMask1);
  R get columnIndex => _emit(FoxyTextId.modulesTalentFieldsColumnIndex);
  R get flags => _emit(FoxyTextId.modulesTalentFieldsFlags);
  R get id => _emit(FoxyTextId.modulesTalentFieldsId);
  R get prereqRank0 => _emit(FoxyTextId.modulesTalentFieldsPrereqRank0);
  R get prereqRank1 => _emit(FoxyTextId.modulesTalentFieldsPrereqRank1);
  R get prereqRank2 => _emit(FoxyTextId.modulesTalentFieldsPrereqRank2);
  R get prereqTalent0 => _emit(FoxyTextId.modulesTalentFieldsPrereqTalent0);
  R get prereqTalent1 => _emit(FoxyTextId.modulesTalentFieldsPrereqTalent1);
  R get prereqTalent2 => _emit(FoxyTextId.modulesTalentFieldsPrereqTalent2);
  R get requiredSpellID => _emit(FoxyTextId.modulesTalentFieldsRequiredSpellID);
  R get spellRank0 => _emit(FoxyTextId.modulesTalentFieldsSpellRank0);
  R get spellRank1 => _emit(FoxyTextId.modulesTalentFieldsSpellRank1);
  R get spellRank2 => _emit(FoxyTextId.modulesTalentFieldsSpellRank2);
  R get spellRank3 => _emit(FoxyTextId.modulesTalentFieldsSpellRank3);
  R get spellRank4 => _emit(FoxyTextId.modulesTalentFieldsSpellRank4);
  R get spellRank5 => _emit(FoxyTextId.modulesTalentFieldsSpellRank5);
  R get spellRank6 => _emit(FoxyTextId.modulesTalentFieldsSpellRank6);
  R get spellRank7 => _emit(FoxyTextId.modulesTalentFieldsSpellRank7);
  R get spellRank8 => _emit(FoxyTextId.modulesTalentFieldsSpellRank8);
  R get tabID => _emit(FoxyTextId.modulesTalentFieldsTabID);
  R get tierID => _emit(FoxyTextId.modulesTalentFieldsTierID);
}

extension type ModulesTalentTitlesTerms<R>._(_Emit<R> _emit) {
  R get classMask => _emit(FoxyTextId.modulesTalentTitlesClassMask);
  R get preconditions => _emit(FoxyTextId.modulesTalentTitlesPreconditions);
  R get spellRank => _emit(FoxyTextId.modulesTalentTitlesSpellRank);
}

extension type ModulesTrainerTerms<R>._(_Emit<R> _emit) {
  ModulesTrainerColumnsTerms<R> get columns => ModulesTrainerColumnsTerms._(_emit);
  ModulesTrainerFieldsTerms<R> get fields => ModulesTrainerFieldsTerms._(_emit);
  R get requirements => _emit(FoxyTextId.modulesTrainerRequirements);
  ModulesTrainerTitlesTerms<R> get titles => ModulesTrainerTitlesTerms._(_emit);
}

extension type ModulesTrainerColumnsTerms<R>._(_Emit<R> _emit) {
  R get copperCost => _emit(FoxyTextId.modulesTrainerColumnsCopperCost);
  R get learningRequirements => _emit(FoxyTextId.modulesTrainerColumnsLearningRequirements);
  R get levelRequirements => _emit(FoxyTextId.modulesTrainerColumnsLevelRequirements);
  R get skillId => _emit(FoxyTextId.modulesTrainerColumnsSkillId);
  R get skillsLineId => _emit(FoxyTextId.modulesTrainerColumnsSkillsLineId);
  R get skillsLineName => _emit(FoxyTextId.modulesTrainerColumnsSkillsLineName);
  R get skillsName => _emit(FoxyTextId.modulesTrainerColumnsSkillsName);
  R get tribute => _emit(FoxyTextId.modulesTrainerColumnsTribute);
  R get type => _emit(FoxyTextId.modulesTrainerColumnsType);
}

extension type ModulesTrainerFieldsTerms<R>._(_Emit<R> _emit) {
  R get greeting => _emit(FoxyTextId.modulesTrainerFieldsGreeting);
  R get id => _emit(FoxyTextId.modulesTrainerFieldsId);
  R get moneyCost => _emit(FoxyTextId.modulesTrainerFieldsMoneyCost);
  R get reqAbility1 => _emit(FoxyTextId.modulesTrainerFieldsReqAbility1);
  R get reqAbility2 => _emit(FoxyTextId.modulesTrainerFieldsReqAbility2);
  R get reqAbility3 => _emit(FoxyTextId.modulesTrainerFieldsReqAbility3);
  R get reqLevel => _emit(FoxyTextId.modulesTrainerFieldsReqLevel);
  R get reqSkillLine => _emit(FoxyTextId.modulesTrainerFieldsReqSkillLine);
  R get reqSkillRank => _emit(FoxyTextId.modulesTrainerFieldsReqSkillRank);
  R get spellId => _emit(FoxyTextId.modulesTrainerFieldsSpellId);
  R get trainerId => _emit(FoxyTextId.modulesTrainerFieldsTrainerId);
  R get type => _emit(FoxyTextId.modulesTrainerFieldsType);
  R get verifiedBuild => _emit(FoxyTextId.modulesTrainerFieldsVerifiedBuild);
}

extension type ModulesTrainerTitlesTerms<R>._(_Emit<R> _emit) {
  R get editorialTrainerSkills => _emit(FoxyTextId.modulesTrainerTitlesEditorialTrainerSkills);
  R get newTrainerSkills => _emit(FoxyTextId.modulesTrainerTitlesNewTrainerSkills);
  R get trainerType => _emit(FoxyTextId.modulesTrainerTitlesTrainerType);
}

extension type ModulesWaypointDataTerms<R>._(_Emit<R> _emit) {
  ModulesWaypointDataColumnsTerms<R> get columns => ModulesWaypointDataColumnsTerms._(_emit);
  ModulesWaypointDataFieldsTerms<R> get fields => ModulesWaypointDataFieldsTerms._(_emit);
  ModulesWaypointDataTitlesTerms<R> get titles => ModulesWaypointDataTitlesTerms._(_emit);
}

extension type ModulesWaypointDataColumnsTerms<R>._(_Emit<R> _emit) {
  R get actions => _emit(FoxyTextId.modulesWaypointDataColumnsActions);
  R get movement => _emit(FoxyTextId.modulesWaypointDataColumnsMovement);
  R get pathId => _emit(FoxyTextId.modulesWaypointDataColumnsPathId);
  R get pauseMs => _emit(FoxyTextId.modulesWaypointDataColumnsPauseMs);
  R get pointNumber => _emit(FoxyTextId.modulesWaypointDataColumnsPointNumber);
  R get value => _emit(FoxyTextId.modulesWaypointDataColumnsValue);
}

extension type ModulesWaypointDataFieldsTerms<R>._(_Emit<R> _emit) {
  R get action => _emit(FoxyTextId.modulesWaypointDataFieldsAction);
  R get actionChance => _emit(FoxyTextId.modulesWaypointDataFieldsActionChance);
  R get delay => _emit(FoxyTextId.modulesWaypointDataFieldsDelay);
  R get id => _emit(FoxyTextId.modulesWaypointDataFieldsId);
  R get moveType => _emit(FoxyTextId.modulesWaypointDataFieldsMoveType);
  R get orientation => _emit(FoxyTextId.modulesWaypointDataFieldsOrientation);
  R get point => _emit(FoxyTextId.modulesWaypointDataFieldsPoint);
  R get positionX => _emit(FoxyTextId.modulesWaypointDataFieldsPositionX);
  R get positionY => _emit(FoxyTextId.modulesWaypointDataFieldsPositionY);
  R get positionZ => _emit(FoxyTextId.modulesWaypointDataFieldsPositionZ);
  R get smoothTransition => _emit(FoxyTextId.modulesWaypointDataFieldsSmoothTransition);
  R get velocity => _emit(FoxyTextId.modulesWaypointDataFieldsVelocity);
  R get wpguid => _emit(FoxyTextId.modulesWaypointDataFieldsWpguid);
}

extension type ModulesWaypointDataTitlesTerms<R>._(_Emit<R> _emit) {
  R get addPathPoint => _emit(FoxyTextId.modulesWaypointDataTitlesAddPathPoint);
  R get editPathPoints => _emit(FoxyTextId.modulesWaypointDataTitlesEditPathPoints);
  R get movementAndTriggers => _emit(FoxyTextId.modulesWaypointDataTitlesMovementAndTriggers);
  R get spaceCoordinates => _emit(FoxyTextId.modulesWaypointDataTitlesSpaceCoordinates);
}

extension type NavigationTerms<R>._(_Emit<R> _emit) {
  R details(FoxyMessage title) => _emit(FoxyTextId.navigationDetails, [title]);
  R list(FoxyMessage title) => _emit(FoxyTextId.navigationList, [title]);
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
  SharedSignedEntityPickerTerms<R> get signedEntityPicker => SharedSignedEntityPickerTerms._(_emit);
  SharedSmartScriptFieldSemanticsTerms<R> get smartScriptFieldSemantics => SharedSmartScriptFieldSemanticsTerms._(_emit);
  SharedSpellFieldSemanticsTerms<R> get spellFieldSemantics => SharedSpellFieldSemanticsTerms._(_emit);
  SharedSpellGroupEntityTerms<R> get spellGroupEntity => SharedSpellGroupEntityTerms._(_emit);
  SharedTableDisplayNamesTerms<R> get tableDisplayNames => SharedTableDisplayNamesTerms._(_emit);
  SharedWindowButtonTerms<R> get windowButton => SharedWindowButtonTerms._(_emit);
}

extension type SharedConditionEntityTerms<R>._(_Emit<R> _emit) {
  R reference(String id) => _emit(FoxyTextId.sharedConditionEntityReference, [id]);
}

extension type SharedConditionFieldSemanticsTerms<R>._(_Emit<R> _emit) {
  R source(FoxyMessage label) => _emit(FoxyTextId.sharedConditionFieldSemanticsSource, [label]);
  R sourceTemplate(FoxyMessage label) => _emit(FoxyTextId.sharedConditionFieldSemanticsSourceTemplate, [label]);
}

extension type SharedCreatureFormationLinkedListTerms<R>._(_Emit<R> _emit) {
  R formationLoadFailed(FoxyMessage reason) => _emit(FoxyTextId.sharedCreatureFormationLinkedListFormationLoadFailed, [reason]);
}

extension type SharedDatabaseLocaleEditorTerms<R>._(_Emit<R> _emit) {
  R get localeExample => _emit(FoxyTextId.sharedDatabaseLocaleEditorLocaleExample);
  R get noLocaleRows => _emit(FoxyTextId.sharedDatabaseLocaleEditorNoLocaleRows);
}

extension type SharedDbcLocaleFieldEditorTerms<R>._(_Emit<R> _emit) {
  R get locale => _emit(FoxyTextId.sharedDbcLocaleFieldEditorLocale);
}

extension type SharedDialogTerms<R>._(_Emit<R> _emit) {
  R get progress => _emit(FoxyTextId.sharedDialogProgress);
}

extension type SharedDialogUtilTerms<R>._(_Emit<R> _emit) {
  R get confirmCopyRecord => _emit(FoxyTextId.sharedDialogUtilConfirmCopyRecord);
  R get confirmDeleteDescription => _emit(FoxyTextId.sharedDialogUtilConfirmDeleteDescription);
  R failed({required String action, required FoxyMessage reason}) => _emit(FoxyTextId.sharedDialogUtilFailed, [action, reason]);
  R get pickerTitle => _emit(FoxyTextId.sharedDialogUtilPickerTitle);
  R pickerTitleWithLabel(String label) => _emit(FoxyTextId.sharedDialogUtilPickerTitleWithLabel, [label]);
  R succeeded(String action) => _emit(FoxyTextId.sharedDialogUtilSucceeded, [action]);
}

extension type SharedDisableFieldSemanticsTerms<R>._(_Emit<R> _emit) {
  R disableSign(FoxyMessage value) => _emit(FoxyTextId.sharedDisableFieldSemanticsDisableSign, [value]);
}

extension type SharedEntityPickerTerms<R>._(_Emit<R> _emit) {
  R invalidInput(FoxyMessage reason) => _emit(FoxyTextId.sharedEntityPickerInvalidInput, [reason]);
  R get searchAndSelect => _emit(FoxyTextId.sharedEntityPickerSearchAndSelect);
  R searchError({required FoxyMessage label, required FoxyMessage reason}) => _emit(FoxyTextId.sharedEntityPickerSearchError, [label, reason]);
}

extension type SharedEnumPickerTerms<R>._(_Emit<R> _emit) {
  R get clear => _emit(FoxyTextId.sharedEnumPickerClear);
  R get nameOrValue => _emit(FoxyTextId.sharedEnumPickerNameOrValue);
  R get noMatchingOptions => _emit(FoxyTextId.sharedEnumPickerNoMatchingOptions);
  R get value => _emit(FoxyTextId.sharedEnumPickerValue);
}

extension type SharedFlagPickerTerms<R>._(_Emit<R> _emit) {
  R get clear => _emit(FoxyTextId.sharedFlagPickerClear);
  R get editFlags => _emit(FoxyTextId.sharedFlagPickerEditFlags);
  R get flagNameOrValue => _emit(FoxyTextId.sharedFlagPickerFlagNameOrValue);
  R get flagValue => _emit(FoxyTextId.sharedFlagPickerFlagValue);
  R get noMatchingFlags => _emit(FoxyTextId.sharedFlagPickerNoMatchingFlags);
}

extension type SharedFormDialogTerms<R>._(_Emit<R> _emit) {
  R get updating => _emit(FoxyTextId.sharedFormDialogUpdating);
}

extension type SharedItemFieldSemanticsTerms<R>._(_Emit<R> _emit) {
  R subclass(FoxyMessage value) => _emit(FoxyTextId.sharedItemFieldSemanticsSubclass, [value]);
}

extension type SharedLocalePickerTerms<R>._(_Emit<R> _emit) {
  R get editTranslations => _emit(FoxyTextId.sharedLocalePickerEditTranslations);
  R get saveBeforeEditingTranslations => _emit(FoxyTextId.sharedLocalePickerSaveBeforeEditingTranslations);
}

extension type SharedLootEntityPickerDelegatesTerms<R>._(_Emit<R> _emit) {
  R reference(String reference) => _emit(FoxyTextId.sharedLootEntityPickerDelegatesReference, [reference]);
}

extension type SharedMarkdownTerms<R>._(_Emit<R> _emit) {
  R get code => _emit(FoxyTextId.sharedMarkdownCode);
  R get copyCode => _emit(FoxyTextId.sharedMarkdownCopyCode);
  R get copyCodeFailed => _emit(FoxyTextId.sharedMarkdownCopyCodeFailed);
}

extension type SharedNpcVendorEntityTerms<R>._(_Emit<R> _emit) {
  R commodityList(String item) => _emit(FoxyTextId.sharedNpcVendorEntityCommodityList, [item]);
}

extension type SharedNpcVendorPickerSourcesTerms<R>._(_Emit<R> _emit) {
  R commodityListRecord({required String entry, required String rows}) => _emit(FoxyTextId.sharedNpcVendorPickerSourcesCommodityListRecord, [entry, rows]);
}

extension type SharedSignedEntityPickerTerms<R>._(_Emit<R> _emit) {
  R invalidInput(FoxyMessage reason) => _emit(FoxyTextId.sharedSignedEntityPickerInvalidInput, [reason]);
  R get searchAndSelect => _emit(FoxyTextId.sharedSignedEntityPickerSearchAndSelect);
  R get writeNegativeAfterSelection => _emit(FoxyTextId.sharedSignedEntityPickerWriteNegativeAfterSelection);
  R get writePositiveAfterSelection => _emit(FoxyTextId.sharedSignedEntityPickerWritePositiveAfterSelection);
}

extension type SharedSmartScriptFieldSemanticsTerms<R>._(_Emit<R> _emit) {
  R flagAction({required FoxyMessage action, required String flag}) => _emit(FoxyTextId.sharedSmartScriptFieldSemanticsFlagAction, [action, flag]);
}

extension type SharedSpellFieldSemanticsTerms<R>._(_Emit<R> _emit) {
  R effectAura({required FoxyMessage aura, required FoxyMessage effect}) => _emit(FoxyTextId.sharedSpellFieldSemanticsEffectAura, [aura, effect]);
  R subclassMask(FoxyMessage value) => _emit(FoxyTextId.sharedSpellFieldSemanticsSubclassMask, [value]);
}

extension type SharedSpellGroupEntityTerms<R>._(_Emit<R> _emit) {
  R subTechnology(String spellId) => _emit(FoxyTextId.sharedSpellGroupEntitySubTechnology, [spellId]);
}

extension type SharedTableDisplayNamesTerms<R>._(_Emit<R> _emit) {
  R localize(FoxyMessage baseLabel) => _emit(FoxyTextId.sharedTableDisplayNamesLocalize, [baseLabel]);
}

extension type SharedWindowButtonTerms<R>._(_Emit<R> _emit) {
  R get maximize => _emit(FoxyTextId.sharedWindowButtonMaximize);
  R get minimize => _emit(FoxyTextId.sharedWindowButtonMinimize);
  R get restore => _emit(FoxyTextId.sharedWindowButtonRestore);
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
  R get connectMessage => _emit(FoxyTextId.shellBootstrapConnectMessage);
  R get connectingToDatabase => _emit(FoxyTextId.shellBootstrapConnectingToDatabase);
  R get loadConnectionSettingsFailed => _emit(FoxyTextId.shellBootstrapLoadConnectionSettingsFailed);
  R get showNightlyNoticeMessage => _emit(FoxyTextId.shellBootstrapShowNightlyNoticeMessage);
  R get showNightlyNoticeTitle => _emit(FoxyTextId.shellBootstrapShowNightlyNoticeTitle);
  R get warning => _emit(FoxyTextId.shellBootstrapWarning);
}

extension type ShellBootstrapSimulatorFormTerms<R>._(_Emit<R> _emit) {
  R get connect => _emit(FoxyTextId.shellBootstrapSimulatorFormConnect);
  R get connectAzerothcoreMysql => _emit(FoxyTextId.shellBootstrapSimulatorFormConnectAzerothcoreMysql);
  R get enterDatabasePassword => _emit(FoxyTextId.shellBootstrapSimulatorFormEnterDatabasePassword);
  R get hidePassword => _emit(FoxyTextId.shellBootstrapSimulatorFormHidePassword);
  R get host => _emit(FoxyTextId.shellBootstrapSimulatorFormHost);
  R get password => _emit(FoxyTextId.shellBootstrapSimulatorFormPassword);
  R get port => _emit(FoxyTextId.shellBootstrapSimulatorFormPort);
  R get showPassword => _emit(FoxyTextId.shellBootstrapSimulatorFormShowPassword);
  R get username => _emit(FoxyTextId.shellBootstrapSimulatorFormUsername);
  R get welcomeToFoxy => _emit(FoxyTextId.shellBootstrapSimulatorFormWelcomeToFoxy);
  R get worldDatabase => _emit(FoxyTextId.shellBootstrapSimulatorFormWorldDatabase);
}

extension type ShellBootstrapWorkflowTerms<R>._(_Emit<R> _emit) {
  R connectionSettingsLoadFailed(FoxyMessage reason) => _emit(FoxyTextId.shellBootstrapWorkflowConnectionSettingsLoadFailed, [reason]);
}

extension type ShellDashboardTerms<R>._(_Emit<R> _emit) {
  R get dashboard => _emit(FoxyTextId.shellDashboardDashboard);
  R dashboardDataLoadFailed(FoxyMessage reason) => _emit(FoxyTextId.shellDashboardDashboardDataLoadFailed, [reason]);
}

extension type ShellDbcReminderDialogTerms<R>._(_Emit<R> _emit) {
  R get goToImport => _emit(FoxyTextId.shellDbcReminderDialogGoToImport);
  R get importLatestDbcHint => _emit(FoxyTextId.shellDbcReminderDialogImportLatestDbcHint);
  R missingDbcTablesHint(String value) => _emit(FoxyTextId.shellDbcReminderDialogMissingDbcTablesHint, [value]);
  R get remindMeLater => _emit(FoxyTextId.shellDbcReminderDialogRemindMeLater);
  R get unimportedDbcDataFound => _emit(FoxyTextId.shellDbcReminderDialogUnimportedDbcDataFound);
  R waitTable(String value) => _emit(FoxyTextId.shellDbcReminderDialogWaitTable, [value]);
}

extension type ShellDirectorySettingRowTerms<R>._(_Emit<R> _emit) {
  R get browse => _emit(FoxyTextId.shellDirectorySettingRowBrowse);
  R chooseDirectoryFailed(FoxyMessage reason) => _emit(FoxyTextId.shellDirectorySettingRowChooseDirectoryFailed, [reason]);
  R get clientDirectoryNotConfigured => _emit(FoxyTextId.shellDirectorySettingRowClientDirectoryNotConfigured);
  R get dbcDirectoryNotConfigured => _emit(FoxyTextId.shellDirectorySettingRowDbcDirectoryNotConfigured);
  R get directoryMissing => _emit(FoxyTextId.shellDirectorySettingRowDirectoryMissing);
  ShellDirectorySettingRowFieldsTerms<R> get fields => ShellDirectorySettingRowFieldsTerms._(_emit);
  R pathInputHint(String title) => _emit(FoxyTextId.shellDirectorySettingRowPathInputHint, [title]);
  R saveDirectoryFailed(FoxyMessage reason) => _emit(FoxyTextId.shellDirectorySettingRowSaveDirectoryFailed, [reason]);
}

extension type ShellDirectorySettingRowFieldsTerms<R>._(_Emit<R> _emit) {
  R get directoryPath => _emit(FoxyTextId.shellDirectorySettingRowFieldsDirectoryPath);
}

extension type ShellFeatureCardTerms<R>._(_Emit<R> _emit) {
  R get addToFavorites => _emit(FoxyTextId.shellFeatureCardAddToFavorites);
  R get pinToSidebar => _emit(FoxyTextId.shellFeatureCardPinToSidebar);
  R get removeFromFavorites => _emit(FoxyTextId.shellFeatureCardRemoveFromFavorites);
  R get unpin => _emit(FoxyTextId.shellFeatureCardUnpin);
}

extension type ShellFontFamilyPickerDialogTerms<R>._(_Emit<R> _emit) {
  R get fontName => _emit(FoxyTextId.shellFontFamilyPickerDialogFontName);
  R installed(String family) => _emit(FoxyTextId.shellFontFamilyPickerDialogInstalled, [family]);
  R get noMatchingFonts => _emit(FoxyTextId.shellFontFamilyPickerDialogNoMatchingFonts);
  R notInstalledCurrent(String current) => _emit(FoxyTextId.shellFontFamilyPickerDialogNotInstalledCurrent, [current]);
  R get preview => _emit(FoxyTextId.shellFontFamilyPickerDialogPreview);
  R get readingSystemFonts => _emit(FoxyTextId.shellFontFamilyPickerDialogReadingSystemFonts);
  R get selectInterfaceFont => _emit(FoxyTextId.shellFontFamilyPickerDialogSelectInterfaceFont);
  R get system => _emit(FoxyTextId.shellFontFamilyPickerDialogSystem);
}

extension type ShellFrequentModuleTerms<R>._(_Emit<R> _emit) {
  R get commonFunctions => _emit(FoxyTextId.shellFrequentModuleCommonFunctions);
  R get noFavorites => _emit(FoxyTextId.shellFrequentModuleNoFavorites);
}

extension type ShellIntroductionTerms<R>._(_Emit<R> _emit) {
  R get description => _emit(FoxyTextId.shellIntroductionDescription);
  R get introduction => _emit(FoxyTextId.shellIntroductionIntroduction);
}

extension type ShellMoreTerms<R>._(_Emit<R> _emit) {
  R get addToFavorites => _emit(FoxyTextId.shellMoreAddToFavorites);
  R get all => _emit(FoxyTextId.shellMoreAll);
  R get moreFeatures => _emit(FoxyTextId.shellMoreMoreFeatures);
  R get noMatchingModules => _emit(FoxyTextId.shellMoreNoMatchingModules);
  R get pinToSidebar => _emit(FoxyTextId.shellMorePinToSidebar);
  R get removeFromFavorites => _emit(FoxyTextId.shellMoreRemoveFromFavorites);
  R get searchByNameOrDescription => _emit(FoxyTextId.shellMoreSearchByNameOrDescription);
  R get unpin => _emit(FoxyTextId.shellMoreUnpin);
  R updateFavoritesFailed(FoxyMessage reason) => _emit(FoxyTextId.shellMoreUpdateFavoritesFailed, [reason]);
  R updatePinFailed(FoxyMessage reason) => _emit(FoxyTextId.shellMoreUpdatePinFailed, [reason]);
  R get world => _emit(FoxyTextId.shellMoreWorld);
}

extension type ShellQuickJumpDialogTerms<R>._(_Emit<R> _emit) {
  R get current => _emit(FoxyTextId.shellQuickJumpDialogCurrent);
  R get emptyMessage => _emit(FoxyTextId.shellQuickJumpDialogEmptyMessage);
  R get findMoreMatchingRecords => _emit(FoxyTextId.shellQuickJumpDialogFindMoreMatchingRecords);
  R footerSummary(String value) => _emit(FoxyTextId.shellQuickJumpDialogFooterSummary, [value]);
  R footerSummaryWithRecords({required String suffix, required String value, required String visibleResultCount}) => _emit(FoxyTextId.shellQuickJumpDialogFooterSummaryWithRecords, [suffix, value, visibleResultCount]);
  R get goTo => _emit(FoxyTextId.shellQuickJumpDialogGoTo);
  R get loadingMore => _emit(FoxyTextId.shellQuickJumpDialogLoadingMore);
  R get loadingMoreWithEllipsis => _emit(FoxyTextId.shellQuickJumpDialogLoadingMoreWithEllipsis);
  R get moreQuery => _emit(FoxyTextId.shellQuickJumpDialogMoreQuery);
  R get noMatchingModules => _emit(FoxyTextId.shellQuickJumpDialogNoMatchingModules);
  R get noMatchingModulesOrEntities => _emit(FoxyTextId.shellQuickJumpDialogNoMatchingModulesOrEntities);
  R noModulesEntitySearchHint(String minAsciiQueryLength) => _emit(FoxyTextId.shellQuickJumpDialogNoModulesEntitySearchHint, [minAsciiQueryLength]);
  R get searchByNameOrIdentifier => _emit(FoxyTextId.shellQuickJumpDialogSearchByNameOrIdentifier);
  R get searchPlaceholder => _emit(FoxyTextId.shellQuickJumpDialogSearchPlaceholder);
  R get searchingEntity => _emit(FoxyTextId.shellQuickJumpDialogSearchingEntity);
  R totalItem({required String suffix, required String visibleResultCount}) => _emit(FoxyTextId.shellQuickJumpDialogTotalItem, [suffix, visibleResultCount]);
}

extension type ShellScaffoldTerms<R>._(_Emit<R> _emit) {
  R get collapse => _emit(FoxyTextId.shellScaffoldCollapse);
  R get collapseSidebar => _emit(FoxyTextId.shellScaffoldCollapseSidebar);
  R get confirmLeaveDescription => _emit(FoxyTextId.shellScaffoldConfirmLeaveDescription);
  R get discardChanges => _emit(FoxyTextId.shellScaffoldDiscardChanges);
  R get expand => _emit(FoxyTextId.shellScaffoldExpand);
  R get expandSidebar => _emit(FoxyTextId.shellScaffoldExpandSidebar);
  R get quickJump => _emit(FoxyTextId.shellScaffoldQuickJump);
  R get requestExitApp => _emit(FoxyTextId.shellScaffoldRequestExitApp);
  R get stay => _emit(FoxyTextId.shellScaffoldStay);
  R get unsavedChanges => _emit(FoxyTextId.shellScaffoldUnsavedChanges);
}

extension type ShellServerDirReminderDialogTerms<R>._(_Emit<R> _emit) {
  R get configureServerDirectoryHint => _emit(FoxyTextId.shellServerDirReminderDialogConfigureServerDirectoryHint);
  R get remindMeLater => _emit(FoxyTextId.shellServerDirReminderDialogRemindMeLater);
  R get serverDbcDirectoryMissing => _emit(FoxyTextId.shellServerDirReminderDialogServerDbcDirectoryMissing);
  R get serverDirectoryMissing => _emit(FoxyTextId.shellServerDirReminderDialogServerDirectoryMissing);
}

extension type ShellSettingTerms<R>._(_Emit<R> _emit) {
  R get aiModelDescription => _emit(FoxyTextId.shellSettingAiModelDescription);
  R get anotherSyncTaskRunning => _emit(FoxyTextId.shellSettingAnotherSyncTaskRunning);
  R get appearanceSectionDescription => _emit(FoxyTextId.shellSettingAppearanceSectionDescription);
  R get autoUpdateDescription => _emit(FoxyTextId.shellSettingAutoUpdateDescription);
  R get changelogDescription => _emit(FoxyTextId.shellSettingChangelogDescription);
  R get combinedExportDescription => _emit(FoxyTextId.shellSettingCombinedExportDescription);
  R currentVersion(String version) => _emit(FoxyTextId.shellSettingCurrentVersion, [version]);
  R get dataEditing => _emit(FoxyTextId.shellSettingDataEditing);
  R get database => _emit(FoxyTextId.shellSettingDatabase);
  R get dbcExportDescription => _emit(FoxyTextId.shellSettingDbcExportDescription);
  R get dbcImportDescription => _emit(FoxyTextId.shellSettingDbcImportDescription);
  R get dbcReminderDescription => _emit(FoxyTextId.shellSettingDbcReminderDescription);
  R get disconnect => _emit(FoxyTextId.shellSettingDisconnect);
  R get disconnectButton => _emit(FoxyTextId.shellSettingDisconnectButton);
  R get disconnectDatabaseDescription => _emit(FoxyTextId.shellSettingDisconnectDatabaseDescription);
  R get disconnectDisabledTooltip => _emit(FoxyTextId.shellSettingDisconnectDisabledTooltip);
  R exitingConnectionFailed(FoxyMessage reason) => _emit(FoxyTextId.shellSettingExitingConnectionFailed, [reason]);
  R get extractGameIcons => _emit(FoxyTextId.shellSettingExtractGameIcons);
  R get extractingGameIcons => _emit(FoxyTextId.shellSettingExtractingGameIcons);
  R get feedbackDescription => _emit(FoxyTextId.shellSettingFeedbackDescription);
  R get fontFamilySectionDescription => _emit(FoxyTextId.shellSettingFontFamilySectionDescription);
  R get gameIcons => _emit(FoxyTextId.shellSettingGameIcons);
  R get iconExtractDescription => _emit(FoxyTextId.shellSettingIconExtractDescription);
  R get iconExtractDialogDescription => _emit(FoxyTextId.shellSettingIconExtractDialogDescription);
  R get importDbcFiles => _emit(FoxyTextId.shellSettingImportDbcFiles);
  R get importDialogDescription => _emit(FoxyTextId.shellSettingImportDialogDescription);
  R get importReminders => _emit(FoxyTextId.shellSettingImportReminders);
  R get individualImportsAndExports => _emit(FoxyTextId.shellSettingIndividualImportsAndExports);
  R get localeTablesDescription => _emit(FoxyTextId.shellSettingLocaleTablesDescription);
  R get lorekeeper => _emit(FoxyTextId.shellSettingLorekeeper);
  R modelServerConfigurationFailed(FoxyMessage reason) => _emit(FoxyTextId.shellSettingModelServerConfigurationFailed, [reason]);
  R get modelServerConfigurationSaved => _emit(FoxyTextId.shellSettingModelServerConfigurationSaved);
  R get mpqExportDescription => _emit(FoxyTextId.shellSettingMpqExportDescription);
  R get noDatabaseConnection => _emit(FoxyTextId.shellSettingNoDatabaseConnection);
  R get noLocaleTablesFound => _emit(FoxyTextId.shellSettingNoLocaleTablesFound);
  R get openHomepageFailed => _emit(FoxyTextId.shellSettingOpenHomepageFailed);
  R get openUpdateLogFailed => _emit(FoxyTextId.shellSettingOpenUpdateLogFailed);
  R get projectPageDescription => _emit(FoxyTextId.shellSettingProjectPageDescription);
  R get quickExport => _emit(FoxyTextId.shellSettingQuickExport);
  R saveColorSettingsFailed(FoxyMessage reason) => _emit(FoxyTextId.shellSettingSaveColorSettingsFailed, [reason]);
  R saveLocaleSettingsFailed(FoxyMessage reason) => _emit(FoxyTextId.shellSettingSaveLocaleSettingsFailed, [reason]);
  R saveReminderFailed(FoxyMessage reason) => _emit(FoxyTextId.shellSettingSaveReminderFailed, [reason]);
  R saveUpdateChannelFailed(FoxyMessage reason) => _emit(FoxyTextId.shellSettingSaveUpdateChannelFailed, [reason]);
  R saveUpdateSettingsFailed(FoxyMessage reason) => _emit(FoxyTextId.shellSettingSaveUpdateSettingsFailed, [reason]);
  R savingFontSettingsFailed(FoxyMessage reason) => _emit(FoxyTextId.shellSettingSavingFontSettingsFailed, [reason]);
  R savingThemeSettingsFailed(FoxyMessage reason) => _emit(FoxyTextId.shellSettingSavingThemeSettingsFailed, [reason]);
  R get setUpdateChannel => _emit(FoxyTextId.shellSettingSetUpdateChannel);
  R setUpdateChannelDescription(String warning) => _emit(FoxyTextId.shellSettingSetUpdateChannelDescription, [warning]);
  R get settings => _emit(FoxyTextId.shellSettingSettings);
  R get stable => _emit(FoxyTextId.shellSettingStable);
  R get startExtraction => _emit(FoxyTextId.shellSettingStartExtraction);
  R get startImport => _emit(FoxyTextId.shellSettingStartImport);
  R switchUpdateChannelConfirm(String label) => _emit(FoxyTextId.shellSettingSwitchUpdateChannelConfirm, [label]);
  R get themePresetSectionDescription => _emit(FoxyTextId.shellSettingThemePresetSectionDescription);
  R get updateChannelDescription => _emit(FoxyTextId.shellSettingUpdateChannelDescription);
  R get updates => _emit(FoxyTextId.shellSettingUpdates);
}

extension type ShellSetupStatusTerms<R>._(_Emit<R> _emit) {
  R directoryNotFound(String trimmed) => _emit(FoxyTextId.shellSetupStatusDirectoryNotFound, [trimmed]);
  R fieldRequired(FoxyMessage label) => _emit(FoxyTextId.shellSetupStatusFieldRequired, [label]);
}

extension type ShellSetupWizardDialogTerms<R>._(_Emit<R> _emit) {
  R get back => _emit(FoxyTextId.shellSetupWizardDialogBack);
  R get checkingDbcData => _emit(FoxyTextId.shellSetupWizardDialogCheckingDbcData);
  R get clientDirectory => _emit(FoxyTextId.shellSetupWizardDialogClientDirectory);
  R get configureLaterDescription => _emit(FoxyTextId.shellSetupWizardDialogConfigureLaterDescription);
  R get dbcStepDescription => _emit(FoxyTextId.shellSetupWizardDialogDbcStepDescription);
  R get extractGameIconsHint => _emit(FoxyTextId.shellSetupWizardDialogExtractGameIconsHint);
  R get extractingIcons => _emit(FoxyTextId.shellSetupWizardDialogExtractingIcons);
  R get finishSetup => _emit(FoxyTextId.shellSetupWizardDialogFinishSetup);
  R get finishSetupStepTitle => _emit(FoxyTextId.shellSetupWizardDialogFinishSetupStepTitle);
  R get firstTimeSetup => _emit(FoxyTextId.shellSetupWizardDialogFirstTimeSetup);
  R get importingDbc => _emit(FoxyTextId.shellSetupWizardDialogImportingDbc);
  R get next => _emit(FoxyTextId.shellSetupWizardDialogNext);
  R get openFoxy => _emit(FoxyTextId.shellSetupWizardDialogOpenFoxy);
  R prepareGameDataBuilder(String n) => _emit(FoxyTextId.shellSetupWizardDialogPrepareGameDataBuilder, [n]);
  R ruleStepSettings({required String stepIndex, required String title}) => _emit(FoxyTextId.shellSetupWizardDialogRuleStepSettings, [stepIndex, title]);
  R get serverDirectory => _emit(FoxyTextId.shellSetupWizardDialogServerDirectory);
  R get skip => _emit(FoxyTextId.shellSetupWizardDialogSkip);
}

extension type ShellShortcutGuideTerms<R>._(_Emit<R> _emit) {
  R get quickAction => _emit(FoxyTextId.shellShortcutGuideQuickAction);
}

extension type ShellTrendTerms<R>._(_Emit<R> _emit) {
  R get activityEmptyHint => _emit(FoxyTextId.shellTrendActivityEmptyHint);
  R get developments => _emit(FoxyTextId.shellTrendDevelopments);
  R fields(String changes) => _emit(FoxyTextId.shellTrendFields, [changes]);
  R get noActivity => _emit(FoxyTextId.shellTrendNoActivity);
}

extension type ShellUpdateDialogTerms<R>._(_Emit<R> _emit) {
  R get alreadyLatestVersion => _emit(FoxyTextId.shellUpdateDialogAlreadyLatestVersion);
  R get cancelDownload => _emit(FoxyTextId.shellUpdateDialogCancelDownload);
  R get checkForUpdates => _emit(FoxyTextId.shellUpdateDialogCheckForUpdates);
  R get checkingForUpdates => _emit(FoxyTextId.shellUpdateDialogCheckingForUpdates);
  R currentVersion(String value) => _emit(FoxyTextId.shellUpdateDialogCurrentVersion, [value]);
  R currentVersionValue({required String value, required String versionText}) => _emit(FoxyTextId.shellUpdateDialogCurrentVersionValue, [value, versionText]);
  R get downloadAndSwitch => _emit(FoxyTextId.shellUpdateDialogDownloadAndSwitch);
  R get downloadAndUpdate => _emit(FoxyTextId.shellUpdateDialogDownloadAndUpdate);
  R downloadingFoxy(String displayVersion) => _emit(FoxyTextId.shellUpdateDialogDownloadingFoxy, [displayVersion]);
  R get downloadingUpdate => _emit(FoxyTextId.shellUpdateDialogDownloadingUpdate);
  R get later => _emit(FoxyTextId.shellUpdateDialogLater);
  R newVersionFound(String displayVersion) => _emit(FoxyTextId.shellUpdateDialogNewVersionFound, [displayVersion]);
  R get notSpecifiedInThisUpdate => _emit(FoxyTextId.shellUpdateDialogNotSpecifiedInThisUpdate);
  R get rebootImmediately => _emit(FoxyTextId.shellUpdateDialogRebootImmediately);
  R get restartRequiredHint => _emit(FoxyTextId.shellUpdateDialogRestartRequiredHint);
  R get restarting => _emit(FoxyTextId.shellUpdateDialogRestarting);
  R get stable => _emit(FoxyTextId.shellUpdateDialogStable);
  R switchTo(String target) => _emit(FoxyTextId.shellUpdateDialogSwitchTo, [target]);
  R get switchToNightlyHint => _emit(FoxyTextId.shellUpdateDialogSwitchToNightlyHint);
  R get switchToStableHint => _emit(FoxyTextId.shellUpdateDialogSwitchToStableHint);
  R get upToDate => _emit(FoxyTextId.shellUpdateDialogUpToDate);
  R get updateReady => _emit(FoxyTextId.shellUpdateDialogUpdateReady);
  R updateReadyRestartHint(String displayVersion) => _emit(FoxyTextId.shellUpdateDialogUpdateReadyRestartHint, [displayVersion]);
  R updateSharedDatabaseNotice({required String notice, required String value, required String versionText}) => _emit(FoxyTextId.shellUpdateDialogUpdateSharedDatabaseNotice, [notice, value, versionText]);
}

extension type ShellVersionTerms<R>._(_Emit<R> _emit) {
  R get coreRevision => _emit(FoxyTextId.shellVersionCoreRevision);
  R get coreVersion => _emit(FoxyTextId.shellVersionCoreVersion);
  R get databaseVersion => _emit(FoxyTextId.shellVersionDatabaseVersion);
  R get softwareVersion => _emit(FoxyTextId.shellVersionSoftwareVersion);
  R get versionInformation => _emit(FoxyTextId.shellVersionVersionInformation);
}

extension type ShellWelcomeTerms<R>._(_Emit<R> _emit) {
  R get numberOfModules => _emit(FoxyTextId.shellWelcomeNumberOfModules);
  R get numberOfUses => _emit(FoxyTextId.shellWelcomeNumberOfUses);
  R get welcomeToFoxy => _emit(FoxyTextId.shellWelcomeWelcomeToFoxy);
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
  R combinedExportCompleted({required String completed, required String name, required String skipped}) => _emit(FoxyTextId.syncCombinedExportDialogCombinedExportCompleted, [completed, name, skipped]);
  R get configureDirectories => _emit(FoxyTextId.syncCombinedExportDialogConfigureDirectories);
  R copiedFiles(String copied) => _emit(FoxyTextId.syncCombinedExportDialogCopiedFiles, [copied]);
  R defaultFilename(String defaultPatchFileName) => _emit(FoxyTextId.syncCombinedExportDialogDefaultFilename, [defaultPatchFileName]);
  R get emptySelection => _emit(FoxyTextId.syncCombinedExportDialogEmptySelection);
  R get export => _emit(FoxyTextId.syncCombinedExportDialogExport);
  R get exportCancelled => _emit(FoxyTextId.syncCombinedExportDialogExportCancelled);
  R get exportComplete => _emit(FoxyTextId.syncCombinedExportDialogExportComplete);
  R get exportDbcAndMpq => _emit(FoxyTextId.syncCombinedExportDialogExportDbcAndMpq);
  R get exportingDbcAndMpq => _emit(FoxyTextId.syncCombinedExportDialogExportingDbcAndMpq);
  SyncCombinedExportDialogFieldsTerms<R> get fields => SyncCombinedExportDialogFieldsTerms._(_emit);
  R get invalidFilename => _emit(FoxyTextId.syncCombinedExportDialogInvalidFilename);
  R get noMatchingTables => _emit(FoxyTextId.syncCombinedExportDialogNoMatchingTables);
  R get noTablesToExport => _emit(FoxyTextId.syncCombinedExportDialogNoTablesToExport);
  R get oneKeyExportCancelled => _emit(FoxyTextId.syncCombinedExportDialogOneKeyExportCancelled);
  R get readingTableStatistics => _emit(FoxyTextId.syncCombinedExportDialogReadingTableStatistics);
  R get reselect => _emit(FoxyTextId.syncCombinedExportDialogReselect);
  R get selectTables => _emit(FoxyTextId.syncCombinedExportDialogSelectTables);
  R get table => _emit(FoxyTextId.syncCombinedExportDialogTable);
}

extension type SyncCombinedExportDialogFieldsTerms<R>._(_Emit<R> _emit) {
  R get mpqFilename => _emit(FoxyTextId.syncCombinedExportDialogFieldsMpqFilename);
}

extension type SyncCombinedExportWorkflowTerms<R>._(_Emit<R> _emit) {
  R exportError(FoxyMessage reason) => _emit(FoxyTextId.syncCombinedExportWorkflowExportError, [reason]);
  R prepare(FoxyMessage reason) => _emit(FoxyTextId.syncCombinedExportWorkflowPrepare, [reason]);
}

extension type SyncDbcExportDialogTerms<R>._(_Emit<R> _emit) {
  R get configureServer => _emit(FoxyTextId.syncDbcExportDialogConfigureServer);
  R copiedFiles(String copied) => _emit(FoxyTextId.syncDbcExportDialogCopiedFiles, [copied]);
  R get dbcExportCancelled => _emit(FoxyTextId.syncDbcExportDialogDbcExportCancelled);
  R get export => _emit(FoxyTextId.syncDbcExportDialogExport);
  R get exportCancelled => _emit(FoxyTextId.syncDbcExportDialogExportCancelled);
  R get exportComplete => _emit(FoxyTextId.syncDbcExportDialogExportComplete);
  R get exportDbc => _emit(FoxyTextId.syncDbcExportDialogExportDbc);
  R get exportingDbc => _emit(FoxyTextId.syncDbcExportDialogExportingDbc);
  R filesExported({required String completed, required String skipped}) => _emit(FoxyTextId.syncDbcExportDialogFilesExported, [completed, skipped]);
  R get noMatchingTables => _emit(FoxyTextId.syncDbcExportDialogNoMatchingTables);
  R get noTablesToExport => _emit(FoxyTextId.syncDbcExportDialogNoTablesToExport);
  R get readingTableStatistics => _emit(FoxyTextId.syncDbcExportDialogReadingTableStatistics);
  R get reselect => _emit(FoxyTextId.syncDbcExportDialogReselect);
  R get selectTables => _emit(FoxyTextId.syncDbcExportDialogSelectTables);
  R get table => _emit(FoxyTextId.syncDbcExportDialogTable);
}

extension type SyncDbcExportItemTerms<R>._(_Emit<R> _emit) {
  R rule(String count) => _emit(FoxyTextId.syncDbcExportItemRule, [count]);
}

extension type SyncDbcExportSelectionMixinTerms<R>._(_Emit<R> _emit) {
  R applyProgress({required String completedFiles, required String rowText, required String totalFiles}) => _emit(FoxyTextId.syncDbcExportSelectionMixinApplyProgress, [completedFiles, rowText, totalFiles]);
  R okay(String processedRows) => _emit(FoxyTextId.syncDbcExportSelectionMixinOkay, [processedRows]);
  R selectedList({required String selectableCount, required String selectedCount}) => _emit(FoxyTextId.syncDbcExportSelectionMixinSelectedList, [selectableCount, selectedCount]);
  R selectionSummaryWithMatches({required String summary, required String value, required String visibleSelected}) => _emit(FoxyTextId.syncDbcExportSelectionMixinSelectionSummaryWithMatches, [summary, value, visibleSelected]);
}

extension type SyncDbcExportWorkerTerms<R>._(_Emit<R> _emit) {
  R error(String error) => _emit(FoxyTextId.syncDbcExportWorkerError, [error]);
}

extension type SyncDbcExportWorkflowTerms<R>._(_Emit<R> _emit) {
  R exportError(FoxyMessage reason) => _emit(FoxyTextId.syncDbcExportWorkflowExportError, [reason]);
  R prepare(FoxyMessage reason) => _emit(FoxyTextId.syncDbcExportWorkflowPrepare, [reason]);
}

extension type SyncDbcImportDialogTerms<R>._(_Emit<R> _emit) {
  R get chooseServerDirectory => _emit(FoxyTextId.syncDbcImportDialogChooseServerDirectory);
  R get dbcImportCancelled => _emit(FoxyTextId.syncDbcImportDialogDbcImportCancelled);
  R get importCancelled => _emit(FoxyTextId.syncDbcImportDialogImportCancelled);
  R get importComplete => _emit(FoxyTextId.syncDbcImportDialogImportComplete);
  R importCompletedWriteFiles({required String completed, required String skipped}) => _emit(FoxyTextId.syncDbcImportDialogImportCompletedWriteFiles, [completed, skipped]);
  R get importFailed => _emit(FoxyTextId.syncDbcImportDialogImportFailed);
  R get importingDbc => _emit(FoxyTextId.syncDbcImportDialogImportingDbc);
  R get noServerDbcDirectoryConfigured => _emit(FoxyTextId.syncDbcImportDialogNoServerDbcDirectoryConfigured);
}

extension type SyncDbcImportWorkerTerms<R>._(_Emit<R> _emit) {
  R error(String error) => _emit(FoxyTextId.syncDbcImportWorkerError, [error]);
  R presentingDbc(String name) => _emit(FoxyTextId.syncDbcImportWorkerPresentingDbc, [name]);
  R processingDbc(String name) => _emit(FoxyTextId.syncDbcImportWorkerProcessingDbc, [name]);
  R runDbcImportWorker(String name) => _emit(FoxyTextId.syncDbcImportWorkerRunDbcImportWorker, [name]);
  R runDbcImportWorkerMessage(String directory) => _emit(FoxyTextId.syncDbcImportWorkerRunDbcImportWorkerMessage, [directory]);
  R verifyingDbc(String name) => _emit(FoxyTextId.syncDbcImportWorkerVerifyingDbc, [name]);
}

extension type SyncDbcImportWorkflowTerms<R>._(_Emit<R> _emit) {
  R applyProgress({required String completedFiles, required String rowText, required String totalFiles}) => _emit(FoxyTextId.syncDbcImportWorkflowApplyProgress, [completedFiles, rowText, totalFiles]);
  R checkTables(FoxyMessage reason) => _emit(FoxyTextId.syncDbcImportWorkflowCheckTables, [reason]);
  R dbcSettingsLoadFailed(FoxyMessage reason) => _emit(FoxyTextId.syncDbcImportWorkflowDbcSettingsLoadFailed, [reason]);
  R importError(FoxyMessage reason) => _emit(FoxyTextId.syncDbcImportWorkflowImportError, [reason]);
  R line({required String processedRows, required String totalRows}) => _emit(FoxyTextId.syncDbcImportWorkflowLine, [processedRows, totalRows]);
  R okay(String processedRows) => _emit(FoxyTextId.syncDbcImportWorkflowOkay, [processedRows]);
  R waitTable(String value) => _emit(FoxyTextId.syncDbcImportWorkflowWaitTable, [value]);
}

extension type SyncDbcSyncSummaryTerms<R>._(_Emit<R> _emit) {
  R dbcSyncFailureSummary({required String completed, required FoxyMessage operation, required FoxyMessage result, required String skipped}) => _emit(FoxyTextId.syncDbcSyncSummaryDbcSyncFailureSummary, [completed, operation, result, skipped]);
  R emptyTablesSkipped(String skipped) => _emit(FoxyTextId.syncDbcSyncSummaryEmptyTablesSkipped, [skipped]);
  R errorCount(String value) => _emit(FoxyTextId.syncDbcSyncSummaryErrorCount, [value]);
  R iconExtractionFailureSummary({required String extracted, required String skipped, required FoxyMessage suffix, required FoxyMessage top}) => _emit(FoxyTextId.syncDbcSyncSummaryIconExtractionFailureSummary, [extracted, skipped, suffix, top]);
  R join({required FoxyMessage first, required FoxyMessage second}) => _emit(FoxyTextId.syncDbcSyncSummaryJoin, [first, second]);
  R label({required FoxyMessage top, required FoxyMessage value}) => _emit(FoxyTextId.syncDbcSyncSummaryLabel, [top, value]);
  R mpqExportFailureSummary(String completed) => _emit(FoxyTextId.syncDbcSyncSummaryMpqExportFailureSummary, [completed]);
  R sourceError({required FoxyMessage failure, required String source}) => _emit(FoxyTextId.syncDbcSyncSummarySourceError, [failure, source]);
}

extension type SyncDbcSyncUtilTerms<R>._(_Emit<R> _emit) {
  R missingFields(String value) => _emit(FoxyTextId.syncDbcSyncUtilMissingFields, [value]);
  R startExportMessage(String n) => _emit(FoxyTextId.syncDbcSyncUtilStartExportMessage, [n]);
  R startImportMessage(String text) => _emit(FoxyTextId.syncDbcSyncUtilStartImportMessage, [text]);
  R workerExitedUnexpectedly(String text) => _emit(FoxyTextId.syncDbcSyncUtilWorkerExitedUnexpectedly, [text]);
}

extension type SyncDbcTableSelectListTerms<R>._(_Emit<R> _emit) {
  R get file => _emit(FoxyTextId.syncDbcTableSelectListFile);
  R get records => _emit(FoxyTextId.syncDbcTableSelectListRecords);
  R reportCountErrors({required FoxyMessage details, required String value}) => _emit(FoxyTextId.syncDbcTableSelectListReportCountErrors, [details, value]);
}

extension type SyncIconExtractDialogTerms<R>._(_Emit<R> _emit) {
  R get configureClient => _emit(FoxyTextId.syncIconExtractDialogConfigureClient);
  R get extractCancelled => _emit(FoxyTextId.syncIconExtractDialogExtractCancelled);
  R get extractingIcons => _emit(FoxyTextId.syncIconExtractDialogExtractingIcons);
  R get extractionComplete => _emit(FoxyTextId.syncIconExtractDialogExtractionComplete);
  R get gameIconExtractionCancelled => _emit(FoxyTextId.syncIconExtractDialogGameIconExtractionCancelled);
  R get iconExtractFailed => _emit(FoxyTextId.syncIconExtractDialogIconExtractFailed);
  R iconsExtracted({required String extracted, required String skipped}) => _emit(FoxyTextId.syncIconExtractDialogIconsExtracted, [extracted, skipped]);
  R get noClientDirectoryConfigured => _emit(FoxyTextId.syncIconExtractDialogNoClientDirectoryConfigured);
}

extension type SyncIconExtractWorkflowTerms<R>._(_Emit<R> _emit) {
  R applyProgress({required String completed, required String total}) => _emit(FoxyTextId.syncIconExtractWorkflowApplyProgress, [completed, total]);
  R clientSettingsLoadFailed(FoxyMessage reason) => _emit(FoxyTextId.syncIconExtractWorkflowClientSettingsLoadFailed, [reason]);
  R errorExtracting(FoxyMessage reason) => _emit(FoxyTextId.syncIconExtractWorkflowErrorExtracting, [reason]);
}

extension type SyncMpqExportDialogTerms<R>._(_Emit<R> _emit) {
  R get configureClient => _emit(FoxyTextId.syncMpqExportDialogConfigureClient);
  R defaultFilename(String defaultPatchFileName) => _emit(FoxyTextId.syncMpqExportDialogDefaultFilename, [defaultPatchFileName]);
  R get emptySelection => _emit(FoxyTextId.syncMpqExportDialogEmptySelection);
  R get export => _emit(FoxyTextId.syncMpqExportDialogExport);
  R get exportCancelled => _emit(FoxyTextId.syncMpqExportDialogExportCancelled);
  R get exportComplete => _emit(FoxyTextId.syncMpqExportDialogExportComplete);
  R get exportMpqPatch => _emit(FoxyTextId.syncMpqExportDialogExportMpqPatch);
  R get exportingMpqPatches => _emit(FoxyTextId.syncMpqExportDialogExportingMpqPatches);
  SyncMpqExportDialogFieldsTerms<R> get fields => SyncMpqExportDialogFieldsTerms._(_emit);
  R get invalidFilename => _emit(FoxyTextId.syncMpqExportDialogInvalidFilename);
  R get noMatchingTables => _emit(FoxyTextId.syncMpqExportDialogNoMatchingTables);
  R get noTablesToExport => _emit(FoxyTextId.syncMpqExportDialogNoTablesToExport);
  R get patchCancelled => _emit(FoxyTextId.syncMpqExportDialogPatchCancelled);
  R patchCreated({required String completed, required String name, required String skipped}) => _emit(FoxyTextId.syncMpqExportDialogPatchCreated, [completed, name, skipped]);
  R get readingTableStatistics => _emit(FoxyTextId.syncMpqExportDialogReadingTableStatistics);
  R get reselect => _emit(FoxyTextId.syncMpqExportDialogReselect);
  R get selectTables => _emit(FoxyTextId.syncMpqExportDialogSelectTables);
  R get table => _emit(FoxyTextId.syncMpqExportDialogTable);
}

extension type SyncMpqExportDialogFieldsTerms<R>._(_Emit<R> _emit) {
  R get mpqFilename => _emit(FoxyTextId.syncMpqExportDialogFieldsMpqFilename);
}

extension type SyncMpqExportWorkerTerms<R>._(_Emit<R> _emit) {
  R error(String error) => _emit(FoxyTextId.syncMpqExportWorkerError, [error]);
}

extension type SyncMpqExportWorkflowTerms<R>._(_Emit<R> _emit) {
  R exportError(FoxyMessage reason) => _emit(FoxyTextId.syncMpqExportWorkflowExportError, [reason]);
  R prepare(FoxyMessage reason) => _emit(FoxyTextId.syncMpqExportWorkflowPrepare, [reason]);
}

extension type SyncSkippedTerms<R>._(_Emit<R> _emit) {
  R emptyTables(int count) => _emit(FoxyTextId.syncSkippedEmptyTables, [count]);
  R existing(int count) => _emit(FoxyTextId.syncSkippedExisting, [count]);
  R files(int count) => _emit(FoxyTextId.syncSkippedFiles, [count]);
}

extension type TabsTerms<R>._(_Emit<R> _emit) {
  R get actionButtons => _emit(FoxyTextId.tabsActionButtons);
  R get addon => _emit(FoxyTextId.tabsAddon);
  R get areaRequirements => _emit(FoxyTextId.tabsAreaRequirements);
  R get bonusCoefficients => _emit(FoxyTextId.tabsBonusCoefficients);
  R get completionDialogue => _emit(FoxyTextId.tabsCompletionDialogue);
  R get creatureFormation => _emit(FoxyTextId.tabsCreatureFormation);
  R get creatureQuests => _emit(FoxyTextId.tabsCreatureQuests);
  R get creatureSpells => _emit(FoxyTextId.tabsCreatureSpells);
  R get creatureText => _emit(FoxyTextId.tabsCreatureText);
  R get creatures => _emit(FoxyTextId.tabsCreatures);
  R get criteria => _emit(FoxyTextId.tabsCriteria);
  R get customAttributes => _emit(FoxyTextId.tabsCustomAttributes);
  R get customSpells => _emit(FoxyTextId.tabsCustomSpells);
  R get deliveryNpc => _emit(FoxyTextId.tabsDeliveryNpc);
  R get destination => _emit(FoxyTextId.tabsDestination);
  R get endingObjects => _emit(FoxyTextId.tabsEndingObjects);
  R get equipment => _emit(FoxyTextId.tabsEquipment);
  R get eventCreatures => _emit(FoxyTextId.tabsEventCreatures);
  R get eventItems => _emit(FoxyTextId.tabsEventItems);
  R get eventObjects => _emit(FoxyTextId.tabsEventObjects);
  R get factionTemplate => _emit(FoxyTextId.tabsFactionTemplate);
  R get fetchingNpc => _emit(FoxyTextId.tabsFetchingNpc);
  R get fishingLoot => _emit(FoxyTextId.tabsFishingLoot);
  R get inn => _emit(FoxyTextId.tabsInn);
  R get itemLoot => _emit(FoxyTextId.tabsItemLoot);
  R get killLoot => _emit(FoxyTextId.tabsKillLoot);
  R get killReputation => _emit(FoxyTextId.tabsKillReputation);
  R get linkedQuests => _emit(FoxyTextId.tabsLinkedQuests);
  R get linkedSpells => _emit(FoxyTextId.tabsLinkedSpells);
  R get loginSpells => _emit(FoxyTextId.tabsLoginSpells);
  R get members => _emit(FoxyTextId.tabsMembers);
  R get millingLoot => _emit(FoxyTextId.tabsMillingLoot);
  R get models => _emit(FoxyTextId.tabsModels);
  R get movement => _emit(FoxyTextId.tabsMovement);
  R get movementOverrides => _emit(FoxyTextId.tabsMovementOverrides);
  R get objectLoot => _emit(FoxyTextId.tabsObjectLoot);
  R get objectQuests => _emit(FoxyTextId.tabsObjectQuests);
  R get objects => _emit(FoxyTextId.tabsObjects);
  R get offerEmotes => _emit(FoxyTextId.tabsOfferEmotes);
  R get options => _emit(FoxyTextId.tabsOptions);
  R get pickpocketingLoot => _emit(FoxyTextId.tabsPickpocketingLoot);
  R get prerequisites => _emit(FoxyTextId.tabsPrerequisites);
  R get procSettings => _emit(FoxyTextId.tabsProcSettings);
  R get prospectingLoot => _emit(FoxyTextId.tabsProspectingLoot);
  R get questItems => _emit(FoxyTextId.tabsQuestItems);
  R get questRelations => _emit(FoxyTextId.tabsQuestRelations);
  R get quests => _emit(FoxyTextId.tabsQuests);
  R get raceAndClassRestrictions => _emit(FoxyTextId.tabsRaceAndClassRestrictions);
  R get requirements => _emit(FoxyTextId.tabsRequirements);
  R get resistances => _emit(FoxyTextId.tabsResistances);
  R get rewardDialogue => _emit(FoxyTextId.tabsRewardDialogue);
  R get rewards => _emit(FoxyTextId.tabsRewards);
  R get seasonalQuests => _emit(FoxyTextId.tabsSeasonalQuests);
  R get skinningLoot => _emit(FoxyTextId.tabsSkinningLoot);
  R get smartaiScripts => _emit(FoxyTextId.tabsSmartaiScripts);
  R get spawnPool => _emit(FoxyTextId.tabsSpawnPool);
  R get spawns => _emit(FoxyTextId.tabsSpawns);
  R get spellLoot => _emit(FoxyTextId.tabsSpellLoot);
  R get spellRanks => _emit(FoxyTextId.tabsSpellRanks);
  R get startingItems => _emit(FoxyTextId.tabsStartingItems);
  R get startingObjects => _emit(FoxyTextId.tabsStartingObjects);
  R get startingSkills => _emit(FoxyTextId.tabsStartingSkills);
  R get subpools => _emit(FoxyTextId.tabsSubpools);
  R get taughtSkills => _emit(FoxyTextId.tabsTaughtSkills);
  R get text => _emit(FoxyTextId.tabsText);
  R get trainer => _emit(FoxyTextId.tabsTrainer);
  R get vendor => _emit(FoxyTextId.tabsVendor);
  R get waypoints => _emit(FoxyTextId.tabsWaypoints);
}
