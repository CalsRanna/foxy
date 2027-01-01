// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
part of 'foxy_message_accessors.dart';

class FoxyMessageAccessors<R> {
  static const msg = FoxyMessageAccessors<FoxyMessage>.forRenderer(FoxyMessage.create);
  final _Emit<R> _emit;
  const FoxyMessageAccessors.forRenderer(this._emit);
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
  R get after => _emit(FoxyMessageId.activityActivityLogDetailAfter);
  R get before => _emit(FoxyMessageId.activityActivityLogDetailBefore);
  R get changeUndone => _emit(FoxyMessageId.activityActivityLogDetailChangeUndone);
  R get confirmUndo => _emit(FoxyMessageId.activityActivityLogDetailConfirmUndo);
  R get copySource => _emit(FoxyMessageId.activityActivityLogDetailCopySource);
  R get deleted => _emit(FoxyMessageId.activityActivityLogDetailDeleted);
  R get discrepanciesNotAvailable => _emit(FoxyMessageId.activityActivityLogDetailDiscrepanciesNotAvailable);
  R expandLineUnchanged(String count) => _emit(FoxyMessageId.activityActivityLogDetailExpandLineUnchanged, [count]);
  R get exportSql => _emit(FoxyMessageId.activityActivityLogDetailExportSql);
  R get field => _emit(FoxyMessageId.activityActivityLogDetailField);
  R fields(String fieldCount) => _emit(FoxyMessageId.activityActivityLogDetailFields, [fieldCount]);
  R impactLog(String value) => _emit(FoxyMessageId.activityActivityLogDetailImpactLog, [value]);
  R get newRecordWithoutInitialValues => _emit(FoxyMessageId.activityActivityLogDetailNewRecordWithoutInitialValues);
  R get noChanges => _emit(FoxyMessageId.activityActivityLogDetailNoChanges);
  R get noFieldLevelDetails => _emit(FoxyMessageId.activityActivityLogDetailNoFieldLevelDetails);
  R get primaryKeyChanged => _emit(FoxyMessageId.activityActivityLogDetailPrimaryKeyChanged);
  R rollbackDescription(String label) => _emit(FoxyMessageId.activityActivityLogDetailRollbackDescription, [label]);
  R get sourceWorldBankUnknown => _emit(FoxyMessageId.activityActivityLogDetailSourceWorldBankUnknown);
  R get undo => _emit(FoxyMessageId.activityActivityLogDetailUndo);
  R get undoChange => _emit(FoxyMessageId.activityActivityLogDetailUndoChange);
  R get undoing => _emit(FoxyMessageId.activityActivityLogDetailUndoing);
  R undoingFailed(FoxyMessage reason) => _emit(FoxyMessageId.activityActivityLogDetailUndoingFailed, [reason]);
  R get untitledRecord => _emit(FoxyMessageId.activityActivityLogDetailUntitledRecord);
}

extension type ActivityActivityLogPresentationTerms<R>._(_Emit<R> _emit) {
  R daysAgo(String inDays) => _emit(FoxyMessageId.activityActivityLogPresentationDaysAgo, [inDays]);
  R get emptyString => _emit(FoxyMessageId.activityActivityLogPresentationEmptyString);
  R hoursAgo(String inHours) => _emit(FoxyMessageId.activityActivityLogPresentationHoursAgo, [inHours]);
  R get justNow => _emit(FoxyMessageId.activityActivityLogPresentationJustNow);
  R minutesAgo(String inMinutes) => _emit(FoxyMessageId.activityActivityLogPresentationMinutesAgo, [inMinutes]);
}

extension type ActivityActivitySqlExportDialogTerms<R>._(_Emit<R> _emit) {
  R get allChangesSkipped => _emit(FoxyMessageId.activityActivitySqlExportDialogAllChangesSkipped);
  R get copiedSqlToClipboard => _emit(FoxyMessageId.activityActivitySqlExportDialogCopiedSqlToClipboard);
  R get copySql => _emit(FoxyMessageId.activityActivitySqlExportDialogCopySql);
  R get excludeDbcTables => _emit(FoxyMessageId.activityActivitySqlExportDialogExcludeDbcTables);
  R get exportSql => _emit(FoxyMessageId.activityActivitySqlExportDialogExportSql);
  R exportWarnings(String value) => _emit(FoxyMessageId.activityActivitySqlExportDialogExportWarnings, [value]);
  R generateSqlFailed(FoxyMessage reason) => _emit(FoxyMessageId.activityActivitySqlExportDialogGenerateSqlFailed, [reason]);
  R get generatingSql => _emit(FoxyMessageId.activityActivitySqlExportDialogGeneratingSql);
  R get noExportableSql => _emit(FoxyMessageId.activityActivitySqlExportDialogNoExportableSql);
  R get noSqlForRecord => _emit(FoxyMessageId.activityActivitySqlExportDialogNoSqlForRecord);
  R get noWorldSqlForFilters => _emit(FoxyMessageId.activityActivitySqlExportDialogNoWorldSqlForFilters);
  R get prefixDeleteStatements => _emit(FoxyMessageId.activityActivitySqlExportDialogPrefixDeleteStatements);
  R get saveAs => _emit(FoxyMessageId.activityActivitySqlExportDialogSaveAs);
  R skippedWithStatements({required String skippedCount, required String statementCount}) => _emit(FoxyMessageId.activityActivitySqlExportDialogSkippedWithStatements, [skippedCount, statementCount]);
  R skippedWithoutStatements(String skippedCount) => _emit(FoxyMessageId.activityActivitySqlExportDialogSkippedWithoutStatements, [skippedCount]);
  R get sqlFileSaved => _emit(FoxyMessageId.activityActivitySqlExportDialogSqlFileSaved);
  R get sqlGenerationFailed => _emit(FoxyMessageId.activityActivitySqlExportDialogSqlGenerationFailed);
  R get sqlScript => _emit(FoxyMessageId.activityActivitySqlExportDialogSqlScript);
}

extension type ActivityActivitySqlExporterTerms<R>._(_Emit<R> _emit) {
  R skippedMissingRowDetails({required String id, required String name}) => _emit(FoxyMessageId.activityActivitySqlExporterSkippedMissingRowDetails, [id, name]);
  R skippedMissingSnapshot({required String keyDesc, required String table}) => _emit(FoxyMessageId.activityActivitySqlExporterSkippedMissingSnapshot, [keyDesc, table]);
}

extension type ActivityRollbackActivityLogUseCaseTerms<R>._(_Emit<R> _emit) {
  R undo(String suffix) => _emit(FoxyMessageId.activityRollbackActivityLogUseCaseUndo, [suffix]);
}

extension type AssetsTerms<R>._(_Emit<R> _emit) {
  R diagnostic(String detail) => _emit(FoxyMessageId.assetsDiagnostic, [detail]);
  R emptyData(String clientDir) => _emit(FoxyMessageId.assetsEmptyData, [clientDir]);
  R emptyFile(String path) => _emit(FoxyMessageId.assetsEmptyFile, [path]);
  R get extracting => _emit(FoxyMessageId.assetsExtracting);
  R missingData(String clientDir) => _emit(FoxyMessageId.assetsMissingData, [clientDir]);
  R noArchives(String path) => _emit(FoxyMessageId.assetsNoArchives, [path]);
  R noLocaleArchives({required String clientDir, required String folders}) => _emit(FoxyMessageId.assetsNoLocaleArchives, [clientDir, folders]);
  R get omitted => _emit(FoxyMessageId.assetsOmitted);
  R get packing => _emit(FoxyMessageId.assetsPacking);
  R scanning(String locale) => _emit(FoxyMessageId.assetsScanning, [locale]);
  R unreadableData({required String clientDir, required String error}) => _emit(FoxyMessageId.assetsUnreadableData, [clientDir, error]);
  R workerFailed(String error) => _emit(FoxyMessageId.assetsWorkerFailed, [error]);
}

extension type AssistantTerms<R>._(_Emit<R> _emit) {
  AssistantAgentTerms<R> get agent => AssistantAgentTerms._(_emit);
  AssistantAgentComposerTerms<R> get agentComposer => AssistantAgentComposerTerms._(_emit);
  AssistantAgentMessageWidgetsTerms<R> get agentMessageWidgets => AssistantAgentMessageWidgetsTerms._(_emit);
  AssistantAgentProviderDialogTerms<R> get agentProviderDialog => AssistantAgentProviderDialogTerms._(_emit);
}

extension type AssistantAgentTerms<R>._(_Emit<R> _emit) {
  R call({required String arguments, required String name}) => _emit(FoxyMessageId.assistantAgentCall, [arguments, name]);
  R get configureAiModel => _emit(FoxyMessageId.assistantAgentConfigureAiModel);
  R confirmDeleteChat(String title) => _emit(FoxyMessageId.assistantAgentConfirmDeleteChat, [title]);
  R get conversation => _emit(FoxyMessageId.assistantAgentConversation);
  R get deleteChat => _emit(FoxyMessageId.assistantAgentDeleteChat);
  R emptyStateConfigureModel(String label) => _emit(FoxyMessageId.assistantAgentEmptyStateConfigureModel, [label]);
  R get emptyStateDescription => _emit(FoxyMessageId.assistantAgentEmptyStateDescription);
  R failedToDeleteSession(FoxyMessage reason) => _emit(FoxyMessageId.assistantAgentFailedToDeleteSession, [reason]);
  R foxyRunDiagnostic(String text) => _emit(FoxyMessageId.assistantAgentFoxyRunDiagnostic, [text]);
  R get generating => _emit(FoxyMessageId.assistantAgentGenerating);
  R handleMarkdownLinkTap(String label) => _emit(FoxyMessageId.assistantAgentHandleMarkdownLinkTap, [label]);
  R get newChat => _emit(FoxyMessageId.assistantAgentNewChat);
  R get newSession => _emit(FoxyMessageId.assistantAgentNewSession);
  R get noCallResultsRecorded => _emit(FoxyMessageId.assistantAgentNoCallResultsRecorded);
  R get noPreviousChats => _emit(FoxyMessageId.assistantAgentNoPreviousChats);
  R get noReply => _emit(FoxyMessageId.assistantAgentNoReply);
  R get noReturnContent => _emit(FoxyMessageId.assistantAgentNoReturnContent);
  R openLinkFailed(String uri) => _emit(FoxyMessageId.assistantAgentOpenLinkFailed, [uri]);
  R roundNotCompleted(FoxyMessage reason) => _emit(FoxyMessageId.assistantAgentRoundNotCompleted, [reason]);
  R get scrollToBottom => _emit(FoxyMessageId.assistantAgentScrollToBottom);
  R secondFailure(String failureCount) => _emit(FoxyMessageId.assistantAgentSecondFailure, [failureCount]);
  R get thinking => _emit(FoxyMessageId.assistantAgentThinking);
  R get thinkingDone => _emit(FoxyMessageId.assistantAgentThinkingDone);
  R thinkingMin(String minutes) => _emit(FoxyMessageId.assistantAgentThinkingMin, [minutes]);
  R thinkingMinSec({required String minutes, required String remainder}) => _emit(FoxyMessageId.assistantAgentThinkingMinSec, [minutes, remainder]);
  R thinkingSeconds(String seconds) => _emit(FoxyMessageId.assistantAgentThinkingSeconds, [seconds]);
  R toolsCallNumbers({required String callCount, required String failureSummary}) => _emit(FoxyMessageId.assistantAgentToolsCallNumbers, [callCount, failureSummary]);
  R get toolsUnderImplementation => _emit(FoxyMessageId.assistantAgentToolsUnderImplementation);
  R get welcomePrompt => _emit(FoxyMessageId.assistantAgentWelcomePrompt);
}

extension type AssistantAgentComposerTerms<R>._(_Emit<R> _emit) {
  R askAboutCurrentRecord(String displayLabel) => _emit(FoxyMessageId.assistantAgentComposerAskAboutCurrentRecord, [displayLabel]);
  R get clearRecordContext => _emit(FoxyMessageId.assistantAgentComposerClearRecordContext);
  R get configureModelFirst => _emit(FoxyMessageId.assistantAgentComposerConfigureModelFirst);
  R get configureModelProvider => _emit(FoxyMessageId.assistantAgentComposerConfigureModelProvider);
  R get currentRecord => _emit(FoxyMessageId.assistantAgentComposerCurrentRecord);
  R get generatingCanContinueAsking => _emit(FoxyMessageId.assistantAgentComposerGeneratingCanContinueAsking);
  R get loadingModelConfigurationEllipsis => _emit(FoxyMessageId.assistantAgentComposerLoadingModelConfigurationEllipsis);
  R get questionExamples => _emit(FoxyMessageId.assistantAgentComposerQuestionExamples);
  R get sendEnter => _emit(FoxyMessageId.assistantAgentComposerSendEnter);
  R get sendHint => _emit(FoxyMessageId.assistantAgentComposerSendHint);
  R get stop => _emit(FoxyMessageId.assistantAgentComposerStop);
  R get stopHint => _emit(FoxyMessageId.assistantAgentComposerStopHint);
}

extension type AssistantAgentMessageWidgetsTerms<R>._(_Emit<R> _emit) {
  R get copyReplyFailed => _emit(FoxyMessageId.assistantAgentMessageWidgetsCopyReplyFailed);
  R get copyResponse => _emit(FoxyMessageId.assistantAgentMessageWidgetsCopyResponse);
}

extension type AssistantAgentProviderDialogTerms<R>._(_Emit<R> _emit) {
  AssistantAgentProviderDialogFieldsTerms<R> get fields => AssistantAgentProviderDialogFieldsTerms._(_emit);
  R get invalidBaseUrl => _emit(FoxyMessageId.assistantAgentProviderDialogInvalidBaseUrl);
  R get localServiceOptional => _emit(FoxyMessageId.assistantAgentProviderDialogLocalServiceOptional);
  R get missingRequiredFields => _emit(FoxyMessageId.assistantAgentProviderDialogMissingRequiredFields);
  R get modelExample => _emit(FoxyMessageId.assistantAgentProviderDialogModelExample);
  R get modelProvider => _emit(FoxyMessageId.assistantAgentProviderDialogModelProvider);
  R get reasoningSummary => _emit(FoxyMessageId.assistantAgentProviderDialogReasoningSummary);
  R responsesApiHint(String baseUrl) => _emit(FoxyMessageId.assistantAgentProviderDialogResponsesApiHint, [baseUrl]);
}

extension type AssistantAgentProviderDialogFieldsTerms<R>._(_Emit<R> _emit) {
  R get apiKey => _emit(FoxyMessageId.assistantAgentProviderDialogFieldsApiKey);
  R get baseUrl => _emit(FoxyMessageId.assistantAgentProviderDialogFieldsBaseUrl);
  R get modelName => _emit(FoxyMessageId.assistantAgentProviderDialogFieldsModelName);
  R get reasoningSummary => _emit(FoxyMessageId.assistantAgentProviderDialogFieldsReasoningSummary);
}

extension type CommonTerms<R>._(_Emit<R> _emit) {
  R get add => _emit(FoxyMessageId.commonAdd);
  R get basicInfo => _emit(FoxyMessageId.commonBasicInfo);
  R get cancel => _emit(FoxyMessageId.commonCancel);
  R get cancelExport => _emit(FoxyMessageId.commonCancelExport);
  R get cancelExtraction => _emit(FoxyMessageId.commonCancelExtraction);
  R get cancelImport => _emit(FoxyMessageId.commonCancelImport);
  R get canceling => _emit(FoxyMessageId.commonCanceling);
  R get clear => _emit(FoxyMessageId.commonClear);
  R get close => _emit(FoxyMessageId.commonClose);
  R get confirm => _emit(FoxyMessageId.commonConfirm);
  R get confirmCopy => _emit(FoxyMessageId.commonConfirmCopy);
  R get confirmDeletion => _emit(FoxyMessageId.commonConfirmDeletion);
  R get copied => _emit(FoxyMessageId.commonCopied);
  R get copy => _emit(FoxyMessageId.commonCopy);
  R get create => _emit(FoxyMessageId.commonCreate);
  R get delete => _emit(FoxyMessageId.commonDelete);
  R get edit => _emit(FoxyMessageId.commonEdit);
  R get error => _emit(FoxyMessageId.commonError);
  CommonFieldsTerms<R> get fields => CommonFieldsTerms._(_emit);
  R get listSeparator => _emit(FoxyMessageId.commonListSeparator);
  R get loading => _emit(FoxyMessageId.commonLoading);
  R get newRecord => _emit(FoxyMessageId.commonNewRecord);
  R get noData => _emit(FoxyMessageId.commonNoData);
  R get openSettings => _emit(FoxyMessageId.commonOpenSettings);
  CommonPaginationTerms<R> get pagination => CommonPaginationTerms._(_emit);
  R parenthesized({required String detail, required String label}) => _emit(FoxyMessageId.commonParenthesized, [detail, label]);
  R get preparing => _emit(FoxyMessageId.commonPreparing);
  R get reset => _emit(FoxyMessageId.commonReset);
  R results(int count) => _emit(FoxyMessageId.commonResults, [count]);
  R get save => _emit(FoxyMessageId.commonSave);
  R get saveFirst => _emit(FoxyMessageId.commonSaveFirst);
  R get saveSuccess => _emit(FoxyMessageId.commonSaveSuccess);
  R get saving => _emit(FoxyMessageId.commonSaving);
  R get search => _emit(FoxyMessageId.commonSearch);
  R get select => _emit(FoxyMessageId.commonSelect);
  R get selectAll => _emit(FoxyMessageId.commonSelectAll);
  R get unknown => _emit(FoxyMessageId.commonUnknown);
  R get unsaved => _emit(FoxyMessageId.commonUnsaved);
  R get update => _emit(FoxyMessageId.commonUpdate);
}

extension type CommonFieldsTerms<R>._(_Emit<R> _emit) {
  R get description => _emit(FoxyMessageId.commonFieldsDescription);
  R get entry => _emit(FoxyMessageId.commonFieldsEntry);
  R get name => _emit(FoxyMessageId.commonFieldsName);
}

extension type CommonPaginationTerms<R>._(_Emit<R> _emit) {
  R get back => _emit(FoxyMessageId.commonPaginationBack);
  R get forward => _emit(FoxyMessageId.commonPaginationForward);
  R get jump => _emit(FoxyMessageId.commonPaginationJump);
  R get next => _emit(FoxyMessageId.commonPaginationNext);
  R get page => _emit(FoxyMessageId.commonPaginationPage);
  R get previous => _emit(FoxyMessageId.commonPaginationPrevious);
}

extension type ErrorsTerms<R>._(_Emit<R> _emit) {
  R get activityConflict => _emit(FoxyMessageId.errorsActivityConflict);
  R get activityDatabase => _emit(FoxyMessageId.errorsActivityDatabase);
  R get agentAuth => _emit(FoxyMessageId.errorsAgentAuth);
  R get agentEndpoint => _emit(FoxyMessageId.errorsAgentEndpoint);
  R get agentFailed => _emit(FoxyMessageId.errorsAgentFailed);
  R get agentLimit => _emit(FoxyMessageId.errorsAgentLimit);
  R agentRequest(int statusCode) => _emit(FoxyMessageId.errorsAgentRequest, [statusCode]);
  R agentUnavailable(int statusCode) => _emit(FoxyMessageId.errorsAgentUnavailable, [statusCode]);
  R get argument => _emit(FoxyMessageId.errorsArgument);
  R get busy => _emit(FoxyMessageId.errorsBusy);
  R get columnMissing => _emit(FoxyMessageId.errorsColumnMissing);
  R get connectionLost => _emit(FoxyMessageId.errorsConnectionLost);
  R get copyUnsupported => _emit(FoxyMessageId.errorsCopyUnsupported);
  R createFailed(FoxyMessage reason) => _emit(FoxyMessageId.errorsCreateFailed, [reason]);
  R get dbcInvalid => _emit(FoxyMessageId.errorsDbcInvalid);
  R deleteFailed(FoxyMessage reason) => _emit(FoxyMessageId.errorsDeleteFailed, [reason]);
  R detail(String value) => _emit(FoxyMessageId.errorsDetail, [value]);
  R get disconnected => _emit(FoxyMessageId.errorsDisconnected);
  R dungeonConflict(int templateId) => _emit(FoxyMessageId.errorsDungeonConflict, [templateId]);
  R get duplicateKey => _emit(FoxyMessageId.errorsDuplicateKey);
  R get encoding => _emit(FoxyMessageId.errorsEncoding);
  R get file => _emit(FoxyMessageId.errorsFile);
  R get format => _emit(FoxyMessageId.errorsFormat);
  R formationConflict(int leaderGuid) => _emit(FoxyMessageId.errorsFormationConflict, [leaderGuid]);
  R get invalidKey => _emit(FoxyMessageId.errorsInvalidKey);
  R get linkMissing => _emit(FoxyMessageId.errorsLinkMissing);
  R loadFailed(FoxyMessage reason) => _emit(FoxyMessageId.errorsLoadFailed, [reason]);
  R get lockConflict => _emit(FoxyMessageId.errorsLockConflict);
  R get lockTimeout => _emit(FoxyMessageId.errorsLockTimeout);
  R get missingReference => _emit(FoxyMessageId.errorsMissingReference);
  R get noIds => _emit(FoxyMessageId.errorsNoIds);
  R get outOfRange => _emit(FoxyMessageId.errorsOutOfRange);
  R get permission => _emit(FoxyMessageId.errorsPermission);
  R get recordNotFound => _emit(FoxyMessageId.errorsRecordNotFound);
  R get referenced => _emit(FoxyMessageId.errorsReferenced);
  R refreshFailed(FoxyMessage reason) => _emit(FoxyMessageId.errorsRefreshFailed, [reason]);
  R saveFailed(FoxyMessage reason) => _emit(FoxyMessageId.errorsSaveFailed, [reason]);
  R get state => _emit(FoxyMessageId.errorsState);
  R get tableMissing => _emit(FoxyMessageId.errorsTableMissing);
  R get tooLong => _emit(FoxyMessageId.errorsTooLong);
  R get updateCanceled => _emit(FoxyMessageId.errorsUpdateCanceled);
  R get updateFile => _emit(FoxyMessageId.errorsUpdateFile);
  R get updateManifest => _emit(FoxyMessageId.errorsUpdateManifest);
  R get updateNetwork => _emit(FoxyMessageId.errorsUpdateNetwork);
  R get updateVerification => _emit(FoxyMessageId.errorsUpdateVerification);
  R get validation => _emit(FoxyMessageId.errorsValidation);
}

extension type FeedbackTerms<R>._(_Emit<R> _emit) {
  R get appLabel => _emit(FoxyMessageId.feedbackAppLabel);
  R appVersionWithChannel({required String appVersion, required String channel}) => _emit(FoxyMessageId.feedbackAppVersionWithChannel, [appVersion, channel]);
  R get cancelButton => _emit(FoxyMessageId.feedbackCancelButton);
  R get copiedToast => _emit(FoxyMessageId.feedbackCopiedToast);
  R get copyButton => _emit(FoxyMessageId.feedbackCopyButton);
  R copyFailed(String error) => _emit(FoxyMessageId.feedbackCopyFailed, [error]);
  R get databaseLabel => _emit(FoxyMessageId.feedbackDatabaseLabel);
  R get dbcTablesLabel => _emit(FoxyMessageId.feedbackDbcTablesLabel);
  R get dialogTitle => _emit(FoxyMessageId.feedbackDialogTitle);
  R get environmentHint => _emit(FoxyMessageId.feedbackEnvironmentHint);
  R get environmentLoading => _emit(FoxyMessageId.feedbackEnvironmentLoading);
  R get errorLogChecking => _emit(FoxyMessageId.feedbackErrorLogChecking);
  R get errorLogEmpty => _emit(FoxyMessageId.feedbackErrorLogEmpty);
  R errorLogIncluded(int count) => _emit(FoxyMessageId.feedbackErrorLogIncluded, [count]);
  FeedbackFieldsTerms<R> get fields => FeedbackFieldsTerms._(_emit);
  R get fillTemplateButton => _emit(FoxyMessageId.feedbackFillTemplateButton);
  R get localeTablesLabel => _emit(FoxyMessageId.feedbackLocaleTablesLabel);
  R openFailed(String button) => _emit(FoxyMessageId.feedbackOpenFailed, [button]);
  R openPageFailed(String error) => _emit(FoxyMessageId.feedbackOpenPageFailed, [error]);
  FeedbackReportTerms<R> get report => FeedbackReportTerms._(_emit);
  R get submitButton => _emit(FoxyMessageId.feedbackSubmitButton);
  R get systemLabel => _emit(FoxyMessageId.feedbackSystemLabel);
  R get titleRequired => _emit(FoxyMessageId.feedbackTitleRequired);
  R get unknownSystem => _emit(FoxyMessageId.feedbackUnknownSystem);
}

extension type FeedbackFieldsTerms<R>._(_Emit<R> _emit) {
  R get descriptionLabel => _emit(FoxyMessageId.feedbackFieldsDescriptionLabel);
  R get environmentSection => _emit(FoxyMessageId.feedbackFieldsEnvironmentSection);
  R get errorLogSection => _emit(FoxyMessageId.feedbackFieldsErrorLogSection);
  R get kindLabel => _emit(FoxyMessageId.feedbackFieldsKindLabel);
  R get serverOriginLabel => _emit(FoxyMessageId.feedbackFieldsServerOriginLabel);
  R get titleLabel => _emit(FoxyMessageId.feedbackFieldsTitleLabel);
}

extension type FeedbackReportTerms<R>._(_Emit<R> _emit) {
  R detailedDescription(String desc) => _emit(FoxyMessageId.feedbackReportDetailedDescription, [desc]);
  R get disabled => _emit(FoxyMessageId.feedbackReportDisabled);
  R get disconnected => _emit(FoxyMessageId.feedbackReportDisconnected);
  R get empty => _emit(FoxyMessageId.feedbackReportEmpty);
  R get enabled => _emit(FoxyMessageId.feedbackReportEnabled);
  R environmentSection({required String appVersion, required String channel, required String databaseLabel, required String dbcStatusLabel, required String localeLabel, required String operatingSystem, required String reportText}) => _emit(FoxyMessageId.feedbackReportEnvironmentSection, [appVersion, channel, databaseLabel, dbcStatusLabel, localeLabel, operatingSystem, reportText]);
  R errorLogMarkdown(String log) => _emit(FoxyMessageId.feedbackReportErrorLogMarkdown, [log]);
  R imported({required String imported, required String total}) => _emit(FoxyMessageId.feedbackReportImported, [imported, total]);
  R get notChecked => _emit(FoxyMessageId.feedbackReportNotChecked);
  R typeOfFeedback(String label) => _emit(FoxyMessageId.feedbackReportTypeOfFeedback, [label]);
  R get unknownVersion => _emit(FoxyMessageId.feedbackReportUnknownVersion);
}

extension type HelpTerms<R>._(_Emit<R> _emit) {
  R dependsOn(String value) => _emit(FoxyMessageId.helpDependsOn, [value]);
  R get fieldUnused => _emit(FoxyMessageId.helpFieldUnused);
  R kindOfBranchMeaning(String value) => _emit(FoxyMessageId.helpKindOfBranchMeaning, [value]);
  R get meaningDependsOnOtherFields => _emit(FoxyMessageId.helpMeaningDependsOnOtherFields);
  R get negative => _emit(FoxyMessageId.helpNegative);
  R references(String target) => _emit(FoxyMessageId.helpReferences, [target]);
  R get specialValues => _emit(FoxyMessageId.helpSpecialValues);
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
  R get askAgent => _emit(FoxyMessageId.integrityIntegrityCheckAskAgent);
  R get askTheScholar => _emit(FoxyMessageId.integrityIntegrityCheckAskTheScholar);
  R get copyReasonUnusual => _emit(FoxyMessageId.integrityIntegrityCheckCopyReasonUnusual);
  R get emptyTableText => _emit(FoxyMessageId.integrityIntegrityCheckEmptyTableText);
  R error(String errorCount) => _emit(FoxyMessageId.integrityIntegrityCheckError, [errorCount]);
  R get filterPlaceholder => _emit(FoxyMessageId.integrityIntegrityCheckFilterPlaceholder);
  R get goToFix => _emit(FoxyMessageId.integrityIntegrityCheckGoToFix);
  R get integrityCheck => _emit(FoxyMessageId.integrityIntegrityCheckIntegrityCheck);
  R get issue => _emit(FoxyMessageId.integrityIntegrityCheckIssue);
  R get issueDetails => _emit(FoxyMessageId.integrityIntegrityCheckIssueDetails);
  R get lastScan => _emit(FoxyMessageId.integrityIntegrityCheckLastScan);
  R get lastScanNoIssues => _emit(FoxyMessageId.integrityIntegrityCheckLastScanNoIssues);
  R get location => _emit(FoxyMessageId.integrityIntegrityCheckLocation);
  R get noDetailPageHint => _emit(FoxyMessageId.integrityIntegrityCheckNoDetailPageHint);
  R get noMatchingIssues => _emit(FoxyMessageId.integrityIntegrityCheckNoMatchingIssues);
  R open(FoxyMessage title) => _emit(FoxyMessageId.integrityIntegrityCheckOpen, [title]);
  R queryFailed(FoxyMessage reason) => _emit(FoxyMessageId.integrityIntegrityCheckQueryFailed, [reason]);
  R get reason => _emit(FoxyMessageId.integrityIntegrityCheckReason);
  R get reasonCopied => _emit(FoxyMessageId.integrityIntegrityCheckReasonCopied);
  R get recordKey => _emit(FoxyMessageId.integrityIntegrityCheckRecordKey);
  R get rule => _emit(FoxyMessageId.integrityIntegrityCheckRule);
  R get severity => _emit(FoxyMessageId.integrityIntegrityCheckSeverity);
  R get startScan => _emit(FoxyMessageId.integrityIntegrityCheckStartScan);
  R summaryBar({required String dBC, required String scannedRuleCount, required String scannedTableCount}) => _emit(FoxyMessageId.integrityIntegrityCheckSummaryBar, [dBC, scannedRuleCount, scannedTableCount]);
  R get table => _emit(FoxyMessageId.integrityIntegrityCheckTable);
  R tableWithName({required FoxyMessage label, required String table}) => _emit(FoxyMessageId.integrityIntegrityCheckTableWithName, [label, table]);
  R get viewDetails => _emit(FoxyMessageId.integrityIntegrityCheckViewDetails);
  R warningsCount(String warningCount) => _emit(FoxyMessageId.integrityIntegrityCheckWarningsCount, [warningCount]);
  R get zeroErrors => _emit(FoxyMessageId.integrityIntegrityCheckZeroErrors);
  R get zeroIssues => _emit(FoxyMessageId.integrityIntegrityCheckZeroIssues);
  R get zeroWarnings => _emit(FoxyMessageId.integrityIntegrityCheckZeroWarnings);
}

extension type IntegrityIntegrityCheckDialogTerms<R>._(_Emit<R> _emit) {
  R get cancelScan => _emit(FoxyMessageId.integrityIntegrityCheckDialogCancelScan);
  R get cancellingScan => _emit(FoxyMessageId.integrityIntegrityCheckDialogCancellingScan);
  R completedNoIssues({required String scannedRuleCount, required String scannedTableCount, required String skippedText}) => _emit(FoxyMessageId.integrityIntegrityCheckDialogCompletedNoIssues, [scannedRuleCount, scannedTableCount, skippedText]);
  R completedWithIssues({required String errorCount, required String scannedRuleCount, required String scannedTableCount, required String skippedText, required String warningCount}) => _emit(FoxyMessageId.integrityIntegrityCheckDialogCompletedWithIssues, [errorCount, scannedRuleCount, scannedTableCount, skippedText, warningCount]);
  R get preparingScan => _emit(FoxyMessageId.integrityIntegrityCheckDialogPreparingScan);
  R get scanCancelledMessage => _emit(FoxyMessageId.integrityIntegrityCheckDialogScanCancelledMessage);
  R get scanCancelledTitle => _emit(FoxyMessageId.integrityIntegrityCheckDialogScanCancelledTitle);
  R get scanComplete => _emit(FoxyMessageId.integrityIntegrityCheckDialogScanComplete);
  R get scanFailedTitle => _emit(FoxyMessageId.integrityIntegrityCheckDialogScanFailedTitle);
  R get scanFinishedTitle => _emit(FoxyMessageId.integrityIntegrityCheckDialogScanFinishedTitle);
  R scanProgressSummary({required String completedRules, required String errorCount, required String issuesFound, required String tablesScanned, required String totalRules, required String warningCount}) => _emit(FoxyMessageId.integrityIntegrityCheckDialogScanProgressSummary, [completedRules, errorCount, issuesFound, tablesScanned, totalRules, warningCount]);
  R scanStartedSummary(String totalRuleCount) => _emit(FoxyMessageId.integrityIntegrityCheckDialogScanStartedSummary, [totalRuleCount]);
  R scanning(String currentRuleLabel) => _emit(FoxyMessageId.integrityIntegrityCheckDialogScanning, [currentRuleLabel]);
  R get scanningTitle => _emit(FoxyMessageId.integrityIntegrityCheckDialogScanningTitle);
  R skipDbcNotImported(String currentRuleLabel) => _emit(FoxyMessageId.integrityIntegrityCheckDialogSkipDbcNotImported, [currentRuleLabel]);
  R skippedDbcSuffix(String skipped) => _emit(FoxyMessageId.integrityIntegrityCheckDialogSkippedDbcSuffix, [skipped]);
}

extension type IntegrityIntegrityCycleCheckTerms<R>._(_Emit<R> _emit) {
  R generateNestingLoops(String entry) => _emit(FoxyMessageId.integrityIntegrityCycleCheckGenerateNestingLoops, [entry]);
}

extension type IntegrityIntegrityScanRulesTerms<R>._(_Emit<R> _emit) {
  R eventCycle(String node) => _emit(FoxyMessageId.integrityIntegrityScanRulesEventCycle, [node]);
  R get events => _emit(FoxyMessageId.integrityIntegrityScanRulesEvents);
  R itemNotSyncedDbc(String dbcFile) => _emit(FoxyMessageId.integrityIntegrityScanRulesItemNotSyncedDbc, [dbcFile]);
  R lootGroupChanceExceeded({required String formatted, required String group}) => _emit(FoxyMessageId.integrityIntegrityScanRulesLootGroupChanceExceeded, [formatted, group]);
  R missingCreatureConfigTarget({required FoxyMessage label, required String sourceColumn, required String targetTable, required String value}) => _emit(FoxyMessageId.integrityIntegrityScanRulesMissingCreatureConfigTarget, [label, sourceColumn, targetTable, value]);
  R missingEntranceReference({required FoxyMessage fieldLabel, required String targetTable, required String value}) => _emit(FoxyMessageId.integrityIntegrityScanRulesMissingEntranceReference, [fieldLabel, targetTable, value]);
  R missingFormationLeaderSpawn({required FoxyMessage leader, required String value}) => _emit(FoxyMessageId.integrityIntegrityScanRulesMissingFormationLeaderSpawn, [leader, value]);
  R missingLootItem({required String targetTable, required String value}) => _emit(FoxyMessageId.integrityIntegrityScanRulesMissingLootItem, [targetTable, value]);
  R missingMovementOverrideSpawn(String value) => _emit(FoxyMessageId.integrityIntegrityScanRulesMissingMovementOverrideSpawn, [value]);
  R missingPoolReference({required FoxyMessage fieldLabel, required FoxyMessage parent, required String toLowerCase, required String value}) => _emit(FoxyMessageId.integrityIntegrityScanRulesMissingPoolReference, [fieldLabel, parent, toLowerCase, value]);
  R missingPoolTarget({required FoxyMessage fieldLabel, required String sourceColumn, required String targetTable, required String value}) => _emit(FoxyMessageId.integrityIntegrityScanRulesMissingPoolTarget, [fieldLabel, sourceColumn, targetTable, value]);
  R missingQuestRelationTarget({required FoxyMessage noun, required String targetTable, required String value}) => _emit(FoxyMessageId.integrityIntegrityScanRulesMissingQuestRelationTarget, [noun, targetTable, value]);
  R missingReferenceLootGroup({required String targetTable, required String value}) => _emit(FoxyMessageId.integrityIntegrityScanRulesMissingReferenceLootGroup, [targetTable, value]);
  R missingSmartScriptSpawn({required String abs, required FoxyMessage targetTableLabel}) => _emit(FoxyMessageId.integrityIntegrityScanRulesMissingSmartScriptSpawn, [abs, targetTableLabel]);
  R missingSpawnAddonTarget({required FoxyMessage targetTableLabel, required String value}) => _emit(FoxyMessageId.integrityIntegrityScanRulesMissingSpawnAddonTarget, [targetTableLabel, value]);
  R missingTemplate({required FoxyMessage sourceTableLabel, required String value}) => _emit(FoxyMessageId.integrityIntegrityScanRulesMissingTemplate, [sourceTableLabel, value]);
  R missingVendorItem({required String targetTable, required String value}) => _emit(FoxyMessageId.integrityIntegrityScanRulesMissingVendorItem, [targetTable, value]);
  R missingVendorItemList(String abs) => _emit(FoxyMessageId.integrityIntegrityScanRulesMissingVendorItemList, [abs]);
  R missingWaypointNode({required String targetTable, required String value}) => _emit(FoxyMessageId.integrityIntegrityScanRulesMissingWaypointNode, [targetTable, value]);
  R missingWorldDbcReference({required FoxyMessage fieldLabel, required String targetFile, required String value}) => _emit(FoxyMessageId.integrityIntegrityScanRulesMissingWorldDbcReference, [fieldLabel, targetFile, value]);
  R poolCycle(String node) => _emit(FoxyMessageId.integrityIntegrityScanRulesPoolCycle, [node]);
}

extension type IntegrityScanTerms<R>._(_Emit<R> _emit) {
  R get leader => _emit(FoxyMessageId.integrityScanLeader);
  R get member => _emit(FoxyMessageId.integrityScanMember);
  R skipped(int count) => _emit(FoxyMessageId.integrityScanSkipped, [count]);
}

extension type IntegrityWhereUsedSheetTerms<R>._(_Emit<R> _emit) {
  R get checkingAssociationTableStructure => _emit(FoxyMessageId.integrityWhereUsedSheetCheckingAssociationTableStructure);
  R get collapseAll => _emit(FoxyMessageId.integrityWhereUsedSheetCollapseAll);
  R get expandAll => _emit(FoxyMessageId.integrityWhereUsedSheetExpandAll);
  R fieldWithBranch({required FoxyMessage branch, required FoxyMessage field}) => _emit(FoxyMessageId.integrityWhereUsedSheetFieldWithBranch, [branch, field]);
  R get noReferences => _emit(FoxyMessageId.integrityWhereUsedSheetNoReferences);
  R previewTruncated({required String totalCount, required String value, required String valueOther}) => _emit(FoxyMessageId.integrityWhereUsedSheetPreviewTruncated, [totalCount, value, valueOther]);
  R previous({required String totalCount, required String value}) => _emit(FoxyMessageId.integrityWhereUsedSheetPrevious, [totalCount, value]);
  R get query => _emit(FoxyMessageId.integrityWhereUsedSheetQuery);
  R get queryAnomaly => _emit(FoxyMessageId.integrityWhereUsedSheetQueryAnomaly);
  R queryFailed(FoxyMessage message) => _emit(FoxyMessageId.integrityWhereUsedSheetQueryFailed, [message]);
  R get queryIncomplete => _emit(FoxyMessageId.integrityWhereUsedSheetQueryIncomplete);
  R get queryingReferences => _emit(FoxyMessageId.integrityWhereUsedSheetQueryingReferences);
  R get references => _emit(FoxyMessageId.integrityWhereUsedSheetReferences);
  R rule(String totalCount) => _emit(FoxyMessageId.integrityWhereUsedSheetRule, [totalCount]);
  R safeToModify(String scannedTableCount) => _emit(FoxyMessageId.integrityWhereUsedSheetSafeToModify, [scannedTableCount]);
  R scannedTable({required String completedTables, required String currentTableLabel, required String totalTables}) => _emit(FoxyMessageId.integrityWhereUsedSheetScannedTable, [completedTables, currentTableLabel, totalTables]);
  R skippedDbcNotice({required String labels, required String suffix, required String value}) => _emit(FoxyMessageId.integrityWhereUsedSheetSkippedDbcNotice, [labels, suffix, value]);
  R summary({required String hitTableCount, required String totalHitCount}) => _emit(FoxyMessageId.integrityWhereUsedSheetSummary, [hitTableCount, totalHitCount]);
  R summaryWithFailures({required String failedTableCount, required String hitTableCount, required String totalHitCount}) => _emit(FoxyMessageId.integrityWhereUsedSheetSummaryWithFailures, [failedTableCount, hitTableCount, totalHitCount]);
  R get wait => _emit(FoxyMessageId.integrityWhereUsedSheetWait);
}

extension type LanguageTerms<R>._(_Emit<R> _emit) {
  R get description => _emit(FoxyMessageId.languageDescription);
  R failed(FoxyMessage reason) => _emit(FoxyMessageId.languageFailed, [reason]);
  R get officialEn => _emit(FoxyMessageId.languageOfficialEn);
  R get officialZh => _emit(FoxyMessageId.languageOfficialZh);
  R get system => _emit(FoxyMessageId.languageSystem);
  R get title => _emit(FoxyMessageId.languageTitle);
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
  R get conditionsAndTiming => _emit(FoxyMessageId.modulesAchievementConditionsAndTiming);
  ModulesAchievementFieldsTerms<R> get fields => ModulesAchievementFieldsTerms._(_emit);
  ModulesAchievementTitlesTerms<R> get titles => ModulesAchievementTitlesTerms._(_emit);
}

extension type ModulesAchievementColumnsTerms<R>._(_Emit<R> _emit) {
  R get awards => _emit(FoxyMessageId.modulesAchievementColumnsAwards);
  R get count => _emit(FoxyMessageId.modulesAchievementColumnsCount);
  R get sort => _emit(FoxyMessageId.modulesAchievementColumnsSort);
  R get targetResources => _emit(FoxyMessageId.modulesAchievementColumnsTargetResources);
  R get title => _emit(FoxyMessageId.modulesAchievementColumnsTitle);
  R get type => _emit(FoxyMessageId.modulesAchievementColumnsType);
}

extension type ModulesAchievementFieldsTerms<R>._(_Emit<R> _emit) {
  R get achievementFlags => _emit(FoxyMessageId.modulesAchievementFieldsAchievementFlags);
  R get achievementId => _emit(FoxyMessageId.modulesAchievementFieldsAchievementId);
  R get assetId => _emit(FoxyMessageId.modulesAchievementFieldsAssetId);
  R get body => _emit(FoxyMessageId.modulesAchievementFieldsBody);
  R get category => _emit(FoxyMessageId.modulesAchievementFieldsCategory);
  R get descriptionLangFlags => _emit(FoxyMessageId.modulesAchievementFieldsDescriptionLangFlags);
  R get descriptionLangZhCN => _emit(FoxyMessageId.modulesAchievementFieldsDescriptionLangZhCN);
  R get faction => _emit(FoxyMessageId.modulesAchievementFieldsFaction);
  R get failAsset => _emit(FoxyMessageId.modulesAchievementFieldsFailAsset);
  R get failEvent => _emit(FoxyMessageId.modulesAchievementFieldsFailEvent);
  R get flags => _emit(FoxyMessageId.modulesAchievementFieldsFlags);
  R get iconID => _emit(FoxyMessageId.modulesAchievementFieldsIconID);
  R get id => _emit(FoxyMessageId.modulesAchievementFieldsId);
  R get instanceID => _emit(FoxyMessageId.modulesAchievementFieldsInstanceID);
  R get itemId => _emit(FoxyMessageId.modulesAchievementFieldsItemId);
  R get mailTemplateId => _emit(FoxyMessageId.modulesAchievementFieldsMailTemplateId);
  R get minimumcriteria => _emit(FoxyMessageId.modulesAchievementFieldsMinimumcriteria);
  R get points => _emit(FoxyMessageId.modulesAchievementFieldsPoints);
  R get quantity => _emit(FoxyMessageId.modulesAchievementFieldsQuantity);
  R get rewardEntry => _emit(FoxyMessageId.modulesAchievementFieldsRewardEntry);
  R get rewardLangZhCN => _emit(FoxyMessageId.modulesAchievementFieldsRewardLangZhCN);
  R get sender => _emit(FoxyMessageId.modulesAchievementFieldsSender);
  R get sharescriteria => _emit(FoxyMessageId.modulesAchievementFieldsSharescriteria);
  R get startAsset => _emit(FoxyMessageId.modulesAchievementFieldsStartAsset);
  R get startEvent => _emit(FoxyMessageId.modulesAchievementFieldsStartEvent);
  R get subject => _emit(FoxyMessageId.modulesAchievementFieldsSubject);
  R get supercedes => _emit(FoxyMessageId.modulesAchievementFieldsSupercedes);
  R get timerAssetId => _emit(FoxyMessageId.modulesAchievementFieldsTimerAssetId);
  R get timerStartEvent => _emit(FoxyMessageId.modulesAchievementFieldsTimerStartEvent);
  R get timerTime => _emit(FoxyMessageId.modulesAchievementFieldsTimerTime);
  R get titleA => _emit(FoxyMessageId.modulesAchievementFieldsTitleA);
  R get titleH => _emit(FoxyMessageId.modulesAchievementFieldsTitleH);
  R get titleLangZhCN => _emit(FoxyMessageId.modulesAchievementFieldsTitleLangZhCN);
  R get type => _emit(FoxyMessageId.modulesAchievementFieldsType);
  R get uiOrder => _emit(FoxyMessageId.modulesAchievementFieldsUiOrder);
}

extension type ModulesAchievementTitlesTerms<R>._(_Emit<R> _emit) {
  R get addReachingConditions => _emit(FoxyMessageId.modulesAchievementTitlesAddReachingConditions);
  R get criterionDescriptionTranslations => _emit(FoxyMessageId.modulesAchievementTitlesCriterionDescriptionTranslations);
  R get editCondition => _emit(FoxyMessageId.modulesAchievementTitlesEditCondition);
  R get localisedText => _emit(FoxyMessageId.modulesAchievementTitlesLocalisedText);
  R get localizeDescription => _emit(FoxyMessageId.modulesAchievementTitlesLocalizeDescription);
  R get localizingTitles => _emit(FoxyMessageId.modulesAchievementTitlesLocalizingTitles);
  R get other => _emit(FoxyMessageId.modulesAchievementTitlesOther);
  R get rewardMail => _emit(FoxyMessageId.modulesAchievementTitlesRewardMail);
  R get rewardTextTranslations => _emit(FoxyMessageId.modulesAchievementTitlesRewardTextTranslations);
  R get titleAndItemRewards => _emit(FoxyMessageId.modulesAchievementTitlesTitleAndItemRewards);
}

extension type ModulesAreaTableTerms<R>._(_Emit<R> _emit) {
  ModulesAreaTableColumnsTerms<R> get columns => ModulesAreaTableColumnsTerms._(_emit);
  ModulesAreaTableFieldsTerms<R> get fields => ModulesAreaTableFieldsTerms._(_emit);
  R rQuoteFallingTemplate(String reference) => _emit(FoxyMessageId.modulesAreaTableRQuoteFallingTemplate, [reference]);
  ModulesAreaTableTitlesTerms<R> get titles => ModulesAreaTableTitlesTerms._(_emit);
}

extension type ModulesAreaTableColumnsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(FoxyMessageId.modulesAreaTableColumnsChance);
  R get continental => _emit(FoxyMessageId.modulesAreaTableColumnsContinental);
  R get exploreLevel => _emit(FoxyMessageId.modulesAreaTableColumnsExploreLevel);
  R get groupId => _emit(FoxyMessageId.modulesAreaTableColumnsGroupId);
  R get itemLineMarking => _emit(FoxyMessageId.modulesAreaTableColumnsItemLineMarking);
  R get lowestAltitude => _emit(FoxyMessageId.modulesAreaTableColumnsLowestAltitude);
  R get numberRange => _emit(FoxyMessageId.modulesAreaTableColumnsNumberRange);
  R get referenceTemplates => _emit(FoxyMessageId.modulesAreaTableColumnsReferenceTemplates);
  R get regionalMusic => _emit(FoxyMessageId.modulesAreaTableColumnsRegionalMusic);
}

extension type ModulesAreaTableFieldsTerms<R>._(_Emit<R> _emit) {
  R get ambienceID => _emit(FoxyMessageId.modulesAreaTableFieldsAmbienceID);
  R get ambientmultiplier => _emit(FoxyMessageId.modulesAreaTableFieldsAmbientmultiplier);
  R get areaBit => _emit(FoxyMessageId.modulesAreaTableFieldsAreaBit);
  R get areaNamelangFlags => _emit(FoxyMessageId.modulesAreaTableFieldsAreaNamelangFlags);
  R get continentID => _emit(FoxyMessageId.modulesAreaTableFieldsContinentID);
  R get explorationLevel => _emit(FoxyMessageId.modulesAreaTableFieldsExplorationLevel);
  R get factionGroupMask => _emit(FoxyMessageId.modulesAreaTableFieldsFactionGroupMask);
  R get flags => _emit(FoxyMessageId.modulesAreaTableFieldsFlags);
  R get id => _emit(FoxyMessageId.modulesAreaTableFieldsId);
  R get introSound => _emit(FoxyMessageId.modulesAreaTableFieldsIntroSound);
  R get lightID => _emit(FoxyMessageId.modulesAreaTableFieldsLightID);
  R get liquidTypeID0 => _emit(FoxyMessageId.modulesAreaTableFieldsLiquidTypeID0);
  R get liquidTypeID1 => _emit(FoxyMessageId.modulesAreaTableFieldsLiquidTypeID1);
  R get liquidTypeID2 => _emit(FoxyMessageId.modulesAreaTableFieldsLiquidTypeID2);
  R get liquidTypeID3 => _emit(FoxyMessageId.modulesAreaTableFieldsLiquidTypeID3);
  R get minElevation => _emit(FoxyMessageId.modulesAreaTableFieldsMinElevation);
  R get name => _emit(FoxyMessageId.modulesAreaTableFieldsName);
  R get parentAreaID => _emit(FoxyMessageId.modulesAreaTableFieldsParentAreaID);
  R get soundProviderPref => _emit(FoxyMessageId.modulesAreaTableFieldsSoundProviderPref);
  R get soundProviderPrefUnderwater => _emit(FoxyMessageId.modulesAreaTableFieldsSoundProviderPrefUnderwater);
  R get zoneMusic => _emit(FoxyMessageId.modulesAreaTableFieldsZoneMusic);
}

extension type ModulesAreaTableTitlesTerms<R>._(_Emit<R> _emit) {
  R get areaNameTranslations => _emit(FoxyMessageId.modulesAreaTableTitlesAreaNameTranslations);
  R get environmentAndSound => _emit(FoxyMessageId.modulesAreaTableTitlesEnvironmentAndSound);
  R get liquidType => _emit(FoxyMessageId.modulesAreaTableTitlesLiquidType);
}

extension type ModulesAreaTriggerTerms<R>._(_Emit<R> _emit) {
  ModulesAreaTriggerColumnsTerms<R> get columns => ModulesAreaTriggerColumnsTerms._(_emit);
  ModulesAreaTriggerFieldsTerms<R> get fields => ModulesAreaTriggerFieldsTerms._(_emit);
  ModulesAreaTriggerTitlesTerms<R> get titles => ModulesAreaTriggerTitlesTerms._(_emit);
}

extension type ModulesAreaTriggerColumnsTerms<R>._(_Emit<R> _emit) {
  R get map => _emit(FoxyMessageId.modulesAreaTriggerColumnsMap);
  R get radius => _emit(FoxyMessageId.modulesAreaTriggerColumnsRadius);
  R get xCoordinates => _emit(FoxyMessageId.modulesAreaTriggerColumnsXCoordinates);
  R get yCoordinates => _emit(FoxyMessageId.modulesAreaTriggerColumnsYCoordinates);
  R get zCoordinates => _emit(FoxyMessageId.modulesAreaTriggerColumnsZCoordinates);
}

extension type ModulesAreaTriggerFieldsTerms<R>._(_Emit<R> _emit) {
  R get entry => _emit(FoxyMessageId.modulesAreaTriggerFieldsEntry);
  R get faction => _emit(FoxyMessageId.modulesAreaTriggerFieldsFaction);
  R get height => _emit(FoxyMessageId.modulesAreaTriggerFieldsHeight);
  R get id => _emit(FoxyMessageId.modulesAreaTriggerFieldsId);
  R get length => _emit(FoxyMessageId.modulesAreaTriggerFieldsLength);
  R get map => _emit(FoxyMessageId.modulesAreaTriggerFieldsMap);
  R get name => _emit(FoxyMessageId.modulesAreaTriggerFieldsName);
  R get orientation => _emit(FoxyMessageId.modulesAreaTriggerFieldsOrientation);
  R get quest => _emit(FoxyMessageId.modulesAreaTriggerFieldsQuest);
  R get radius => _emit(FoxyMessageId.modulesAreaTriggerFieldsRadius);
  R get targetMap => _emit(FoxyMessageId.modulesAreaTriggerFieldsTargetMap);
  R get targetOrientation => _emit(FoxyMessageId.modulesAreaTriggerFieldsTargetOrientation);
  R get targetPositionX => _emit(FoxyMessageId.modulesAreaTriggerFieldsTargetPositionX);
  R get targetPositionY => _emit(FoxyMessageId.modulesAreaTriggerFieldsTargetPositionY);
  R get targetPositionZ => _emit(FoxyMessageId.modulesAreaTriggerFieldsTargetPositionZ);
  R get width => _emit(FoxyMessageId.modulesAreaTriggerFieldsWidth);
  R get x => _emit(FoxyMessageId.modulesAreaTriggerFieldsX);
  R get y => _emit(FoxyMessageId.modulesAreaTriggerFieldsY);
  R get z => _emit(FoxyMessageId.modulesAreaTriggerFieldsZ);
}

extension type ModulesAreaTriggerTitlesTerms<R>._(_Emit<R> _emit) {
  R get targetCoordinates => _emit(FoxyMessageId.modulesAreaTriggerTitlesTargetCoordinates);
  R get triggerRange => _emit(FoxyMessageId.modulesAreaTriggerTitlesTriggerRange);
}

extension type ModulesBroadcastTextTerms<R>._(_Emit<R> _emit) {
  ModulesBroadcastTextColumnsTerms<R> get columns => ModulesBroadcastTextColumnsTerms._(_emit);
  ModulesBroadcastTextFieldsTerms<R> get fields => ModulesBroadcastTextFieldsTerms._(_emit);
  ModulesBroadcastTextTitlesTerms<R> get titles => ModulesBroadcastTextTitlesTerms._(_emit);
}

extension type ModulesBroadcastTextColumnsTerms<R>._(_Emit<R> _emit) {
  R get femaleText => _emit(FoxyMessageId.modulesBroadcastTextColumnsFemaleText);
  R get language => _emit(FoxyMessageId.modulesBroadcastTextColumnsLanguage);
  R get maleText => _emit(FoxyMessageId.modulesBroadcastTextColumnsMaleText);
}

extension type ModulesBroadcastTextFieldsTerms<R>._(_Emit<R> _emit) {
  R get delay1 => _emit(FoxyMessageId.modulesBroadcastTextFieldsDelay1);
  R get delay2 => _emit(FoxyMessageId.modulesBroadcastTextFieldsDelay2);
  R get delay3 => _emit(FoxyMessageId.modulesBroadcastTextFieldsDelay3);
  R get emote1 => _emit(FoxyMessageId.modulesBroadcastTextFieldsEmote1);
  R get emote2 => _emit(FoxyMessageId.modulesBroadcastTextFieldsEmote2);
  R get emote3 => _emit(FoxyMessageId.modulesBroadcastTextFieldsEmote3);
  R get emotesId => _emit(FoxyMessageId.modulesBroadcastTextFieldsEmotesId);
  R get femaleText => _emit(FoxyMessageId.modulesBroadcastTextFieldsFemaleText);
  R get flags => _emit(FoxyMessageId.modulesBroadcastTextFieldsFlags);
  R get id => _emit(FoxyMessageId.modulesBroadcastTextFieldsId);
  R get languageId => _emit(FoxyMessageId.modulesBroadcastTextFieldsLanguageId);
  R get maleText => _emit(FoxyMessageId.modulesBroadcastTextFieldsMaleText);
  R get soundEntriesId => _emit(FoxyMessageId.modulesBroadcastTextFieldsSoundEntriesId);
  R get verifiedBuild => _emit(FoxyMessageId.modulesBroadcastTextFieldsVerifiedBuild);
}

extension type ModulesBroadcastTextTitlesTerms<R>._(_Emit<R> _emit) {
  R get emoticonConfiguration => _emit(FoxyMessageId.modulesBroadcastTextTitlesEmoticonConfiguration);
  R get text => _emit(FoxyMessageId.modulesBroadcastTextTitlesText);
}

extension type ModulesConditionTerms<R>._(_Emit<R> _emit) {
  ModulesConditionColumnsTerms<R> get columns => ModulesConditionColumnsTerms._(_emit);
  R get creature => _emit(FoxyMessageId.modulesConditionCreature);
  ModulesConditionFieldsTerms<R> get fields => ModulesConditionFieldsTerms._(_emit);
  R get firstTarget => _emit(FoxyMessageId.modulesConditionFirstTarget);
  R get secondTarget => _emit(FoxyMessageId.modulesConditionSecondTarget);
  R get thirdTarget => _emit(FoxyMessageId.modulesConditionThirdTarget);
  ModulesConditionTitlesTerms<R> get titles => ModulesConditionTitlesTerms._(_emit);
}

extension type ModulesConditionColumnsTerms<R>._(_Emit<R> _emit) {
  R get annotations => _emit(FoxyMessageId.modulesConditionColumnsAnnotations);
  R get condition => _emit(FoxyMessageId.modulesConditionColumnsCondition);
  R get conditionValue => _emit(FoxyMessageId.modulesConditionColumnsConditionValue);
  R get sourceEntry => _emit(FoxyMessageId.modulesConditionColumnsSourceEntry);
  R get sourceType => _emit(FoxyMessageId.modulesConditionColumnsSourceType);
}

extension type ModulesConditionFieldsTerms<R>._(_Emit<R> _emit) {
  R get comment => _emit(FoxyMessageId.modulesConditionFieldsComment);
  R get conditionMode => _emit(FoxyMessageId.modulesConditionFieldsConditionMode);
  R get conditionReferenceId => _emit(FoxyMessageId.modulesConditionFieldsConditionReferenceId);
  R get conditionSourceTypeSmartEvent => _emit(FoxyMessageId.modulesConditionFieldsConditionSourceTypeSmartEvent);
  R get conditionTarget => _emit(FoxyMessageId.modulesConditionFieldsConditionTarget);
  R get conditionType => _emit(FoxyMessageId.modulesConditionFieldsConditionType);
  R get creatureId => _emit(FoxyMessageId.modulesConditionFieldsCreatureId);
  R get defaultSourceGroup => _emit(FoxyMessageId.modulesConditionFieldsDefaultSourceGroup);
  R get defaultSourceId => _emit(FoxyMessageId.modulesConditionFieldsDefaultSourceId);
  R get dialogueMenuId => _emit(FoxyMessageId.modulesConditionFieldsDialogueMenuId);
  R get effectMask => _emit(FoxyMessageId.modulesConditionFieldsEffectMask);
  R get errorTextId => _emit(FoxyMessageId.modulesConditionFieldsErrorTextId);
  R get errorType => _emit(FoxyMessageId.modulesConditionFieldsErrorType);
  R get gameObject => _emit(FoxyMessageId.modulesConditionFieldsGameObject);
  R get generateGuid => _emit(FoxyMessageId.modulesConditionFieldsGenerateGuid);
  R get itemId => _emit(FoxyMessageId.modulesConditionFieldsItemId);
  R get itemOrReference => _emit(FoxyMessageId.modulesConditionFieldsItemOrReference);
  R get logicalGrouping => _emit(FoxyMessageId.modulesConditionFieldsLogicalGrouping);
  R get lootTemplates => _emit(FoxyMessageId.modulesConditionFieldsLootTemplates);
  R get negativeCondition => _emit(FoxyMessageId.modulesConditionFieldsNegativeCondition);
  R get npcTextId => _emit(FoxyMessageId.modulesConditionFieldsNpcTextId);
  R get optionId => _emit(FoxyMessageId.modulesConditionFieldsOptionId);
  R get questId => _emit(FoxyMessageId.modulesConditionFieldsQuestId);
  R get scriptName => _emit(FoxyMessageId.modulesConditionFieldsScriptName);
  R get smartAiGuid => _emit(FoxyMessageId.modulesConditionFieldsSmartAiGuid);
  R get sourceEntry => _emit(FoxyMessageId.modulesConditionFieldsSourceEntry);
  R get sourceGroup => _emit(FoxyMessageId.modulesConditionFieldsSourceGroup);
  R get sourceId => _emit(FoxyMessageId.modulesConditionFieldsSourceId);
  R get sourceMode => _emit(FoxyMessageId.modulesConditionFieldsSourceMode);
  R get sourceReferenceId => _emit(FoxyMessageId.modulesConditionFieldsSourceReferenceId);
  R get sourceType => _emit(FoxyMessageId.modulesConditionFieldsSourceType);
  R get spellId => _emit(FoxyMessageId.modulesConditionFieldsSpellId);
  R get value => _emit(FoxyMessageId.modulesConditionFieldsValue);
  R get vendorCreatureId => _emit(FoxyMessageId.modulesConditionFieldsVendorCreatureId);
}

extension type ModulesConditionTitlesTerms<R>._(_Emit<R> _emit) {
  R get conditionalInformation => _emit(FoxyMessageId.modulesConditionTitlesConditionalInformation);
  R get errorsAndScripts => _emit(FoxyMessageId.modulesConditionTitlesErrorsAndScripts);
}

extension type ModulesCreatureTerms<R>._(_Emit<R> _emit) {
  ModulesCreatureColumnsTerms<R> get columns => ModulesCreatureColumnsTerms._(_emit);
  R get disabledTabTooltips => _emit(FoxyMessageId.modulesCreatureDisabledTabTooltips);
  R get dismissingFormations => _emit(FoxyMessageId.modulesCreatureDismissingFormations);
  R get exampleOverwrite => _emit(FoxyMessageId.modulesCreatureExampleOverwrite);
  R failed({required String action, required FoxyMessage reason}) => _emit(FoxyMessageId.modulesCreatureFailed, [action, reason]);
  ModulesCreatureFieldsTerms<R> get fields => ModulesCreatureFieldsTerms._(_emit);
  R get reload => _emit(FoxyMessageId.modulesCreatureReload);
  R removeDescription(String leaderGuid) => _emit(FoxyMessageId.modulesCreatureRemoveDescription, [leaderGuid]);
  R removeFromFormationDescription(String memberGuid) => _emit(FoxyMessageId.modulesCreatureRemoveFromFormationDescription, [memberGuid]);
  R get removeMember => _emit(FoxyMessageId.modulesCreatureRemoveMember);
  R get respawnAndMovement => _emit(FoxyMessageId.modulesCreatureRespawnAndMovement);
  R succeeded(String action) => _emit(FoxyMessageId.modulesCreatureSucceeded, [action]);
  R template(String id) => _emit(FoxyMessageId.modulesCreatureTemplate, [id]);
  ModulesCreatureTitlesTerms<R> get titles => ModulesCreatureTitlesTerms._(_emit);
}

extension type ModulesCreatureColumnsTerms<R>._(_Emit<R> _emit) {
  R get angle => _emit(FoxyMessageId.modulesCreatureColumnsAngle);
  R get area => _emit(FoxyMessageId.modulesCreatureColumnsArea);
  R get coordinatesXYZ => _emit(FoxyMessageId.modulesCreatureColumnsCoordinatesXYZ);
  R get firstTurnPoint => _emit(FoxyMessageId.modulesCreatureColumnsFirstTurnPoint);
  R get followDistance => _emit(FoxyMessageId.modulesCreatureColumnsFollowDistance);
  R get lineUp => _emit(FoxyMessageId.modulesCreatureColumnsLineUp);
  R get map => _emit(FoxyMessageId.modulesCreatureColumnsMap);
  R get refreshTimeSecs => _emit(FoxyMessageId.modulesCreatureColumnsRefreshTimeSecs);
  R get secondTurnPoint => _emit(FoxyMessageId.modulesCreatureColumnsSecondTurnPoint);
  R get subregion => _emit(FoxyMessageId.modulesCreatureColumnsSubregion);
  R get templateName => _emit(FoxyMessageId.modulesCreatureColumnsTemplateName);
}

extension type ModulesCreatureFieldsTerms<R>._(_Emit<R> _emit) {
  R get angle => _emit(FoxyMessageId.modulesCreatureFieldsAngle);
  R get areaId => _emit(FoxyMessageId.modulesCreatureFieldsAreaId);
  R get auras => _emit(FoxyMessageId.modulesCreatureFieldsAuras);
  R get bytes1 => _emit(FoxyMessageId.modulesCreatureFieldsBytes1);
  R get bytes2 => _emit(FoxyMessageId.modulesCreatureFieldsBytes2);
  R get chase => _emit(FoxyMessageId.modulesCreatureFieldsChase);
  R get createObject => _emit(FoxyMessageId.modulesCreatureFieldsCreateObject);
  R get curHealth => _emit(FoxyMessageId.modulesCreatureFieldsCurHealth);
  R get curMana => _emit(FoxyMessageId.modulesCreatureFieldsCurMana);
  R get currentWaypoint => _emit(FoxyMessageId.modulesCreatureFieldsCurrentWaypoint);
  R get dist => _emit(FoxyMessageId.modulesCreatureFieldsDist);
  R get dynamicFlags => _emit(FoxyMessageId.modulesCreatureFieldsDynamicFlags);
  R get emote => _emit(FoxyMessageId.modulesCreatureFieldsEmote);
  R get equipmentId => _emit(FoxyMessageId.modulesCreatureFieldsEquipmentId);
  R get flight => _emit(FoxyMessageId.modulesCreatureFieldsFlight);
  R get ground => _emit(FoxyMessageId.modulesCreatureFieldsGround);
  R get groupAI => _emit(FoxyMessageId.modulesCreatureFieldsGroupAI);
  R get guid => _emit(FoxyMessageId.modulesCreatureFieldsGuid);
  R get id => _emit(FoxyMessageId.modulesCreatureFieldsId);
  R get interactionPauseTimer => _emit(FoxyMessageId.modulesCreatureFieldsInteractionPauseTimer);
  R get leaderGuid => _emit(FoxyMessageId.modulesCreatureFieldsLeaderGuid);
  R get mapId => _emit(FoxyMessageId.modulesCreatureFieldsMapId);
  R get memberGuid => _emit(FoxyMessageId.modulesCreatureFieldsMemberGuid);
  R get mount => _emit(FoxyMessageId.modulesCreatureFieldsMount);
  R get movementType => _emit(FoxyMessageId.modulesCreatureFieldsMovementType);
  R get npcFlag => _emit(FoxyMessageId.modulesCreatureFieldsNpcFlag);
  R get orientation => _emit(FoxyMessageId.modulesCreatureFieldsOrientation);
  R get pathId => _emit(FoxyMessageId.modulesCreatureFieldsPathId);
  R get phaseMask => _emit(FoxyMessageId.modulesCreatureFieldsPhaseMask);
  R get point1 => _emit(FoxyMessageId.modulesCreatureFieldsPoint1);
  R get point2 => _emit(FoxyMessageId.modulesCreatureFieldsPoint2);
  R get positionX => _emit(FoxyMessageId.modulesCreatureFieldsPositionX);
  R get positionY => _emit(FoxyMessageId.modulesCreatureFieldsPositionY);
  R get positionZ => _emit(FoxyMessageId.modulesCreatureFieldsPositionZ);
  R get random => _emit(FoxyMessageId.modulesCreatureFieldsRandom);
  R get rooted => _emit(FoxyMessageId.modulesCreatureFieldsRooted);
  R get scriptName => _emit(FoxyMessageId.modulesCreatureFieldsScriptName);
  R get spawnComment => _emit(FoxyMessageId.modulesCreatureFieldsSpawnComment);
  R get spawnMask => _emit(FoxyMessageId.modulesCreatureFieldsSpawnMask);
  R get spawnTimeSecs => _emit(FoxyMessageId.modulesCreatureFieldsSpawnTimeSecs);
  R get swim => _emit(FoxyMessageId.modulesCreatureFieldsSwim);
  R get unitFlags => _emit(FoxyMessageId.modulesCreatureFieldsUnitFlags);
  R get visibilityDistanceType => _emit(FoxyMessageId.modulesCreatureFieldsVisibilityDistanceType);
  R get wanderDistance => _emit(FoxyMessageId.modulesCreatureFieldsWanderDistance);
  R get zoneId => _emit(FoxyMessageId.modulesCreatureFieldsZoneId);
}

extension type ModulesCreatureTitlesTerms<R>._(_Emit<R> _emit) {
  R get addCreatureFormation => _emit(FoxyMessageId.modulesCreatureTitlesAddCreatureFormation);
  R get addCreatureSpawn => _emit(FoxyMessageId.modulesCreatureTitlesAddCreatureSpawn);
  R get editCreatureFormation => _emit(FoxyMessageId.modulesCreatureTitlesEditCreatureFormation);
  R get editCreatureSpawn => _emit(FoxyMessageId.modulesCreatureTitlesEditCreatureSpawn);
  R get exampleOverwrite => _emit(FoxyMessageId.modulesCreatureTitlesExampleOverwrite);
  R get overwriteData => _emit(FoxyMessageId.modulesCreatureTitlesOverwriteData);
  R get respawnAndMovement => _emit(FoxyMessageId.modulesCreatureTitlesRespawnAndMovement);
}

extension type ModulesCreatureTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesCreatureTemplateColumnsTerms<R> get columns => ModulesCreatureTemplateColumnsTerms._(_emit);
  R get disabledTabTooltipLoot => _emit(FoxyMessageId.modulesCreatureTemplateDisabledTabTooltipLoot);
  R get disabledTabTooltipPickpocketLoot => _emit(FoxyMessageId.modulesCreatureTemplateDisabledTabTooltipPickpocketLoot);
  R get disabledTabTooltipSkinningLoot => _emit(FoxyMessageId.modulesCreatureTemplateDisabledTabTooltipSkinningLoot);
  R get disabledTabTooltips => _emit(FoxyMessageId.modulesCreatureTemplateDisabledTabTooltips);
  ModulesCreatureTemplateFieldsTerms<R> get fields => ModulesCreatureTemplateFieldsTerms._(_emit);
  R get no => _emit(FoxyMessageId.modulesCreatureTemplateNo);
  R quoteDropTemplate(String reference) => _emit(FoxyMessageId.modulesCreatureTemplateQuoteDropTemplate, [reference]);
  R get textAndPresentation => _emit(FoxyMessageId.modulesCreatureTemplateTextAndPresentation);
  ModulesCreatureTemplateTitlesTerms<R> get titles => ModulesCreatureTemplateTitlesTerms._(_emit);
  R unknown(String school) => _emit(FoxyMessageId.modulesCreatureTemplateUnknown, [school]);
  R get unlimited => _emit(FoxyMessageId.modulesCreatureTemplateUnlimited);
  R get yes => _emit(FoxyMessageId.modulesCreatureTemplateYes);
}

extension type ModulesCreatureTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get build => _emit(FoxyMessageId.modulesCreatureTemplateColumnsBuild);
  R get chance => _emit(FoxyMessageId.modulesCreatureTemplateColumnsChance);
  R get chatType => _emit(FoxyMessageId.modulesCreatureTemplateColumnsChatType);
  R get comment => _emit(FoxyMessageId.modulesCreatureTemplateColumnsComment);
  R get count => _emit(FoxyMessageId.modulesCreatureTemplateColumnsCount);
  R get extendedCostId => _emit(FoxyMessageId.modulesCreatureTemplateColumnsExtendedCostId);
  R get group => _emit(FoxyMessageId.modulesCreatureTemplateColumnsGroup);
  R get groupId => _emit(FoxyMessageId.modulesCreatureTemplateColumnsGroupId);
  R get inventoryCeiling => _emit(FoxyMessageId.modulesCreatureTemplateColumnsInventoryCeiling);
  R get itemId => _emit(FoxyMessageId.modulesCreatureTemplateColumnsItemId);
  R get itemName => _emit(FoxyMessageId.modulesCreatureTemplateColumnsItemName);
  R get itemOrList => _emit(FoxyMessageId.modulesCreatureTemplateColumnsItemOrList);
  R get labelIndex => _emit(FoxyMessageId.modulesCreatureTemplateColumnsLabelIndex);
  R get lineText => _emit(FoxyMessageId.modulesCreatureTemplateColumnsLineText);
  R get longRangeWeapons => _emit(FoxyMessageId.modulesCreatureTemplateColumnsLongRangeWeapons);
  R get magicName => _emit(FoxyMessageId.modulesCreatureTemplateColumnsMagicName);
  R get masterWeapon => _emit(FoxyMessageId.modulesCreatureTemplateColumnsMasterWeapon);
  R get maxLevel => _emit(FoxyMessageId.modulesCreatureTemplateColumnsMaxLevel);
  R get minLevel => _emit(FoxyMessageId.modulesCreatureTemplateColumnsMinLevel);
  R get modelName => _emit(FoxyMessageId.modulesCreatureTemplateColumnsModelName);
  R get quest => _emit(FoxyMessageId.modulesCreatureTemplateColumnsQuest);
  R get resistance => _emit(FoxyMessageId.modulesCreatureTemplateColumnsResistance);
  R get scale => _emit(FoxyMessageId.modulesCreatureTemplateColumnsScale);
  R get school => _emit(FoxyMessageId.modulesCreatureTemplateColumnsSchool);
  R get secondHandWeapons => _emit(FoxyMessageId.modulesCreatureTemplateColumnsSecondHandWeapons);
  R get showId => _emit(FoxyMessageId.modulesCreatureTemplateColumnsShowId);
  R get sortingCommodities => _emit(FoxyMessageId.modulesCreatureTemplateColumnsSortingCommodities);
  R get title => _emit(FoxyMessageId.modulesCreatureTemplateColumnsTitle);
  R get value => _emit(FoxyMessageId.modulesCreatureTemplateColumnsValue);
  R get weight => _emit(FoxyMessageId.modulesCreatureTemplateColumnsWeight);
}

extension type ModulesCreatureTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get addonCreatureId => _emit(FoxyMessageId.modulesCreatureTemplateFieldsAddonCreatureId);
  R get aiName => _emit(FoxyMessageId.modulesCreatureTemplateFieldsAiName);
  R get armorModifier => _emit(FoxyMessageId.modulesCreatureTemplateFieldsArmorModifier);
  R get auras => _emit(FoxyMessageId.modulesCreatureTemplateFieldsAuras);
  R get baseAttackTime => _emit(FoxyMessageId.modulesCreatureTemplateFieldsBaseAttackTime);
  R get baseVariance => _emit(FoxyMessageId.modulesCreatureTemplateFieldsBaseVariance);
  R get broadcastTextId => _emit(FoxyMessageId.modulesCreatureTemplateFieldsBroadcastTextId);
  R get bytes1 => _emit(FoxyMessageId.modulesCreatureTemplateFieldsBytes1);
  R get bytes2 => _emit(FoxyMessageId.modulesCreatureTemplateFieldsBytes2);
  R get chance => _emit(FoxyMessageId.modulesCreatureTemplateFieldsChance);
  R get chase => _emit(FoxyMessageId.modulesCreatureTemplateFieldsChase);
  R get clientBuild => _emit(FoxyMessageId.modulesCreatureTemplateFieldsClientBuild);
  R get comment => _emit(FoxyMessageId.modulesCreatureTemplateFieldsComment);
  R get creatureDisplayID => _emit(FoxyMessageId.modulesCreatureTemplateFieldsCreatureDisplayID);
  R get creatureEntry => _emit(FoxyMessageId.modulesCreatureTemplateFieldsCreatureEntry);
  R get creatureId => _emit(FoxyMessageId.modulesCreatureTemplateFieldsCreatureId);
  R get creatureImmunitiesId => _emit(FoxyMessageId.modulesCreatureTemplateFieldsCreatureImmunitiesId);
  R get creatureType => _emit(FoxyMessageId.modulesCreatureTemplateFieldsCreatureType);
  R get damageModifier => _emit(FoxyMessageId.modulesCreatureTemplateFieldsDamageModifier);
  R get damageSchool => _emit(FoxyMessageId.modulesCreatureTemplateFieldsDamageSchool);
  R get detectionRange => _emit(FoxyMessageId.modulesCreatureTemplateFieldsDetectionRange);
  R get difficultyEntry1 => _emit(FoxyMessageId.modulesCreatureTemplateFieldsDifficultyEntry1);
  R get difficultyEntry2 => _emit(FoxyMessageId.modulesCreatureTemplateFieldsDifficultyEntry2);
  R get difficultyEntry3 => _emit(FoxyMessageId.modulesCreatureTemplateFieldsDifficultyEntry3);
  R get displayScale => _emit(FoxyMessageId.modulesCreatureTemplateFieldsDisplayScale);
  R get duration => _emit(FoxyMessageId.modulesCreatureTemplateFieldsDuration);
  R get dynamicFlags => _emit(FoxyMessageId.modulesCreatureTemplateFieldsDynamicFlags);
  R get emote => _emit(FoxyMessageId.modulesCreatureTemplateFieldsEmote);
  R get entry => _emit(FoxyMessageId.modulesCreatureTemplateFieldsEntry);
  R get exp => _emit(FoxyMessageId.modulesCreatureTemplateFieldsExp);
  R get experienceModifier => _emit(FoxyMessageId.modulesCreatureTemplateFieldsExperienceModifier);
  R get extendedCost => _emit(FoxyMessageId.modulesCreatureTemplateFieldsExtendedCost);
  R get faction => _emit(FoxyMessageId.modulesCreatureTemplateFieldsFaction);
  R get family => _emit(FoxyMessageId.modulesCreatureTemplateFieldsFamily);
  R get flagsExtra => _emit(FoxyMessageId.modulesCreatureTemplateFieldsFlagsExtra);
  R get flight => _emit(FoxyMessageId.modulesCreatureTemplateFieldsFlight);
  R get gossipMenuId => _emit(FoxyMessageId.modulesCreatureTemplateFieldsGossipMenuId);
  R get ground => _emit(FoxyMessageId.modulesCreatureTemplateFieldsGround);
  R get groupId => _emit(FoxyMessageId.modulesCreatureTemplateFieldsGroupId);
  R get healthModifier => _emit(FoxyMessageId.modulesCreatureTemplateFieldsHealthModifier);
  R get hoverHeight => _emit(FoxyMessageId.modulesCreatureTemplateFieldsHoverHeight);
  R get iconName => _emit(FoxyMessageId.modulesCreatureTemplateFieldsIconName);
  R get id => _emit(FoxyMessageId.modulesCreatureTemplateFieldsId);
  R get idx => _emit(FoxyMessageId.modulesCreatureTemplateFieldsIdx);
  R get incrtime => _emit(FoxyMessageId.modulesCreatureTemplateFieldsIncrtime);
  R get interactionPauseTimer => _emit(FoxyMessageId.modulesCreatureTemplateFieldsInteractionPauseTimer);
  R get isTeamAward1 => _emit(FoxyMessageId.modulesCreatureTemplateFieldsIsTeamAward1);
  R get isTeamAward2 => _emit(FoxyMessageId.modulesCreatureTemplateFieldsIsTeamAward2);
  R get item => _emit(FoxyMessageId.modulesCreatureTemplateFieldsItem);
  R get itemID1 => _emit(FoxyMessageId.modulesCreatureTemplateFieldsItemID1);
  R get itemID2 => _emit(FoxyMessageId.modulesCreatureTemplateFieldsItemID2);
  R get itemID3 => _emit(FoxyMessageId.modulesCreatureTemplateFieldsItemID3);
  R get itemId => _emit(FoxyMessageId.modulesCreatureTemplateFieldsItemId);
  R get killCredit1 => _emit(FoxyMessageId.modulesCreatureTemplateFieldsKillCredit1);
  R get killCredit2 => _emit(FoxyMessageId.modulesCreatureTemplateFieldsKillCredit2);
  R get labelIndex => _emit(FoxyMessageId.modulesCreatureTemplateFieldsLabelIndex);
  R get language => _emit(FoxyMessageId.modulesCreatureTemplateFieldsLanguage);
  R get lootId => _emit(FoxyMessageId.modulesCreatureTemplateFieldsLootId);
  R get lootItemId => _emit(FoxyMessageId.modulesCreatureTemplateFieldsLootItemId);
  R get lootMode => _emit(FoxyMessageId.modulesCreatureTemplateFieldsLootMode);
  R get manaModifier => _emit(FoxyMessageId.modulesCreatureTemplateFieldsManaModifier);
  R get maxCount => _emit(FoxyMessageId.modulesCreatureTemplateFieldsMaxCount);
  R get maxGold => _emit(FoxyMessageId.modulesCreatureTemplateFieldsMaxGold);
  R get maxLevel => _emit(FoxyMessageId.modulesCreatureTemplateFieldsMaxLevel);
  R get maxStanding1 => _emit(FoxyMessageId.modulesCreatureTemplateFieldsMaxStanding1);
  R get maxStanding2 => _emit(FoxyMessageId.modulesCreatureTemplateFieldsMaxStanding2);
  R get maxStock => _emit(FoxyMessageId.modulesCreatureTemplateFieldsMaxStock);
  R get minCount => _emit(FoxyMessageId.modulesCreatureTemplateFieldsMinCount);
  R get minGold => _emit(FoxyMessageId.modulesCreatureTemplateFieldsMinGold);
  R get minLevel => _emit(FoxyMessageId.modulesCreatureTemplateFieldsMinLevel);
  R get mount => _emit(FoxyMessageId.modulesCreatureTemplateFieldsMount);
  R get movementId => _emit(FoxyMessageId.modulesCreatureTemplateFieldsMovementId);
  R get movementType => _emit(FoxyMessageId.modulesCreatureTemplateFieldsMovementType);
  R get name => _emit(FoxyMessageId.modulesCreatureTemplateFieldsName);
  R get npcFlag => _emit(FoxyMessageId.modulesCreatureTemplateFieldsNpcFlag);
  R get pathId => _emit(FoxyMessageId.modulesCreatureTemplateFieldsPathId);
  R get petSpellDataId => _emit(FoxyMessageId.modulesCreatureTemplateFieldsPetSpellDataId);
  R get pickpocketLoot => _emit(FoxyMessageId.modulesCreatureTemplateFieldsPickpocketLoot);
  R get probability => _emit(FoxyMessageId.modulesCreatureTemplateFieldsProbability);
  R get questRequired => _emit(FoxyMessageId.modulesCreatureTemplateFieldsQuestRequired);
  R get racialLeader => _emit(FoxyMessageId.modulesCreatureTemplateFieldsRacialLeader);
  R get random => _emit(FoxyMessageId.modulesCreatureTemplateFieldsRandom);
  R get rangeAttackTime => _emit(FoxyMessageId.modulesCreatureTemplateFieldsRangeAttackTime);
  R get rangeVariance => _emit(FoxyMessageId.modulesCreatureTemplateFieldsRangeVariance);
  R get rank => _emit(FoxyMessageId.modulesCreatureTemplateFieldsRank);
  R get reference => _emit(FoxyMessageId.modulesCreatureTemplateFieldsReference);
  R get referencedCreatureEntry => _emit(FoxyMessageId.modulesCreatureTemplateFieldsReferencedCreatureEntry);
  R get regenHealth => _emit(FoxyMessageId.modulesCreatureTemplateFieldsRegenHealth);
  R get resistance => _emit(FoxyMessageId.modulesCreatureTemplateFieldsResistance);
  R get rewOnKillRepFaction1 => _emit(FoxyMessageId.modulesCreatureTemplateFieldsRewOnKillRepFaction1);
  R get rewOnKillRepFaction2 => _emit(FoxyMessageId.modulesCreatureTemplateFieldsRewOnKillRepFaction2);
  R get rewOnKillRepValue1 => _emit(FoxyMessageId.modulesCreatureTemplateFieldsRewOnKillRepValue1);
  R get rewOnKillRepValue2 => _emit(FoxyMessageId.modulesCreatureTemplateFieldsRewOnKillRepValue2);
  R get rooted => _emit(FoxyMessageId.modulesCreatureTemplateFieldsRooted);
  R get school => _emit(FoxyMessageId.modulesCreatureTemplateFieldsSchool);
  R get scriptName => _emit(FoxyMessageId.modulesCreatureTemplateFieldsScriptName);
  R get skinLoot => _emit(FoxyMessageId.modulesCreatureTemplateFieldsSkinLoot);
  R get slot => _emit(FoxyMessageId.modulesCreatureTemplateFieldsSlot);
  R get sound => _emit(FoxyMessageId.modulesCreatureTemplateFieldsSound);
  R get speedFlight => _emit(FoxyMessageId.modulesCreatureTemplateFieldsSpeedFlight);
  R get speedRun => _emit(FoxyMessageId.modulesCreatureTemplateFieldsSpeedRun);
  R get speedSwim => _emit(FoxyMessageId.modulesCreatureTemplateFieldsSpeedSwim);
  R get speedWalk => _emit(FoxyMessageId.modulesCreatureTemplateFieldsSpeedWalk);
  R get spell => _emit(FoxyMessageId.modulesCreatureTemplateFieldsSpell);
  R get subName => _emit(FoxyMessageId.modulesCreatureTemplateFieldsSubName);
  R get swim => _emit(FoxyMessageId.modulesCreatureTemplateFieldsSwim);
  R get teamDependent => _emit(FoxyMessageId.modulesCreatureTemplateFieldsTeamDependent);
  R get templateEntry => _emit(FoxyMessageId.modulesCreatureTemplateFieldsTemplateEntry);
  R get text => _emit(FoxyMessageId.modulesCreatureTemplateFieldsText);
  R get textGroupId => _emit(FoxyMessageId.modulesCreatureTemplateFieldsTextGroupId);
  R get textProbability => _emit(FoxyMessageId.modulesCreatureTemplateFieldsTextProbability);
  R get textRange => _emit(FoxyMessageId.modulesCreatureTemplateFieldsTextRange);
  R get trainerId => _emit(FoxyMessageId.modulesCreatureTemplateFieldsTrainerId);
  R get type => _emit(FoxyMessageId.modulesCreatureTemplateFieldsType);
  R get typeFlags => _emit(FoxyMessageId.modulesCreatureTemplateFieldsTypeFlags);
  R get unitClass => _emit(FoxyMessageId.modulesCreatureTemplateFieldsUnitClass);
  R get unitFlags => _emit(FoxyMessageId.modulesCreatureTemplateFieldsUnitFlags);
  R get unitFlags2 => _emit(FoxyMessageId.modulesCreatureTemplateFieldsUnitFlags2);
  R get vehicleId => _emit(FoxyMessageId.modulesCreatureTemplateFieldsVehicleId);
  R get vendorItemOrList => _emit(FoxyMessageId.modulesCreatureTemplateFieldsVendorItemOrList);
  R get verifiedBuild => _emit(FoxyMessageId.modulesCreatureTemplateFieldsVerifiedBuild);
  R get visibilityDistanceType => _emit(FoxyMessageId.modulesCreatureTemplateFieldsVisibilityDistanceType);
}

extension type ModulesCreatureTemplateTitlesTerms<R>._(_Emit<R> _emit) {
  R get addCreatureSpell => _emit(FoxyMessageId.modulesCreatureTemplateTitlesAddCreatureSpell);
  R get addCreatureText => _emit(FoxyMessageId.modulesCreatureTemplateTitlesAddCreatureText);
  R get addDrop => _emit(FoxyMessageId.modulesCreatureTemplateTitlesAddDrop);
  R get addResistance => _emit(FoxyMessageId.modulesCreatureTemplateTitlesAddResistance);
  R get combatProperties => _emit(FoxyMessageId.modulesCreatureTemplateTitlesCombatProperties);
  R get defaultTrainerBinding => _emit(FoxyMessageId.modulesCreatureTemplateTitlesDefaultTrainerBinding);
  R get difficultyAndScripts => _emit(FoxyMessageId.modulesCreatureTemplateTitlesDifficultyAndScripts);
  R get drop => _emit(FoxyMessageId.modulesCreatureTemplateTitlesDrop);
  R get editCommodities => _emit(FoxyMessageId.modulesCreatureTemplateTitlesEditCommodities);
  R get editCreatureSpell => _emit(FoxyMessageId.modulesCreatureTemplateTitlesEditCreatureSpell);
  R get editCreatureText => _emit(FoxyMessageId.modulesCreatureTemplateTitlesEditCreatureText);
  R get editDeviceTemplate => _emit(FoxyMessageId.modulesCreatureTemplateTitlesEditDeviceTemplate);
  R get editFall => _emit(FoxyMessageId.modulesCreatureTemplateTitlesEditFall);
  R get editResistance => _emit(FoxyMessageId.modulesCreatureTemplateTitlesEditResistance);
  R get editSkinModel => _emit(FoxyMessageId.modulesCreatureTemplateTitlesEditSkinModel);
  R get editTaskItems => _emit(FoxyMessageId.modulesCreatureTemplateTitlesEditTaskItems);
  R get flagsAndImmunities => _emit(FoxyMessageId.modulesCreatureTemplateTitlesFlagsAndImmunities);
  R get killReputation => _emit(FoxyMessageId.modulesCreatureTemplateTitlesKillReputation);
  R get moveProperties => _emit(FoxyMessageId.modulesCreatureTemplateTitlesMoveProperties);
  R get movement => _emit(FoxyMessageId.modulesCreatureTemplateTitlesMovement);
  R get newAppearanceModel => _emit(FoxyMessageId.modulesCreatureTemplateTitlesNewAppearanceModel);
  R get newCommodities => _emit(FoxyMessageId.modulesCreatureTemplateTitlesNewCommodities);
  R get newDeviceTemplate => _emit(FoxyMessageId.modulesCreatureTemplateTitlesNewDeviceTemplate);
  R get newTaskItems => _emit(FoxyMessageId.modulesCreatureTemplateTitlesNewTaskItems);
  R get overwriteData => _emit(FoxyMessageId.modulesCreatureTemplateTitlesOverwriteData);
  R get serviceendExtraMarker => _emit(FoxyMessageId.modulesCreatureTemplateTitlesServiceendExtraMarker);
  R get typeAndFaction => _emit(FoxyMessageId.modulesCreatureTemplateTitlesTypeAndFaction);
}

extension type ModulesCreatureTextTerms<R>._(_Emit<R> _emit) {
  ModulesCreatureTextColumnsTerms<R> get columns => ModulesCreatureTextColumnsTerms._(_emit);
  ModulesCreatureTextFieldsTerms<R> get fields => ModulesCreatureTextFieldsTerms._(_emit);
  ModulesCreatureTextTitlesTerms<R> get titles => ModulesCreatureTextTitlesTerms._(_emit);
}

extension type ModulesCreatureTextColumnsTerms<R>._(_Emit<R> _emit) {
  R get biologicalId => _emit(FoxyMessageId.modulesCreatureTextColumnsBiologicalId);
  R get biologicalName => _emit(FoxyMessageId.modulesCreatureTextColumnsBiologicalName);
  R get chatType => _emit(FoxyMessageId.modulesCreatureTextColumnsChatType);
  R get comment => _emit(FoxyMessageId.modulesCreatureTextColumnsComment);
  R get groupId => _emit(FoxyMessageId.modulesCreatureTextColumnsGroupId);
  R get lineText => _emit(FoxyMessageId.modulesCreatureTextColumnsLineText);
}

extension type ModulesCreatureTextFieldsTerms<R>._(_Emit<R> _emit) {
  R get broadcastTextId => _emit(FoxyMessageId.modulesCreatureTextFieldsBroadcastTextId);
  R get comment => _emit(FoxyMessageId.modulesCreatureTextFieldsComment);
  R get creatureId => _emit(FoxyMessageId.modulesCreatureTextFieldsCreatureId);
  R get duration => _emit(FoxyMessageId.modulesCreatureTextFieldsDuration);
  R get emote => _emit(FoxyMessageId.modulesCreatureTextFieldsEmote);
  R get groupId => _emit(FoxyMessageId.modulesCreatureTextFieldsGroupId);
  R get id => _emit(FoxyMessageId.modulesCreatureTextFieldsId);
  R get language => _emit(FoxyMessageId.modulesCreatureTextFieldsLanguage);
  R get probability => _emit(FoxyMessageId.modulesCreatureTextFieldsProbability);
  R get sound => _emit(FoxyMessageId.modulesCreatureTextFieldsSound);
  R get text => _emit(FoxyMessageId.modulesCreatureTextFieldsText);
  R get textRange => _emit(FoxyMessageId.modulesCreatureTextFieldsTextRange);
  R get type => _emit(FoxyMessageId.modulesCreatureTextFieldsType);
}

extension type ModulesCreatureTextTitlesTerms<R>._(_Emit<R> _emit) {
  R get textAndPresentation => _emit(FoxyMessageId.modulesCreatureTextTitlesTextAndPresentation);
}

extension type ModulesCurrencyTypeTerms<R>._(_Emit<R> _emit) {
  ModulesCurrencyTypeColumnsTerms<R> get columns => ModulesCurrencyTypeColumnsTerms._(_emit);
  ModulesCurrencyTypeFieldsTerms<R> get fields => ModulesCurrencyTypeFieldsTerms._(_emit);
}

extension type ModulesCurrencyTypeColumnsTerms<R>._(_Emit<R> _emit) {
  R get bitIndex => _emit(FoxyMessageId.modulesCurrencyTypeColumnsBitIndex);
  R get category => _emit(FoxyMessageId.modulesCurrencyTypeColumnsCategory);
}

extension type ModulesCurrencyTypeFieldsTerms<R>._(_Emit<R> _emit) {
  R get bitIndex => _emit(FoxyMessageId.modulesCurrencyTypeFieldsBitIndex);
  R get categoryID => _emit(FoxyMessageId.modulesCurrencyTypeFieldsCategoryID);
  R get id => _emit(FoxyMessageId.modulesCurrencyTypeFieldsId);
  R get itemID => _emit(FoxyMessageId.modulesCurrencyTypeFieldsItemID);
}

extension type ModulesDbcFactionTerms<R>._(_Emit<R> _emit) {
  ModulesDbcFactionColumnsTerms<R> get columns => ModulesDbcFactionColumnsTerms._(_emit);
  ModulesDbcFactionFieldsTerms<R> get fields => ModulesDbcFactionFieldsTerms._(_emit);
  ModulesDbcFactionTitlesTerms<R> get titles => ModulesDbcFactionTitlesTerms._(_emit);
}

extension type ModulesDbcFactionColumnsTerms<R>._(_Emit<R> _emit) {
  R get flags => _emit(FoxyMessageId.modulesDbcFactionColumnsFlags);
  R get friendshipGroup => _emit(FoxyMessageId.modulesDbcFactionColumnsFriendshipGroup);
  R get group => _emit(FoxyMessageId.modulesDbcFactionColumnsGroup);
  R get groupName => _emit(FoxyMessageId.modulesDbcFactionColumnsGroupName);
  R get hostileGroup => _emit(FoxyMessageId.modulesDbcFactionColumnsHostileGroup);
  R get templateNumbering => _emit(FoxyMessageId.modulesDbcFactionColumnsTemplateNumbering);
}

extension type ModulesDbcFactionFieldsTerms<R>._(_Emit<R> _emit) {
  R get classMask0 => _emit(FoxyMessageId.modulesDbcFactionFieldsClassMask0);
  R get classMask1 => _emit(FoxyMessageId.modulesDbcFactionFieldsClassMask1);
  R get classMask2 => _emit(FoxyMessageId.modulesDbcFactionFieldsClassMask2);
  R get classMask3 => _emit(FoxyMessageId.modulesDbcFactionFieldsClassMask3);
  R get descriptionLangZhCN => _emit(FoxyMessageId.modulesDbcFactionFieldsDescriptionLangZhCN);
  R get id => _emit(FoxyMessageId.modulesDbcFactionFieldsId);
  R get nameLangZhCN => _emit(FoxyMessageId.modulesDbcFactionFieldsNameLangZhCN);
  R get parentFactionCap0 => _emit(FoxyMessageId.modulesDbcFactionFieldsParentFactionCap0);
  R get parentFactionCap1 => _emit(FoxyMessageId.modulesDbcFactionFieldsParentFactionCap1);
  R get parentFactionId => _emit(FoxyMessageId.modulesDbcFactionFieldsParentFactionId);
  R get parentFactionMod0 => _emit(FoxyMessageId.modulesDbcFactionFieldsParentFactionMod0);
  R get parentFactionMod1 => _emit(FoxyMessageId.modulesDbcFactionFieldsParentFactionMod1);
  R get raceMask0 => _emit(FoxyMessageId.modulesDbcFactionFieldsRaceMask0);
  R get raceMask1 => _emit(FoxyMessageId.modulesDbcFactionFieldsRaceMask1);
  R get raceMask2 => _emit(FoxyMessageId.modulesDbcFactionFieldsRaceMask2);
  R get raceMask3 => _emit(FoxyMessageId.modulesDbcFactionFieldsRaceMask3);
  R get reputationIndex => _emit(FoxyMessageId.modulesDbcFactionFieldsReputationIndex);
  R get value0 => _emit(FoxyMessageId.modulesDbcFactionFieldsValue0);
  R get value02 => _emit(FoxyMessageId.modulesDbcFactionFieldsValue02);
  R get value1 => _emit(FoxyMessageId.modulesDbcFactionFieldsValue1);
  R get value12 => _emit(FoxyMessageId.modulesDbcFactionFieldsValue12);
  R get value2 => _emit(FoxyMessageId.modulesDbcFactionFieldsValue2);
  R get value22 => _emit(FoxyMessageId.modulesDbcFactionFieldsValue22);
  R get value3 => _emit(FoxyMessageId.modulesDbcFactionFieldsValue3);
  R get value32 => _emit(FoxyMessageId.modulesDbcFactionFieldsValue32);
}

extension type ModulesDbcFactionTitlesTerms<R>._(_Emit<R> _emit) {
  R get factionDescriptionTranslations => _emit(FoxyMessageId.modulesDbcFactionTitlesFactionDescriptionTranslations);
  R get fatherCamping => _emit(FoxyMessageId.modulesDbcFactionTitlesFatherCamping);
  R get initialRevealConfiguration => _emit(FoxyMessageId.modulesDbcFactionTitlesInitialRevealConfiguration);
  R get localizeCampNames => _emit(FoxyMessageId.modulesDbcFactionTitlesLocalizeCampNames);
}

extension type ModulesDbcFactionTemplateTerms<R>._(_Emit<R> _emit) {
  R array(String faction) => _emit(FoxyMessageId.modulesDbcFactionTemplateArray, [faction]);
  ModulesDbcFactionTemplateColumnsTerms<R> get columns => ModulesDbcFactionTemplateColumnsTerms._(_emit);
  ModulesDbcFactionTemplateFieldsTerms<R> get fields => ModulesDbcFactionTemplateFieldsTerms._(_emit);
  ModulesDbcFactionTemplateTitlesTerms<R> get titles => ModulesDbcFactionTemplateTitlesTerms._(_emit);
}

extension type ModulesDbcFactionTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get friendshipGroup => _emit(FoxyMessageId.modulesDbcFactionTemplateColumnsFriendshipGroup);
  R get groupName => _emit(FoxyMessageId.modulesDbcFactionTemplateColumnsGroupName);
  R get hostileGroup => _emit(FoxyMessageId.modulesDbcFactionTemplateColumnsHostileGroup);
  R get organisation => _emit(FoxyMessageId.modulesDbcFactionTemplateColumnsOrganisation);
}

extension type ModulesDbcFactionTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get enemies0 => _emit(FoxyMessageId.modulesDbcFactionTemplateFieldsEnemies0);
  R get enemies1 => _emit(FoxyMessageId.modulesDbcFactionTemplateFieldsEnemies1);
  R get enemies2 => _emit(FoxyMessageId.modulesDbcFactionTemplateFieldsEnemies2);
  R get enemies3 => _emit(FoxyMessageId.modulesDbcFactionTemplateFieldsEnemies3);
  R get enemyGroup => _emit(FoxyMessageId.modulesDbcFactionTemplateFieldsEnemyGroup);
  R get faction => _emit(FoxyMessageId.modulesDbcFactionTemplateFieldsFaction);
  R get factionGroup => _emit(FoxyMessageId.modulesDbcFactionTemplateFieldsFactionGroup);
  R get flags => _emit(FoxyMessageId.modulesDbcFactionTemplateFieldsFlags);
  R get friend0 => _emit(FoxyMessageId.modulesDbcFactionTemplateFieldsFriend0);
  R get friend1 => _emit(FoxyMessageId.modulesDbcFactionTemplateFieldsFriend1);
  R get friend2 => _emit(FoxyMessageId.modulesDbcFactionTemplateFieldsFriend2);
  R get friend3 => _emit(FoxyMessageId.modulesDbcFactionTemplateFieldsFriend3);
  R get friendGroup => _emit(FoxyMessageId.modulesDbcFactionTemplateFieldsFriendGroup);
  R get id => _emit(FoxyMessageId.modulesDbcFactionTemplateFieldsId);
}

extension type ModulesDbcFactionTemplateTitlesTerms<R>._(_Emit<R> _emit) {
  R get arrayTemplateMark => _emit(FoxyMessageId.modulesDbcFactionTemplateTitlesArrayTemplateMark);
  R get groupMask => _emit(FoxyMessageId.modulesDbcFactionTemplateTitlesGroupMask);
  R get prominentFriendlyCamp => _emit(FoxyMessageId.modulesDbcFactionTemplateTitlesProminentFriendlyCamp);
  R get prominentHostileCamp => _emit(FoxyMessageId.modulesDbcFactionTemplateTitlesProminentHostileCamp);
}

extension type ModulesDisableTerms<R>._(_Emit<R> _emit) {
  ModulesDisableColumnsTerms<R> get columns => ModulesDisableColumnsTerms._(_emit);
  ModulesDisableFieldsTerms<R> get fields => ModulesDisableFieldsTerms._(_emit);
  ModulesDisableTitlesTerms<R> get titles => ModulesDisableTitlesTerms._(_emit);
}

extension type ModulesDisableColumnsTerms<R>._(_Emit<R> _emit) {
  R get comment => _emit(FoxyMessageId.modulesDisableColumnsComment);
  R get disableType => _emit(FoxyMessageId.modulesDisableColumnsDisableType);
  R get firstParam => _emit(FoxyMessageId.modulesDisableColumnsFirstParam);
  R get flags => _emit(FoxyMessageId.modulesDisableColumnsFlags);
  R get objectiveId => _emit(FoxyMessageId.modulesDisableColumnsObjectiveId);
  R get secondParam => _emit(FoxyMessageId.modulesDisableColumnsSecondParam);
}

extension type ModulesDisableFieldsTerms<R>._(_Emit<R> _emit) {
  R get comment => _emit(FoxyMessageId.modulesDisableFieldsComment);
  R get conditionsOfAchievementId => _emit(FoxyMessageId.modulesDisableFieldsConditionsOfAchievementId);
  R get entry => _emit(FoxyMessageId.modulesDisableFieldsEntry);
  R get fieldId => _emit(FoxyMessageId.modulesDisableFieldsFieldId);
  R get flags => _emit(FoxyMessageId.modulesDisableFieldsFlags);
  R get gameEventId => _emit(FoxyMessageId.modulesDisableFieldsGameEventId);
  R get gameObjectId => _emit(FoxyMessageId.modulesDisableFieldsGameObjectId);
  R get mapId => _emit(FoxyMessageId.modulesDisableFieldsMapId);
  R get objectiveId => _emit(FoxyMessageId.modulesDisableFieldsObjectiveId);
  R get outdoorPvpId => _emit(FoxyMessageId.modulesDisableFieldsOutdoorPvpId);
  R get params0 => _emit(FoxyMessageId.modulesDisableFieldsParams0);
  R get params02 => _emit(FoxyMessageId.modulesDisableFieldsParams02);
  R get params1 => _emit(FoxyMessageId.modulesDisableFieldsParams1);
  R get params12 => _emit(FoxyMessageId.modulesDisableFieldsParams12);
  R get questId => _emit(FoxyMessageId.modulesDisableFieldsQuestId);
  R get sourceType => _emit(FoxyMessageId.modulesDisableFieldsSourceType);
  R get spellId => _emit(FoxyMessageId.modulesDisableFieldsSpellId);
}

extension type ModulesDisableTitlesTerms<R>._(_Emit<R> _emit) {
  R get disableSign => _emit(FoxyMessageId.modulesDisableTitlesDisableSign);
}

extension type ModulesDisenchantLootTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesDisenchantLootTemplateColumnsTerms<R> get columns => ModulesDisenchantLootTemplateColumnsTerms._(_emit);
  ModulesDisenchantLootTemplateFieldsTerms<R> get fields => ModulesDisenchantLootTemplateFieldsTerms._(_emit);
  R rQuoteFallingTemplate(String reference) => _emit(FoxyMessageId.modulesDisenchantLootTemplateRQuoteFallingTemplate, [reference]);
}

extension type ModulesDisenchantLootTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(FoxyMessageId.modulesDisenchantLootTemplateColumnsChance);
  R get decompositionTemplateId => _emit(FoxyMessageId.modulesDisenchantLootTemplateColumnsDecompositionTemplateId);
  R get itemLineMarking => _emit(FoxyMessageId.modulesDisenchantLootTemplateColumnsItemLineMarking);
  R get maxCount => _emit(FoxyMessageId.modulesDisenchantLootTemplateColumnsMaxCount);
  R get minCount => _emit(FoxyMessageId.modulesDisenchantLootTemplateColumnsMinCount);
  R get referenceTemplates => _emit(FoxyMessageId.modulesDisenchantLootTemplateColumnsReferenceTemplates);
}

extension type ModulesDisenchantLootTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(FoxyMessageId.modulesDisenchantLootTemplateFieldsChance);
  R get comment => _emit(FoxyMessageId.modulesDisenchantLootTemplateFieldsComment);
  R get entry => _emit(FoxyMessageId.modulesDisenchantLootTemplateFieldsEntry);
  R get groupId => _emit(FoxyMessageId.modulesDisenchantLootTemplateFieldsGroupId);
  R get item => _emit(FoxyMessageId.modulesDisenchantLootTemplateFieldsItem);
  R get lootItemId => _emit(FoxyMessageId.modulesDisenchantLootTemplateFieldsLootItemId);
  R get lootMode => _emit(FoxyMessageId.modulesDisenchantLootTemplateFieldsLootMode);
  R get maxCount => _emit(FoxyMessageId.modulesDisenchantLootTemplateFieldsMaxCount);
  R get minCount => _emit(FoxyMessageId.modulesDisenchantLootTemplateFieldsMinCount);
  R get questRequired => _emit(FoxyMessageId.modulesDisenchantLootTemplateFieldsQuestRequired);
  R get reference => _emit(FoxyMessageId.modulesDisenchantLootTemplateFieldsReference);
}

extension type ModulesDungeonAccessTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesDungeonAccessTemplateColumnsTerms<R> get columns => ModulesDungeonAccessTemplateColumnsTerms._(_emit);
  ModulesDungeonAccessTemplateFieldsTerms<R> get fields => ModulesDungeonAccessTemplateFieldsTerms._(_emit);
  ModulesDungeonAccessTemplateTitlesTerms<R> get titles => ModulesDungeonAccessTemplateTitlesTerms._(_emit);
}

extension type ModulesDungeonAccessTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get comment => _emit(FoxyMessageId.modulesDungeonAccessTemplateColumnsComment);
  R get condition => _emit(FoxyMessageId.modulesDungeonAccessTemplateColumnsCondition);
  R get conditionDifficultyId => _emit(FoxyMessageId.modulesDungeonAccessTemplateColumnsConditionDifficultyId);
  R get faction => _emit(FoxyMessageId.modulesDungeonAccessTemplateColumnsFaction);
  R get leaderOnly => _emit(FoxyMessageId.modulesDungeonAccessTemplateColumnsLeaderOnly);
  R get map => _emit(FoxyMessageId.modulesDungeonAccessTemplateColumnsMap);
  R get maxLevel => _emit(FoxyMessageId.modulesDungeonAccessTemplateColumnsMaxLevel);
  R get minLevel => _emit(FoxyMessageId.modulesDungeonAccessTemplateColumnsMinLevel);
  R get minimumEquivalent => _emit(FoxyMessageId.modulesDungeonAccessTemplateColumnsMinimumEquivalent);
  R get priority => _emit(FoxyMessageId.modulesDungeonAccessTemplateColumnsPriority);
  R get targetNumber => _emit(FoxyMessageId.modulesDungeonAccessTemplateColumnsTargetNumber);
}

extension type ModulesDungeonAccessTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get comment => _emit(FoxyMessageId.modulesDungeonAccessTemplateFieldsComment);
  R get difficulty => _emit(FoxyMessageId.modulesDungeonAccessTemplateFieldsDifficulty);
  R get dungeonAccessId => _emit(FoxyMessageId.modulesDungeonAccessTemplateFieldsDungeonAccessId);
  R get faction => _emit(FoxyMessageId.modulesDungeonAccessTemplateFieldsFaction);
  R get id => _emit(FoxyMessageId.modulesDungeonAccessTemplateFieldsId);
  R get leaderOnly => _emit(FoxyMessageId.modulesDungeonAccessTemplateFieldsLeaderOnly);
  R get mapId => _emit(FoxyMessageId.modulesDungeonAccessTemplateFieldsMapId);
  R get maxLevel => _emit(FoxyMessageId.modulesDungeonAccessTemplateFieldsMaxLevel);
  R get minAvgItemLevel => _emit(FoxyMessageId.modulesDungeonAccessTemplateFieldsMinAvgItemLevel);
  R get minLevel => _emit(FoxyMessageId.modulesDungeonAccessTemplateFieldsMinLevel);
  R get priority => _emit(FoxyMessageId.modulesDungeonAccessTemplateFieldsPriority);
  R get requirementId => _emit(FoxyMessageId.modulesDungeonAccessTemplateFieldsRequirementId);
  R get requirementNote => _emit(FoxyMessageId.modulesDungeonAccessTemplateFieldsRequirementNote);
  R get requirementType => _emit(FoxyMessageId.modulesDungeonAccessTemplateFieldsRequirementType);
}

extension type ModulesDungeonAccessTemplateTitlesTerms<R>._(_Emit<R> _emit) {
  R get editAccessConditions => _emit(FoxyMessageId.modulesDungeonAccessTemplateTitlesEditAccessConditions);
  R get levelLimit => _emit(FoxyMessageId.modulesDungeonAccessTemplateTitlesLevelLimit);
  R get newAccessConditions => _emit(FoxyMessageId.modulesDungeonAccessTemplateTitlesNewAccessConditions);
}

extension type ModulesEmoteTextTerms<R>._(_Emit<R> _emit) {
  R get clearSlot => _emit(FoxyMessageId.modulesEmoteTextClearSlot);
  ModulesEmoteTextColumnsTerms<R> get columns => ModulesEmoteTextColumnsTerms._(_emit);
  R get deleteSuccess => _emit(FoxyMessageId.modulesEmoteTextDeleteSuccess);
  ModulesEmoteTextFieldsTerms<R> get fields => ModulesEmoteTextFieldsTerms._(_emit);
  R get openSlotDialog => _emit(FoxyMessageId.modulesEmoteTextOpenSlotDialog);
  ModulesEmoteTextTitlesTerms<R> get titles => ModulesEmoteTextTitlesTerms._(_emit);
}

extension type ModulesEmoteTextColumnsTerms<R>._(_Emit<R> _emit) {
  R get chineseText => _emit(FoxyMessageId.modulesEmoteTextColumnsChineseText);
  R get emoticons => _emit(FoxyMessageId.modulesEmoteTextColumnsEmoticons);
  R get english => _emit(FoxyMessageId.modulesEmoteTextColumnsEnglish);
  R get slots => _emit(FoxyMessageId.modulesEmoteTextColumnsSlots);
  R get textId => _emit(FoxyMessageId.modulesEmoteTextColumnsTextId);
}

extension type ModulesEmoteTextFieldsTerms<R>._(_Emit<R> _emit) {
  R get emoteID => _emit(FoxyMessageId.modulesEmoteTextFieldsEmoteID);
  R get emoteText0 => _emit(FoxyMessageId.modulesEmoteTextFieldsEmoteText0);
  R get emoteText1 => _emit(FoxyMessageId.modulesEmoteTextFieldsEmoteText1);
  R get emoteText10 => _emit(FoxyMessageId.modulesEmoteTextFieldsEmoteText10);
  R get emoteText11 => _emit(FoxyMessageId.modulesEmoteTextFieldsEmoteText11);
  R get emoteText12 => _emit(FoxyMessageId.modulesEmoteTextFieldsEmoteText12);
  R get emoteText13 => _emit(FoxyMessageId.modulesEmoteTextFieldsEmoteText13);
  R get emoteText14 => _emit(FoxyMessageId.modulesEmoteTextFieldsEmoteText14);
  R get emoteText15 => _emit(FoxyMessageId.modulesEmoteTextFieldsEmoteText15);
  R get emoteText2 => _emit(FoxyMessageId.modulesEmoteTextFieldsEmoteText2);
  R get emoteText3 => _emit(FoxyMessageId.modulesEmoteTextFieldsEmoteText3);
  R get emoteText4 => _emit(FoxyMessageId.modulesEmoteTextFieldsEmoteText4);
  R get emoteText5 => _emit(FoxyMessageId.modulesEmoteTextFieldsEmoteText5);
  R get emoteText6 => _emit(FoxyMessageId.modulesEmoteTextFieldsEmoteText6);
  R get emoteText7 => _emit(FoxyMessageId.modulesEmoteTextFieldsEmoteText7);
  R get emoteText8 => _emit(FoxyMessageId.modulesEmoteTextFieldsEmoteText8);
  R get emoteText9 => _emit(FoxyMessageId.modulesEmoteTextFieldsEmoteText9);
  R get id => _emit(FoxyMessageId.modulesEmoteTextFieldsId);
  R get name => _emit(FoxyMessageId.modulesEmoteTextFieldsName);
  R get textLangZhCN => _emit(FoxyMessageId.modulesEmoteTextFieldsTextLangZhCN);
  R get textlangFlags => _emit(FoxyMessageId.modulesEmoteTextFieldsTextlangFlags);
}

extension type ModulesEmoteTextTitlesTerms<R>._(_Emit<R> _emit) {
  R editSlotTextTitle(String slotIndex) => _emit(FoxyMessageId.modulesEmoteTextTitlesEditSlotTextTitle, [slotIndex]);
  R get emoteText => _emit(FoxyMessageId.modulesEmoteTextTitlesEmoteText);
  R get localizeEmoticonText => _emit(FoxyMessageId.modulesEmoteTextTitlesLocalizeEmoticonText);
  R openSlotDialogTitle(String slotIndex) => _emit(FoxyMessageId.modulesEmoteTextTitlesOpenSlotDialogTitle, [slotIndex]);
}

extension type ModulesFishingLootTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesFishingLootTemplateColumnsTerms<R> get columns => ModulesFishingLootTemplateColumnsTerms._(_emit);
  ModulesFishingLootTemplateFieldsTerms<R> get fields => ModulesFishingLootTemplateFieldsTerms._(_emit);
  R rQuoteFallingTemplate(String reference) => _emit(FoxyMessageId.modulesFishingLootTemplateRQuoteFallingTemplate, [reference]);
}

extension type ModulesFishingLootTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get area => _emit(FoxyMessageId.modulesFishingLootTemplateColumnsArea);
  R get chance => _emit(FoxyMessageId.modulesFishingLootTemplateColumnsChance);
  R get itemLineMarking => _emit(FoxyMessageId.modulesFishingLootTemplateColumnsItemLineMarking);
  R get maxCount => _emit(FoxyMessageId.modulesFishingLootTemplateColumnsMaxCount);
  R get minCount => _emit(FoxyMessageId.modulesFishingLootTemplateColumnsMinCount);
  R get referenceTemplates => _emit(FoxyMessageId.modulesFishingLootTemplateColumnsReferenceTemplates);
}

extension type ModulesFishingLootTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(FoxyMessageId.modulesFishingLootTemplateFieldsChance);
  R get comment => _emit(FoxyMessageId.modulesFishingLootTemplateFieldsComment);
  R get entry => _emit(FoxyMessageId.modulesFishingLootTemplateFieldsEntry);
  R get groupId => _emit(FoxyMessageId.modulesFishingLootTemplateFieldsGroupId);
  R get item => _emit(FoxyMessageId.modulesFishingLootTemplateFieldsItem);
  R get lootItemId => _emit(FoxyMessageId.modulesFishingLootTemplateFieldsLootItemId);
  R get lootMode => _emit(FoxyMessageId.modulesFishingLootTemplateFieldsLootMode);
  R get maxCount => _emit(FoxyMessageId.modulesFishingLootTemplateFieldsMaxCount);
  R get minCount => _emit(FoxyMessageId.modulesFishingLootTemplateFieldsMinCount);
  R get questRequired => _emit(FoxyMessageId.modulesFishingLootTemplateFieldsQuestRequired);
  R get reference => _emit(FoxyMessageId.modulesFishingLootTemplateFieldsReference);
}

extension type ModulesGameEventTerms<R>._(_Emit<R> _emit) {
  ModulesGameEventColumnsTerms<R> get columns => ModulesGameEventColumnsTerms._(_emit);
  R createPoolDescription(String eventEntry) => _emit(FoxyMessageId.modulesGameEventCreatePoolDescription, [eventEntry]);
  R createSpawnDescription(String eventEntry) => _emit(FoxyMessageId.modulesGameEventCreateSpawnDescription, [eventEntry]);
  R disablePeriod(String eventEntry) => _emit(FoxyMessageId.modulesGameEventDisablePeriod, [eventEntry]);
  R editPoolDescription(String eventEntry) => _emit(FoxyMessageId.modulesGameEventEditPoolDescription, [eventEntry]);
  R editSpawnDescription(String eventEntry) => _emit(FoxyMessageId.modulesGameEventEditSpawnDescription, [eventEntry]);
  R enableDuringPeriod(String eventEntry) => _emit(FoxyMessageId.modulesGameEventEnableDuringPeriod, [eventEntry]);
  ModulesGameEventFieldsTerms<R> get fields => ModulesGameEventFieldsTerms._(_emit);
  R periodHide(String eventEntry) => _emit(FoxyMessageId.modulesGameEventPeriodHide, [eventEntry]);
  R periodUpdate(String eventEntry) => _emit(FoxyMessageId.modulesGameEventPeriodUpdate, [eventEntry]);
  R showCreateDialogDescription(String eventEntry) => _emit(FoxyMessageId.modulesGameEventShowCreateDialogDescription, [eventEntry]);
  R showEditDialogDescription(String eventEntry) => _emit(FoxyMessageId.modulesGameEventShowEditDialogDescription, [eventEntry]);
  ModulesGameEventTitlesTerms<R> get titles => ModulesGameEventTitlesTerms._(_emit);
  R get unlimited => _emit(FoxyMessageId.modulesGameEventUnlimited);
}

extension type ModulesGameEventColumnsTerms<R>._(_Emit<R> _emit) {
  R get biologicalGuid => _emit(FoxyMessageId.modulesGameEventColumnsBiologicalGuid);
  R get businessmanGuid => _emit(FoxyMessageId.modulesGameEventColumnsBusinessmanGuid);
  R get creatureTemplate => _emit(FoxyMessageId.modulesGameEventColumnsCreatureTemplate);
  R get durationMinutes => _emit(FoxyMessageId.modulesGameEventColumnsDurationMinutes);
  R get eventType => _emit(FoxyMessageId.modulesGameEventColumnsEventType);
  R get extendedCostId => _emit(FoxyMessageId.modulesGameEventColumnsExtendedCostId);
  R get holidayId => _emit(FoxyMessageId.modulesGameEventColumnsHolidayId);
  R get inventoryCeiling => _emit(FoxyMessageId.modulesGameEventColumnsInventoryCeiling);
  R get item => _emit(FoxyMessageId.modulesGameEventColumnsItem);
  R get objectGuid => _emit(FoxyMessageId.modulesGameEventColumnsObjectGuid);
  R get objectTemplate => _emit(FoxyMessageId.modulesGameEventColumnsObjectTemplate);
  R get preEventDescription => _emit(FoxyMessageId.modulesGameEventColumnsPreEventDescription);
  R get preEventId => _emit(FoxyMessageId.modulesGameEventColumnsPreEventId);
  R get questId => _emit(FoxyMessageId.modulesGameEventColumnsQuestId);
  R get refreshPoolDescription => _emit(FoxyMessageId.modulesGameEventColumnsRefreshPoolDescription);
  R get refreshPoolId => _emit(FoxyMessageId.modulesGameEventColumnsRefreshPoolId);
  R get synchronisingFolder => _emit(FoxyMessageId.modulesGameEventColumnsSynchronisingFolder);
  R get taskName => _emit(FoxyMessageId.modulesGameEventColumnsTaskName);
  R get triggerBehavior => _emit(FoxyMessageId.modulesGameEventColumnsTriggerBehavior);
  R get value => _emit(FoxyMessageId.modulesGameEventColumnsValue);
  R get vendorName => _emit(FoxyMessageId.modulesGameEventColumnsVendorName);
}

extension type ModulesGameEventFieldsTerms<R>._(_Emit<R> _emit) {
  R get announce => _emit(FoxyMessageId.modulesGameEventFieldsAnnounce);
  R get description => _emit(FoxyMessageId.modulesGameEventFieldsDescription);
  R get endTime => _emit(FoxyMessageId.modulesGameEventFieldsEndTime);
  R get eventEntry => _emit(FoxyMessageId.modulesGameEventFieldsEventEntry);
  R get extendedCost => _emit(FoxyMessageId.modulesGameEventFieldsExtendedCost);
  R get gameObjectGuid => _emit(FoxyMessageId.modulesGameEventFieldsGameObjectGuid);
  R get gameObjectId => _emit(FoxyMessageId.modulesGameEventFieldsGameObjectId);
  R get guid => _emit(FoxyMessageId.modulesGameEventFieldsGuid);
  R get holiday => _emit(FoxyMessageId.modulesGameEventFieldsHoliday);
  R get holidayStage => _emit(FoxyMessageId.modulesGameEventFieldsHolidayStage);
  R get id => _emit(FoxyMessageId.modulesGameEventFieldsId);
  R get incrtime => _emit(FoxyMessageId.modulesGameEventFieldsIncrtime);
  R get item => _emit(FoxyMessageId.modulesGameEventFieldsItem);
  R get length => _emit(FoxyMessageId.modulesGameEventFieldsLength);
  R get maxcount => _emit(FoxyMessageId.modulesGameEventFieldsMaxcount);
  R get occurence => _emit(FoxyMessageId.modulesGameEventFieldsOccurence);
  R get poolEntry => _emit(FoxyMessageId.modulesGameEventFieldsPoolEntry);
  R get prerequisiteEvent => _emit(FoxyMessageId.modulesGameEventFieldsPrerequisiteEvent);
  R get quest => _emit(FoxyMessageId.modulesGameEventFieldsQuest);
  R get questId => _emit(FoxyMessageId.modulesGameEventFieldsQuestId);
  R get slot => _emit(FoxyMessageId.modulesGameEventFieldsSlot);
  R get startTime => _emit(FoxyMessageId.modulesGameEventFieldsStartTime);
  R get vendorGuid => _emit(FoxyMessageId.modulesGameEventFieldsVendorGuid);
  R get worldEvent => _emit(FoxyMessageId.modulesGameEventFieldsWorldEvent);
}

extension type ModulesGameEventTitlesTerms<R>._(_Emit<R> _emit) {
  R get addCreatureQuest => _emit(FoxyMessageId.modulesGameEventTitlesAddCreatureQuest);
  R get addEventGameObject => _emit(FoxyMessageId.modulesGameEventTitlesAddEventGameObject);
  R get addPreEvents => _emit(FoxyMessageId.modulesGameEventTitlesAddPreEvents);
  R get additionalSeasonalTasks => _emit(FoxyMessageId.modulesGameEventTitlesAdditionalSeasonalTasks);
  R get editCreatureQuest => _emit(FoxyMessageId.modulesGameEventTitlesEditCreatureQuest);
  R get editEventCommodities => _emit(FoxyMessageId.modulesGameEventTitlesEditEventCommodities);
  R get editEventObject => _emit(FoxyMessageId.modulesGameEventTitlesEditEventObject);
  R get editEventOrganism => _emit(FoxyMessageId.modulesGameEventTitlesEditEventOrganism);
  R get editEventRefreshPool => _emit(FoxyMessageId.modulesGameEventTitlesEditEventRefreshPool);
  R get editObjectTasks => _emit(FoxyMessageId.modulesGameEventTitlesEditObjectTasks);
  R get editPreEvents => _emit(FoxyMessageId.modulesGameEventTitlesEditPreEvents);
  R get editSeasonTasks => _emit(FoxyMessageId.modulesGameEventTitlesEditSeasonTasks);
  R get newEventCommodity => _emit(FoxyMessageId.modulesGameEventTitlesNewEventCommodity);
  R get newEventOrganism => _emit(FoxyMessageId.modulesGameEventTitlesNewEventOrganism);
  R get newEventRefreshPool => _emit(FoxyMessageId.modulesGameEventTitlesNewEventRefreshPool);
  R get newObjectTask => _emit(FoxyMessageId.modulesGameEventTitlesNewObjectTask);
  R get timeAndCycle => _emit(FoxyMessageId.modulesGameEventTitlesTimeAndCycle);
}

extension type ModulesGameObjectTerms<R>._(_Emit<R> _emit) {
  ModulesGameObjectColumnsTerms<R> get columns => ModulesGameObjectColumnsTerms._(_emit);
  ModulesGameObjectFieldsTerms<R> get fields => ModulesGameObjectFieldsTerms._(_emit);
  R get positionRotate => _emit(FoxyMessageId.modulesGameObjectPositionRotate);
  R get respawnAndScripts => _emit(FoxyMessageId.modulesGameObjectRespawnAndScripts);
  R template(String templateId) => _emit(FoxyMessageId.modulesGameObjectTemplate, [templateId]);
  ModulesGameObjectTitlesTerms<R> get titles => ModulesGameObjectTitlesTerms._(_emit);
}

extension type ModulesGameObjectColumnsTerms<R>._(_Emit<R> _emit) {
  R get area => _emit(FoxyMessageId.modulesGameObjectColumnsArea);
  R get coordinatesXYZ => _emit(FoxyMessageId.modulesGameObjectColumnsCoordinatesXYZ);
  R get map => _emit(FoxyMessageId.modulesGameObjectColumnsMap);
  R get refreshTimeSecs => _emit(FoxyMessageId.modulesGameObjectColumnsRefreshTimeSecs);
  R get subregion => _emit(FoxyMessageId.modulesGameObjectColumnsSubregion);
  R get templateName => _emit(FoxyMessageId.modulesGameObjectColumnsTemplateName);
}

extension type ModulesGameObjectFieldsTerms<R>._(_Emit<R> _emit) {
  R get animProgress => _emit(FoxyMessageId.modulesGameObjectFieldsAnimProgress);
  R get areaId => _emit(FoxyMessageId.modulesGameObjectFieldsAreaId);
  R get guid => _emit(FoxyMessageId.modulesGameObjectFieldsGuid);
  R get id => _emit(FoxyMessageId.modulesGameObjectFieldsId);
  R get invisibilityType => _emit(FoxyMessageId.modulesGameObjectFieldsInvisibilityType);
  R get invisibilityValue => _emit(FoxyMessageId.modulesGameObjectFieldsInvisibilityValue);
  R get mapId => _emit(FoxyMessageId.modulesGameObjectFieldsMapId);
  R get orientation => _emit(FoxyMessageId.modulesGameObjectFieldsOrientation);
  R get parentRotation0 => _emit(FoxyMessageId.modulesGameObjectFieldsParentRotation0);
  R get parentRotation1 => _emit(FoxyMessageId.modulesGameObjectFieldsParentRotation1);
  R get parentRotation2 => _emit(FoxyMessageId.modulesGameObjectFieldsParentRotation2);
  R get parentRotation3 => _emit(FoxyMessageId.modulesGameObjectFieldsParentRotation3);
  R get phaseMask => _emit(FoxyMessageId.modulesGameObjectFieldsPhaseMask);
  R get positionX => _emit(FoxyMessageId.modulesGameObjectFieldsPositionX);
  R get positionY => _emit(FoxyMessageId.modulesGameObjectFieldsPositionY);
  R get positionZ => _emit(FoxyMessageId.modulesGameObjectFieldsPositionZ);
  R get rotation0 => _emit(FoxyMessageId.modulesGameObjectFieldsRotation0);
  R get rotation1 => _emit(FoxyMessageId.modulesGameObjectFieldsRotation1);
  R get rotation2 => _emit(FoxyMessageId.modulesGameObjectFieldsRotation2);
  R get rotation3 => _emit(FoxyMessageId.modulesGameObjectFieldsRotation3);
  R get scriptName => _emit(FoxyMessageId.modulesGameObjectFieldsScriptName);
  R get spawnComment => _emit(FoxyMessageId.modulesGameObjectFieldsSpawnComment);
  R get spawnMask => _emit(FoxyMessageId.modulesGameObjectFieldsSpawnMask);
  R get spawnTimeSecs => _emit(FoxyMessageId.modulesGameObjectFieldsSpawnTimeSecs);
  R get state => _emit(FoxyMessageId.modulesGameObjectFieldsState);
  R get zoneId => _emit(FoxyMessageId.modulesGameObjectFieldsZoneId);
}

extension type ModulesGameObjectTitlesTerms<R>._(_Emit<R> _emit) {
  R get addGameObjectSpawn => _emit(FoxyMessageId.modulesGameObjectTitlesAddGameObjectSpawn);
  R get editGameObjectSpawn => _emit(FoxyMessageId.modulesGameObjectTitlesEditGameObjectSpawn);
  R get parentRotate => _emit(FoxyMessageId.modulesGameObjectTitlesParentRotate);
  R get positionRotate => _emit(FoxyMessageId.modulesGameObjectTitlesPositionRotate);
  R get respawnAndScripts => _emit(FoxyMessageId.modulesGameObjectTitlesRespawnAndScripts);
}

extension type ModulesGameObjectTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesGameObjectTemplateColumnsTerms<R> get columns => ModulesGameObjectTemplateColumnsTerms._(_emit);
  R get disabledTabTooltips => _emit(FoxyMessageId.modulesGameObjectTemplateDisabledTabTooltips);
  ModulesGameObjectTemplateFieldsTerms<R> get fields => ModulesGameObjectTemplateFieldsTerms._(_emit);
  R get no => _emit(FoxyMessageId.modulesGameObjectTemplateNo);
  R get onlyChestsAndFishingHoles => _emit(FoxyMessageId.modulesGameObjectTemplateOnlyChestsAndFishingHoles);
  R quoteDropTemplate(String reference) => _emit(FoxyMessageId.modulesGameObjectTemplateQuoteDropTemplate, [reference]);
  ModulesGameObjectTemplateTitlesTerms<R> get titles => ModulesGameObjectTemplateTitlesTerms._(_emit);
  R get yes => _emit(FoxyMessageId.modulesGameObjectTemplateYes);
}

extension type ModulesGameObjectTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get build => _emit(FoxyMessageId.modulesGameObjectTemplateColumnsBuild);
  R get chance => _emit(FoxyMessageId.modulesGameObjectTemplateColumnsChance);
  R get count => _emit(FoxyMessageId.modulesGameObjectTemplateColumnsCount);
  R get dimensions => _emit(FoxyMessageId.modulesGameObjectTemplateColumnsDimensions);
  R get group => _emit(FoxyMessageId.modulesGameObjectTemplateColumnsGroup);
  R get itemId => _emit(FoxyMessageId.modulesGameObjectTemplateColumnsItemId);
  R get itemName => _emit(FoxyMessageId.modulesGameObjectTemplateColumnsItemName);
  R get labelIndex => _emit(FoxyMessageId.modulesGameObjectTemplateColumnsLabelIndex);
  R get quest => _emit(FoxyMessageId.modulesGameObjectTemplateColumnsQuest);
  R get type => _emit(FoxyMessageId.modulesGameObjectTemplateColumnsType);
}

extension type ModulesGameObjectTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get aiName => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsAiName);
  R get castBarCaption => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsCastBarCaption);
  R get chance => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsChance);
  R get comment => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsComment);
  R display(String labelIndex) => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsDisplay, [labelIndex]);
  R get displayId => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsDisplayId);
  R get entry => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsEntry);
  R get faction => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsFaction);
  R get flags => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsFlags);
  R get gameObjectEntry => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsGameObjectEntry);
  R get groupId => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsGroupId);
  R get iconName => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsIconName);
  R get idx => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsIdx);
  R get item => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsItem);
  R get itemId => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsItemId);
  R get lootItemId => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsLootItemId);
  R get lootMode => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsLootMode);
  R get maxCount => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsMaxCount);
  R get maxgold => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsMaxgold);
  R get minCount => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsMinCount);
  R get mingold => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsMingold);
  R get name => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsName);
  R get questRequired => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsQuestRequired);
  R get reference => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsReference);
  R get scriptName => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsScriptName);
  R get size => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsSize);
  R get templateEntry => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsTemplateEntry);
  R get type => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsType);
  R get unk1 => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsUnk1);
  R get verifiedBuild => _emit(FoxyMessageId.modulesGameObjectTemplateFieldsVerifiedBuild);
}

extension type ModulesGameObjectTemplateTitlesTerms<R>._(_Emit<R> _emit) {
  R get addDrop => _emit(FoxyMessageId.modulesGameObjectTemplateTitlesAddDrop);
  R get aiScript => _emit(FoxyMessageId.modulesGameObjectTemplateTitlesAiScript);
  R get dynamicData => _emit(FoxyMessageId.modulesGameObjectTemplateTitlesDynamicData);
  R get editFall => _emit(FoxyMessageId.modulesGameObjectTemplateTitlesEditFall);
  R get editTaskItems => _emit(FoxyMessageId.modulesGameObjectTemplateTitlesEditTaskItems);
  R get gameObjectMarker => _emit(FoxyMessageId.modulesGameObjectTemplateTitlesGameObjectMarker);
  R get moneyAndDecoration => _emit(FoxyMessageId.modulesGameObjectTemplateTitlesMoneyAndDecoration);
  R get newTaskItems => _emit(FoxyMessageId.modulesGameObjectTemplateTitlesNewTaskItems);
  R get typeAndAppearance => _emit(FoxyMessageId.modulesGameObjectTemplateTitlesTypeAndAppearance);
}

extension type ModulesGameTeleTerms<R>._(_Emit<R> _emit) {
  ModulesGameTeleColumnsTerms<R> get columns => ModulesGameTeleColumnsTerms._(_emit);
  ModulesGameTeleFieldsTerms<R> get fields => ModulesGameTeleFieldsTerms._(_emit);
  ModulesGameTeleTitlesTerms<R> get titles => ModulesGameTeleTitlesTerms._(_emit);
}

extension type ModulesGameTeleColumnsTerms<R>._(_Emit<R> _emit) {
  R get map => _emit(FoxyMessageId.modulesGameTeleColumnsMap);
  R get orientation => _emit(FoxyMessageId.modulesGameTeleColumnsOrientation);
  R get xCoordinates => _emit(FoxyMessageId.modulesGameTeleColumnsXCoordinates);
  R get yCoordinates => _emit(FoxyMessageId.modulesGameTeleColumnsYCoordinates);
  R get zCoordinates => _emit(FoxyMessageId.modulesGameTeleColumnsZCoordinates);
}

extension type ModulesGameTeleFieldsTerms<R>._(_Emit<R> _emit) {
  R get id => _emit(FoxyMessageId.modulesGameTeleFieldsId);
  R get map => _emit(FoxyMessageId.modulesGameTeleFieldsMap);
  R get name => _emit(FoxyMessageId.modulesGameTeleFieldsName);
  R get orientation => _emit(FoxyMessageId.modulesGameTeleFieldsOrientation);
  R get positionX => _emit(FoxyMessageId.modulesGameTeleFieldsPositionX);
  R get positionY => _emit(FoxyMessageId.modulesGameTeleFieldsPositionY);
  R get positionZ => _emit(FoxyMessageId.modulesGameTeleFieldsPositionZ);
}

extension type ModulesGameTeleTitlesTerms<R>._(_Emit<R> _emit) {
  R get targetCoordinates => _emit(FoxyMessageId.modulesGameTeleTitlesTargetCoordinates);
}

extension type ModulesGemPropertyTerms<R>._(_Emit<R> _emit) {
  ModulesGemPropertyColumnsTerms<R> get columns => ModulesGemPropertyColumnsTerms._(_emit);
  ModulesGemPropertyFieldsTerms<R> get fields => ModulesGemPropertyFieldsTerms._(_emit);
}

extension type ModulesGemPropertyColumnsTerms<R>._(_Emit<R> _emit) {
  R get itemEnchantment => _emit(FoxyMessageId.modulesGemPropertyColumnsItemEnchantment);
  R get jewelColour => _emit(FoxyMessageId.modulesGemPropertyColumnsJewelColour);
}

extension type ModulesGemPropertyFieldsTerms<R>._(_Emit<R> _emit) {
  R get enchantID => _emit(FoxyMessageId.modulesGemPropertyFieldsEnchantID);
  R get id => _emit(FoxyMessageId.modulesGemPropertyFieldsId);
  R get maxcountinv => _emit(FoxyMessageId.modulesGemPropertyFieldsMaxcountinv);
  R get maxcountitem => _emit(FoxyMessageId.modulesGemPropertyFieldsMaxcountitem);
  R get type => _emit(FoxyMessageId.modulesGemPropertyFieldsType);
}

extension type ModulesGlyphPropertyTerms<R>._(_Emit<R> _emit) {
  ModulesGlyphPropertyColumnsTerms<R> get columns => ModulesGlyphPropertyColumnsTerms._(_emit);
  ModulesGlyphPropertyFieldsTerms<R> get fields => ModulesGlyphPropertyFieldsTerms._(_emit);
}

extension type ModulesGlyphPropertyColumnsTerms<R>._(_Emit<R> _emit) {
  R get magicDescription => _emit(FoxyMessageId.modulesGlyphPropertyColumnsMagicDescription);
  R get sculptureType => _emit(FoxyMessageId.modulesGlyphPropertyColumnsSculptureType);
  R get spell => _emit(FoxyMessageId.modulesGlyphPropertyColumnsSpell);
}

extension type ModulesGlyphPropertyFieldsTerms<R>._(_Emit<R> _emit) {
  R get glyphSlotFlags => _emit(FoxyMessageId.modulesGlyphPropertyFieldsGlyphSlotFlags);
  R get id => _emit(FoxyMessageId.modulesGlyphPropertyFieldsId);
  R get spellID => _emit(FoxyMessageId.modulesGlyphPropertyFieldsSpellID);
  R get spellIconID => _emit(FoxyMessageId.modulesGlyphPropertyFieldsSpellIconID);
}

extension type ModulesGossipMenuTerms<R>._(_Emit<R> _emit) {
  ModulesGossipMenuColumnsTerms<R> get columns => ModulesGossipMenuColumnsTerms._(_emit);
  ModulesGossipMenuFieldsTerms<R> get fields => ModulesGossipMenuFieldsTerms._(_emit);
  R get optionsAndConfirmationText => _emit(FoxyMessageId.modulesGossipMenuOptionsAndConfirmationText);
  ModulesGossipMenuTitlesTerms<R> get titles => ModulesGossipMenuTitlesTerms._(_emit);
}

extension type ModulesGossipMenuColumnsTerms<R>._(_Emit<R> _emit) {
  R get icon => _emit(FoxyMessageId.modulesGossipMenuColumnsIcon);
  R get optionId => _emit(FoxyMessageId.modulesGossipMenuColumnsOptionId);
  R get requiredNpcLogo => _emit(FoxyMessageId.modulesGossipMenuColumnsRequiredNpcLogo);
  R get targetMenuId => _emit(FoxyMessageId.modulesGossipMenuColumnsTargetMenuId);
  R get text => _emit(FoxyMessageId.modulesGossipMenuColumnsText);
  R get textNumbering => _emit(FoxyMessageId.modulesGossipMenuColumnsTextNumbering);
  R get type => _emit(FoxyMessageId.modulesGossipMenuColumnsType);
}

extension type ModulesGossipMenuFieldsTerms<R>._(_Emit<R> _emit) {
  R get actionPoiId => _emit(FoxyMessageId.modulesGossipMenuFieldsActionPoiId);
  R get boxBroadcastTextId => _emit(FoxyMessageId.modulesGossipMenuFieldsBoxBroadcastTextId);
  R get boxCoded => _emit(FoxyMessageId.modulesGossipMenuFieldsBoxCoded);
  R get boxMoney => _emit(FoxyMessageId.modulesGossipMenuFieldsBoxMoney);
  R get boxText => _emit(FoxyMessageId.modulesGossipMenuFieldsBoxText);
  R get menuId => _emit(FoxyMessageId.modulesGossipMenuFieldsMenuId);
  R get optionBroadcastTextId => _emit(FoxyMessageId.modulesGossipMenuFieldsOptionBroadcastTextId);
  R get optionIcon => _emit(FoxyMessageId.modulesGossipMenuFieldsOptionIcon);
  R get optionId => _emit(FoxyMessageId.modulesGossipMenuFieldsOptionId);
  R get optionNpcFlag => _emit(FoxyMessageId.modulesGossipMenuFieldsOptionNpcFlag);
  R get optionText => _emit(FoxyMessageId.modulesGossipMenuFieldsOptionText);
  R get optionType => _emit(FoxyMessageId.modulesGossipMenuFieldsOptionType);
  R get textId => _emit(FoxyMessageId.modulesGossipMenuFieldsTextId);
  R get verifiedBuild => _emit(FoxyMessageId.modulesGossipMenuFieldsVerifiedBuild);
}

extension type ModulesGossipMenuTitlesTerms<R>._(_Emit<R> _emit) {
  R get editOptions => _emit(FoxyMessageId.modulesGossipMenuTitlesEditOptions);
  R get newOptions => _emit(FoxyMessageId.modulesGossipMenuTitlesNewOptions);
}

extension type ModulesGossipMenuOptionTerms<R>._(_Emit<R> _emit) {
  ModulesGossipMenuOptionColumnsTerms<R> get columns => ModulesGossipMenuOptionColumnsTerms._(_emit);
  ModulesGossipMenuOptionFieldsTerms<R> get fields => ModulesGossipMenuOptionFieldsTerms._(_emit);
  ModulesGossipMenuOptionTitlesTerms<R> get titles => ModulesGossipMenuOptionTitlesTerms._(_emit);
}

extension type ModulesGossipMenuOptionColumnsTerms<R>._(_Emit<R> _emit) {
  R get menuId => _emit(FoxyMessageId.modulesGossipMenuOptionColumnsMenuId);
  R get optionId => _emit(FoxyMessageId.modulesGossipMenuOptionColumnsOptionId);
  R get optionText => _emit(FoxyMessageId.modulesGossipMenuOptionColumnsOptionText);
  R get targetMenuId => _emit(FoxyMessageId.modulesGossipMenuOptionColumnsTargetMenuId);
  R get type => _emit(FoxyMessageId.modulesGossipMenuOptionColumnsType);
}

extension type ModulesGossipMenuOptionFieldsTerms<R>._(_Emit<R> _emit) {
  R get actionMenuId => _emit(FoxyMessageId.modulesGossipMenuOptionFieldsActionMenuId);
  R get actionParameter => _emit(FoxyMessageId.modulesGossipMenuOptionFieldsActionParameter);
  R get actionPoiId => _emit(FoxyMessageId.modulesGossipMenuOptionFieldsActionPoiId);
  R get boxBroadcastTextId => _emit(FoxyMessageId.modulesGossipMenuOptionFieldsBoxBroadcastTextId);
  R get boxCoded => _emit(FoxyMessageId.modulesGossipMenuOptionFieldsBoxCoded);
  R get boxMoney => _emit(FoxyMessageId.modulesGossipMenuOptionFieldsBoxMoney);
  R get boxText => _emit(FoxyMessageId.modulesGossipMenuOptionFieldsBoxText);
  R get menuId => _emit(FoxyMessageId.modulesGossipMenuOptionFieldsMenuId);
  R get optionBroadcastTextId => _emit(FoxyMessageId.modulesGossipMenuOptionFieldsOptionBroadcastTextId);
  R get optionIcon => _emit(FoxyMessageId.modulesGossipMenuOptionFieldsOptionIcon);
  R get optionId => _emit(FoxyMessageId.modulesGossipMenuOptionFieldsOptionId);
  R get optionNpcFlag => _emit(FoxyMessageId.modulesGossipMenuOptionFieldsOptionNpcFlag);
  R get optionText => _emit(FoxyMessageId.modulesGossipMenuOptionFieldsOptionText);
  R get optionType => _emit(FoxyMessageId.modulesGossipMenuOptionFieldsOptionType);
  R get vendorListId => _emit(FoxyMessageId.modulesGossipMenuOptionFieldsVendorListId);
  R get verifiedBuild => _emit(FoxyMessageId.modulesGossipMenuOptionFieldsVerifiedBuild);
}

extension type ModulesGossipMenuOptionTitlesTerms<R>._(_Emit<R> _emit) {
  R get optionsAndConfirmationText => _emit(FoxyMessageId.modulesGossipMenuOptionTitlesOptionsAndConfirmationText);
}

extension type ModulesHolidayTerms<R>._(_Emit<R> _emit) {
  ModulesHolidayColumnsTerms<R> get columns => ModulesHolidayColumnsTerms._(_emit);
  ModulesHolidayFieldsTerms<R> get fields => ModulesHolidayFieldsTerms._(_emit);
  ModulesHolidayTitlesTerms<R> get titles => ModulesHolidayTitlesTerms._(_emit);
}

extension type ModulesHolidayColumnsTerms<R>._(_Emit<R> _emit) {
  R get calendarTextureFile => _emit(FoxyMessageId.modulesHolidayColumnsCalendarTextureFile);
  R get holidayNameId => _emit(FoxyMessageId.modulesHolidayColumnsHolidayNameId);
}

extension type ModulesHolidayFieldsTerms<R>._(_Emit<R> _emit) {
  R get calendarFilterType => _emit(FoxyMessageId.modulesHolidayFieldsCalendarFilterType);
  R get flags => _emit(FoxyMessageId.modulesHolidayFieldsFlags);
  R get flags0 => _emit(FoxyMessageId.modulesHolidayFieldsFlags0);
  R get flags1 => _emit(FoxyMessageId.modulesHolidayFieldsFlags1);
  R get flags2 => _emit(FoxyMessageId.modulesHolidayFieldsFlags2);
  R get flags3 => _emit(FoxyMessageId.modulesHolidayFieldsFlags3);
  R get flags4 => _emit(FoxyMessageId.modulesHolidayFieldsFlags4);
  R get flags5 => _emit(FoxyMessageId.modulesHolidayFieldsFlags5);
  R get flags6 => _emit(FoxyMessageId.modulesHolidayFieldsFlags6);
  R get flags7 => _emit(FoxyMessageId.modulesHolidayFieldsFlags7);
  R get flags8 => _emit(FoxyMessageId.modulesHolidayFieldsFlags8);
  R get flags9 => _emit(FoxyMessageId.modulesHolidayFieldsFlags9);
  R get holidayDescriptionId => _emit(FoxyMessageId.modulesHolidayFieldsHolidayDescriptionId);
  R get holidayNameId => _emit(FoxyMessageId.modulesHolidayFieldsHolidayNameId);
  R get id => _emit(FoxyMessageId.modulesHolidayFieldsId);
  R get looping => _emit(FoxyMessageId.modulesHolidayFieldsLooping);
  R get priority => _emit(FoxyMessageId.modulesHolidayFieldsPriority);
  R get region => _emit(FoxyMessageId.modulesHolidayFieldsRegion);
  R get textureFileName => _emit(FoxyMessageId.modulesHolidayFieldsTextureFileName);
  R get value0 => _emit(FoxyMessageId.modulesHolidayFieldsValue0);
  R get value02 => _emit(FoxyMessageId.modulesHolidayFieldsValue02);
  R get value1 => _emit(FoxyMessageId.modulesHolidayFieldsValue1);
  R get value10 => _emit(FoxyMessageId.modulesHolidayFieldsValue10);
  R get value11 => _emit(FoxyMessageId.modulesHolidayFieldsValue11);
  R get value110 => _emit(FoxyMessageId.modulesHolidayFieldsValue110);
  R get value12 => _emit(FoxyMessageId.modulesHolidayFieldsValue12);
  R get value13 => _emit(FoxyMessageId.modulesHolidayFieldsValue13);
  R get value14 => _emit(FoxyMessageId.modulesHolidayFieldsValue14);
  R get value15 => _emit(FoxyMessageId.modulesHolidayFieldsValue15);
  R get value16 => _emit(FoxyMessageId.modulesHolidayFieldsValue16);
  R get value17 => _emit(FoxyMessageId.modulesHolidayFieldsValue17);
  R get value18 => _emit(FoxyMessageId.modulesHolidayFieldsValue18);
  R get value19 => _emit(FoxyMessageId.modulesHolidayFieldsValue19);
  R get value2 => _emit(FoxyMessageId.modulesHolidayFieldsValue2);
  R get value20 => _emit(FoxyMessageId.modulesHolidayFieldsValue20);
  R get value21 => _emit(FoxyMessageId.modulesHolidayFieldsValue21);
  R get value22 => _emit(FoxyMessageId.modulesHolidayFieldsValue22);
  R get value23 => _emit(FoxyMessageId.modulesHolidayFieldsValue23);
  R get value24 => _emit(FoxyMessageId.modulesHolidayFieldsValue24);
  R get value25 => _emit(FoxyMessageId.modulesHolidayFieldsValue25);
  R get value26 => _emit(FoxyMessageId.modulesHolidayFieldsValue26);
  R get value3 => _emit(FoxyMessageId.modulesHolidayFieldsValue3);
  R get value32 => _emit(FoxyMessageId.modulesHolidayFieldsValue32);
  R get value4 => _emit(FoxyMessageId.modulesHolidayFieldsValue4);
  R get value42 => _emit(FoxyMessageId.modulesHolidayFieldsValue42);
  R get value5 => _emit(FoxyMessageId.modulesHolidayFieldsValue5);
  R get value52 => _emit(FoxyMessageId.modulesHolidayFieldsValue52);
  R get value6 => _emit(FoxyMessageId.modulesHolidayFieldsValue6);
  R get value62 => _emit(FoxyMessageId.modulesHolidayFieldsValue62);
  R get value7 => _emit(FoxyMessageId.modulesHolidayFieldsValue7);
  R get value72 => _emit(FoxyMessageId.modulesHolidayFieldsValue72);
  R get value8 => _emit(FoxyMessageId.modulesHolidayFieldsValue8);
  R get value82 => _emit(FoxyMessageId.modulesHolidayFieldsValue82);
  R get value9 => _emit(FoxyMessageId.modulesHolidayFieldsValue9);
  R get value92 => _emit(FoxyMessageId.modulesHolidayFieldsValue92);
}

extension type ModulesHolidayTitlesTerms<R>._(_Emit<R> _emit) {
  R get organisation => _emit(FoxyMessageId.modulesHolidayTitlesOrganisation);
  R get periodDurationHours => _emit(FoxyMessageId.modulesHolidayTitlesPeriodDurationHours);
  R get triggerDateEncoding => _emit(FoxyMessageId.modulesHolidayTitlesTriggerDateEncoding);
}

extension type ModulesInstanceTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesInstanceTemplateColumnsTerms<R> get columns => ModulesInstanceTemplateColumnsTerms._(_emit);
  ModulesInstanceTemplateFieldsTerms<R> get fields => ModulesInstanceTemplateFieldsTerms._(_emit);
}

extension type ModulesInstanceTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get allowMounts => _emit(FoxyMessageId.modulesInstanceTemplateColumnsAllowMounts);
  R get fatherMap => _emit(FoxyMessageId.modulesInstanceTemplateColumnsFatherMap);
  R get mapName => _emit(FoxyMessageId.modulesInstanceTemplateColumnsMapName);
  R get mapNumber => _emit(FoxyMessageId.modulesInstanceTemplateColumnsMapNumber);
  R get script => _emit(FoxyMessageId.modulesInstanceTemplateColumnsScript);
}

extension type ModulesInstanceTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get allowMount => _emit(FoxyMessageId.modulesInstanceTemplateFieldsAllowMount);
  R get map => _emit(FoxyMessageId.modulesInstanceTemplateFieldsMap);
  R get parent => _emit(FoxyMessageId.modulesInstanceTemplateFieldsParent);
  R get script => _emit(FoxyMessageId.modulesInstanceTemplateFieldsScript);
}

extension type ModulesItemDisplayInfoTerms<R>._(_Emit<R> _emit) {
  ModulesItemDisplayInfoColumnsTerms<R> get columns => ModulesItemDisplayInfoColumnsTerms._(_emit);
  ModulesItemDisplayInfoFieldsTerms<R> get fields => ModulesItemDisplayInfoFieldsTerms._(_emit);
  ModulesItemDisplayInfoTitlesTerms<R> get titles => ModulesItemDisplayInfoTitlesTerms._(_emit);
}

extension type ModulesItemDisplayInfoColumnsTerms<R>._(_Emit<R> _emit) {
  R get modelName => _emit(FoxyMessageId.modulesItemDisplayInfoColumnsModelName);
  R get objectIcon => _emit(FoxyMessageId.modulesItemDisplayInfoColumnsObjectIcon);
}

extension type ModulesItemDisplayInfoFieldsTerms<R>._(_Emit<R> _emit) {
  R get femaleHelmVisible => _emit(FoxyMessageId.modulesItemDisplayInfoFieldsFemaleHelmVisible);
  R get flags => _emit(FoxyMessageId.modulesItemDisplayInfoFieldsFlags);
  R get footpad => _emit(FoxyMessageId.modulesItemDisplayInfoFieldsFootpad);
  R get groupSoundIndex => _emit(FoxyMessageId.modulesItemDisplayInfoFieldsGroupSoundIndex);
  R get handpad => _emit(FoxyMessageId.modulesItemDisplayInfoFieldsHandpad);
  R get helmetSVisible => _emit(FoxyMessageId.modulesItemDisplayInfoFieldsHelmetSVisible);
  R get id => _emit(FoxyMessageId.modulesItemDisplayInfoFieldsId);
  R get itemVisual => _emit(FoxyMessageId.modulesItemDisplayInfoFieldsItemVisual);
  R get leftModel => _emit(FoxyMessageId.modulesItemDisplayInfoFieldsLeftModel);
  R get leftModelSticker => _emit(FoxyMessageId.modulesItemDisplayInfoFieldsLeftModelSticker);
  R get lowerArmPap => _emit(FoxyMessageId.modulesItemDisplayInfoFieldsLowerArmPap);
  R get lowerLegPixmap => _emit(FoxyMessageId.modulesItemDisplayInfoFieldsLowerLegPixmap);
  R get lowerTorsoTexture => _emit(FoxyMessageId.modulesItemDisplayInfoFieldsLowerTorsoTexture);
  R get mainIcon => _emit(FoxyMessageId.modulesItemDisplayInfoFieldsMainIcon);
  R get particleColorId => _emit(FoxyMessageId.modulesItemDisplayInfoFieldsParticleColorId);
  R get rightModel => _emit(FoxyMessageId.modulesItemDisplayInfoFieldsRightModel);
  R get rightModelTab => _emit(FoxyMessageId.modulesItemDisplayInfoFieldsRightModelTab);
  R get spellVisualId => _emit(FoxyMessageId.modulesItemDisplayInfoFieldsSpellVisualId);
  R get subIcon => _emit(FoxyMessageId.modulesItemDisplayInfoFieldsSubIcon);
  R get topArmMap => _emit(FoxyMessageId.modulesItemDisplayInfoFieldsTopArmMap);
  R get topLegSticker => _emit(FoxyMessageId.modulesItemDisplayInfoFieldsTopLegSticker);
  R get upperTorsoTexture => _emit(FoxyMessageId.modulesItemDisplayInfoFieldsUpperTorsoTexture);
  R get value0 => _emit(FoxyMessageId.modulesItemDisplayInfoFieldsValue0);
  R get value1 => _emit(FoxyMessageId.modulesItemDisplayInfoFieldsValue1);
  R get value2 => _emit(FoxyMessageId.modulesItemDisplayInfoFieldsValue2);
}

extension type ModulesItemDisplayInfoTitlesTerms<R>._(_Emit<R> _emit) {
  R get armourPatches => _emit(FoxyMessageId.modulesItemDisplayInfoTitlesArmourPatches);
  R get geometryAndHelmets => _emit(FoxyMessageId.modulesItemDisplayInfoTitlesGeometryAndHelmets);
  R get iconsAndModels => _emit(FoxyMessageId.modulesItemDisplayInfoTitlesIconsAndModels);
}

extension type ModulesItemEnchantmentTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesItemEnchantmentTemplateColumnsTerms<R> get columns => ModulesItemEnchantmentTemplateColumnsTerms._(_emit);
  ModulesItemEnchantmentTemplateFieldsTerms<R> get fields => ModulesItemEnchantmentTemplateFieldsTerms._(_emit);
}

extension type ModulesItemEnchantmentTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(FoxyMessageId.modulesItemEnchantmentTemplateColumnsChance);
  R get iD => _emit(FoxyMessageId.modulesItemEnchantmentTemplateColumnsID);
  R get phraseId => _emit(FoxyMessageId.modulesItemEnchantmentTemplateColumnsPhraseId);
  R get referenceType => _emit(FoxyMessageId.modulesItemEnchantmentTemplateColumnsReferenceType);
  R get threadName => _emit(FoxyMessageId.modulesItemEnchantmentTemplateColumnsThreadName);
}

extension type ModulesItemEnchantmentTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get affixId => _emit(FoxyMessageId.modulesItemEnchantmentTemplateFieldsAffixId);
  R get chance => _emit(FoxyMessageId.modulesItemEnchantmentTemplateFieldsChance);
  R get ench => _emit(FoxyMessageId.modulesItemEnchantmentTemplateFieldsEnch);
  R get entry => _emit(FoxyMessageId.modulesItemEnchantmentTemplateFieldsEntry);
  R get randomSuffix => _emit(FoxyMessageId.modulesItemEnchantmentTemplateFieldsRandomSuffix);
}

extension type ModulesItemExtendedCostTerms<R>._(_Emit<R> _emit) {
  ModulesItemExtendedCostColumnsTerms<R> get columns => ModulesItemExtendedCostColumnsTerms._(_emit);
  ModulesItemExtendedCostFieldsTerms<R> get fields => ModulesItemExtendedCostFieldsTerms._(_emit);
  R get firstItem => _emit(FoxyMessageId.modulesItemExtendedCostFirstItem);
  R get secondItem => _emit(FoxyMessageId.modulesItemExtendedCostSecondItem);
  ModulesItemExtendedCostTitlesTerms<R> get titles => ModulesItemExtendedCostTitlesTerms._(_emit);
}

extension type ModulesItemExtendedCostColumnsTerms<R>._(_Emit<R> _emit) {
  R get arenaPoints => _emit(FoxyMessageId.modulesItemExtendedCostColumnsArenaPoints);
  R get firstItemCount => _emit(FoxyMessageId.modulesItemExtendedCostColumnsFirstItemCount);
  R get honours => _emit(FoxyMessageId.modulesItemExtendedCostColumnsHonours);
  R get secondItemCount => _emit(FoxyMessageId.modulesItemExtendedCostColumnsSecondItemCount);
}

extension type ModulesItemExtendedCostFieldsTerms<R>._(_Emit<R> _emit) {
  R get arenaBracket => _emit(FoxyMessageId.modulesItemExtendedCostFieldsArenaBracket);
  R get arenaPoints => _emit(FoxyMessageId.modulesItemExtendedCostFieldsArenaPoints);
  R get honorPoints => _emit(FoxyMessageId.modulesItemExtendedCostFieldsHonorPoints);
  R get id => _emit(FoxyMessageId.modulesItemExtendedCostFieldsId);
  R get itemCount0 => _emit(FoxyMessageId.modulesItemExtendedCostFieldsItemCount0);
  R get itemCount1 => _emit(FoxyMessageId.modulesItemExtendedCostFieldsItemCount1);
  R get itemCount2 => _emit(FoxyMessageId.modulesItemExtendedCostFieldsItemCount2);
  R get itemCount3 => _emit(FoxyMessageId.modulesItemExtendedCostFieldsItemCount3);
  R get itemCount4 => _emit(FoxyMessageId.modulesItemExtendedCostFieldsItemCount4);
  R get itemID0 => _emit(FoxyMessageId.modulesItemExtendedCostFieldsItemID0);
  R get itemID1 => _emit(FoxyMessageId.modulesItemExtendedCostFieldsItemID1);
  R get itemID2 => _emit(FoxyMessageId.modulesItemExtendedCostFieldsItemID2);
  R get itemID3 => _emit(FoxyMessageId.modulesItemExtendedCostFieldsItemID3);
  R get itemID4 => _emit(FoxyMessageId.modulesItemExtendedCostFieldsItemID4);
  R get itemPurchaseGroup => _emit(FoxyMessageId.modulesItemExtendedCostFieldsItemPurchaseGroup);
  R get requiredArenaRating => _emit(FoxyMessageId.modulesItemExtendedCostFieldsRequiredArenaRating);
}

extension type ModulesItemExtendedCostTitlesTerms<R>._(_Emit<R> _emit) {
  R get itemsRequired => _emit(FoxyMessageId.modulesItemExtendedCostTitlesItemsRequired);
  R get restrictionsAndPurchaseGroup => _emit(FoxyMessageId.modulesItemExtendedCostTitlesRestrictionsAndPurchaseGroup);
}

extension type ModulesItemRandomPropertiesTerms<R>._(_Emit<R> _emit) {
  ModulesItemRandomPropertiesColumnsTerms<R> get columns => ModulesItemRandomPropertiesColumnsTerms._(_emit);
  ModulesItemRandomPropertiesFieldsTerms<R> get fields => ModulesItemRandomPropertiesFieldsTerms._(_emit);
  ModulesItemRandomPropertiesTitlesTerms<R> get titles => ModulesItemRandomPropertiesTitlesTerms._(_emit);
}

extension type ModulesItemRandomPropertiesColumnsTerms<R>._(_Emit<R> _emit) {
  R get internalName => _emit(FoxyMessageId.modulesItemRandomPropertiesColumnsInternalName);
}

extension type ModulesItemRandomPropertiesFieldsTerms<R>._(_Emit<R> _emit) {
  R get enchanting0 => _emit(FoxyMessageId.modulesItemRandomPropertiesFieldsEnchanting0);
  R get enchanting1 => _emit(FoxyMessageId.modulesItemRandomPropertiesFieldsEnchanting1);
  R get enchanting2 => _emit(FoxyMessageId.modulesItemRandomPropertiesFieldsEnchanting2);
  R get enchanting3 => _emit(FoxyMessageId.modulesItemRandomPropertiesFieldsEnchanting3);
  R get enchanting4 => _emit(FoxyMessageId.modulesItemRandomPropertiesFieldsEnchanting4);
  R get id => _emit(FoxyMessageId.modulesItemRandomPropertiesFieldsId);
  R get name => _emit(FoxyMessageId.modulesItemRandomPropertiesFieldsName);
  R get nameLangZhCN => _emit(FoxyMessageId.modulesItemRandomPropertiesFieldsNameLangZhCN);
}

extension type ModulesItemRandomPropertiesTitlesTerms<R>._(_Emit<R> _emit) {
  R get auxiliaryEffect => _emit(FoxyMessageId.modulesItemRandomPropertiesTitlesAuxiliaryEffect);
  R get randomPropertyNameTranslations => _emit(FoxyMessageId.modulesItemRandomPropertiesTitlesRandomPropertyNameTranslations);
}

extension type ModulesItemRandomSuffixTerms<R>._(_Emit<R> _emit) {
  ModulesItemRandomSuffixColumnsTerms<R> get columns => ModulesItemRandomSuffixColumnsTerms._(_emit);
  ModulesItemRandomSuffixFieldsTerms<R> get fields => ModulesItemRandomSuffixFieldsTerms._(_emit);
  ModulesItemRandomSuffixTitlesTerms<R> get titles => ModulesItemRandomSuffixTitlesTerms._(_emit);
}

extension type ModulesItemRandomSuffixColumnsTerms<R>._(_Emit<R> _emit) {
  R get internalName => _emit(FoxyMessageId.modulesItemRandomSuffixColumnsInternalName);
}

extension type ModulesItemRandomSuffixFieldsTerms<R>._(_Emit<R> _emit) {
  R get enchanting0 => _emit(FoxyMessageId.modulesItemRandomSuffixFieldsEnchanting0);
  R get enchanting1 => _emit(FoxyMessageId.modulesItemRandomSuffixFieldsEnchanting1);
  R get enchanting2 => _emit(FoxyMessageId.modulesItemRandomSuffixFieldsEnchanting2);
  R get enchanting3 => _emit(FoxyMessageId.modulesItemRandomSuffixFieldsEnchanting3);
  R get enchanting4 => _emit(FoxyMessageId.modulesItemRandomSuffixFieldsEnchanting4);
  R get id => _emit(FoxyMessageId.modulesItemRandomSuffixFieldsId);
  R get internalName => _emit(FoxyMessageId.modulesItemRandomSuffixFieldsInternalName);
  R get nameLangZhCN => _emit(FoxyMessageId.modulesItemRandomSuffixFieldsNameLangZhCN);
  R get value0 => _emit(FoxyMessageId.modulesItemRandomSuffixFieldsValue0);
  R get value1 => _emit(FoxyMessageId.modulesItemRandomSuffixFieldsValue1);
  R get value2 => _emit(FoxyMessageId.modulesItemRandomSuffixFieldsValue2);
  R get value3 => _emit(FoxyMessageId.modulesItemRandomSuffixFieldsValue3);
  R get value4 => _emit(FoxyMessageId.modulesItemRandomSuffixFieldsValue4);
}

extension type ModulesItemRandomSuffixTitlesTerms<R>._(_Emit<R> _emit) {
  R get enchantmentsAndWeights => _emit(FoxyMessageId.modulesItemRandomSuffixTitlesEnchantmentsAndWeights);
  R get randomSuffixNameLocalizes => _emit(FoxyMessageId.modulesItemRandomSuffixTitlesRandomSuffixNameLocalizes);
}

extension type ModulesItemSetTerms<R>._(_Emit<R> _emit) {
  ModulesItemSetColumnsTerms<R> get columns => ModulesItemSetColumnsTerms._(_emit);
  ModulesItemSetFieldsTerms<R> get fields => ModulesItemSetFieldsTerms._(_emit);
  ModulesItemSetTitlesTerms<R> get titles => ModulesItemSetTitlesTerms._(_emit);
}

extension type ModulesItemSetColumnsTerms<R>._(_Emit<R> _emit) {
  R get needsSkills => _emit(FoxyMessageId.modulesItemSetColumnsNeedsSkills);
  R get reqLevel => _emit(FoxyMessageId.modulesItemSetColumnsReqLevel);
}

extension type ModulesItemSetFieldsTerms<R>._(_Emit<R> _emit) {
  R get id => _emit(FoxyMessageId.modulesItemSetFieldsId);
  R get item0 => _emit(FoxyMessageId.modulesItemSetFieldsItem0);
  R get item1 => _emit(FoxyMessageId.modulesItemSetFieldsItem1);
  R get item10 => _emit(FoxyMessageId.modulesItemSetFieldsItem10);
  R get item11 => _emit(FoxyMessageId.modulesItemSetFieldsItem11);
  R get item12 => _emit(FoxyMessageId.modulesItemSetFieldsItem12);
  R get item13 => _emit(FoxyMessageId.modulesItemSetFieldsItem13);
  R get item14 => _emit(FoxyMessageId.modulesItemSetFieldsItem14);
  R get item15 => _emit(FoxyMessageId.modulesItemSetFieldsItem15);
  R get item16 => _emit(FoxyMessageId.modulesItemSetFieldsItem16);
  R get item2 => _emit(FoxyMessageId.modulesItemSetFieldsItem2);
  R get item3 => _emit(FoxyMessageId.modulesItemSetFieldsItem3);
  R get item4 => _emit(FoxyMessageId.modulesItemSetFieldsItem4);
  R get item5 => _emit(FoxyMessageId.modulesItemSetFieldsItem5);
  R get item6 => _emit(FoxyMessageId.modulesItemSetFieldsItem6);
  R get item7 => _emit(FoxyMessageId.modulesItemSetFieldsItem7);
  R get item8 => _emit(FoxyMessageId.modulesItemSetFieldsItem8);
  R get item9 => _emit(FoxyMessageId.modulesItemSetFieldsItem9);
  R get nameLangZhCN => _emit(FoxyMessageId.modulesItemSetFieldsNameLangZhCN);
  R get requiredSkill => _emit(FoxyMessageId.modulesItemSetFieldsRequiredSkill);
  R get requiredSkillRank => _emit(FoxyMessageId.modulesItemSetFieldsRequiredSkillRank);
  R get spell0 => _emit(FoxyMessageId.modulesItemSetFieldsSpell0);
  R get spell1 => _emit(FoxyMessageId.modulesItemSetFieldsSpell1);
  R get spell2 => _emit(FoxyMessageId.modulesItemSetFieldsSpell2);
  R get spell3 => _emit(FoxyMessageId.modulesItemSetFieldsSpell3);
  R get spell4 => _emit(FoxyMessageId.modulesItemSetFieldsSpell4);
  R get spell5 => _emit(FoxyMessageId.modulesItemSetFieldsSpell5);
  R get spell6 => _emit(FoxyMessageId.modulesItemSetFieldsSpell6);
  R get spell7 => _emit(FoxyMessageId.modulesItemSetFieldsSpell7);
  R get value0 => _emit(FoxyMessageId.modulesItemSetFieldsValue0);
  R get value1 => _emit(FoxyMessageId.modulesItemSetFieldsValue1);
  R get value2 => _emit(FoxyMessageId.modulesItemSetFieldsValue2);
  R get value3 => _emit(FoxyMessageId.modulesItemSetFieldsValue3);
  R get value4 => _emit(FoxyMessageId.modulesItemSetFieldsValue4);
  R get value5 => _emit(FoxyMessageId.modulesItemSetFieldsValue5);
  R get value6 => _emit(FoxyMessageId.modulesItemSetFieldsValue6);
  R get value7 => _emit(FoxyMessageId.modulesItemSetFieldsValue7);
}

extension type ModulesItemSetTitlesTerms<R>._(_Emit<R> _emit) {
  R get localizePackageNames => _emit(FoxyMessageId.modulesItemSetTitlesLocalizePackageNames);
  R get packageEffects => _emit(FoxyMessageId.modulesItemSetTitlesPackageEffects);
  R get packages => _emit(FoxyMessageId.modulesItemSetTitlesPackages);
}

extension type ModulesItemTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesItemTemplateColumnsTerms<R> get columns => ModulesItemTemplateColumnsTerms._(_emit);
  ModulesItemTemplateFieldsTerms<R> get fields => ModulesItemTemplateFieldsTerms._(_emit);
  R get no => _emit(FoxyMessageId.modulesItemTemplateNo);
  R quoteDropTemplate(String reference) => _emit(FoxyMessageId.modulesItemTemplateQuoteDropTemplate, [reference]);
  ModulesItemTemplateTitlesTerms<R> get titles => ModulesItemTemplateTitlesTerms._(_emit);
  R get unknown => _emit(FoxyMessageId.modulesItemTemplateUnknown);
  R get yes => _emit(FoxyMessageId.modulesItemTemplateYes);
}

extension type ModulesItemTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(FoxyMessageId.modulesItemTemplateColumnsChance);
  R get count => _emit(FoxyMessageId.modulesItemTemplateColumnsCount);
  R get group => _emit(FoxyMessageId.modulesItemTemplateColumnsGroup);
  R get itemId => _emit(FoxyMessageId.modulesItemTemplateColumnsItemId);
  R get itemLevel => _emit(FoxyMessageId.modulesItemTemplateColumnsItemLevel);
  R get itemName => _emit(FoxyMessageId.modulesItemTemplateColumnsItemName);
  R get labelClass => _emit(FoxyMessageId.modulesItemTemplateColumnsLabelClass);
  R get quest => _emit(FoxyMessageId.modulesItemTemplateColumnsQuest);
  R get reqLevel => _emit(FoxyMessageId.modulesItemTemplateColumnsReqLevel);
  R get slot => _emit(FoxyMessageId.modulesItemTemplateColumnsSlot);
  R get subclass => _emit(FoxyMessageId.modulesItemTemplateColumnsSubclass);
}

extension type ModulesItemTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get allowableClass => _emit(FoxyMessageId.modulesItemTemplateFieldsAllowableClass);
  R get allowableRace => _emit(FoxyMessageId.modulesItemTemplateFieldsAllowableRace);
  R get ammoType => _emit(FoxyMessageId.modulesItemTemplateFieldsAmmoType);
  R get arcaneres => _emit(FoxyMessageId.modulesItemTemplateFieldsArcaneres);
  R get area => _emit(FoxyMessageId.modulesItemTemplateFieldsArea);
  R get armor => _emit(FoxyMessageId.modulesItemTemplateFieldsArmor);
  R get armorDamageModifier => _emit(FoxyMessageId.modulesItemTemplateFieldsArmorDamageModifier);
  R get bagFamily => _emit(FoxyMessageId.modulesItemTemplateFieldsBagFamily);
  R get block => _emit(FoxyMessageId.modulesItemTemplateFieldsBlock);
  R get bonding => _emit(FoxyMessageId.modulesItemTemplateFieldsBonding);
  R get buyCount => _emit(FoxyMessageId.modulesItemTemplateFieldsBuyCount);
  R get buyPrice => _emit(FoxyMessageId.modulesItemTemplateFieldsBuyPrice);
  R get category => _emit(FoxyMessageId.modulesItemTemplateFieldsCategory);
  R get categoryCooldown => _emit(FoxyMessageId.modulesItemTemplateFieldsCategoryCooldown);
  R get chance => _emit(FoxyMessageId.modulesItemTemplateFieldsChance);
  R get charges => _emit(FoxyMessageId.modulesItemTemplateFieldsCharges);
  R get className => _emit(FoxyMessageId.modulesItemTemplateFieldsClassName);
  R get comment => _emit(FoxyMessageId.modulesItemTemplateFieldsComment);
  R get containerSlots => _emit(FoxyMessageId.modulesItemTemplateFieldsContainerSlots);
  R get cooldown => _emit(FoxyMessageId.modulesItemTemplateFieldsCooldown);
  R get delay => _emit(FoxyMessageId.modulesItemTemplateFieldsDelay);
  R get description => _emit(FoxyMessageId.modulesItemTemplateFieldsDescription);
  R get disenchantID => _emit(FoxyMessageId.modulesItemTemplateFieldsDisenchantID);
  R get displayId => _emit(FoxyMessageId.modulesItemTemplateFieldsDisplayId);
  R get dmgType1 => _emit(FoxyMessageId.modulesItemTemplateFieldsDmgType1);
  R get dmgType2 => _emit(FoxyMessageId.modulesItemTemplateFieldsDmgType2);
  R get dmgmax1 => _emit(FoxyMessageId.modulesItemTemplateFieldsDmgmax1);
  R get dmgmax2 => _emit(FoxyMessageId.modulesItemTemplateFieldsDmgmax2);
  R get dmgmin1 => _emit(FoxyMessageId.modulesItemTemplateFieldsDmgmin1);
  R get dmgmin2 => _emit(FoxyMessageId.modulesItemTemplateFieldsDmgmin2);
  R get duration => _emit(FoxyMessageId.modulesItemTemplateFieldsDuration);
  R get entry => _emit(FoxyMessageId.modulesItemTemplateFieldsEntry);
  R get fireres => _emit(FoxyMessageId.modulesItemTemplateFieldsFireres);
  R firstType(String firstNumber) => _emit(FoxyMessageId.modulesItemTemplateFieldsFirstType, [firstNumber]);
  R firstValue(String firstNumber) => _emit(FoxyMessageId.modulesItemTemplateFieldsFirstValue, [firstNumber]);
  R get flags => _emit(FoxyMessageId.modulesItemTemplateFieldsFlags);
  R get flagsCustom => _emit(FoxyMessageId.modulesItemTemplateFieldsFlagsCustom);
  R get flagsExtra => _emit(FoxyMessageId.modulesItemTemplateFieldsFlagsExtra);
  R get foodType => _emit(FoxyMessageId.modulesItemTemplateFieldsFoodType);
  R get frostres => _emit(FoxyMessageId.modulesItemTemplateFieldsFrostres);
  R get gemProperties => _emit(FoxyMessageId.modulesItemTemplateFieldsGemProperties);
  R get groupId => _emit(FoxyMessageId.modulesItemTemplateFieldsGroupId);
  R get holidayId => _emit(FoxyMessageId.modulesItemTemplateFieldsHolidayId);
  R get holyres => _emit(FoxyMessageId.modulesItemTemplateFieldsHolyres);
  R get inventoryType => _emit(FoxyMessageId.modulesItemTemplateFieldsInventoryType);
  R get item => _emit(FoxyMessageId.modulesItemTemplateFieldsItem);
  R get itemLevel => _emit(FoxyMessageId.modulesItemTemplateFieldsItemLevel);
  R get itemLimitCategory => _emit(FoxyMessageId.modulesItemTemplateFieldsItemLimitCategory);
  R get itemset => _emit(FoxyMessageId.modulesItemTemplateFieldsItemset);
  R get languageId => _emit(FoxyMessageId.modulesItemTemplateFieldsLanguageId);
  R get lockid => _emit(FoxyMessageId.modulesItemTemplateFieldsLockid);
  R get lootEntry => _emit(FoxyMessageId.modulesItemTemplateFieldsLootEntry);
  R get lootItemId => _emit(FoxyMessageId.modulesItemTemplateFieldsLootItemId);
  R get lootMode => _emit(FoxyMessageId.modulesItemTemplateFieldsLootMode);
  R get mapId => _emit(FoxyMessageId.modulesItemTemplateFieldsMapId);
  R get material => _emit(FoxyMessageId.modulesItemTemplateFieldsMaterial);
  R get maxCount => _emit(FoxyMessageId.modulesItemTemplateFieldsMaxCount);
  R get maxDurability => _emit(FoxyMessageId.modulesItemTemplateFieldsMaxDurability);
  R get maxMoneyLoot => _emit(FoxyMessageId.modulesItemTemplateFieldsMaxMoneyLoot);
  R get maxOwned => _emit(FoxyMessageId.modulesItemTemplateFieldsMaxOwned);
  R get minCount => _emit(FoxyMessageId.modulesItemTemplateFieldsMinCount);
  R get minMoneyLoot => _emit(FoxyMessageId.modulesItemTemplateFieldsMinMoneyLoot);
  R get name => _emit(FoxyMessageId.modulesItemTemplateFieldsName);
  R get natureres => _emit(FoxyMessageId.modulesItemTemplateFieldsNatureres);
  R get pageMaterial => _emit(FoxyMessageId.modulesItemTemplateFieldsPageMaterial);
  R get pageText => _emit(FoxyMessageId.modulesItemTemplateFieldsPageText);
  R get ppmRate => _emit(FoxyMessageId.modulesItemTemplateFieldsPpmRate);
  R get quality => _emit(FoxyMessageId.modulesItemTemplateFieldsQuality);
  R get questRequired => _emit(FoxyMessageId.modulesItemTemplateFieldsQuestRequired);
  R get randomProperty => _emit(FoxyMessageId.modulesItemTemplateFieldsRandomProperty);
  R get randomSuffix => _emit(FoxyMessageId.modulesItemTemplateFieldsRandomSuffix);
  R get rangedModRange => _emit(FoxyMessageId.modulesItemTemplateFieldsRangedModRange);
  R get reference => _emit(FoxyMessageId.modulesItemTemplateFieldsReference);
  R get requiredCityRank => _emit(FoxyMessageId.modulesItemTemplateFieldsRequiredCityRank);
  R get requiredDisenchantSkill => _emit(FoxyMessageId.modulesItemTemplateFieldsRequiredDisenchantSkill);
  R get requiredLevel => _emit(FoxyMessageId.modulesItemTemplateFieldsRequiredLevel);
  R get requiredReputationFaction => _emit(FoxyMessageId.modulesItemTemplateFieldsRequiredReputationFaction);
  R get requiredReputationRank => _emit(FoxyMessageId.modulesItemTemplateFieldsRequiredReputationRank);
  R get requiredSkill => _emit(FoxyMessageId.modulesItemTemplateFieldsRequiredSkill);
  R get requiredSkillRank => _emit(FoxyMessageId.modulesItemTemplateFieldsRequiredSkillRank);
  R get requiredSpell => _emit(FoxyMessageId.modulesItemTemplateFieldsRequiredSpell);
  R get requiredhonorrank => _emit(FoxyMessageId.modulesItemTemplateFieldsRequiredhonorrank);
  R get scalingStatDistribution => _emit(FoxyMessageId.modulesItemTemplateFieldsScalingStatDistribution);
  R get scalingStatValue => _emit(FoxyMessageId.modulesItemTemplateFieldsScalingStatValue);
  R get scriptName => _emit(FoxyMessageId.modulesItemTemplateFieldsScriptName);
  R secondType(String secondNumber) => _emit(FoxyMessageId.modulesItemTemplateFieldsSecondType, [secondNumber]);
  R secondValue(String secondNumber) => _emit(FoxyMessageId.modulesItemTemplateFieldsSecondValue, [secondNumber]);
  R get sellPrice => _emit(FoxyMessageId.modulesItemTemplateFieldsSellPrice);
  R get shadowres => _emit(FoxyMessageId.modulesItemTemplateFieldsShadowres);
  R get sheath => _emit(FoxyMessageId.modulesItemTemplateFieldsSheath);
  R get socketBonus => _emit(FoxyMessageId.modulesItemTemplateFieldsSocketBonus);
  R get socketColor1 => _emit(FoxyMessageId.modulesItemTemplateFieldsSocketColor1);
  R get socketColor2 => _emit(FoxyMessageId.modulesItemTemplateFieldsSocketColor2);
  R get socketColor3 => _emit(FoxyMessageId.modulesItemTemplateFieldsSocketColor3);
  R get socketContent1 => _emit(FoxyMessageId.modulesItemTemplateFieldsSocketContent1);
  R get socketContent2 => _emit(FoxyMessageId.modulesItemTemplateFieldsSocketContent2);
  R get socketContent3 => _emit(FoxyMessageId.modulesItemTemplateFieldsSocketContent3);
  R get soundOverrideSubclass => _emit(FoxyMessageId.modulesItemTemplateFieldsSoundOverrideSubclass);
  R spellNumber(String number) => _emit(FoxyMessageId.modulesItemTemplateFieldsSpellNumber, [number]);
  R get stackable => _emit(FoxyMessageId.modulesItemTemplateFieldsStackable);
  R get startquest => _emit(FoxyMessageId.modulesItemTemplateFieldsStartquest);
  R get subclass => _emit(FoxyMessageId.modulesItemTemplateFieldsSubclass);
  R get totemCategory => _emit(FoxyMessageId.modulesItemTemplateFieldsTotemCategory);
  R get trigger => _emit(FoxyMessageId.modulesItemTemplateFieldsTrigger);
  R get verifiedBuild => _emit(FoxyMessageId.modulesItemTemplateFieldsVerifiedBuild);
}

extension type ModulesItemTemplateTitlesTerms<R>._(_Emit<R> _emit) {
  R get addDrop => _emit(FoxyMessageId.modulesItemTemplateTitlesAddDrop);
  R get booksAndScripts => _emit(FoxyMessageId.modulesItemTemplateTitlesBooksAndScripts);
  R get containersAndMiscellaneous => _emit(FoxyMessageId.modulesItemTemplateTitlesContainersAndMiscellaneous);
  R get damageAndArmor => _emit(FoxyMessageId.modulesItemTemplateTitlesDamageAndArmor);
  R get editFall => _emit(FoxyMessageId.modulesItemTemplateTitlesEditFall);
  R get flags => _emit(FoxyMessageId.modulesItemTemplateTitlesFlags);
  R magicTriggerType(String number) => _emit(FoxyMessageId.modulesItemTemplateTitlesMagicTriggerType, [number]);
  R get needs => _emit(FoxyMessageId.modulesItemTemplateTitlesNeeds);
  R get pricesAndQuantities => _emit(FoxyMessageId.modulesItemTemplateTitlesPricesAndQuantities);
  R propertiesType(String firstNumber) => _emit(FoxyMessageId.modulesItemTemplateTitlesPropertiesType, [firstNumber]);
  R get resistances => _emit(FoxyMessageId.modulesItemTemplateTitlesResistances);
  R secondStatType(String secondNumber) => _emit(FoxyMessageId.modulesItemTemplateTitlesSecondStatType, [secondNumber]);
  R get setsAndRandomEnchantments => _emit(FoxyMessageId.modulesItemTemplateTitlesSetsAndRandomEnchantments);
  R get socketsAndGems => _emit(FoxyMessageId.modulesItemTemplateTitlesSocketsAndGems);
  R get spell => _emit(FoxyMessageId.modulesItemTemplateTitlesSpell);
  R get statsAndScaling => _emit(FoxyMessageId.modulesItemTemplateTitlesStatsAndScaling);
}

extension type ModulesLootTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesLootTemplateColumnsTerms<R> get columns => ModulesLootTemplateColumnsTerms._(_emit);
  ModulesLootTemplateFieldsTerms<R> get fields => ModulesLootTemplateFieldsTerms._(_emit);
  R rQuoteFallingTemplate(String reference) => _emit(FoxyMessageId.modulesLootTemplateRQuoteFallingTemplate, [reference]);
}

extension type ModulesLootTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(FoxyMessageId.modulesLootTemplateColumnsChance);
  R get groupId => _emit(FoxyMessageId.modulesLootTemplateColumnsGroupId);
  R get itemLineMarking => _emit(FoxyMessageId.modulesLootTemplateColumnsItemLineMarking);
  R get numberRange => _emit(FoxyMessageId.modulesLootTemplateColumnsNumberRange);
  R get referenceTemplates => _emit(FoxyMessageId.modulesLootTemplateColumnsReferenceTemplates);
  R get templateId => _emit(FoxyMessageId.modulesLootTemplateColumnsTemplateId);
}

extension type ModulesLootTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(FoxyMessageId.modulesLootTemplateFieldsChance);
  R get comment => _emit(FoxyMessageId.modulesLootTemplateFieldsComment);
  R get entry => _emit(FoxyMessageId.modulesLootTemplateFieldsEntry);
  R get groupId => _emit(FoxyMessageId.modulesLootTemplateFieldsGroupId);
  R get item => _emit(FoxyMessageId.modulesLootTemplateFieldsItem);
  R get lootItemId => _emit(FoxyMessageId.modulesLootTemplateFieldsLootItemId);
  R get lootMode => _emit(FoxyMessageId.modulesLootTemplateFieldsLootMode);
  R get maxCount => _emit(FoxyMessageId.modulesLootTemplateFieldsMaxCount);
  R get minCount => _emit(FoxyMessageId.modulesLootTemplateFieldsMinCount);
  R get questRequired => _emit(FoxyMessageId.modulesLootTemplateFieldsQuestRequired);
  R get reference => _emit(FoxyMessageId.modulesLootTemplateFieldsReference);
}

extension type ModulesMailLootTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesMailLootTemplateColumnsTerms<R> get columns => ModulesMailLootTemplateColumnsTerms._(_emit);
  ModulesMailLootTemplateFieldsTerms<R> get fields => ModulesMailLootTemplateFieldsTerms._(_emit);
  R rQuoteFallingTemplate(String reference) => _emit(FoxyMessageId.modulesMailLootTemplateRQuoteFallingTemplate, [reference]);
}

extension type ModulesMailLootTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(FoxyMessageId.modulesMailLootTemplateColumnsChance);
  R get itemLineMarking => _emit(FoxyMessageId.modulesMailLootTemplateColumnsItemLineMarking);
  R get mailTheme => _emit(FoxyMessageId.modulesMailLootTemplateColumnsMailTheme);
  R get maxCount => _emit(FoxyMessageId.modulesMailLootTemplateColumnsMaxCount);
  R get minCount => _emit(FoxyMessageId.modulesMailLootTemplateColumnsMinCount);
  R get referenceTemplates => _emit(FoxyMessageId.modulesMailLootTemplateColumnsReferenceTemplates);
}

extension type ModulesMailLootTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(FoxyMessageId.modulesMailLootTemplateFieldsChance);
  R get comment => _emit(FoxyMessageId.modulesMailLootTemplateFieldsComment);
  R get entry => _emit(FoxyMessageId.modulesMailLootTemplateFieldsEntry);
  R get groupId => _emit(FoxyMessageId.modulesMailLootTemplateFieldsGroupId);
  R get item => _emit(FoxyMessageId.modulesMailLootTemplateFieldsItem);
  R get lootItemId => _emit(FoxyMessageId.modulesMailLootTemplateFieldsLootItemId);
  R get lootMode => _emit(FoxyMessageId.modulesMailLootTemplateFieldsLootMode);
  R get maxCount => _emit(FoxyMessageId.modulesMailLootTemplateFieldsMaxCount);
  R get minCount => _emit(FoxyMessageId.modulesMailLootTemplateFieldsMinCount);
  R get questRequired => _emit(FoxyMessageId.modulesMailLootTemplateFieldsQuestRequired);
  R get reference => _emit(FoxyMessageId.modulesMailLootTemplateFieldsReference);
}

extension type ModulesNpcTextTerms<R>._(_Emit<R> _emit) {
  ModulesNpcTextColumnsTerms<R> get columns => ModulesNpcTextColumnsTerms._(_emit);
  ModulesNpcTextFieldsTerms<R> get fields => ModulesNpcTextFieldsTerms._(_emit);
  ModulesNpcTextTitlesTerms<R> get titles => ModulesNpcTextTitlesTerms._(_emit);
}

extension type ModulesNpcTextColumnsTerms<R>._(_Emit<R> _emit) {
  R get firstText => _emit(FoxyMessageId.modulesNpcTextColumnsFirstText);
  R get secondText => _emit(FoxyMessageId.modulesNpcTextColumnsSecondText);
}

extension type ModulesNpcTextFieldsTerms<R>._(_Emit<R> _emit) {
  R get broadcast => _emit(FoxyMessageId.modulesNpcTextFieldsBroadcast);
  R get delay1 => _emit(FoxyMessageId.modulesNpcTextFieldsDelay1);
  R get delay2 => _emit(FoxyMessageId.modulesNpcTextFieldsDelay2);
  R get delay3 => _emit(FoxyMessageId.modulesNpcTextFieldsDelay3);
  R get emote1 => _emit(FoxyMessageId.modulesNpcTextFieldsEmote1);
  R get emote2 => _emit(FoxyMessageId.modulesNpcTextFieldsEmote2);
  R get emote3 => _emit(FoxyMessageId.modulesNpcTextFieldsEmote3);
  R get id => _emit(FoxyMessageId.modulesNpcTextFieldsId);
  R get language => _emit(FoxyMessageId.modulesNpcTextFieldsLanguage);
  R get probability => _emit(FoxyMessageId.modulesNpcTextFieldsProbability);
  R get text0 => _emit(FoxyMessageId.modulesNpcTextFieldsText0);
  R get text1 => _emit(FoxyMessageId.modulesNpcTextFieldsText1);
  R get verifiedBuild => _emit(FoxyMessageId.modulesNpcTextFieldsVerifiedBuild);
}

extension type ModulesNpcTextTitlesTerms<R>._(_Emit<R> _emit) {
  R firstVariantText(String labelIndex) => _emit(FoxyMessageId.modulesNpcTextTitlesFirstVariantText, [labelIndex]);
  R group(String labelIndex) => _emit(FoxyMessageId.modulesNpcTextTitlesGroup, [labelIndex]);
  R secondVariantText(String labelIndex) => _emit(FoxyMessageId.modulesNpcTextTitlesSecondVariantText, [labelIndex]);
  R textLanguage(String labelIndex) => _emit(FoxyMessageId.modulesNpcTextTitlesTextLanguage, [labelIndex]);
}

extension type ModulesNpcVendorTerms<R>._(_Emit<R> _emit) {
  ModulesNpcVendorColumnsTerms<R> get columns => ModulesNpcVendorColumnsTerms._(_emit);
  ModulesNpcVendorFieldsTerms<R> get fields => ModulesNpcVendorFieldsTerms._(_emit);
  R get openCreatureTemplate => _emit(FoxyMessageId.modulesNpcVendorOpenCreatureTemplate);
  R get unlimited => _emit(FoxyMessageId.modulesNpcVendorUnlimited);
}

extension type ModulesNpcVendorColumnsTerms<R>._(_Emit<R> _emit) {
  R get biologicalTemplateId => _emit(FoxyMessageId.modulesNpcVendorColumnsBiologicalTemplateId);
  R get extendedCostId => _emit(FoxyMessageId.modulesNpcVendorColumnsExtendedCostId);
  R get inventoryCeiling => _emit(FoxyMessageId.modulesNpcVendorColumnsInventoryCeiling);
  R get itemOrList => _emit(FoxyMessageId.modulesNpcVendorColumnsItemOrList);
  R get sortingCommodities => _emit(FoxyMessageId.modulesNpcVendorColumnsSortingCommodities);
  R get vendorName => _emit(FoxyMessageId.modulesNpcVendorColumnsVendorName);
}

extension type ModulesNpcVendorFieldsTerms<R>._(_Emit<R> _emit) {
  R get entry => _emit(FoxyMessageId.modulesNpcVendorFieldsEntry);
  R get extendedCost => _emit(FoxyMessageId.modulesNpcVendorFieldsExtendedCost);
  R get incrtime => _emit(FoxyMessageId.modulesNpcVendorFieldsIncrtime);
  R get item => _emit(FoxyMessageId.modulesNpcVendorFieldsItem);
  R get maxcount => _emit(FoxyMessageId.modulesNpcVendorFieldsMaxcount);
  R get slot => _emit(FoxyMessageId.modulesNpcVendorFieldsSlot);
  R get verifiedBuild => _emit(FoxyMessageId.modulesNpcVendorFieldsVerifiedBuild);
}

extension type ModulesPageTextTerms<R>._(_Emit<R> _emit) {
  ModulesPageTextColumnsTerms<R> get columns => ModulesPageTextColumnsTerms._(_emit);
  ModulesPageTextFieldsTerms<R> get fields => ModulesPageTextFieldsTerms._(_emit);
}

extension type ModulesPageTextColumnsTerms<R>._(_Emit<R> _emit) {
  R get nextPageId => _emit(FoxyMessageId.modulesPageTextColumnsNextPageId);
  R get text => _emit(FoxyMessageId.modulesPageTextColumnsText);
}

extension type ModulesPageTextFieldsTerms<R>._(_Emit<R> _emit) {
  R get id => _emit(FoxyMessageId.modulesPageTextFieldsId);
  R get nextPageID => _emit(FoxyMessageId.modulesPageTextFieldsNextPageID);
  R get text => _emit(FoxyMessageId.modulesPageTextFieldsText);
  R get verifiedBuild => _emit(FoxyMessageId.modulesPageTextFieldsVerifiedBuild);
}

extension type ModulesPlayerCreateInfoTerms<R>._(_Emit<R> _emit) {
  R get addLoginApplication => _emit(FoxyMessageId.modulesPlayerCreateInfoAddLoginApplication);
  ModulesPlayerCreateInfoColumnsTerms<R> get columns => ModulesPlayerCreateInfoColumnsTerms._(_emit);
  R get editLoginApplication => _emit(FoxyMessageId.modulesPlayerCreateInfoEditLoginApplication);
  R get editorialSkills => _emit(FoxyMessageId.modulesPlayerCreateInfoEditorialSkills);
  ModulesPlayerCreateInfoFieldsTerms<R> get fields => ModulesPlayerCreateInfoFieldsTerms._(_emit);
  R get newSkills => _emit(FoxyMessageId.modulesPlayerCreateInfoNewSkills);
  ModulesPlayerCreateInfoTitlesTerms<R> get titles => ModulesPlayerCreateInfoTitlesTerms._(_emit);
}

extension type ModulesPlayerCreateInfoColumnsTerms<R>._(_Emit<R> _emit) {
  R get actions => _emit(FoxyMessageId.modulesPlayerCreateInfoColumnsActions);
  R get area => _emit(FoxyMessageId.modulesPlayerCreateInfoColumnsArea);
  R get button => _emit(FoxyMessageId.modulesPlayerCreateInfoColumnsButton);
  R get classMask => _emit(FoxyMessageId.modulesPlayerCreateInfoColumnsClassMask);
  R get comment => _emit(FoxyMessageId.modulesPlayerCreateInfoColumnsComment);
  R get coordinates => _emit(FoxyMessageId.modulesPlayerCreateInfoColumnsCoordinates);
  R get count => _emit(FoxyMessageId.modulesPlayerCreateInfoColumnsCount);
  R get itemId => _emit(FoxyMessageId.modulesPlayerCreateInfoColumnsItemId);
  R get itemName => _emit(FoxyMessageId.modulesPlayerCreateInfoColumnsItemName);
  R get labelClass => _emit(FoxyMessageId.modulesPlayerCreateInfoColumnsLabelClass);
  R get magicName => _emit(FoxyMessageId.modulesPlayerCreateInfoColumnsMagicName);
  R get map => _emit(FoxyMessageId.modulesPlayerCreateInfoColumnsMap);
  R get order => _emit(FoxyMessageId.modulesPlayerCreateInfoColumnsOrder);
  R get race => _emit(FoxyMessageId.modulesPlayerCreateInfoColumnsRace);
  R get raceMask => _emit(FoxyMessageId.modulesPlayerCreateInfoColumnsRaceMask);
  R get skill => _emit(FoxyMessageId.modulesPlayerCreateInfoColumnsSkill);
  R get skillsName => _emit(FoxyMessageId.modulesPlayerCreateInfoColumnsSkillsName);
  R get spell => _emit(FoxyMessageId.modulesPlayerCreateInfoColumnsSpell);
  R get type => _emit(FoxyMessageId.modulesPlayerCreateInfoColumnsType);
}

extension type ModulesPlayerCreateInfoFieldsTerms<R>._(_Emit<R> _emit) {
  R get actions => _emit(FoxyMessageId.modulesPlayerCreateInfoFieldsActions);
  R get amount => _emit(FoxyMessageId.modulesPlayerCreateInfoFieldsAmount);
  R get button => _emit(FoxyMessageId.modulesPlayerCreateInfoFieldsButton);
  R get classMask => _emit(FoxyMessageId.modulesPlayerCreateInfoFieldsClassMask);
  R get comment => _emit(FoxyMessageId.modulesPlayerCreateInfoFieldsComment);
  R get itemid => _emit(FoxyMessageId.modulesPlayerCreateInfoFieldsItemid);
  R get labelClass => _emit(FoxyMessageId.modulesPlayerCreateInfoFieldsLabelClass);
  R get map => _emit(FoxyMessageId.modulesPlayerCreateInfoFieldsMap);
  R get note => _emit(FoxyMessageId.modulesPlayerCreateInfoFieldsNote);
  R get orientation => _emit(FoxyMessageId.modulesPlayerCreateInfoFieldsOrientation);
  R get positionx => _emit(FoxyMessageId.modulesPlayerCreateInfoFieldsPositionx);
  R get positiony => _emit(FoxyMessageId.modulesPlayerCreateInfoFieldsPositiony);
  R get positionz => _emit(FoxyMessageId.modulesPlayerCreateInfoFieldsPositionz);
  R get race => _emit(FoxyMessageId.modulesPlayerCreateInfoFieldsRace);
  R get raceMask => _emit(FoxyMessageId.modulesPlayerCreateInfoFieldsRaceMask);
  R get rank => _emit(FoxyMessageId.modulesPlayerCreateInfoFieldsRank);
  R get skill => _emit(FoxyMessageId.modulesPlayerCreateInfoFieldsSkill);
  R get spell => _emit(FoxyMessageId.modulesPlayerCreateInfoFieldsSpell);
  R get type => _emit(FoxyMessageId.modulesPlayerCreateInfoFieldsType);
  R get zone => _emit(FoxyMessageId.modulesPlayerCreateInfoFieldsZone);
}

extension type ModulesPlayerCreateInfoTitlesTerms<R>._(_Emit<R> _emit) {
  R get addAction => _emit(FoxyMessageId.modulesPlayerCreateInfoTitlesAddAction);
  R get addCustomSpell => _emit(FoxyMessageId.modulesPlayerCreateInfoTitlesAddCustomSpell);
  R get addStartItem => _emit(FoxyMessageId.modulesPlayerCreateInfoTitlesAddStartItem);
  R get editActions => _emit(FoxyMessageId.modulesPlayerCreateInfoTitlesEditActions);
  R get editCustomSpell => _emit(FoxyMessageId.modulesPlayerCreateInfoTitlesEditCustomSpell);
  R get editStartItem => _emit(FoxyMessageId.modulesPlayerCreateInfoTitlesEditStartItem);
}

extension type ModulesPoolTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesPoolTemplateColumnsTerms<R> get columns => ModulesPoolTemplateColumnsTerms._(_emit);
  ModulesPoolTemplateFieldsTerms<R> get fields => ModulesPoolTemplateFieldsTerms._(_emit);
  ModulesPoolTemplateTitlesTerms<R> get titles => ModulesPoolTemplateTitlesTerms._(_emit);
  R get unlimited => _emit(FoxyMessageId.modulesPoolTemplateUnlimited);
  R get value => _emit(FoxyMessageId.modulesPoolTemplateValue);
}

extension type ModulesPoolTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get annotations => _emit(FoxyMessageId.modulesPoolTemplateColumnsAnnotations);
  R get biologicalGuid => _emit(FoxyMessageId.modulesPoolTemplateColumnsBiologicalGuid);
  R get creatureTemplate => _emit(FoxyMessageId.modulesPoolTemplateColumnsCreatureTemplate);
  R get koizumiDescription => _emit(FoxyMessageId.modulesPoolTemplateColumnsKoizumiDescription);
  R get objectGuid => _emit(FoxyMessageId.modulesPoolTemplateColumnsObjectGuid);
  R get objectTemplate => _emit(FoxyMessageId.modulesPoolTemplateColumnsObjectTemplate);
  R get questId => _emit(FoxyMessageId.modulesPoolTemplateColumnsQuestId);
  R get refreshCaps => _emit(FoxyMessageId.modulesPoolTemplateColumnsRefreshCaps);
  R get strengthProbability => _emit(FoxyMessageId.modulesPoolTemplateColumnsStrengthProbability);
  R get subpool => _emit(FoxyMessageId.modulesPoolTemplateColumnsSubpool);
  R get taskName => _emit(FoxyMessageId.modulesPoolTemplateColumnsTaskName);
}

extension type ModulesPoolTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(FoxyMessageId.modulesPoolTemplateFieldsChance);
  R get description => _emit(FoxyMessageId.modulesPoolTemplateFieldsDescription);
  R get entry => _emit(FoxyMessageId.modulesPoolTemplateFieldsEntry);
  R get gameObjectGuid => _emit(FoxyMessageId.modulesPoolTemplateFieldsGameObjectGuid);
  R get guid => _emit(FoxyMessageId.modulesPoolTemplateFieldsGuid);
  R get maxLimit => _emit(FoxyMessageId.modulesPoolTemplateFieldsMaxLimit);
  R get motherPool => _emit(FoxyMessageId.modulesPoolTemplateFieldsMotherPool);
  R get poolEntry => _emit(FoxyMessageId.modulesPoolTemplateFieldsPoolEntry);
  R get poolId => _emit(FoxyMessageId.modulesPoolTemplateFieldsPoolId);
  R get templateEntry => _emit(FoxyMessageId.modulesPoolTemplateFieldsTemplateEntry);
}

extension type ModulesPoolTemplateTitlesTerms<R>._(_Emit<R> _emit) {
  R get addCreatureMember => _emit(FoxyMessageId.modulesPoolTemplateTitlesAddCreatureMember);
  R get addGameObjectMember => _emit(FoxyMessageId.modulesPoolTemplateTitlesAddGameObjectMember);
  R get addSubpoolMember => _emit(FoxyMessageId.modulesPoolTemplateTitlesAddSubpoolMember);
  R get editCreatureMember => _emit(FoxyMessageId.modulesPoolTemplateTitlesEditCreatureMember);
  R get editObjectMembers => _emit(FoxyMessageId.modulesPoolTemplateTitlesEditObjectMembers);
  R get editSubpoolMember => _emit(FoxyMessageId.modulesPoolTemplateTitlesEditSubpoolMember);
  R get editTaskMember => _emit(FoxyMessageId.modulesPoolTemplateTitlesEditTaskMember);
  R get newTaskMembers => _emit(FoxyMessageId.modulesPoolTemplateTitlesNewTaskMembers);
}

extension type ModulesQuestFactionRewardTerms<R>._(_Emit<R> _emit) {
  ModulesQuestFactionRewardColumnsTerms<R> get columns => ModulesQuestFactionRewardColumnsTerms._(_emit);
  ModulesQuestFactionRewardFieldsTerms<R> get fields => ModulesQuestFactionRewardFieldsTerms._(_emit);
  ModulesQuestFactionRewardTitlesTerms<R> get titles => ModulesQuestFactionRewardTitlesTerms._(_emit);
}

extension type ModulesQuestFactionRewardColumnsTerms<R>._(_Emit<R> _emit) {
  R get conditionDifficultyId0 => _emit(FoxyMessageId.modulesQuestFactionRewardColumnsConditionDifficultyId0);
  R get conditionDifficultyId1 => _emit(FoxyMessageId.modulesQuestFactionRewardColumnsConditionDifficultyId1);
  R get conditionDifficultyId2 => _emit(FoxyMessageId.modulesQuestFactionRewardColumnsConditionDifficultyId2);
  R get conditionDifficultyId3 => _emit(FoxyMessageId.modulesQuestFactionRewardColumnsConditionDifficultyId3);
  R get conditionDifficultyId4 => _emit(FoxyMessageId.modulesQuestFactionRewardColumnsConditionDifficultyId4);
  R get conditionDifficultyId5 => _emit(FoxyMessageId.modulesQuestFactionRewardColumnsConditionDifficultyId5);
  R get conditionDifficultyId6 => _emit(FoxyMessageId.modulesQuestFactionRewardColumnsConditionDifficultyId6);
  R get conditionDifficultyId7 => _emit(FoxyMessageId.modulesQuestFactionRewardColumnsConditionDifficultyId7);
  R get conditionDifficultyId8 => _emit(FoxyMessageId.modulesQuestFactionRewardColumnsConditionDifficultyId8);
  R get conditionDifficultyId9 => _emit(FoxyMessageId.modulesQuestFactionRewardColumnsConditionDifficultyId9);
}

extension type ModulesQuestFactionRewardFieldsTerms<R>._(_Emit<R> _emit) {
  R get difficulty0 => _emit(FoxyMessageId.modulesQuestFactionRewardFieldsDifficulty0);
  R get difficulty1 => _emit(FoxyMessageId.modulesQuestFactionRewardFieldsDifficulty1);
  R get difficulty2 => _emit(FoxyMessageId.modulesQuestFactionRewardFieldsDifficulty2);
  R get difficulty3 => _emit(FoxyMessageId.modulesQuestFactionRewardFieldsDifficulty3);
  R get difficulty4 => _emit(FoxyMessageId.modulesQuestFactionRewardFieldsDifficulty4);
  R get difficulty5 => _emit(FoxyMessageId.modulesQuestFactionRewardFieldsDifficulty5);
  R get difficulty6 => _emit(FoxyMessageId.modulesQuestFactionRewardFieldsDifficulty6);
  R get difficulty7 => _emit(FoxyMessageId.modulesQuestFactionRewardFieldsDifficulty7);
  R get difficulty8 => _emit(FoxyMessageId.modulesQuestFactionRewardFieldsDifficulty8);
  R get difficulty9 => _emit(FoxyMessageId.modulesQuestFactionRewardFieldsDifficulty9);
  R get id => _emit(FoxyMessageId.modulesQuestFactionRewardFieldsId);
}

extension type ModulesQuestFactionRewardTitlesTerms<R>._(_Emit<R> _emit) {
  R get honourRewardValue => _emit(FoxyMessageId.modulesQuestFactionRewardTitlesHonourRewardValue);
}

extension type ModulesQuestInfoTerms<R>._(_Emit<R> _emit) {
  ModulesQuestInfoFieldsTerms<R> get fields => ModulesQuestInfoFieldsTerms._(_emit);
  ModulesQuestInfoTitlesTerms<R> get titles => ModulesQuestInfoTitlesTerms._(_emit);
}

extension type ModulesQuestInfoFieldsTerms<R>._(_Emit<R> _emit) {
  R get id => _emit(FoxyMessageId.modulesQuestInfoFieldsId);
  R get infoNamelangFlags => _emit(FoxyMessageId.modulesQuestInfoFieldsInfoNamelangFlags);
  R get name => _emit(FoxyMessageId.modulesQuestInfoFieldsName);
}

extension type ModulesQuestInfoTitlesTerms<R>._(_Emit<R> _emit) {
  R get questTypeNameTranslations => _emit(FoxyMessageId.modulesQuestInfoTitlesQuestTypeNameTranslations);
}

extension type ModulesQuestSortTerms<R>._(_Emit<R> _emit) {
  ModulesQuestSortFieldsTerms<R> get fields => ModulesQuestSortFieldsTerms._(_emit);
  ModulesQuestSortTitlesTerms<R> get titles => ModulesQuestSortTitlesTerms._(_emit);
}

extension type ModulesQuestSortFieldsTerms<R>._(_Emit<R> _emit) {
  R get id => _emit(FoxyMessageId.modulesQuestSortFieldsId);
  R get name => _emit(FoxyMessageId.modulesQuestSortFieldsName);
  R get sortNamelangFlags => _emit(FoxyMessageId.modulesQuestSortFieldsSortNamelangFlags);
}

extension type ModulesQuestSortTitlesTerms<R>._(_Emit<R> _emit) {
  R get localizeTaskCatalogueNames => _emit(FoxyMessageId.modulesQuestSortTitlesLocalizeTaskCatalogueNames);
}

extension type ModulesQuestTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesQuestTemplateColumnsTerms<R> get columns => ModulesQuestTemplateColumnsTerms._(_emit);
  ModulesQuestTemplateFieldsTerms<R> get fields => ModulesQuestTemplateFieldsTerms._(_emit);
  ModulesQuestTemplateTitlesTerms<R> get titles => ModulesQuestTemplateTitlesTerms._(_emit);
}

extension type ModulesQuestTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get level => _emit(FoxyMessageId.modulesQuestTemplateColumnsLevel);
  R get linkage => _emit(FoxyMessageId.modulesQuestTemplateColumnsLinkage);
  R get minLevel => _emit(FoxyMessageId.modulesQuestTemplateColumnsMinLevel);
  R get questId => _emit(FoxyMessageId.modulesQuestTemplateColumnsQuestId);
  R get taskTitle => _emit(FoxyMessageId.modulesQuestTemplateColumnsTaskTitle);
  R get title => _emit(FoxyMessageId.modulesQuestTemplateColumnsTitle);
}

extension type ModulesQuestTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get allowableClasses => _emit(FoxyMessageId.modulesQuestTemplateFieldsAllowableClasses);
  R get allowableRaces => _emit(FoxyMessageId.modulesQuestTemplateFieldsAllowableRaces);
  R get areaDescription => _emit(FoxyMessageId.modulesQuestTemplateFieldsAreaDescription);
  R get breadcrumbForQuestId => _emit(FoxyMessageId.modulesQuestTemplateFieldsBreadcrumbForQuestId);
  R get completionText => _emit(FoxyMessageId.modulesQuestTemplateFieldsCompletionText);
  R get emote1 => _emit(FoxyMessageId.modulesQuestTemplateFieldsEmote1);
  R get emote2 => _emit(FoxyMessageId.modulesQuestTemplateFieldsEmote2);
  R get emote3 => _emit(FoxyMessageId.modulesQuestTemplateFieldsEmote3);
  R get emote4 => _emit(FoxyMessageId.modulesQuestTemplateFieldsEmote4);
  R get emoteDelay1 => _emit(FoxyMessageId.modulesQuestTemplateFieldsEmoteDelay1);
  R get emoteDelay2 => _emit(FoxyMessageId.modulesQuestTemplateFieldsEmoteDelay2);
  R get emoteDelay3 => _emit(FoxyMessageId.modulesQuestTemplateFieldsEmoteDelay3);
  R get emoteDelay4 => _emit(FoxyMessageId.modulesQuestTemplateFieldsEmoteDelay4);
  R get emoteOnComplete => _emit(FoxyMessageId.modulesQuestTemplateFieldsEmoteOnComplete);
  R get emoteOnIncomplete => _emit(FoxyMessageId.modulesQuestTemplateFieldsEmoteOnIncomplete);
  R get exclusiveGroup => _emit(FoxyMessageId.modulesQuestTemplateFieldsExclusiveGroup);
  R get flags => _emit(FoxyMessageId.modulesQuestTemplateFieldsFlags);
  R get gameObjectId => _emit(FoxyMessageId.modulesQuestTemplateFieldsGameObjectId);
  R get id => _emit(FoxyMessageId.modulesQuestTemplateFieldsId);
  R get itemDrop1 => _emit(FoxyMessageId.modulesQuestTemplateFieldsItemDrop1);
  R get itemDrop2 => _emit(FoxyMessageId.modulesQuestTemplateFieldsItemDrop2);
  R get itemDrop3 => _emit(FoxyMessageId.modulesQuestTemplateFieldsItemDrop3);
  R get itemDrop4 => _emit(FoxyMessageId.modulesQuestTemplateFieldsItemDrop4);
  R get itemDropQuantity1 => _emit(FoxyMessageId.modulesQuestTemplateFieldsItemDropQuantity1);
  R get itemDropQuantity2 => _emit(FoxyMessageId.modulesQuestTemplateFieldsItemDropQuantity2);
  R get itemDropQuantity3 => _emit(FoxyMessageId.modulesQuestTemplateFieldsItemDropQuantity3);
  R get itemDropQuantity4 => _emit(FoxyMessageId.modulesQuestTemplateFieldsItemDropQuantity4);
  R get itemEntry => _emit(FoxyMessageId.modulesQuestTemplateFieldsItemEntry);
  R get logDescription => _emit(FoxyMessageId.modulesQuestTemplateFieldsLogDescription);
  R get logTitle => _emit(FoxyMessageId.modulesQuestTemplateFieldsLogTitle);
  R get maxLevel => _emit(FoxyMessageId.modulesQuestTemplateFieldsMaxLevel);
  R get minLevel => _emit(FoxyMessageId.modulesQuestTemplateFieldsMinLevel);
  R get nextQuestID => _emit(FoxyMessageId.modulesQuestTemplateFieldsNextQuestID);
  R get objectiveText1 => _emit(FoxyMessageId.modulesQuestTemplateFieldsObjectiveText1);
  R get objectiveText2 => _emit(FoxyMessageId.modulesQuestTemplateFieldsObjectiveText2);
  R get objectiveText3 => _emit(FoxyMessageId.modulesQuestTemplateFieldsObjectiveText3);
  R get objectiveText4 => _emit(FoxyMessageId.modulesQuestTemplateFieldsObjectiveText4);
  R get pOIContinent => _emit(FoxyMessageId.modulesQuestTemplateFieldsPOIContinent);
  R get pOIPriority => _emit(FoxyMessageId.modulesQuestTemplateFieldsPOIPriority);
  R get pOIX => _emit(FoxyMessageId.modulesQuestTemplateFieldsPOIX);
  R get pOIY => _emit(FoxyMessageId.modulesQuestTemplateFieldsPOIY);
  R get prevQuestID => _emit(FoxyMessageId.modulesQuestTemplateFieldsPrevQuestID);
  R get providedItemCount => _emit(FoxyMessageId.modulesQuestTemplateFieldsProvidedItemCount);
  R get quest => _emit(FoxyMessageId.modulesQuestTemplateFieldsQuest);
  R get questCompletionLog => _emit(FoxyMessageId.modulesQuestTemplateFieldsQuestCompletionLog);
  R get questDescription => _emit(FoxyMessageId.modulesQuestTemplateFieldsQuestDescription);
  R get questId => _emit(FoxyMessageId.modulesQuestTemplateFieldsQuestId);
  R get questInfoID => _emit(FoxyMessageId.modulesQuestTemplateFieldsQuestInfoID);
  R get questLevel => _emit(FoxyMessageId.modulesQuestTemplateFieldsQuestLevel);
  R get questSortID => _emit(FoxyMessageId.modulesQuestTemplateFieldsQuestSortID);
  R get questType => _emit(FoxyMessageId.modulesQuestTemplateFieldsQuestType);
  R get requiredFactionId1 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredFactionId1);
  R get requiredFactionId2 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredFactionId2);
  R get requiredFactionValue1 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredFactionValue1);
  R get requiredFactionValue2 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredFactionValue2);
  R get requiredItemCount1 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredItemCount1);
  R get requiredItemCount2 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredItemCount2);
  R get requiredItemCount3 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredItemCount3);
  R get requiredItemCount4 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredItemCount4);
  R get requiredItemCount5 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredItemCount5);
  R get requiredItemCount6 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredItemCount6);
  R get requiredItemId1 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredItemId1);
  R get requiredItemId2 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredItemId2);
  R get requiredItemId3 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredItemId3);
  R get requiredItemId4 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredItemId4);
  R get requiredItemId5 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredItemId5);
  R get requiredItemId6 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredItemId6);
  R get requiredMaxRepFaction => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredMaxRepFaction);
  R get requiredMaxRepValue => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredMaxRepValue);
  R get requiredMinRepFaction => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredMinRepFaction);
  R get requiredMinRepValue => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredMinRepValue);
  R get requiredNpcOrGo1 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredNpcOrGo1);
  R get requiredNpcOrGo2 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredNpcOrGo2);
  R get requiredNpcOrGo3 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredNpcOrGo3);
  R get requiredNpcOrGo4 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredNpcOrGo4);
  R get requiredNpcOrGoCount1 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredNpcOrGoCount1);
  R get requiredNpcOrGoCount2 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredNpcOrGoCount2);
  R get requiredNpcOrGoCount3 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredNpcOrGoCount3);
  R get requiredNpcOrGoCount4 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredNpcOrGoCount4);
  R get requiredPlayerKills => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredPlayerKills);
  R get requiredSkillID => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredSkillID);
  R get requiredSkillPoints => _emit(FoxyMessageId.modulesQuestTemplateFieldsRequiredSkillPoints);
  R get rewardAmount1 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardAmount1);
  R get rewardAmount2 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardAmount2);
  R get rewardAmount3 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardAmount3);
  R get rewardAmount4 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardAmount4);
  R get rewardArenaPoints => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardArenaPoints);
  R get rewardChoiceItemID1 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardChoiceItemID1);
  R get rewardChoiceItemID2 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardChoiceItemID2);
  R get rewardChoiceItemID3 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardChoiceItemID3);
  R get rewardChoiceItemID4 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardChoiceItemID4);
  R get rewardChoiceItemID5 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardChoiceItemID5);
  R get rewardChoiceItemID6 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardChoiceItemID6);
  R get rewardChoiceItemQuantity1 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardChoiceItemQuantity1);
  R get rewardChoiceItemQuantity2 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardChoiceItemQuantity2);
  R get rewardChoiceItemQuantity3 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardChoiceItemQuantity3);
  R get rewardChoiceItemQuantity4 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardChoiceItemQuantity4);
  R get rewardChoiceItemQuantity5 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardChoiceItemQuantity5);
  R get rewardChoiceItemQuantity6 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardChoiceItemQuantity6);
  R get rewardDisplaySpell => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardDisplaySpell);
  R get rewardFactionID1 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardFactionID1);
  R get rewardFactionID2 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardFactionID2);
  R get rewardFactionID3 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardFactionID3);
  R get rewardFactionID4 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardFactionID4);
  R get rewardFactionID5 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardFactionID5);
  R get rewardFactionOverride1 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardFactionOverride1);
  R get rewardFactionOverride2 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardFactionOverride2);
  R get rewardFactionOverride3 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardFactionOverride3);
  R get rewardFactionOverride4 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardFactionOverride4);
  R get rewardFactionOverride5 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardFactionOverride5);
  R get rewardFactionValue1 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardFactionValue1);
  R get rewardFactionValue2 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardFactionValue2);
  R get rewardFactionValue3 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardFactionValue3);
  R get rewardFactionValue4 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardFactionValue4);
  R get rewardFactionValue5 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardFactionValue5);
  R get rewardHonor => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardHonor);
  R get rewardItem1 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardItem1);
  R get rewardItem2 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardItem2);
  R get rewardItem3 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardItem3);
  R get rewardItem4 => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardItem4);
  R get rewardKillHonor => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardKillHonor);
  R get rewardMailDelay => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardMailDelay);
  R get rewardMailTemplateID => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardMailTemplateID);
  R get rewardMoney => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardMoney);
  R get rewardMoneyDifficulty => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardMoneyDifficulty);
  R get rewardNextQuest => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardNextQuest);
  R get rewardSpell => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardSpell);
  R get rewardTalents => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardTalents);
  R get rewardText => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardText);
  R get rewardTitle => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardTitle);
  R get rewardXPDifficulty => _emit(FoxyMessageId.modulesQuestTemplateFieldsRewardXPDifficulty);
  R get role => _emit(FoxyMessageId.modulesQuestTemplateFieldsRole);
  R get sourceSpellID => _emit(FoxyMessageId.modulesQuestTemplateFieldsSourceSpellID);
  R get specialFlags => _emit(FoxyMessageId.modulesQuestTemplateFieldsSpecialFlags);
  R get startItem => _emit(FoxyMessageId.modulesQuestTemplateFieldsStartItem);
  R get suggestedGroupNum => _emit(FoxyMessageId.modulesQuestTemplateFieldsSuggestedGroupNum);
  R get timeAllowed => _emit(FoxyMessageId.modulesQuestTemplateFieldsTimeAllowed);
  R get unknown0 => _emit(FoxyMessageId.modulesQuestTemplateFieldsUnknown0);
  R get verifiedBuild => _emit(FoxyMessageId.modulesQuestTemplateFieldsVerifiedBuild);
}

extension type ModulesQuestTemplateTitlesTerms<R>._(_Emit<R> _emit) {
  R get accessConditions => _emit(FoxyMessageId.modulesQuestTemplateTitlesAccessConditions);
  R get addDeliveryNpc => _emit(FoxyMessageId.modulesQuestTemplateTitlesAddDeliveryNpc);
  R get addQuestStarterNpc => _emit(FoxyMessageId.modulesQuestTemplateTitlesAddQuestStarterNpc);
  R get addQuestStarterObject => _emit(FoxyMessageId.modulesQuestTemplateTitlesAddQuestStarterObject);
  R get addTaskAssociate => _emit(FoxyMessageId.modulesQuestTemplateTitlesAddTaskAssociate);
  R get basicIncentives => _emit(FoxyMessageId.modulesQuestTemplateTitlesBasicIncentives);
  R get editDeliveryObject => _emit(FoxyMessageId.modulesQuestTemplateTitlesEditDeliveryObject);
  R get editQuestEnderNpc => _emit(FoxyMessageId.modulesQuestTemplateTitlesEditQuestEnderNpc);
  R get editReceiveNpc => _emit(FoxyMessageId.modulesQuestTemplateTitlesEditReceiveNpc);
  R get editReceiveObject => _emit(FoxyMessageId.modulesQuestTemplateTitlesEditReceiveObject);
  R get emotesAndCompletionText => _emit(FoxyMessageId.modulesQuestTemplateTitlesEmotesAndCompletionText);
  R get emotesAndRewardText => _emit(FoxyMessageId.modulesQuestTemplateTitlesEmotesAndRewardText);
  R get incentives => _emit(FoxyMessageId.modulesQuestTemplateTitlesIncentives);
  R get locationAndOther => _emit(FoxyMessageId.modulesQuestTemplateTitlesLocationAndOther);
  R get missionChain => _emit(FoxyMessageId.modulesQuestTemplateTitlesMissionChain);
  R get missionObjective => _emit(FoxyMessageId.modulesQuestTemplateTitlesMissionObjective);
  R get missionSDown => _emit(FoxyMessageId.modulesQuestTemplateTitlesMissionSDown);
  R get newDeliveryObject => _emit(FoxyMessageId.modulesQuestTemplateTitlesNewDeliveryObject);
  R get offerEmotes => _emit(FoxyMessageId.modulesQuestTemplateTitlesOfferEmotes);
  R get reputationRewards => _emit(FoxyMessageId.modulesQuestTemplateTitlesReputationRewards);
  R get rewardsAndSpecialFlags => _emit(FoxyMessageId.modulesQuestTemplateTitlesRewardsAndSpecialFlags);
  R get taskMarker => _emit(FoxyMessageId.modulesQuestTemplateTitlesTaskMarker);
  R get taskSpecialMarks => _emit(FoxyMessageId.modulesQuestTemplateTitlesTaskSpecialMarks);
  R get taskText => _emit(FoxyMessageId.modulesQuestTemplateTitlesTaskText);
}

extension type ModulesReferenceLootTemplateTerms<R>._(_Emit<R> _emit) {
  ModulesReferenceLootTemplateColumnsTerms<R> get columns => ModulesReferenceLootTemplateColumnsTerms._(_emit);
  ModulesReferenceLootTemplateFieldsTerms<R> get fields => ModulesReferenceLootTemplateFieldsTerms._(_emit);
  R get no => _emit(FoxyMessageId.modulesReferenceLootTemplateNo);
  R rQuoteFallingTemplate(String reference) => _emit(FoxyMessageId.modulesReferenceLootTemplateRQuoteFallingTemplate, [reference]);
  R get yes => _emit(FoxyMessageId.modulesReferenceLootTemplateYes);
}

extension type ModulesReferenceLootTemplateColumnsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(FoxyMessageId.modulesReferenceLootTemplateColumnsChance);
  R get itemLineMarking => _emit(FoxyMessageId.modulesReferenceLootTemplateColumnsItemLineMarking);
  R get maxCount => _emit(FoxyMessageId.modulesReferenceLootTemplateColumnsMaxCount);
  R get minCount => _emit(FoxyMessageId.modulesReferenceLootTemplateColumnsMinCount);
  R get questOnly => _emit(FoxyMessageId.modulesReferenceLootTemplateColumnsQuestOnly);
  R get referenceTemplates => _emit(FoxyMessageId.modulesReferenceLootTemplateColumnsReferenceTemplates);
  R get templateId => _emit(FoxyMessageId.modulesReferenceLootTemplateColumnsTemplateId);
}

extension type ModulesReferenceLootTemplateFieldsTerms<R>._(_Emit<R> _emit) {
  R get chance => _emit(FoxyMessageId.modulesReferenceLootTemplateFieldsChance);
  R get comment => _emit(FoxyMessageId.modulesReferenceLootTemplateFieldsComment);
  R get entry => _emit(FoxyMessageId.modulesReferenceLootTemplateFieldsEntry);
  R get groupId => _emit(FoxyMessageId.modulesReferenceLootTemplateFieldsGroupId);
  R get item => _emit(FoxyMessageId.modulesReferenceLootTemplateFieldsItem);
  R get lootItemId => _emit(FoxyMessageId.modulesReferenceLootTemplateFieldsLootItemId);
  R get lootMode => _emit(FoxyMessageId.modulesReferenceLootTemplateFieldsLootMode);
  R get maxCount => _emit(FoxyMessageId.modulesReferenceLootTemplateFieldsMaxCount);
  R get minCount => _emit(FoxyMessageId.modulesReferenceLootTemplateFieldsMinCount);
  R get questRequired => _emit(FoxyMessageId.modulesReferenceLootTemplateFieldsQuestRequired);
  R get reference => _emit(FoxyMessageId.modulesReferenceLootTemplateFieldsReference);
}

extension type ModulesScalingStatDistributionTerms<R>._(_Emit<R> _emit) {
  ModulesScalingStatDistributionColumnsTerms<R> get columns => ModulesScalingStatDistributionColumnsTerms._(_emit);
  ModulesScalingStatDistributionFieldsTerms<R> get fields => ModulesScalingStatDistributionFieldsTerms._(_emit);
  ModulesScalingStatDistributionTitlesTerms<R> get titles => ModulesScalingStatDistributionTitlesTerms._(_emit);
}

extension type ModulesScalingStatDistributionColumnsTerms<R>._(_Emit<R> _emit) {
  R get propertiesDistribution => _emit(FoxyMessageId.modulesScalingStatDistributionColumnsPropertiesDistribution);
}

extension type ModulesScalingStatDistributionFieldsTerms<R>._(_Emit<R> _emit) {
  R get bonus0 => _emit(FoxyMessageId.modulesScalingStatDistributionFieldsBonus0);
  R get bonus1 => _emit(FoxyMessageId.modulesScalingStatDistributionFieldsBonus1);
  R get bonus2 => _emit(FoxyMessageId.modulesScalingStatDistributionFieldsBonus2);
  R get bonus3 => _emit(FoxyMessageId.modulesScalingStatDistributionFieldsBonus3);
  R get bonus4 => _emit(FoxyMessageId.modulesScalingStatDistributionFieldsBonus4);
  R get bonus5 => _emit(FoxyMessageId.modulesScalingStatDistributionFieldsBonus5);
  R get bonus6 => _emit(FoxyMessageId.modulesScalingStatDistributionFieldsBonus6);
  R get bonus7 => _emit(FoxyMessageId.modulesScalingStatDistributionFieldsBonus7);
  R get bonus8 => _emit(FoxyMessageId.modulesScalingStatDistributionFieldsBonus8);
  R get bonus9 => _emit(FoxyMessageId.modulesScalingStatDistributionFieldsBonus9);
  R get id => _emit(FoxyMessageId.modulesScalingStatDistributionFieldsId);
  R get maxlevel => _emit(FoxyMessageId.modulesScalingStatDistributionFieldsMaxlevel);
  R get statId0 => _emit(FoxyMessageId.modulesScalingStatDistributionFieldsStatId0);
  R get statId1 => _emit(FoxyMessageId.modulesScalingStatDistributionFieldsStatId1);
  R get statId2 => _emit(FoxyMessageId.modulesScalingStatDistributionFieldsStatId2);
  R get statId3 => _emit(FoxyMessageId.modulesScalingStatDistributionFieldsStatId3);
  R get statId4 => _emit(FoxyMessageId.modulesScalingStatDistributionFieldsStatId4);
  R get statId5 => _emit(FoxyMessageId.modulesScalingStatDistributionFieldsStatId5);
  R get statId6 => _emit(FoxyMessageId.modulesScalingStatDistributionFieldsStatId6);
  R get statId7 => _emit(FoxyMessageId.modulesScalingStatDistributionFieldsStatId7);
  R get statId8 => _emit(FoxyMessageId.modulesScalingStatDistributionFieldsStatId8);
  R get statId9 => _emit(FoxyMessageId.modulesScalingStatDistributionFieldsStatId9);
}

extension type ModulesScalingStatDistributionTitlesTerms<R>._(_Emit<R> _emit) {
  R get zoomProperties => _emit(FoxyMessageId.modulesScalingStatDistributionTitlesZoomProperties);
}

extension type ModulesScalingStatValueTerms<R>._(_Emit<R> _emit) {
  ModulesScalingStatValueColumnsTerms<R> get columns => ModulesScalingStatValueColumnsTerms._(_emit);
  ModulesScalingStatValueFieldsTerms<R> get fields => ModulesScalingStatValueFieldsTerms._(_emit);
  ModulesScalingStatValueTitlesTerms<R> get titles => ModulesScalingStatValueTitlesTerms._(_emit);
}

extension type ModulesScalingStatValueColumnsTerms<R>._(_Emit<R> _emit) {
  R get apparelBudget => _emit(FoxyMessageId.modulesScalingStatValueColumnsApparelBudget);
  R get levelIiiBudget => _emit(FoxyMessageId.modulesScalingStatValueColumnsLevelIiiBudget);
  R get longRangeWeaponsBudget => _emit(FoxyMessageId.modulesScalingStatValueColumnsLongRangeWeaponsBudget);
  R get mainBudget => _emit(FoxyMessageId.modulesScalingStatValueColumnsMainBudget);
  R get roleLevel => _emit(FoxyMessageId.modulesScalingStatValueColumnsRoleLevel);
  R get shoulderBudget => _emit(FoxyMessageId.modulesScalingStatValueColumnsShoulderBudget);
  R get singleArmBudget => _emit(FoxyMessageId.modulesScalingStatValueColumnsSingleArmBudget);
}

extension type ModulesScalingStatValueFieldsTerms<R>._(_Emit<R> _emit) {
  R get charlevel => _emit(FoxyMessageId.modulesScalingStatValueFieldsCharlevel);
  R get clothChestArmor => _emit(FoxyMessageId.modulesScalingStatValueFieldsClothChestArmor);
  R get clothCloakArmor => _emit(FoxyMessageId.modulesScalingStatValueFieldsClothCloakArmor);
  R get clothShoulderArmor => _emit(FoxyMessageId.modulesScalingStatValueFieldsClothShoulderArmor);
  R get id => _emit(FoxyMessageId.modulesScalingStatValueFieldsId);
  R get leatherChestArmor => _emit(FoxyMessageId.modulesScalingStatValueFieldsLeatherChestArmor);
  R get leatherShoulderArmor => _emit(FoxyMessageId.modulesScalingStatValueFieldsLeatherShoulderArmor);
  R get mailChestArmor => _emit(FoxyMessageId.modulesScalingStatValueFieldsMailChestArmor);
  R get mailShoulderArmor => _emit(FoxyMessageId.modulesScalingStatValueFieldsMailShoulderArmor);
  R get plateChestArmor => _emit(FoxyMessageId.modulesScalingStatValueFieldsPlateChestArmor);
  R get plateShoulderArmor => _emit(FoxyMessageId.modulesScalingStatValueFieldsPlateShoulderArmor);
  R get primaryBudget => _emit(FoxyMessageId.modulesScalingStatValueFieldsPrimaryBudget);
  R get rangedBudget => _emit(FoxyMessageId.modulesScalingStatValueFieldsRangedBudget);
  R get rangedDPS => _emit(FoxyMessageId.modulesScalingStatValueFieldsRangedDPS);
  R get shoulderBudget => _emit(FoxyMessageId.modulesScalingStatValueFieldsShoulderBudget);
  R get spellPower => _emit(FoxyMessageId.modulesScalingStatValueFieldsSpellPower);
  R get spellcasterDPS1H => _emit(FoxyMessageId.modulesScalingStatValueFieldsSpellcasterDPS1H);
  R get spellcasterDPS2H => _emit(FoxyMessageId.modulesScalingStatValueFieldsSpellcasterDPS2H);
  R get tertiaryBudget => _emit(FoxyMessageId.modulesScalingStatValueFieldsTertiaryBudget);
  R get trinketBudget => _emit(FoxyMessageId.modulesScalingStatValueFieldsTrinketBudget);
  R get wandDPS => _emit(FoxyMessageId.modulesScalingStatValueFieldsWandDPS);
  R get weaponBudget1H => _emit(FoxyMessageId.modulesScalingStatValueFieldsWeaponBudget1H);
  R get weaponDPS1H => _emit(FoxyMessageId.modulesScalingStatValueFieldsWeaponDPS1H);
  R get weaponDPS2H => _emit(FoxyMessageId.modulesScalingStatValueFieldsWeaponDPS2H);
}

extension type ModulesScalingStatValueTitlesTerms<R>._(_Emit<R> _emit) {
  R get armorValue => _emit(FoxyMessageId.modulesScalingStatValueTitlesArmorValue);
  R get budgetValue => _emit(FoxyMessageId.modulesScalingStatValueTitlesBudgetValue);
  R get dpsValue => _emit(FoxyMessageId.modulesScalingStatValueTitlesDpsValue);
}

extension type ModulesSkillLineTerms<R>._(_Emit<R> _emit) {
  R get all => _emit(FoxyMessageId.modulesSkillLineAll);
  ModulesSkillLineColumnsTerms<R> get columns => ModulesSkillLineColumnsTerms._(_emit);
  ModulesSkillLineFieldsTerms<R> get fields => ModulesSkillLineFieldsTerms._(_emit);
  R get levelCapsAndPoints => _emit(FoxyMessageId.modulesSkillLineLevelCapsAndPoints);
  ModulesSkillLineTitlesTerms<R> get titles => ModulesSkillLineTitlesTerms._(_emit);
}

extension type ModulesSkillLineColumnsTerms<R>._(_Emit<R> _emit) {
  R get access => _emit(FoxyMessageId.modulesSkillLineColumnsAccess);
  R get category => _emit(FoxyMessageId.modulesSkillLineColumnsCategory);
  R get classMask => _emit(FoxyMessageId.modulesSkillLineColumnsClassMask);
  R get costId => _emit(FoxyMessageId.modulesSkillLineColumnsCostId);
  R get minLevel => _emit(FoxyMessageId.modulesSkillLineColumnsMinLevel);
  R get minimumSkillLevel => _emit(FoxyMessageId.modulesSkillLineColumnsMinimumSkillLevel);
  R get raceMask => _emit(FoxyMessageId.modulesSkillLineColumnsRaceMask);
  R get skillLevelId => _emit(FoxyMessageId.modulesSkillLineColumnsSkillLevelId);
  R get spell => _emit(FoxyMessageId.modulesSkillLineColumnsSpell);
}

extension type ModulesSkillLineFieldsTerms<R>._(_Emit<R> _emit) {
  R get acquireMethod => _emit(FoxyMessageId.modulesSkillLineFieldsAcquireMethod);
  R get alternateVerbLangZhCN => _emit(FoxyMessageId.modulesSkillLineFieldsAlternateVerbLangZhCN);
  R get alternateVerblangFlags => _emit(FoxyMessageId.modulesSkillLineFieldsAlternateVerblangFlags);
  R get canLink => _emit(FoxyMessageId.modulesSkillLineFieldsCanLink);
  R get categoryId => _emit(FoxyMessageId.modulesSkillLineFieldsCategoryId);
  R get characterPoints0 => _emit(FoxyMessageId.modulesSkillLineFieldsCharacterPoints0);
  R get characterPoints1 => _emit(FoxyMessageId.modulesSkillLineFieldsCharacterPoints1);
  R get classMask => _emit(FoxyMessageId.modulesSkillLineFieldsClassMask);
  R get descriptionLangZhCN => _emit(FoxyMessageId.modulesSkillLineFieldsDescriptionLangZhCN);
  R get descriptionlangFlags => _emit(FoxyMessageId.modulesSkillLineFieldsDescriptionlangFlags);
  R get displayNameLangZhCN => _emit(FoxyMessageId.modulesSkillLineFieldsDisplayNameLangZhCN);
  R get displayNamelangFlags => _emit(FoxyMessageId.modulesSkillLineFieldsDisplayNamelangFlags);
  R get excludeClass => _emit(FoxyMessageId.modulesSkillLineFieldsExcludeClass);
  R get excludeRace => _emit(FoxyMessageId.modulesSkillLineFieldsExcludeRace);
  R get flags => _emit(FoxyMessageId.modulesSkillLineFieldsFlags);
  R get id => _emit(FoxyMessageId.modulesSkillLineFieldsId);
  R get minLevel => _emit(FoxyMessageId.modulesSkillLineFieldsMinLevel);
  R get minSkillLineRank => _emit(FoxyMessageId.modulesSkillLineFieldsMinSkillLineRank);
  R get raceMask => _emit(FoxyMessageId.modulesSkillLineFieldsRaceMask);
  R get skillCostIndex => _emit(FoxyMessageId.modulesSkillLineFieldsSkillCostIndex);
  R get skillCostsID => _emit(FoxyMessageId.modulesSkillLineFieldsSkillCostsID);
  R get skillId => _emit(FoxyMessageId.modulesSkillLineFieldsSkillId);
  R get skillLine => _emit(FoxyMessageId.modulesSkillLineFieldsSkillLine);
  R get skillTierId => _emit(FoxyMessageId.modulesSkillLineFieldsSkillTierId);
  R get spell => _emit(FoxyMessageId.modulesSkillLineFieldsSpell);
  R get spellIconId => _emit(FoxyMessageId.modulesSkillLineFieldsSpellIconId);
  R get supercededBySpell => _emit(FoxyMessageId.modulesSkillLineFieldsSupercededBySpell);
  R get trivialSkillLineRankHigh => _emit(FoxyMessageId.modulesSkillLineFieldsTrivialSkillLineRankHigh);
  R get trivialSkillLineRankLow => _emit(FoxyMessageId.modulesSkillLineFieldsTrivialSkillLineRankLow);
}

extension type ModulesSkillLineTitlesTerms<R>._(_Emit<R> _emit) {
  R get addLinkedSpell => _emit(FoxyMessageId.modulesSkillLineTitlesAddLinkedSpell);
  R get addRaceClassRestrictions => _emit(FoxyMessageId.modulesSkillLineTitlesAddRaceClassRestrictions);
  R get alternativeVerbLocalisation => _emit(FoxyMessageId.modulesSkillLineTitlesAlternativeVerbLocalisation);
  R get editAssociation => _emit(FoxyMessageId.modulesSkillLineTitlesEditAssociation);
  R get editRaceClassRestrictions => _emit(FoxyMessageId.modulesSkillLineTitlesEditRaceClassRestrictions);
  R get localisedText => _emit(FoxyMessageId.modulesSkillLineTitlesLocalisedText);
  R get skillLineDescriptionTranslations => _emit(FoxyMessageId.modulesSkillLineTitlesSkillLineDescriptionTranslations);
  R get skillLineNameTranslations => _emit(FoxyMessageId.modulesSkillLineTitlesSkillLineNameTranslations);
}

extension type ModulesSmartScriptTerms<R>._(_Emit<R> _emit) {
  ModulesSmartScriptColumnsTerms<R> get columns => ModulesSmartScriptColumnsTerms._(_emit);
  ModulesSmartScriptFieldsTerms<R> get fields => ModulesSmartScriptFieldsTerms._(_emit);
  ModulesSmartScriptTitlesTerms<R> get titles => ModulesSmartScriptTitlesTerms._(_emit);
}

extension type ModulesSmartScriptColumnsTerms<R>._(_Emit<R> _emit) {
  R get actionType => _emit(FoxyMessageId.modulesSmartScriptColumnsActionType);
  R get actions => _emit(FoxyMessageId.modulesSmartScriptColumnsActions);
  R get comment => _emit(FoxyMessageId.modulesSmartScriptColumnsComment);
  R get eventType => _emit(FoxyMessageId.modulesSmartScriptColumnsEventType);
  R get events => _emit(FoxyMessageId.modulesSmartScriptColumnsEvents);
  R get objective => _emit(FoxyMessageId.modulesSmartScriptColumnsObjective);
  R get serialNumber => _emit(FoxyMessageId.modulesSmartScriptColumnsSerialNumber);
  R get targetType => _emit(FoxyMessageId.modulesSmartScriptColumnsTargetType);
}

extension type ModulesSmartScriptFieldsTerms<R>._(_Emit<R> _emit) {
  R get actionType => _emit(FoxyMessageId.modulesSmartScriptFieldsActionType);
  R get comment => _emit(FoxyMessageId.modulesSmartScriptFieldsComment);
  R get entityNumber => _emit(FoxyMessageId.modulesSmartScriptFieldsEntityNumber);
  R get eventFlags => _emit(FoxyMessageId.modulesSmartScriptFieldsEventFlags);
  R get eventPhaseMask => _emit(FoxyMessageId.modulesSmartScriptFieldsEventPhaseMask);
  R get eventType => _emit(FoxyMessageId.modulesSmartScriptFieldsEventType);
  R get id => _emit(FoxyMessageId.modulesSmartScriptFieldsId);
  R get linkEventId => _emit(FoxyMessageId.modulesSmartScriptFieldsLinkEventId);
  R get orientation => _emit(FoxyMessageId.modulesSmartScriptFieldsOrientation);
  R get sourceType => _emit(FoxyMessageId.modulesSmartScriptFieldsSourceType);
  R get targetType => _emit(FoxyMessageId.modulesSmartScriptFieldsTargetType);
  R get triggerProbability => _emit(FoxyMessageId.modulesSmartScriptFieldsTriggerProbability);
  R get xCoordinates => _emit(FoxyMessageId.modulesSmartScriptFieldsXCoordinates);
  R get yCoordinates => _emit(FoxyMessageId.modulesSmartScriptFieldsYCoordinates);
  R get zCoordinates => _emit(FoxyMessageId.modulesSmartScriptFieldsZCoordinates);
}

extension type ModulesSmartScriptTitlesTerms<R>._(_Emit<R> _emit) {
  R get actionParameters => _emit(FoxyMessageId.modulesSmartScriptTitlesActionParameters);
  R get eventParameters => _emit(FoxyMessageId.modulesSmartScriptTitlesEventParameters);
  R get eventPhaseMask => _emit(FoxyMessageId.modulesSmartScriptTitlesEventPhaseMask);
  R get targetParameters => _emit(FoxyMessageId.modulesSmartScriptTitlesTargetParameters);
}

extension type ModulesSpellTerms<R>._(_Emit<R> _emit) {
  ModulesSpellColumnsTerms<R> get columns => ModulesSpellColumnsTerms._(_emit);
  ModulesSpellFieldsTerms<R> get fields => ModulesSpellFieldsTerms._(_emit);
  R get no => _emit(FoxyMessageId.modulesSpellNo);
  R quoteDropTemplate(String reference) => _emit(FoxyMessageId.modulesSpellQuoteDropTemplate, [reference]);
  ModulesSpellTitlesTerms<R> get titles => ModulesSpellTitlesTerms._(_emit);
  R get yes => _emit(FoxyMessageId.modulesSpellYes);
}

extension type ModulesSpellColumnsTerms<R>._(_Emit<R> _emit) {
  R get area => _emit(FoxyMessageId.modulesSpellColumnsArea);
  R get aura => _emit(FoxyMessageId.modulesSpellColumnsAura);
  R get chance => _emit(FoxyMessageId.modulesSpellColumnsChance);
  R get comment => _emit(FoxyMessageId.modulesSpellColumnsComment);
  R get count => _emit(FoxyMessageId.modulesSpellColumnsCount);
  R get currentSpell => _emit(FoxyMessageId.modulesSpellColumnsCurrentSpell);
  R get endQuest => _emit(FoxyMessageId.modulesSpellColumnsEndQuest);
  R get endQuestMask => _emit(FoxyMessageId.modulesSpellColumnsEndQuestMask);
  R get firstSteps => _emit(FoxyMessageId.modulesSpellColumnsFirstSteps);
  R get group => _emit(FoxyMessageId.modulesSpellColumnsGroup);
  R get haloDescription => _emit(FoxyMessageId.modulesSpellColumnsHaloDescription);
  R get haloName => _emit(FoxyMessageId.modulesSpellColumnsHaloName);
  R get itemId => _emit(FoxyMessageId.modulesSpellColumnsItemId);
  R get itemName => _emit(FoxyMessageId.modulesSpellColumnsItemName);
  R get linkedSpells => _emit(FoxyMessageId.modulesSpellColumnsLinkedSpells);
  R get magicName => _emit(FoxyMessageId.modulesSpellColumnsMagicName);
  R get quest => _emit(FoxyMessageId.modulesSpellColumnsQuest);
  R get spellRanks => _emit(FoxyMessageId.modulesSpellColumnsSpellRanks);
  R get startQuest => _emit(FoxyMessageId.modulesSpellColumnsStartQuest);
  R get startTaskMask => _emit(FoxyMessageId.modulesSpellColumnsStartTaskMask);
  R get subname => _emit(FoxyMessageId.modulesSpellColumnsSubname);
  R get type => _emit(FoxyMessageId.modulesSpellColumnsType);
}

extension type ModulesSpellFieldsTerms<R>._(_Emit<R> _emit) {
  R get activeIconID => _emit(FoxyMessageId.modulesSpellFieldsActiveIconID);
  R get apBonus => _emit(FoxyMessageId.modulesSpellFieldsApBonus);
  R get apDotBonus => _emit(FoxyMessageId.modulesSpellFieldsApDotBonus);
  R get area => _emit(FoxyMessageId.modulesSpellFieldsArea);
  R get attributes => _emit(FoxyMessageId.modulesSpellFieldsAttributes);
  R get attributesEx => _emit(FoxyMessageId.modulesSpellFieldsAttributesEx);
  R get attributesExB => _emit(FoxyMessageId.modulesSpellFieldsAttributesExB);
  R get attributesExC => _emit(FoxyMessageId.modulesSpellFieldsAttributesExC);
  R get attributesExD => _emit(FoxyMessageId.modulesSpellFieldsAttributesExD);
  R get attributesExE => _emit(FoxyMessageId.modulesSpellFieldsAttributesExE);
  R get attributesExF => _emit(FoxyMessageId.modulesSpellFieldsAttributesExF);
  R get attributesExG => _emit(FoxyMessageId.modulesSpellFieldsAttributesExG);
  R get attributesMask => _emit(FoxyMessageId.modulesSpellFieldsAttributesMask);
  R get aura => _emit(FoxyMessageId.modulesSpellFieldsAura);
  R get auraDescriptionLangZhCN => _emit(FoxyMessageId.modulesSpellFieldsAuraDescriptionLangZhCN);
  R get auraDescriptionlangFlags => _emit(FoxyMessageId.modulesSpellFieldsAuraDescriptionlangFlags);
  R get auraInterruptFlags => _emit(FoxyMessageId.modulesSpellFieldsAuraInterruptFlags);
  R get auraSpell => _emit(FoxyMessageId.modulesSpellFieldsAuraSpell);
  R get autocast => _emit(FoxyMessageId.modulesSpellFieldsAutocast);
  R get baseLevel => _emit(FoxyMessageId.modulesSpellFieldsBaseLevel);
  R get baseValue => _emit(FoxyMessageId.modulesSpellFieldsBaseValue);
  R get casterAuraSpell => _emit(FoxyMessageId.modulesSpellFieldsCasterAuraSpell);
  R get casterAuraState => _emit(FoxyMessageId.modulesSpellFieldsCasterAuraState);
  R get castingTimeIndex => _emit(FoxyMessageId.modulesSpellFieldsCastingTimeIndex);
  R get category => _emit(FoxyMessageId.modulesSpellFieldsCategory);
  R get categoryRecoveryTime => _emit(FoxyMessageId.modulesSpellFieldsCategoryRecoveryTime);
  R get chance => _emit(FoxyMessageId.modulesSpellFieldsChance);
  R get channelInterruptFlags => _emit(FoxyMessageId.modulesSpellFieldsChannelInterruptFlags);
  R get charges => _emit(FoxyMessageId.modulesSpellFieldsCharges);
  R get comment => _emit(FoxyMessageId.modulesSpellFieldsComment);
  R get comments => _emit(FoxyMessageId.modulesSpellFieldsComments);
  R get cooldown => _emit(FoxyMessageId.modulesSpellFieldsCooldown);
  R get cumulativeAura => _emit(FoxyMessageId.modulesSpellFieldsCumulativeAura);
  R get defenseType => _emit(FoxyMessageId.modulesSpellFieldsDefenseType);
  R get descriptionLangZhCN => _emit(FoxyMessageId.modulesSpellFieldsDescriptionLangZhCN);
  R get descriptionVariablesID => _emit(FoxyMessageId.modulesSpellFieldsDescriptionVariablesID);
  R get descriptionlangFlags => _emit(FoxyMessageId.modulesSpellFieldsDescriptionlangFlags);
  R get difficulty => _emit(FoxyMessageId.modulesSpellFieldsDifficulty);
  R get directBonus => _emit(FoxyMessageId.modulesSpellFieldsDirectBonus);
  R get disableEffectsMask => _emit(FoxyMessageId.modulesSpellFieldsDisableEffectsMask);
  R get dispelType => _emit(FoxyMessageId.modulesSpellFieldsDispelType);
  R get dotBonus => _emit(FoxyMessageId.modulesSpellFieldsDotBonus);
  R get durationIndex => _emit(FoxyMessageId.modulesSpellFieldsDurationIndex);
  R get effInMultip => _emit(FoxyMessageId.modulesSpellFieldsEffInMultip);
  R get effectMult => _emit(FoxyMessageId.modulesSpellFieldsEffectMult);
  R get entry => _emit(FoxyMessageId.modulesSpellFieldsEntry);
  R get equippedItemClass => _emit(FoxyMessageId.modulesSpellFieldsEquippedItemClass);
  R get equippedItemInvTypes => _emit(FoxyMessageId.modulesSpellFieldsEquippedItemInvTypes);
  R get excludeCasterAuraSpell => _emit(FoxyMessageId.modulesSpellFieldsExcludeCasterAuraSpell);
  R get excludeCasterAuraState => _emit(FoxyMessageId.modulesSpellFieldsExcludeCasterAuraState);
  R get excludeTargetAuraSpell => _emit(FoxyMessageId.modulesSpellFieldsExcludeTargetAuraSpell);
  R get excludeTargetAuraState => _emit(FoxyMessageId.modulesSpellFieldsExcludeTargetAuraState);
  R get facingCasterFlags => _emit(FoxyMessageId.modulesSpellFieldsFacingCasterFlags);
  R get firstSpellId => _emit(FoxyMessageId.modulesSpellFieldsFirstSpellId);
  R get fixedChance => _emit(FoxyMessageId.modulesSpellFieldsFixedChance);
  R get gender => _emit(FoxyMessageId.modulesSpellFieldsGender);
  R get goalA => _emit(FoxyMessageId.modulesSpellFieldsGoalA);
  R get groupId => _emit(FoxyMessageId.modulesSpellFieldsGroupId);
  R get hitMask => _emit(FoxyMessageId.modulesSpellFieldsHitMask);
  R get id => _emit(FoxyMessageId.modulesSpellFieldsId);
  R get interruptFlags => _emit(FoxyMessageId.modulesSpellFieldsInterruptFlags);
  R get item => _emit(FoxyMessageId.modulesSpellFieldsItem);
  R get lootItemId => _emit(FoxyMessageId.modulesSpellFieldsLootItemId);
  R get lootMode => _emit(FoxyMessageId.modulesSpellFieldsLootMode);
  R get manaCost => _emit(FoxyMessageId.modulesSpellFieldsManaCost);
  R get manaCostPct => _emit(FoxyMessageId.modulesSpellFieldsManaCostPct);
  R get manaCostPerLevel => _emit(FoxyMessageId.modulesSpellFieldsManaCostPerLevel);
  R get manaPerSecond => _emit(FoxyMessageId.modulesSpellFieldsManaPerSecond);
  R get manaPerSecondPerLevel => _emit(FoxyMessageId.modulesSpellFieldsManaPerSecondPerLevel);
  R get manufaArticl => _emit(FoxyMessageId.modulesSpellFieldsManufaArticl);
  R mask(String part) => _emit(FoxyMessageId.modulesSpellFieldsMask, [part]);
  R get maxCount => _emit(FoxyMessageId.modulesSpellFieldsMaxCount);
  R get maxLevel => _emit(FoxyMessageId.modulesSpellFieldsMaxLevel);
  R get maxTargetLevel => _emit(FoxyMessageId.modulesSpellFieldsMaxTargetLevel);
  R get maxTargets => _emit(FoxyMessageId.modulesSpellFieldsMaxTargets);
  R get mechanic => _emit(FoxyMessageId.modulesSpellFieldsMechanic);
  R get mechanisms => _emit(FoxyMessageId.modulesSpellFieldsMechanisms);
  R get minCount => _emit(FoxyMessageId.modulesSpellFieldsMinCount);
  R get minFactionID => _emit(FoxyMessageId.modulesSpellFieldsMinFactionID);
  R get minReputation => _emit(FoxyMessageId.modulesSpellFieldsMinReputation);
  R get modalNextSpell => _emit(FoxyMessageId.modulesSpellFieldsModalNextSpell);
  R get multEffect => _emit(FoxyMessageId.modulesSpellFieldsMultEffect);
  R get nameLangZhCN => _emit(FoxyMessageId.modulesSpellFieldsNameLangZhCN);
  R get nameSubtextLangZhCN => _emit(FoxyMessageId.modulesSpellFieldsNameSubtextLangZhCN);
  R get nameSubtextlangFlags => _emit(FoxyMessageId.modulesSpellFieldsNameSubtextlangFlags);
  R get namelangFlags => _emit(FoxyMessageId.modulesSpellFieldsNamelangFlags);
  R get perComboPointBonus => _emit(FoxyMessageId.modulesSpellFieldsPerComboPointBonus);
  R get perLevelBonus => _emit(FoxyMessageId.modulesSpellFieldsPerLevelBonus);
  R get powerDisplayID => _emit(FoxyMessageId.modulesSpellFieldsPowerDisplayID);
  R get powerType => _emit(FoxyMessageId.modulesSpellFieldsPowerType);
  R get preventionType => _emit(FoxyMessageId.modulesSpellFieldsPreventionType);
  R get procBaseSpellId => _emit(FoxyMessageId.modulesSpellFieldsProcBaseSpellId);
  R get procChance => _emit(FoxyMessageId.modulesSpellFieldsProcChance);
  R get procCharges => _emit(FoxyMessageId.modulesSpellFieldsProcCharges);
  R get procFlags => _emit(FoxyMessageId.modulesSpellFieldsProcFlags);
  R get procTypeMask => _emit(FoxyMessageId.modulesSpellFieldsProcTypeMask);
  R get procsPerMinute => _emit(FoxyMessageId.modulesSpellFieldsProcsPerMinute);
  R get questEnd => _emit(FoxyMessageId.modulesSpellFieldsQuestEnd);
  R get questEndStatus => _emit(FoxyMessageId.modulesSpellFieldsQuestEndStatus);
  R get questRequired => _emit(FoxyMessageId.modulesSpellFieldsQuestRequired);
  R get questStart => _emit(FoxyMessageId.modulesSpellFieldsQuestStart);
  R get questStartStatus => _emit(FoxyMessageId.modulesSpellFieldsQuestStartStatus);
  R get racemask => _emit(FoxyMessageId.modulesSpellFieldsRacemask);
  R get radius => _emit(FoxyMessageId.modulesSpellFieldsRadius);
  R get rangeIndex => _emit(FoxyMessageId.modulesSpellFieldsRangeIndex);
  R get rank => _emit(FoxyMessageId.modulesSpellFieldsRank);
  R get rankSpellId => _emit(FoxyMessageId.modulesSpellFieldsRankSpellId);
  R get reagent0 => _emit(FoxyMessageId.modulesSpellFieldsReagent0);
  R get reagent1 => _emit(FoxyMessageId.modulesSpellFieldsReagent1);
  R get reagent2 => _emit(FoxyMessageId.modulesSpellFieldsReagent2);
  R get reagent3 => _emit(FoxyMessageId.modulesSpellFieldsReagent3);
  R get reagent4 => _emit(FoxyMessageId.modulesSpellFieldsReagent4);
  R get reagent5 => _emit(FoxyMessageId.modulesSpellFieldsReagent5);
  R get reagent6 => _emit(FoxyMessageId.modulesSpellFieldsReagent6);
  R get reagent7 => _emit(FoxyMessageId.modulesSpellFieldsReagent7);
  R get reagentCount0 => _emit(FoxyMessageId.modulesSpellFieldsReagentCount0);
  R get reagentCount1 => _emit(FoxyMessageId.modulesSpellFieldsReagentCount1);
  R get reagentCount2 => _emit(FoxyMessageId.modulesSpellFieldsReagentCount2);
  R get reagentCount3 => _emit(FoxyMessageId.modulesSpellFieldsReagentCount3);
  R get reagentCount4 => _emit(FoxyMessageId.modulesSpellFieldsReagentCount4);
  R get reagentCount5 => _emit(FoxyMessageId.modulesSpellFieldsReagentCount5);
  R get reagentCount6 => _emit(FoxyMessageId.modulesSpellFieldsReagentCount6);
  R get reagentCount7 => _emit(FoxyMessageId.modulesSpellFieldsReagentCount7);
  R get recoveryTime => _emit(FoxyMessageId.modulesSpellFieldsRecoveryTime);
  R get reference => _emit(FoxyMessageId.modulesSpellFieldsReference);
  R get requiredAreasID => _emit(FoxyMessageId.modulesSpellFieldsRequiredAreasID);
  R get requiredAuraVision => _emit(FoxyMessageId.modulesSpellFieldsRequiredAuraVision);
  R get requiredTotemCategoryID0 => _emit(FoxyMessageId.modulesSpellFieldsRequiredTotemCategoryID0);
  R get requiredTotemCategoryID1 => _emit(FoxyMessageId.modulesSpellFieldsRequiredTotemCategoryID1);
  R get requiresSpellFocus => _emit(FoxyMessageId.modulesSpellFieldsRequiresSpellFocus);
  R get runeCostID => _emit(FoxyMessageId.modulesSpellFieldsRuneCostID);
  R get schoolMask => _emit(FoxyMessageId.modulesSpellFieldsSchoolMask);
  R get serialTarget => _emit(FoxyMessageId.modulesSpellFieldsSerialTarget);
  R get shapeshiftExclude0 => _emit(FoxyMessageId.modulesSpellFieldsShapeshiftExclude0);
  R get shapeshiftExclude1 => _emit(FoxyMessageId.modulesSpellFieldsShapeshiftExclude1);
  R get shapeshiftMask0 => _emit(FoxyMessageId.modulesSpellFieldsShapeshiftMask0);
  R get shapeshiftMask1 => _emit(FoxyMessageId.modulesSpellFieldsShapeshiftMask1);
  R get speed => _emit(FoxyMessageId.modulesSpellFieldsSpeed);
  R get spell => _emit(FoxyMessageId.modulesSpellFieldsSpell);
  R get spellClassMask0 => _emit(FoxyMessageId.modulesSpellFieldsSpellClassMask0);
  R get spellClassMask1 => _emit(FoxyMessageId.modulesSpellFieldsSpellClassMask1);
  R get spellClassMask2 => _emit(FoxyMessageId.modulesSpellFieldsSpellClassMask2);
  R get spellClassSet => _emit(FoxyMessageId.modulesSpellFieldsSpellClassSet);
  R get spellEffect => _emit(FoxyMessageId.modulesSpellFieldsSpellEffect);
  R get spellFamilyMask0 => _emit(FoxyMessageId.modulesSpellFieldsSpellFamilyMask0);
  R get spellFamilyMask1 => _emit(FoxyMessageId.modulesSpellFieldsSpellFamilyMask1);
  R get spellFamilyMask2 => _emit(FoxyMessageId.modulesSpellFieldsSpellFamilyMask2);
  R get spellFamilyName => _emit(FoxyMessageId.modulesSpellFieldsSpellFamilyName);
  R get spellIconID => _emit(FoxyMessageId.modulesSpellFieldsSpellIconID);
  R get spellId => _emit(FoxyMessageId.modulesSpellFieldsSpellId);
  R get spellLevel => _emit(FoxyMessageId.modulesSpellFieldsSpellLevel);
  R get spellMissileID => _emit(FoxyMessageId.modulesSpellFieldsSpellMissileID);
  R get spellPhaseMask => _emit(FoxyMessageId.modulesSpellFieldsSpellPhaseMask);
  R get spellPriority => _emit(FoxyMessageId.modulesSpellFieldsSpellPriority);
  R get spellTrigger => _emit(FoxyMessageId.modulesSpellFieldsSpellTrigger);
  R get spellTypeMask => _emit(FoxyMessageId.modulesSpellFieldsSpellTypeMask);
  R get spellVisualID0 => _emit(FoxyMessageId.modulesSpellFieldsSpellVisualID0);
  R get spellVisualID1 => _emit(FoxyMessageId.modulesSpellFieldsSpellVisualID1);
  R get stanceBarOrder => _emit(FoxyMessageId.modulesSpellFieldsStanceBarOrder);
  R get startRecoveryCategory => _emit(FoxyMessageId.modulesSpellFieldsStartRecoveryCategory);
  R get startRecoveryTime => _emit(FoxyMessageId.modulesSpellFieldsStartRecoveryTime);
  R get subcaOfEquip => _emit(FoxyMessageId.modulesSpellFieldsSubcaOfEquip);
  R get targetAuraSpell => _emit(FoxyMessageId.modulesSpellFieldsTargetAuraSpell);
  R get targetAuraState => _emit(FoxyMessageId.modulesSpellFieldsTargetAuraState);
  R get targetB => _emit(FoxyMessageId.modulesSpellFieldsTargetB);
  R get targetCreatureType => _emit(FoxyMessageId.modulesSpellFieldsTargetCreatureType);
  R get targets => _emit(FoxyMessageId.modulesSpellFieldsTargets);
  R get totem0 => _emit(FoxyMessageId.modulesSpellFieldsTotem0);
  R get totem1 => _emit(FoxyMessageId.modulesSpellFieldsTotem1);
  R get triggerSpell => _emit(FoxyMessageId.modulesSpellFieldsTriggerSpell);
  R get type => _emit(FoxyMessageId.modulesSpellFieldsType);
  R get value => _emit(FoxyMessageId.modulesSpellFieldsValue);
  R get volatile => _emit(FoxyMessageId.modulesSpellFieldsVolatile);
}

extension type ModulesSpellTitlesTerms<R>._(_Emit<R> _emit) {
  R get addLinkedSpell => _emit(FoxyMessageId.modulesSpellTitlesAddLinkedSpell);
  R get addSpellLoot => _emit(FoxyMessageId.modulesSpellTitlesAddSpellLoot);
  R get addSpellRank => _emit(FoxyMessageId.modulesSpellTitlesAddSpellRank);
  R get anyEquipmentSubclass => _emit(FoxyMessageId.modulesSpellTitlesAnyEquipmentSubclass);
  R get attributesEx => _emit(FoxyMessageId.modulesSpellTitlesAttributesEx);
  R get attributesExB => _emit(FoxyMessageId.modulesSpellTitlesAttributesExB);
  R get attributesExC => _emit(FoxyMessageId.modulesSpellTitlesAttributesExC);
  R get attributesExD => _emit(FoxyMessageId.modulesSpellTitlesAttributesExD);
  R get attributesExE => _emit(FoxyMessageId.modulesSpellTitlesAttributesExE);
  R get attributesExF => _emit(FoxyMessageId.modulesSpellTitlesAttributesExF);
  R get attributesExG => _emit(FoxyMessageId.modulesSpellTitlesAttributesExG);
  R get baseFilter => _emit(FoxyMessageId.modulesSpellTitlesBaseFilter);
  R get castingAndCooldowns => _emit(FoxyMessageId.modulesSpellTitlesCastingAndCooldowns);
  R get categoryType => _emit(FoxyMessageId.modulesSpellTitlesCategoryType);
  R get chancesAndCooldowns => _emit(FoxyMessageId.modulesSpellTitlesChancesAndCooldowns);
  R classMask(String part) => _emit(FoxyMessageId.modulesSpellTitlesClassMask, [part]);
  R get customAttributes => _emit(FoxyMessageId.modulesSpellTitlesCustomAttributes);
  R get deformExclusion => _emit(FoxyMessageId.modulesSpellTitlesDeformExclusion);
  R get editAssociation => _emit(FoxyMessageId.modulesSpellTitlesEditAssociation);
  R get editLegalEquivalence => _emit(FoxyMessageId.modulesSpellTitlesEditLegalEquivalence);
  R get editSpellAreaRequirements => _emit(FoxyMessageId.modulesSpellTitlesEditSpellAreaRequirements);
  R get editSpellLoot => _emit(FoxyMessageId.modulesSpellTitlesEditSpellLoot);
  R get endQuestStatus => _emit(FoxyMessageId.modulesSpellTitlesEndQuestStatus);
  R get excludedFormsUpperBits => _emit(FoxyMessageId.modulesSpellTitlesExcludedFormsUpperBits);
  R get firstEffect => _emit(FoxyMessageId.modulesSpellTitlesFirstEffect);
  R get formMaskUpperBits => _emit(FoxyMessageId.modulesSpellTitlesFormMaskUpperBits);
  R halo(String title) => _emit(FoxyMessageId.modulesSpellTitlesHalo, [title]);
  R get haloDescriptionLocalize => _emit(FoxyMessageId.modulesSpellTitlesHaloDescriptionLocalize);
  R get iconVisual => _emit(FoxyMessageId.modulesSpellTitlesIconVisual);
  R get lawEnforcementNeeds => _emit(FoxyMessageId.modulesSpellTitlesLawEnforcementNeeds);
  R get marker => _emit(FoxyMessageId.modulesSpellTitlesMarker);
  R mechanisms(String title) => _emit(FoxyMessageId.modulesSpellTitlesMechanisms, [title]);
  R get newAreaApplicationConditions => _emit(FoxyMessageId.modulesSpellTitlesNewAreaApplicationConditions);
  R objectiveB(String title) => _emit(FoxyMessageId.modulesSpellTitlesObjectiveB, [title]);
  R get otherAdvancedProperties => _emit(FoxyMessageId.modulesSpellTitlesOtherAdvancedProperties);
  R get resourceConsumption => _emit(FoxyMessageId.modulesSpellTitlesResourceConsumption);
  R get secondEffect => _emit(FoxyMessageId.modulesSpellTitlesSecondEffect);
  R get spellBonuses => _emit(FoxyMessageId.modulesSpellTitlesSpellBonuses);
  R get spellDescriptionTranslations => _emit(FoxyMessageId.modulesSpellTitlesSpellDescriptionTranslations);
  R get spellNameTranslations => _emit(FoxyMessageId.modulesSpellTitlesSpellNameTranslations);
  R get spellSubtitleTranslations => _emit(FoxyMessageId.modulesSpellTitlesSpellSubtitleTranslations);
  R get startQuestStatus => _emit(FoxyMessageId.modulesSpellTitlesStartQuestStatus);
  R targetA(String title) => _emit(FoxyMessageId.modulesSpellTitlesTargetA, [title]);
  R get targetsAndStatus => _emit(FoxyMessageId.modulesSpellTitlesTargetsAndStatus);
  R get thirdEffect => _emit(FoxyMessageId.modulesSpellTitlesThirdEffect);
  R get totemsAndReagents => _emit(FoxyMessageId.modulesSpellTitlesTotemsAndReagents);
  R get transformMask => _emit(FoxyMessageId.modulesSpellTitlesTransformMask);
  R get trigger => _emit(FoxyMessageId.modulesSpellTitlesTrigger);
  R get triggerCondition => _emit(FoxyMessageId.modulesSpellTitlesTriggerCondition);
  R type(String title) => _emit(FoxyMessageId.modulesSpellTitlesType, [title]);
  R get value => _emit(FoxyMessageId.modulesSpellTitlesValue);
}

extension type ModulesSpellGroupTerms<R>._(_Emit<R> _emit) {
  ModulesSpellGroupColumnsTerms<R> get columns => ModulesSpellGroupColumnsTerms._(_emit);
  ModulesSpellGroupFieldsTerms<R> get fields => ModulesSpellGroupFieldsTerms._(_emit);
  R get noStackRuleConfigured => _emit(FoxyMessageId.modulesSpellGroupNoStackRuleConfigured);
  R get showCreateDialogDescription => _emit(FoxyMessageId.modulesSpellGroupShowCreateDialogDescription);
  R get showEditDialogDescription => _emit(FoxyMessageId.modulesSpellGroupShowEditDialogDescription);
  R get spell => _emit(FoxyMessageId.modulesSpellGroupSpell);
  R get subTechnologyGroup => _emit(FoxyMessageId.modulesSpellGroupSubTechnologyGroup);
  ModulesSpellGroupTitlesTerms<R> get titles => ModulesSpellGroupTitlesTerms._(_emit);
}

extension type ModulesSpellGroupColumnsTerms<R>._(_Emit<R> _emit) {
  R get groupNumber => _emit(FoxyMessageId.modulesSpellGroupColumnsGroupNumber);
  R get memberId => _emit(FoxyMessageId.modulesSpellGroupColumnsMemberId);
  R get membership => _emit(FoxyMessageId.modulesSpellGroupColumnsMembership);
  R get overlayingRules => _emit(FoxyMessageId.modulesSpellGroupColumnsOverlayingRules);
  R get type => _emit(FoxyMessageId.modulesSpellGroupColumnsType);
}

extension type ModulesSpellGroupFieldsTerms<R>._(_Emit<R> _emit) {
  R get description => _emit(FoxyMessageId.modulesSpellGroupFieldsDescription);
  R get groupid => _emit(FoxyMessageId.modulesSpellGroupFieldsGroupid);
  R get id => _emit(FoxyMessageId.modulesSpellGroupFieldsId);
  R get spellId => _emit(FoxyMessageId.modulesSpellGroupFieldsSpellId);
  R get stackRule => _emit(FoxyMessageId.modulesSpellGroupFieldsStackRule);
}

extension type ModulesSpellGroupTitlesTerms<R>._(_Emit<R> _emit) {
  R get addNewGroupMembers => _emit(FoxyMessageId.modulesSpellGroupTitlesAddNewGroupMembers);
  R get editorialGroupMembers => _emit(FoxyMessageId.modulesSpellGroupTitlesEditorialGroupMembers);
}

extension type ModulesSpellItemEnchantmentTerms<R>._(_Emit<R> _emit) {
  ModulesSpellItemEnchantmentColumnsTerms<R> get columns => ModulesSpellItemEnchantmentColumnsTerms._(_emit);
  ModulesSpellItemEnchantmentFieldsTerms<R> get fields => ModulesSpellItemEnchantmentFieldsTerms._(_emit);
  ModulesSpellItemEnchantmentTitlesTerms<R> get titles => ModulesSpellItemEnchantmentTitlesTerms._(_emit);
}

extension type ModulesSpellItemEnchantmentColumnsTerms<R>._(_Emit<R> _emit) {
  R get effects => _emit(FoxyMessageId.modulesSpellItemEnchantmentColumnsEffects);
  R get fill => _emit(FoxyMessageId.modulesSpellItemEnchantmentColumnsFill);
}

extension type ModulesSpellItemEnchantmentFieldsTerms<R>._(_Emit<R> _emit) {
  R get attributeMask => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsAttributeMask);
  R attributeValue(String slot) => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsAttributeValue, [slot]);
  R get charges => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsCharges);
  R clientEffects(String slot) => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsClientEffects, [slot]);
  R get conditionId => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsConditionId);
  R get customChance => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsCustomChance);
  R effectType(String slot) => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsEffectType, [slot]);
  R effectValue(String slot) => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsEffectValue, [slot]);
  R get entry => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsEntry);
  R get flags => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsFlags);
  R get id => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsId);
  R get itemVisual => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsItemVisual);
  R get minLevel => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsMinLevel);
  R get name => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsName);
  R get namelangFlags => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsNamelangFlags);
  R parameter(String slot) => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsParameter, [slot]);
  R get ppmChance => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsPpmChance);
  R get procEx => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsProcEx);
  R get requiredSkillId => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsRequiredSkillId);
  R get requiredSkillRank => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsRequiredSkillRank);
  R resistance(String slot) => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsResistance, [slot]);
  R resistanceType(String slot) => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsResistanceType, [slot]);
  R spell(String slot) => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsSpell, [slot]);
  R spellValue(String slot) => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsSpellValue, [slot]);
  R get srcItemId => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsSrcItemId);
  R stat(String slot) => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsStat, [slot]);
  R triggerProbability(String slot) => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsTriggerProbability, [slot]);
  R weaponDamage(String slot) => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsWeaponDamage, [slot]);
  R weaponDps(String slot) => _emit(FoxyMessageId.modulesSpellItemEnchantmentFieldsWeaponDps, [slot]);
}

extension type ModulesSpellItemEnchantmentTitlesTerms<R>._(_Emit<R> _emit) {
  R auxiliaryProperties(String slot) => _emit(FoxyMessageId.modulesSpellItemEnchantmentTitlesAuxiliaryProperties, [slot]);
  R get auxiliaryTriggerConfiguration => _emit(FoxyMessageId.modulesSpellItemEnchantmentTitlesAuxiliaryTriggerConfiguration);
  R get effectInformation => _emit(FoxyMessageId.modulesSpellItemEnchantmentTitlesEffectInformation);
  R effectType(String slot) => _emit(FoxyMessageId.modulesSpellItemEnchantmentTitlesEffectType, [slot]);
  R get enchantmentNameTranslations => _emit(FoxyMessageId.modulesSpellItemEnchantmentTitlesEnchantmentNameTranslations);
  R get other => _emit(FoxyMessageId.modulesSpellItemEnchantmentTitlesOther);
  R resistanceSchool(String slot) => _emit(FoxyMessageId.modulesSpellItemEnchantmentTitlesResistanceSchool, [slot]);
}

extension type ModulesTalentTerms<R>._(_Emit<R> _emit) {
  ModulesTalentColumnsTerms<R> get columns => ModulesTalentColumnsTerms._(_emit);
  ModulesTalentFieldsTerms<R> get fields => ModulesTalentFieldsTerms._(_emit);
  ModulesTalentTitlesTerms<R> get titles => ModulesTalentTitlesTerms._(_emit);
}

extension type ModulesTalentColumnsTerms<R>._(_Emit<R> _emit) {
  R get columns => _emit(FoxyMessageId.modulesTalentColumnsColumns);
  R get layer => _emit(FoxyMessageId.modulesTalentColumnsLayer);
  R get magicDescription => _emit(FoxyMessageId.modulesTalentColumnsMagicDescription);
  R get spell => _emit(FoxyMessageId.modulesTalentColumnsSpell);
  R get talentPage => _emit(FoxyMessageId.modulesTalentColumnsTalentPage);
}

extension type ModulesTalentFieldsTerms<R>._(_Emit<R> _emit) {
  R get categoryMask0 => _emit(FoxyMessageId.modulesTalentFieldsCategoryMask0);
  R get categoryMask1 => _emit(FoxyMessageId.modulesTalentFieldsCategoryMask1);
  R get columnIndex => _emit(FoxyMessageId.modulesTalentFieldsColumnIndex);
  R get flags => _emit(FoxyMessageId.modulesTalentFieldsFlags);
  R get id => _emit(FoxyMessageId.modulesTalentFieldsId);
  R get prereqRank0 => _emit(FoxyMessageId.modulesTalentFieldsPrereqRank0);
  R get prereqRank1 => _emit(FoxyMessageId.modulesTalentFieldsPrereqRank1);
  R get prereqRank2 => _emit(FoxyMessageId.modulesTalentFieldsPrereqRank2);
  R get prereqTalent0 => _emit(FoxyMessageId.modulesTalentFieldsPrereqTalent0);
  R get prereqTalent1 => _emit(FoxyMessageId.modulesTalentFieldsPrereqTalent1);
  R get prereqTalent2 => _emit(FoxyMessageId.modulesTalentFieldsPrereqTalent2);
  R get requiredSpellID => _emit(FoxyMessageId.modulesTalentFieldsRequiredSpellID);
  R get spellRank0 => _emit(FoxyMessageId.modulesTalentFieldsSpellRank0);
  R get spellRank1 => _emit(FoxyMessageId.modulesTalentFieldsSpellRank1);
  R get spellRank2 => _emit(FoxyMessageId.modulesTalentFieldsSpellRank2);
  R get spellRank3 => _emit(FoxyMessageId.modulesTalentFieldsSpellRank3);
  R get spellRank4 => _emit(FoxyMessageId.modulesTalentFieldsSpellRank4);
  R get spellRank5 => _emit(FoxyMessageId.modulesTalentFieldsSpellRank5);
  R get spellRank6 => _emit(FoxyMessageId.modulesTalentFieldsSpellRank6);
  R get spellRank7 => _emit(FoxyMessageId.modulesTalentFieldsSpellRank7);
  R get spellRank8 => _emit(FoxyMessageId.modulesTalentFieldsSpellRank8);
  R get tabID => _emit(FoxyMessageId.modulesTalentFieldsTabID);
  R get tierID => _emit(FoxyMessageId.modulesTalentFieldsTierID);
}

extension type ModulesTalentTitlesTerms<R>._(_Emit<R> _emit) {
  R get classMask => _emit(FoxyMessageId.modulesTalentTitlesClassMask);
  R get preconditions => _emit(FoxyMessageId.modulesTalentTitlesPreconditions);
  R get spellRank => _emit(FoxyMessageId.modulesTalentTitlesSpellRank);
}

extension type ModulesTrainerTerms<R>._(_Emit<R> _emit) {
  ModulesTrainerColumnsTerms<R> get columns => ModulesTrainerColumnsTerms._(_emit);
  ModulesTrainerFieldsTerms<R> get fields => ModulesTrainerFieldsTerms._(_emit);
  R get requirements => _emit(FoxyMessageId.modulesTrainerRequirements);
  ModulesTrainerTitlesTerms<R> get titles => ModulesTrainerTitlesTerms._(_emit);
}

extension type ModulesTrainerColumnsTerms<R>._(_Emit<R> _emit) {
  R get copperCost => _emit(FoxyMessageId.modulesTrainerColumnsCopperCost);
  R get learningRequirements => _emit(FoxyMessageId.modulesTrainerColumnsLearningRequirements);
  R get levelRequirements => _emit(FoxyMessageId.modulesTrainerColumnsLevelRequirements);
  R get skillId => _emit(FoxyMessageId.modulesTrainerColumnsSkillId);
  R get skillsLineId => _emit(FoxyMessageId.modulesTrainerColumnsSkillsLineId);
  R get skillsLineName => _emit(FoxyMessageId.modulesTrainerColumnsSkillsLineName);
  R get skillsName => _emit(FoxyMessageId.modulesTrainerColumnsSkillsName);
  R get tribute => _emit(FoxyMessageId.modulesTrainerColumnsTribute);
  R get type => _emit(FoxyMessageId.modulesTrainerColumnsType);
}

extension type ModulesTrainerFieldsTerms<R>._(_Emit<R> _emit) {
  R get greeting => _emit(FoxyMessageId.modulesTrainerFieldsGreeting);
  R get id => _emit(FoxyMessageId.modulesTrainerFieldsId);
  R get moneyCost => _emit(FoxyMessageId.modulesTrainerFieldsMoneyCost);
  R get reqAbility1 => _emit(FoxyMessageId.modulesTrainerFieldsReqAbility1);
  R get reqAbility2 => _emit(FoxyMessageId.modulesTrainerFieldsReqAbility2);
  R get reqAbility3 => _emit(FoxyMessageId.modulesTrainerFieldsReqAbility3);
  R get reqLevel => _emit(FoxyMessageId.modulesTrainerFieldsReqLevel);
  R get reqSkillLine => _emit(FoxyMessageId.modulesTrainerFieldsReqSkillLine);
  R get reqSkillRank => _emit(FoxyMessageId.modulesTrainerFieldsReqSkillRank);
  R get spellId => _emit(FoxyMessageId.modulesTrainerFieldsSpellId);
  R get trainerId => _emit(FoxyMessageId.modulesTrainerFieldsTrainerId);
  R get type => _emit(FoxyMessageId.modulesTrainerFieldsType);
  R get verifiedBuild => _emit(FoxyMessageId.modulesTrainerFieldsVerifiedBuild);
}

extension type ModulesTrainerTitlesTerms<R>._(_Emit<R> _emit) {
  R get editorialTrainerSkills => _emit(FoxyMessageId.modulesTrainerTitlesEditorialTrainerSkills);
  R get newTrainerSkills => _emit(FoxyMessageId.modulesTrainerTitlesNewTrainerSkills);
  R get trainerType => _emit(FoxyMessageId.modulesTrainerTitlesTrainerType);
}

extension type ModulesWaypointDataTerms<R>._(_Emit<R> _emit) {
  ModulesWaypointDataColumnsTerms<R> get columns => ModulesWaypointDataColumnsTerms._(_emit);
  ModulesWaypointDataFieldsTerms<R> get fields => ModulesWaypointDataFieldsTerms._(_emit);
  ModulesWaypointDataTitlesTerms<R> get titles => ModulesWaypointDataTitlesTerms._(_emit);
}

extension type ModulesWaypointDataColumnsTerms<R>._(_Emit<R> _emit) {
  R get actions => _emit(FoxyMessageId.modulesWaypointDataColumnsActions);
  R get movement => _emit(FoxyMessageId.modulesWaypointDataColumnsMovement);
  R get pathId => _emit(FoxyMessageId.modulesWaypointDataColumnsPathId);
  R get pauseMs => _emit(FoxyMessageId.modulesWaypointDataColumnsPauseMs);
  R get pointNumber => _emit(FoxyMessageId.modulesWaypointDataColumnsPointNumber);
  R get value => _emit(FoxyMessageId.modulesWaypointDataColumnsValue);
}

extension type ModulesWaypointDataFieldsTerms<R>._(_Emit<R> _emit) {
  R get action => _emit(FoxyMessageId.modulesWaypointDataFieldsAction);
  R get actionChance => _emit(FoxyMessageId.modulesWaypointDataFieldsActionChance);
  R get delay => _emit(FoxyMessageId.modulesWaypointDataFieldsDelay);
  R get id => _emit(FoxyMessageId.modulesWaypointDataFieldsId);
  R get moveType => _emit(FoxyMessageId.modulesWaypointDataFieldsMoveType);
  R get orientation => _emit(FoxyMessageId.modulesWaypointDataFieldsOrientation);
  R get point => _emit(FoxyMessageId.modulesWaypointDataFieldsPoint);
  R get positionX => _emit(FoxyMessageId.modulesWaypointDataFieldsPositionX);
  R get positionY => _emit(FoxyMessageId.modulesWaypointDataFieldsPositionY);
  R get positionZ => _emit(FoxyMessageId.modulesWaypointDataFieldsPositionZ);
  R get smoothTransition => _emit(FoxyMessageId.modulesWaypointDataFieldsSmoothTransition);
  R get velocity => _emit(FoxyMessageId.modulesWaypointDataFieldsVelocity);
  R get wpguid => _emit(FoxyMessageId.modulesWaypointDataFieldsWpguid);
}

extension type ModulesWaypointDataTitlesTerms<R>._(_Emit<R> _emit) {
  R get addPathPoint => _emit(FoxyMessageId.modulesWaypointDataTitlesAddPathPoint);
  R get editPathPoints => _emit(FoxyMessageId.modulesWaypointDataTitlesEditPathPoints);
  R get movementAndTriggers => _emit(FoxyMessageId.modulesWaypointDataTitlesMovementAndTriggers);
  R get spaceCoordinates => _emit(FoxyMessageId.modulesWaypointDataTitlesSpaceCoordinates);
}

extension type NavigationTerms<R>._(_Emit<R> _emit) {
  R details(FoxyMessage title) => _emit(FoxyMessageId.navigationDetails, [title]);
  R list(FoxyMessage title) => _emit(FoxyMessageId.navigationList, [title]);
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
  SharedListFilterTerms<R> get listFilter => SharedListFilterTerms._(_emit);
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
  R reference(String id) => _emit(FoxyMessageId.sharedConditionEntityReference, [id]);
}

extension type SharedConditionFieldSemanticsTerms<R>._(_Emit<R> _emit) {
  R source(FoxyMessage label) => _emit(FoxyMessageId.sharedConditionFieldSemanticsSource, [label]);
  R sourceTemplate(FoxyMessage label) => _emit(FoxyMessageId.sharedConditionFieldSemanticsSourceTemplate, [label]);
}

extension type SharedCreatureFormationLinkedListTerms<R>._(_Emit<R> _emit) {
  R formationLoadFailed(FoxyMessage reason) => _emit(FoxyMessageId.sharedCreatureFormationLinkedListFormationLoadFailed, [reason]);
}

extension type SharedDatabaseLocaleEditorTerms<R>._(_Emit<R> _emit) {
  R get localeExample => _emit(FoxyMessageId.sharedDatabaseLocaleEditorLocaleExample);
  R get noLocaleRows => _emit(FoxyMessageId.sharedDatabaseLocaleEditorNoLocaleRows);
}

extension type SharedDbcLocaleFieldEditorTerms<R>._(_Emit<R> _emit) {
  R get locale => _emit(FoxyMessageId.sharedDbcLocaleFieldEditorLocale);
}

extension type SharedDialogTerms<R>._(_Emit<R> _emit) {
  R get progress => _emit(FoxyMessageId.sharedDialogProgress);
}

extension type SharedDialogUtilTerms<R>._(_Emit<R> _emit) {
  R get confirmCopyRecord => _emit(FoxyMessageId.sharedDialogUtilConfirmCopyRecord);
  R get confirmDeleteDescription => _emit(FoxyMessageId.sharedDialogUtilConfirmDeleteDescription);
  R failed({required String action, required FoxyMessage reason}) => _emit(FoxyMessageId.sharedDialogUtilFailed, [action, reason]);
  R get pickerTitle => _emit(FoxyMessageId.sharedDialogUtilPickerTitle);
  R pickerTitleWithLabel(String label) => _emit(FoxyMessageId.sharedDialogUtilPickerTitleWithLabel, [label]);
  R succeeded(String action) => _emit(FoxyMessageId.sharedDialogUtilSucceeded, [action]);
}

extension type SharedDisableFieldSemanticsTerms<R>._(_Emit<R> _emit) {
  R disableSign(FoxyMessage value) => _emit(FoxyMessageId.sharedDisableFieldSemanticsDisableSign, [value]);
}

extension type SharedEntityPickerTerms<R>._(_Emit<R> _emit) {
  R invalidInput(FoxyMessage reason) => _emit(FoxyMessageId.sharedEntityPickerInvalidInput, [reason]);
  R get searchAndSelect => _emit(FoxyMessageId.sharedEntityPickerSearchAndSelect);
  R searchError({required FoxyMessage label, required FoxyMessage reason}) => _emit(FoxyMessageId.sharedEntityPickerSearchError, [label, reason]);
}

extension type SharedEnumPickerTerms<R>._(_Emit<R> _emit) {
  R get clear => _emit(FoxyMessageId.sharedEnumPickerClear);
  R get nameOrValue => _emit(FoxyMessageId.sharedEnumPickerNameOrValue);
  R get noMatchingOptions => _emit(FoxyMessageId.sharedEnumPickerNoMatchingOptions);
  R get value => _emit(FoxyMessageId.sharedEnumPickerValue);
}

extension type SharedFlagPickerTerms<R>._(_Emit<R> _emit) {
  R get clear => _emit(FoxyMessageId.sharedFlagPickerClear);
  R get editFlags => _emit(FoxyMessageId.sharedFlagPickerEditFlags);
  R get flagNameOrValue => _emit(FoxyMessageId.sharedFlagPickerFlagNameOrValue);
  R get flagValue => _emit(FoxyMessageId.sharedFlagPickerFlagValue);
  R get noMatchingFlags => _emit(FoxyMessageId.sharedFlagPickerNoMatchingFlags);
}

extension type SharedFormDialogTerms<R>._(_Emit<R> _emit) {
  R get updating => _emit(FoxyMessageId.sharedFormDialogUpdating);
}

extension type SharedItemFieldSemanticsTerms<R>._(_Emit<R> _emit) {
  R subclass(FoxyMessage value) => _emit(FoxyMessageId.sharedItemFieldSemanticsSubclass, [value]);
}

extension type SharedListFilterTerms<R>._(_Emit<R> _emit) {
  R get button => _emit(FoxyMessageId.sharedListFilterButton);
  R condition({required String label, required String value}) => _emit(FoxyMessageId.sharedListFilterCondition, [label, value]);
  R remove(String condition) => _emit(FoxyMessageId.sharedListFilterRemove, [condition]);
  R title(String title) => _emit(FoxyMessageId.sharedListFilterTitle, [title]);
}

extension type SharedLocalePickerTerms<R>._(_Emit<R> _emit) {
  R get editTranslations => _emit(FoxyMessageId.sharedLocalePickerEditTranslations);
  R get saveBeforeEditingTranslations => _emit(FoxyMessageId.sharedLocalePickerSaveBeforeEditingTranslations);
}

extension type SharedLootEntityPickerDelegatesTerms<R>._(_Emit<R> _emit) {
  R reference(String reference) => _emit(FoxyMessageId.sharedLootEntityPickerDelegatesReference, [reference]);
}

extension type SharedMarkdownTerms<R>._(_Emit<R> _emit) {
  R get code => _emit(FoxyMessageId.sharedMarkdownCode);
  R get copyCode => _emit(FoxyMessageId.sharedMarkdownCopyCode);
  R get copyCodeFailed => _emit(FoxyMessageId.sharedMarkdownCopyCodeFailed);
}

extension type SharedNpcVendorEntityTerms<R>._(_Emit<R> _emit) {
  R commodityList(String item) => _emit(FoxyMessageId.sharedNpcVendorEntityCommodityList, [item]);
}

extension type SharedNpcVendorPickerSourcesTerms<R>._(_Emit<R> _emit) {
  R commodityListRecord({required String entry, required String rows}) => _emit(FoxyMessageId.sharedNpcVendorPickerSourcesCommodityListRecord, [entry, rows]);
}

extension type SharedSignedEntityPickerTerms<R>._(_Emit<R> _emit) {
  R invalidInput(FoxyMessage reason) => _emit(FoxyMessageId.sharedSignedEntityPickerInvalidInput, [reason]);
  R get searchAndSelect => _emit(FoxyMessageId.sharedSignedEntityPickerSearchAndSelect);
  R get writeNegativeAfterSelection => _emit(FoxyMessageId.sharedSignedEntityPickerWriteNegativeAfterSelection);
  R get writePositiveAfterSelection => _emit(FoxyMessageId.sharedSignedEntityPickerWritePositiveAfterSelection);
}

extension type SharedSmartScriptFieldSemanticsTerms<R>._(_Emit<R> _emit) {
  R flagAction({required FoxyMessage action, required String flag}) => _emit(FoxyMessageId.sharedSmartScriptFieldSemanticsFlagAction, [action, flag]);
}

extension type SharedSpellFieldSemanticsTerms<R>._(_Emit<R> _emit) {
  R effectAura({required FoxyMessage aura, required FoxyMessage effect}) => _emit(FoxyMessageId.sharedSpellFieldSemanticsEffectAura, [aura, effect]);
  R subclassMask(FoxyMessage value) => _emit(FoxyMessageId.sharedSpellFieldSemanticsSubclassMask, [value]);
}

extension type SharedSpellGroupEntityTerms<R>._(_Emit<R> _emit) {
  R subTechnology(String spellId) => _emit(FoxyMessageId.sharedSpellGroupEntitySubTechnology, [spellId]);
}

extension type SharedTableDisplayNamesTerms<R>._(_Emit<R> _emit) {
  R localize(FoxyMessage baseLabel) => _emit(FoxyMessageId.sharedTableDisplayNamesLocalize, [baseLabel]);
}

extension type SharedWindowButtonTerms<R>._(_Emit<R> _emit) {
  R get maximize => _emit(FoxyMessageId.sharedWindowButtonMaximize);
  R get minimize => _emit(FoxyMessageId.sharedWindowButtonMinimize);
  R get restore => _emit(FoxyMessageId.sharedWindowButtonRestore);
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
  R get connectMessage => _emit(FoxyMessageId.shellBootstrapConnectMessage);
  R get connectingToDatabase => _emit(FoxyMessageId.shellBootstrapConnectingToDatabase);
  R get loadConnectionSettingsFailed => _emit(FoxyMessageId.shellBootstrapLoadConnectionSettingsFailed);
  R get showNightlyNoticeMessage => _emit(FoxyMessageId.shellBootstrapShowNightlyNoticeMessage);
  R get showNightlyNoticeTitle => _emit(FoxyMessageId.shellBootstrapShowNightlyNoticeTitle);
  R get warning => _emit(FoxyMessageId.shellBootstrapWarning);
}

extension type ShellBootstrapSimulatorFormTerms<R>._(_Emit<R> _emit) {
  R get connect => _emit(FoxyMessageId.shellBootstrapSimulatorFormConnect);
  R get connectAzerothcoreMysql => _emit(FoxyMessageId.shellBootstrapSimulatorFormConnectAzerothcoreMysql);
  R get enterDatabasePassword => _emit(FoxyMessageId.shellBootstrapSimulatorFormEnterDatabasePassword);
  R get hidePassword => _emit(FoxyMessageId.shellBootstrapSimulatorFormHidePassword);
  R get host => _emit(FoxyMessageId.shellBootstrapSimulatorFormHost);
  R get password => _emit(FoxyMessageId.shellBootstrapSimulatorFormPassword);
  R get port => _emit(FoxyMessageId.shellBootstrapSimulatorFormPort);
  R get showPassword => _emit(FoxyMessageId.shellBootstrapSimulatorFormShowPassword);
  R get username => _emit(FoxyMessageId.shellBootstrapSimulatorFormUsername);
  R get welcomeToFoxy => _emit(FoxyMessageId.shellBootstrapSimulatorFormWelcomeToFoxy);
  R get worldDatabase => _emit(FoxyMessageId.shellBootstrapSimulatorFormWorldDatabase);
}

extension type ShellBootstrapWorkflowTerms<R>._(_Emit<R> _emit) {
  R get connectingToDatabase => _emit(FoxyMessageId.shellBootstrapWorkflowConnectingToDatabase);
  R connectionSettingsLoadFailed(FoxyMessage reason) => _emit(FoxyMessageId.shellBootstrapWorkflowConnectionSettingsLoadFailed, [reason]);
}

extension type ShellDashboardTerms<R>._(_Emit<R> _emit) {
  R get dashboard => _emit(FoxyMessageId.shellDashboardDashboard);
  R dashboardDataLoadFailed(FoxyMessage reason) => _emit(FoxyMessageId.shellDashboardDashboardDataLoadFailed, [reason]);
}

extension type ShellDbcReminderDialogTerms<R>._(_Emit<R> _emit) {
  R get goToImport => _emit(FoxyMessageId.shellDbcReminderDialogGoToImport);
  R get importLatestDbcHint => _emit(FoxyMessageId.shellDbcReminderDialogImportLatestDbcHint);
  R missingDbcTablesHint(String value) => _emit(FoxyMessageId.shellDbcReminderDialogMissingDbcTablesHint, [value]);
  R get remindMeLater => _emit(FoxyMessageId.shellDbcReminderDialogRemindMeLater);
  R get unimportedDbcDataFound => _emit(FoxyMessageId.shellDbcReminderDialogUnimportedDbcDataFound);
  R waitTable(String value) => _emit(FoxyMessageId.shellDbcReminderDialogWaitTable, [value]);
}

extension type ShellDirectorySettingRowTerms<R>._(_Emit<R> _emit) {
  R get browse => _emit(FoxyMessageId.shellDirectorySettingRowBrowse);
  R chooseDirectoryFailed(FoxyMessage reason) => _emit(FoxyMessageId.shellDirectorySettingRowChooseDirectoryFailed, [reason]);
  R get clientDirectoryNotConfigured => _emit(FoxyMessageId.shellDirectorySettingRowClientDirectoryNotConfigured);
  R get dbcDirectoryNotConfigured => _emit(FoxyMessageId.shellDirectorySettingRowDbcDirectoryNotConfigured);
  R get directoryMissing => _emit(FoxyMessageId.shellDirectorySettingRowDirectoryMissing);
  ShellDirectorySettingRowFieldsTerms<R> get fields => ShellDirectorySettingRowFieldsTerms._(_emit);
  R pathInputHint(String title) => _emit(FoxyMessageId.shellDirectorySettingRowPathInputHint, [title]);
  R saveDirectoryFailed(FoxyMessage reason) => _emit(FoxyMessageId.shellDirectorySettingRowSaveDirectoryFailed, [reason]);
}

extension type ShellDirectorySettingRowFieldsTerms<R>._(_Emit<R> _emit) {
  R get directoryPath => _emit(FoxyMessageId.shellDirectorySettingRowFieldsDirectoryPath);
}

extension type ShellFeatureCardTerms<R>._(_Emit<R> _emit) {
  R get addToFavorites => _emit(FoxyMessageId.shellFeatureCardAddToFavorites);
  R get pinToSidebar => _emit(FoxyMessageId.shellFeatureCardPinToSidebar);
  R get removeFromFavorites => _emit(FoxyMessageId.shellFeatureCardRemoveFromFavorites);
  R get unpin => _emit(FoxyMessageId.shellFeatureCardUnpin);
}

extension type ShellFontFamilyPickerDialogTerms<R>._(_Emit<R> _emit) {
  R get fontName => _emit(FoxyMessageId.shellFontFamilyPickerDialogFontName);
  R installed(String family) => _emit(FoxyMessageId.shellFontFamilyPickerDialogInstalled, [family]);
  R get noMatchingFonts => _emit(FoxyMessageId.shellFontFamilyPickerDialogNoMatchingFonts);
  R notInstalledCurrent(String current) => _emit(FoxyMessageId.shellFontFamilyPickerDialogNotInstalledCurrent, [current]);
  R get preview => _emit(FoxyMessageId.shellFontFamilyPickerDialogPreview);
  R get readingSystemFonts => _emit(FoxyMessageId.shellFontFamilyPickerDialogReadingSystemFonts);
  R get selectInterfaceFont => _emit(FoxyMessageId.shellFontFamilyPickerDialogSelectInterfaceFont);
  R get system => _emit(FoxyMessageId.shellFontFamilyPickerDialogSystem);
}

extension type ShellFrequentModuleTerms<R>._(_Emit<R> _emit) {
  R get commonFunctions => _emit(FoxyMessageId.shellFrequentModuleCommonFunctions);
  R get noFavorites => _emit(FoxyMessageId.shellFrequentModuleNoFavorites);
}

extension type ShellIntroductionTerms<R>._(_Emit<R> _emit) {
  R get description => _emit(FoxyMessageId.shellIntroductionDescription);
  R get introduction => _emit(FoxyMessageId.shellIntroductionIntroduction);
}

extension type ShellMoreTerms<R>._(_Emit<R> _emit) {
  R get addToFavorites => _emit(FoxyMessageId.shellMoreAddToFavorites);
  R get all => _emit(FoxyMessageId.shellMoreAll);
  R get moreFeatures => _emit(FoxyMessageId.shellMoreMoreFeatures);
  R get noMatchingModules => _emit(FoxyMessageId.shellMoreNoMatchingModules);
  R get pinToSidebar => _emit(FoxyMessageId.shellMorePinToSidebar);
  R get removeFromFavorites => _emit(FoxyMessageId.shellMoreRemoveFromFavorites);
  R get searchByNameOrDescription => _emit(FoxyMessageId.shellMoreSearchByNameOrDescription);
  R get unpin => _emit(FoxyMessageId.shellMoreUnpin);
  R updateFavoritesFailed(FoxyMessage reason) => _emit(FoxyMessageId.shellMoreUpdateFavoritesFailed, [reason]);
  R updatePinFailed(FoxyMessage reason) => _emit(FoxyMessageId.shellMoreUpdatePinFailed, [reason]);
  R get world => _emit(FoxyMessageId.shellMoreWorld);
}

extension type ShellQuickJumpDialogTerms<R>._(_Emit<R> _emit) {
  R get current => _emit(FoxyMessageId.shellQuickJumpDialogCurrent);
  R get emptyMessage => _emit(FoxyMessageId.shellQuickJumpDialogEmptyMessage);
  R get findMoreMatchingRecords => _emit(FoxyMessageId.shellQuickJumpDialogFindMoreMatchingRecords);
  R footerSummary(String value) => _emit(FoxyMessageId.shellQuickJumpDialogFooterSummary, [value]);
  R footerSummaryWithRecords({required String suffix, required String value, required String visibleResultCount}) => _emit(FoxyMessageId.shellQuickJumpDialogFooterSummaryWithRecords, [suffix, value, visibleResultCount]);
  R get goTo => _emit(FoxyMessageId.shellQuickJumpDialogGoTo);
  R get loadingMore => _emit(FoxyMessageId.shellQuickJumpDialogLoadingMore);
  R get loadingMoreWithEllipsis => _emit(FoxyMessageId.shellQuickJumpDialogLoadingMoreWithEllipsis);
  R get moreQuery => _emit(FoxyMessageId.shellQuickJumpDialogMoreQuery);
  R get noMatchingModules => _emit(FoxyMessageId.shellQuickJumpDialogNoMatchingModules);
  R get noMatchingModulesOrEntities => _emit(FoxyMessageId.shellQuickJumpDialogNoMatchingModulesOrEntities);
  R noModulesEntitySearchHint(String minAsciiQueryLength) => _emit(FoxyMessageId.shellQuickJumpDialogNoModulesEntitySearchHint, [minAsciiQueryLength]);
  R get searchByNameOrIdentifier => _emit(FoxyMessageId.shellQuickJumpDialogSearchByNameOrIdentifier);
  R get searchPlaceholder => _emit(FoxyMessageId.shellQuickJumpDialogSearchPlaceholder);
  R get searchingEntity => _emit(FoxyMessageId.shellQuickJumpDialogSearchingEntity);
  R totalItem({required String suffix, required String visibleResultCount}) => _emit(FoxyMessageId.shellQuickJumpDialogTotalItem, [suffix, visibleResultCount]);
}

extension type ShellScaffoldTerms<R>._(_Emit<R> _emit) {
  R get collapse => _emit(FoxyMessageId.shellScaffoldCollapse);
  R get collapseSidebar => _emit(FoxyMessageId.shellScaffoldCollapseSidebar);
  R get confirmLeaveDescription => _emit(FoxyMessageId.shellScaffoldConfirmLeaveDescription);
  R get discardChanges => _emit(FoxyMessageId.shellScaffoldDiscardChanges);
  R get expand => _emit(FoxyMessageId.shellScaffoldExpand);
  R get expandSidebar => _emit(FoxyMessageId.shellScaffoldExpandSidebar);
  R get quickJump => _emit(FoxyMessageId.shellScaffoldQuickJump);
  R get requestExitApp => _emit(FoxyMessageId.shellScaffoldRequestExitApp);
  R get stay => _emit(FoxyMessageId.shellScaffoldStay);
  R get unsavedChanges => _emit(FoxyMessageId.shellScaffoldUnsavedChanges);
}

extension type ShellServerDirReminderDialogTerms<R>._(_Emit<R> _emit) {
  R get configureServerDirectoryHint => _emit(FoxyMessageId.shellServerDirReminderDialogConfigureServerDirectoryHint);
  R get remindMeLater => _emit(FoxyMessageId.shellServerDirReminderDialogRemindMeLater);
  R get serverDbcDirectoryMissing => _emit(FoxyMessageId.shellServerDirReminderDialogServerDbcDirectoryMissing);
  R get serverDirectoryMissing => _emit(FoxyMessageId.shellServerDirReminderDialogServerDirectoryMissing);
}

extension type ShellSettingTerms<R>._(_Emit<R> _emit) {
  R get aiModelDescription => _emit(FoxyMessageId.shellSettingAiModelDescription);
  R get anotherSyncTaskRunning => _emit(FoxyMessageId.shellSettingAnotherSyncTaskRunning);
  R get appearanceSectionDescription => _emit(FoxyMessageId.shellSettingAppearanceSectionDescription);
  R get autoUpdateDescription => _emit(FoxyMessageId.shellSettingAutoUpdateDescription);
  R get changelogDescription => _emit(FoxyMessageId.shellSettingChangelogDescription);
  R get combinedExportDescription => _emit(FoxyMessageId.shellSettingCombinedExportDescription);
  R currentVersion(String version) => _emit(FoxyMessageId.shellSettingCurrentVersion, [version]);
  R get dataEditing => _emit(FoxyMessageId.shellSettingDataEditing);
  R get database => _emit(FoxyMessageId.shellSettingDatabase);
  R get dbcExportDescription => _emit(FoxyMessageId.shellSettingDbcExportDescription);
  R get dbcImportDescription => _emit(FoxyMessageId.shellSettingDbcImportDescription);
  R get dbcReminderDescription => _emit(FoxyMessageId.shellSettingDbcReminderDescription);
  R get disconnect => _emit(FoxyMessageId.shellSettingDisconnect);
  R get disconnectButton => _emit(FoxyMessageId.shellSettingDisconnectButton);
  R get disconnectDatabaseDescription => _emit(FoxyMessageId.shellSettingDisconnectDatabaseDescription);
  R get disconnectDisabledTooltip => _emit(FoxyMessageId.shellSettingDisconnectDisabledTooltip);
  R exitingConnectionFailed(FoxyMessage reason) => _emit(FoxyMessageId.shellSettingExitingConnectionFailed, [reason]);
  R get extractGameIcons => _emit(FoxyMessageId.shellSettingExtractGameIcons);
  R get extractingGameIcons => _emit(FoxyMessageId.shellSettingExtractingGameIcons);
  R get feedbackDescription => _emit(FoxyMessageId.shellSettingFeedbackDescription);
  R get fontFamilySectionDescription => _emit(FoxyMessageId.shellSettingFontFamilySectionDescription);
  R get gameIcons => _emit(FoxyMessageId.shellSettingGameIcons);
  R get iconExtractDescription => _emit(FoxyMessageId.shellSettingIconExtractDescription);
  R get iconExtractDialogDescription => _emit(FoxyMessageId.shellSettingIconExtractDialogDescription);
  R get importDbcFiles => _emit(FoxyMessageId.shellSettingImportDbcFiles);
  R get importDialogDescription => _emit(FoxyMessageId.shellSettingImportDialogDescription);
  R get importReminders => _emit(FoxyMessageId.shellSettingImportReminders);
  R get individualImportsAndExports => _emit(FoxyMessageId.shellSettingIndividualImportsAndExports);
  R get localeTablesDescription => _emit(FoxyMessageId.shellSettingLocaleTablesDescription);
  R get lorekeeper => _emit(FoxyMessageId.shellSettingLorekeeper);
  R modelServerConfigurationFailed(FoxyMessage reason) => _emit(FoxyMessageId.shellSettingModelServerConfigurationFailed, [reason]);
  R get modelServerConfigurationSaved => _emit(FoxyMessageId.shellSettingModelServerConfigurationSaved);
  R get mpqExportDescription => _emit(FoxyMessageId.shellSettingMpqExportDescription);
  R get noDatabaseConnection => _emit(FoxyMessageId.shellSettingNoDatabaseConnection);
  R get noLocaleTablesFound => _emit(FoxyMessageId.shellSettingNoLocaleTablesFound);
  R get openHomepageFailed => _emit(FoxyMessageId.shellSettingOpenHomepageFailed);
  R get openUpdateLogFailed => _emit(FoxyMessageId.shellSettingOpenUpdateLogFailed);
  R get projectPageDescription => _emit(FoxyMessageId.shellSettingProjectPageDescription);
  R get quickExport => _emit(FoxyMessageId.shellSettingQuickExport);
  R saveColorSettingsFailed(FoxyMessage reason) => _emit(FoxyMessageId.shellSettingSaveColorSettingsFailed, [reason]);
  R saveLocaleSettingsFailed(FoxyMessage reason) => _emit(FoxyMessageId.shellSettingSaveLocaleSettingsFailed, [reason]);
  R saveReminderFailed(FoxyMessage reason) => _emit(FoxyMessageId.shellSettingSaveReminderFailed, [reason]);
  R saveUpdateChannelFailed(FoxyMessage reason) => _emit(FoxyMessageId.shellSettingSaveUpdateChannelFailed, [reason]);
  R saveUpdateSettingsFailed(FoxyMessage reason) => _emit(FoxyMessageId.shellSettingSaveUpdateSettingsFailed, [reason]);
  R savingFontSettingsFailed(FoxyMessage reason) => _emit(FoxyMessageId.shellSettingSavingFontSettingsFailed, [reason]);
  R savingThemeSettingsFailed(FoxyMessage reason) => _emit(FoxyMessageId.shellSettingSavingThemeSettingsFailed, [reason]);
  R get setUpdateChannel => _emit(FoxyMessageId.shellSettingSetUpdateChannel);
  R setUpdateChannelDescription(String warning) => _emit(FoxyMessageId.shellSettingSetUpdateChannelDescription, [warning]);
  R get settings => _emit(FoxyMessageId.shellSettingSettings);
  R get stable => _emit(FoxyMessageId.shellSettingStable);
  R get startExtraction => _emit(FoxyMessageId.shellSettingStartExtraction);
  R get startImport => _emit(FoxyMessageId.shellSettingStartImport);
  R switchUpdateChannelConfirm(String label) => _emit(FoxyMessageId.shellSettingSwitchUpdateChannelConfirm, [label]);
  R get themePresetSectionDescription => _emit(FoxyMessageId.shellSettingThemePresetSectionDescription);
  R get updateChannelDescription => _emit(FoxyMessageId.shellSettingUpdateChannelDescription);
  R get updates => _emit(FoxyMessageId.shellSettingUpdates);
}

extension type ShellSetupStatusTerms<R>._(_Emit<R> _emit) {
  R get dbcFilesNotFound => _emit(FoxyMessageId.shellSetupStatusDbcFilesNotFound);
  R directoryNotFound(String trimmed) => _emit(FoxyMessageId.shellSetupStatusDirectoryNotFound, [trimmed]);
  R fieldRequired(FoxyMessage label) => _emit(FoxyMessageId.shellSetupStatusFieldRequired, [label]);
  R get mpqArchiveNotFound => _emit(FoxyMessageId.shellSetupStatusMpqArchiveNotFound);
}

extension type ShellSetupWizardDialogTerms<R>._(_Emit<R> _emit) {
  R get back => _emit(FoxyMessageId.shellSetupWizardDialogBack);
  R get checkingDbcData => _emit(FoxyMessageId.shellSetupWizardDialogCheckingDbcData);
  R get clientDirectory => _emit(FoxyMessageId.shellSetupWizardDialogClientDirectory);
  R get configureLaterDescription => _emit(FoxyMessageId.shellSetupWizardDialogConfigureLaterDescription);
  R get dbcStepDescription => _emit(FoxyMessageId.shellSetupWizardDialogDbcStepDescription);
  R get extractGameIconsHint => _emit(FoxyMessageId.shellSetupWizardDialogExtractGameIconsHint);
  R get extractingIcons => _emit(FoxyMessageId.shellSetupWizardDialogExtractingIcons);
  R get finishSetup => _emit(FoxyMessageId.shellSetupWizardDialogFinishSetup);
  R get finishSetupStepTitle => _emit(FoxyMessageId.shellSetupWizardDialogFinishSetupStepTitle);
  R get firstTimeSetup => _emit(FoxyMessageId.shellSetupWizardDialogFirstTimeSetup);
  R get importingDbc => _emit(FoxyMessageId.shellSetupWizardDialogImportingDbc);
  R get next => _emit(FoxyMessageId.shellSetupWizardDialogNext);
  R get openFoxy => _emit(FoxyMessageId.shellSetupWizardDialogOpenFoxy);
  R prepareGameDataBuilder(String n) => _emit(FoxyMessageId.shellSetupWizardDialogPrepareGameDataBuilder, [n]);
  R ruleStepSettings({required String stepIndex, required String title}) => _emit(FoxyMessageId.shellSetupWizardDialogRuleStepSettings, [stepIndex, title]);
  R get serverDirectory => _emit(FoxyMessageId.shellSetupWizardDialogServerDirectory);
  R get skip => _emit(FoxyMessageId.shellSetupWizardDialogSkip);
}

extension type ShellShortcutGuideTerms<R>._(_Emit<R> _emit) {
  R get quickAction => _emit(FoxyMessageId.shellShortcutGuideQuickAction);
}

extension type ShellTrendTerms<R>._(_Emit<R> _emit) {
  R get activityEmptyHint => _emit(FoxyMessageId.shellTrendActivityEmptyHint);
  R get developments => _emit(FoxyMessageId.shellTrendDevelopments);
  R fields(String changes) => _emit(FoxyMessageId.shellTrendFields, [changes]);
  R get noActivity => _emit(FoxyMessageId.shellTrendNoActivity);
}

extension type ShellUpdateDialogTerms<R>._(_Emit<R> _emit) {
  R get alreadyLatestVersion => _emit(FoxyMessageId.shellUpdateDialogAlreadyLatestVersion);
  R get cancelDownload => _emit(FoxyMessageId.shellUpdateDialogCancelDownload);
  R get checkForUpdates => _emit(FoxyMessageId.shellUpdateDialogCheckForUpdates);
  R get checkingForUpdates => _emit(FoxyMessageId.shellUpdateDialogCheckingForUpdates);
  R currentVersion(String value) => _emit(FoxyMessageId.shellUpdateDialogCurrentVersion, [value]);
  R currentVersionValue({required String value, required String versionText}) => _emit(FoxyMessageId.shellUpdateDialogCurrentVersionValue, [value, versionText]);
  R get downloadAndSwitch => _emit(FoxyMessageId.shellUpdateDialogDownloadAndSwitch);
  R get downloadAndUpdate => _emit(FoxyMessageId.shellUpdateDialogDownloadAndUpdate);
  R downloadingFoxy(String displayVersion) => _emit(FoxyMessageId.shellUpdateDialogDownloadingFoxy, [displayVersion]);
  R get downloadingUpdate => _emit(FoxyMessageId.shellUpdateDialogDownloadingUpdate);
  R get later => _emit(FoxyMessageId.shellUpdateDialogLater);
  R newVersionFound(String displayVersion) => _emit(FoxyMessageId.shellUpdateDialogNewVersionFound, [displayVersion]);
  R get notSpecifiedInThisUpdate => _emit(FoxyMessageId.shellUpdateDialogNotSpecifiedInThisUpdate);
  R get rebootImmediately => _emit(FoxyMessageId.shellUpdateDialogRebootImmediately);
  R get restartRequiredHint => _emit(FoxyMessageId.shellUpdateDialogRestartRequiredHint);
  R get restarting => _emit(FoxyMessageId.shellUpdateDialogRestarting);
  R get stable => _emit(FoxyMessageId.shellUpdateDialogStable);
  R switchTo(String target) => _emit(FoxyMessageId.shellUpdateDialogSwitchTo, [target]);
  R get switchToNightlyHint => _emit(FoxyMessageId.shellUpdateDialogSwitchToNightlyHint);
  R get switchToStableHint => _emit(FoxyMessageId.shellUpdateDialogSwitchToStableHint);
  R get upToDate => _emit(FoxyMessageId.shellUpdateDialogUpToDate);
  R get updateProgramFileMissing => _emit(FoxyMessageId.shellUpdateDialogUpdateProgramFileMissing);
  R get updateProgramStartFailed => _emit(FoxyMessageId.shellUpdateDialogUpdateProgramStartFailed);
  R get updateReady => _emit(FoxyMessageId.shellUpdateDialogUpdateReady);
  R updateReadyRestartHint(String displayVersion) => _emit(FoxyMessageId.shellUpdateDialogUpdateReadyRestartHint, [displayVersion]);
  R updateSharedDatabaseNotice({required String notice, required String value, required String versionText}) => _emit(FoxyMessageId.shellUpdateDialogUpdateSharedDatabaseNotice, [notice, value, versionText]);
}

extension type ShellVersionTerms<R>._(_Emit<R> _emit) {
  R get coreRevision => _emit(FoxyMessageId.shellVersionCoreRevision);
  R get coreVersion => _emit(FoxyMessageId.shellVersionCoreVersion);
  R get databaseVersion => _emit(FoxyMessageId.shellVersionDatabaseVersion);
  R get softwareVersion => _emit(FoxyMessageId.shellVersionSoftwareVersion);
  R get versionInformation => _emit(FoxyMessageId.shellVersionVersionInformation);
}

extension type ShellWelcomeTerms<R>._(_Emit<R> _emit) {
  R get numberOfModules => _emit(FoxyMessageId.shellWelcomeNumberOfModules);
  R get numberOfUses => _emit(FoxyMessageId.shellWelcomeNumberOfUses);
  R get welcomeToFoxy => _emit(FoxyMessageId.shellWelcomeWelcomeToFoxy);
}

extension type SyncTerms<R>._(_Emit<R> _emit) {
  SyncCombinedExportDialogTerms<R> get combinedExportDialog => SyncCombinedExportDialogTerms._(_emit);
  SyncCombinedExportWorkflowTerms<R> get combinedExportWorkflow => SyncCombinedExportWorkflowTerms._(_emit);
  SyncDbcExportDialogTerms<R> get dbcExportDialog => SyncDbcExportDialogTerms._(_emit);
  SyncDbcExportItemTerms<R> get dbcExportItem => SyncDbcExportItemTerms._(_emit);
  SyncDbcExportSelectionMixinTerms<R> get dbcExportSelectionMixin => SyncDbcExportSelectionMixinTerms._(_emit);
  SyncDbcExportSharedTerms<R> get dbcExportShared => SyncDbcExportSharedTerms._(_emit);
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
  R combinedExportCompleted({required String completed, required String name, required String skipped}) => _emit(FoxyMessageId.syncCombinedExportDialogCombinedExportCompleted, [completed, name, skipped]);
  R get configureDirectories => _emit(FoxyMessageId.syncCombinedExportDialogConfigureDirectories);
  R copiedFiles(String copied) => _emit(FoxyMessageId.syncCombinedExportDialogCopiedFiles, [copied]);
  R defaultFilename(String defaultPatchFileName) => _emit(FoxyMessageId.syncCombinedExportDialogDefaultFilename, [defaultPatchFileName]);
  R get emptySelection => _emit(FoxyMessageId.syncCombinedExportDialogEmptySelection);
  R get export => _emit(FoxyMessageId.syncCombinedExportDialogExport);
  R get exportCancelled => _emit(FoxyMessageId.syncCombinedExportDialogExportCancelled);
  R get exportComplete => _emit(FoxyMessageId.syncCombinedExportDialogExportComplete);
  R get exportDbcAndMpq => _emit(FoxyMessageId.syncCombinedExportDialogExportDbcAndMpq);
  R get exportingDbcAndMpq => _emit(FoxyMessageId.syncCombinedExportDialogExportingDbcAndMpq);
  SyncCombinedExportDialogFieldsTerms<R> get fields => SyncCombinedExportDialogFieldsTerms._(_emit);
  R get invalidFilename => _emit(FoxyMessageId.syncCombinedExportDialogInvalidFilename);
  R get noMatchingTables => _emit(FoxyMessageId.syncCombinedExportDialogNoMatchingTables);
  R get noTablesToExport => _emit(FoxyMessageId.syncCombinedExportDialogNoTablesToExport);
  R get oneKeyExportCancelled => _emit(FoxyMessageId.syncCombinedExportDialogOneKeyExportCancelled);
  R get readingTableStatistics => _emit(FoxyMessageId.syncCombinedExportDialogReadingTableStatistics);
  R get reselect => _emit(FoxyMessageId.syncCombinedExportDialogReselect);
  R get selectTables => _emit(FoxyMessageId.syncCombinedExportDialogSelectTables);
  R get table => _emit(FoxyMessageId.syncCombinedExportDialogTable);
}

extension type SyncCombinedExportDialogFieldsTerms<R>._(_Emit<R> _emit) {
  R get mpqFilename => _emit(FoxyMessageId.syncCombinedExportDialogFieldsMpqFilename);
}

extension type SyncCombinedExportWorkflowTerms<R>._(_Emit<R> _emit) {
  R exportError(FoxyMessage reason) => _emit(FoxyMessageId.syncCombinedExportWorkflowExportError, [reason]);
  R prepare(FoxyMessage reason) => _emit(FoxyMessageId.syncCombinedExportWorkflowPrepare, [reason]);
  R get prepareToExport => _emit(FoxyMessageId.syncCombinedExportWorkflowPrepareToExport);
}

extension type SyncDbcExportDialogTerms<R>._(_Emit<R> _emit) {
  R get configureServer => _emit(FoxyMessageId.syncDbcExportDialogConfigureServer);
  R copiedFiles(String copied) => _emit(FoxyMessageId.syncDbcExportDialogCopiedFiles, [copied]);
  R get dbcExportCancelled => _emit(FoxyMessageId.syncDbcExportDialogDbcExportCancelled);
  R get export => _emit(FoxyMessageId.syncDbcExportDialogExport);
  R get exportCancelled => _emit(FoxyMessageId.syncDbcExportDialogExportCancelled);
  R get exportComplete => _emit(FoxyMessageId.syncDbcExportDialogExportComplete);
  R get exportDbc => _emit(FoxyMessageId.syncDbcExportDialogExportDbc);
  R get exportingDbc => _emit(FoxyMessageId.syncDbcExportDialogExportingDbc);
  R filesExported({required String completed, required String skipped}) => _emit(FoxyMessageId.syncDbcExportDialogFilesExported, [completed, skipped]);
  R get noMatchingTables => _emit(FoxyMessageId.syncDbcExportDialogNoMatchingTables);
  R get noTablesToExport => _emit(FoxyMessageId.syncDbcExportDialogNoTablesToExport);
  R get readingTableStatistics => _emit(FoxyMessageId.syncDbcExportDialogReadingTableStatistics);
  R get reselect => _emit(FoxyMessageId.syncDbcExportDialogReselect);
  R get selectTables => _emit(FoxyMessageId.syncDbcExportDialogSelectTables);
  R get table => _emit(FoxyMessageId.syncDbcExportDialogTable);
}

extension type SyncDbcExportItemTerms<R>._(_Emit<R> _emit) {
  R get countingFailed => _emit(FoxyMessageId.syncDbcExportItemCountingFailed);
  R get emptyTable => _emit(FoxyMessageId.syncDbcExportItemEmptyTable);
  R rule(String count) => _emit(FoxyMessageId.syncDbcExportItemRule, [count]);
}

extension type SyncDbcExportSelectionMixinTerms<R>._(_Emit<R> _emit) {
  R applyProgress({required String completedFiles, required String rowText, required String totalFiles}) => _emit(FoxyMessageId.syncDbcExportSelectionMixinApplyProgress, [completedFiles, rowText, totalFiles]);
  R get cancelAll => _emit(FoxyMessageId.syncDbcExportSelectionMixinCancelAll);
  R get cancelMatch => _emit(FoxyMessageId.syncDbcExportSelectionMixinCancelMatch);
  R okay(String processedRows) => _emit(FoxyMessageId.syncDbcExportSelectionMixinOkay, [processedRows]);
  R get selectAll => _emit(FoxyMessageId.syncDbcExportSelectionMixinSelectAll);
  R get selectMatches => _emit(FoxyMessageId.syncDbcExportSelectionMixinSelectMatches);
  R selectedList({required String selectableCount, required String selectedCount}) => _emit(FoxyMessageId.syncDbcExportSelectionMixinSelectedList, [selectableCount, selectedCount]);
  R selectionSummaryWithMatches({required String summary, required String value, required String visibleSelected}) => _emit(FoxyMessageId.syncDbcExportSelectionMixinSelectionSummaryWithMatches, [summary, value, visibleSelected]);
}

extension type SyncDbcExportSharedTerms<R>._(_Emit<R> _emit) {
  R get copyingToDbcDirectory => _emit(FoxyMessageId.syncDbcExportSharedCopyingToDbcDirectory);
}

extension type SyncDbcExportWorkerTerms<R>._(_Emit<R> _emit) {
  R error(String error) => _emit(FoxyMessageId.syncDbcExportWorkerError, [error]);
  R get preparingForExport => _emit(FoxyMessageId.syncDbcExportWorkerPreparingForExport);
}

extension type SyncDbcExportWorkflowTerms<R>._(_Emit<R> _emit) {
  R get export => _emit(FoxyMessageId.syncDbcExportWorkflowExport);
  R exportError(FoxyMessage reason) => _emit(FoxyMessageId.syncDbcExportWorkflowExportError, [reason]);
  R prepare(FoxyMessage reason) => _emit(FoxyMessageId.syncDbcExportWorkflowPrepare, [reason]);
}

extension type SyncDbcImportDialogTerms<R>._(_Emit<R> _emit) {
  R get chooseServerDirectory => _emit(FoxyMessageId.syncDbcImportDialogChooseServerDirectory);
  R get dbcImportCancelled => _emit(FoxyMessageId.syncDbcImportDialogDbcImportCancelled);
  R get importCancelled => _emit(FoxyMessageId.syncDbcImportDialogImportCancelled);
  R get importComplete => _emit(FoxyMessageId.syncDbcImportDialogImportComplete);
  R importCompletedWriteFiles({required String completed, required String skipped}) => _emit(FoxyMessageId.syncDbcImportDialogImportCompletedWriteFiles, [completed, skipped]);
  R get importFailed => _emit(FoxyMessageId.syncDbcImportDialogImportFailed);
  R get importingDbc => _emit(FoxyMessageId.syncDbcImportDialogImportingDbc);
  R get noServerDbcDirectoryConfigured => _emit(FoxyMessageId.syncDbcImportDialogNoServerDbcDirectoryConfigured);
}

extension type SyncDbcImportWorkerTerms<R>._(_Emit<R> _emit) {
  R error(String error) => _emit(FoxyMessageId.syncDbcImportWorkerError, [error]);
  R presentingDbc(String name) => _emit(FoxyMessageId.syncDbcImportWorkerPresentingDbc, [name]);
  R processingDbc(String name) => _emit(FoxyMessageId.syncDbcImportWorkerProcessingDbc, [name]);
  R runDbcImportWorker(String name) => _emit(FoxyMessageId.syncDbcImportWorkerRunDbcImportWorker, [name]);
  R runDbcImportWorkerMessage(String directory) => _emit(FoxyMessageId.syncDbcImportWorkerRunDbcImportWorkerMessage, [directory]);
  R get scanComplete => _emit(FoxyMessageId.syncDbcImportWorkerScanComplete);
  R get scanningDbcDirectory => _emit(FoxyMessageId.syncDbcImportWorkerScanningDbcDirectory);
  R verifyingDbc(String name) => _emit(FoxyMessageId.syncDbcImportWorkerVerifyingDbc, [name]);
}

extension type SyncDbcImportWorkflowTerms<R>._(_Emit<R> _emit) {
  R applyProgress({required String completedFiles, required String rowText, required String totalFiles}) => _emit(FoxyMessageId.syncDbcImportWorkflowApplyProgress, [completedFiles, rowText, totalFiles]);
  R checkTables(FoxyMessage reason) => _emit(FoxyMessageId.syncDbcImportWorkflowCheckTables, [reason]);
  R dbcSettingsLoadFailed(FoxyMessage reason) => _emit(FoxyMessageId.syncDbcImportWorkflowDbcSettingsLoadFailed, [reason]);
  R get dbcTableCheckFailed => _emit(FoxyMessageId.syncDbcImportWorkflowDbcTableCheckFailed);
  R get dbcTableStructureIsIncompatible => _emit(FoxyMessageId.syncDbcImportWorkflowDbcTableStructureIsIncompatible);
  R get import => _emit(FoxyMessageId.syncDbcImportWorkflowImport);
  R importError(FoxyMessage reason) => _emit(FoxyMessageId.syncDbcImportWorkflowImportError, [reason]);
  R line({required String processedRows, required String totalRows}) => _emit(FoxyMessageId.syncDbcImportWorkflowLine, [processedRows, totalRows]);
  R okay(String processedRows) => _emit(FoxyMessageId.syncDbcImportWorkflowOkay, [processedRows]);
  R get readyForImport => _emit(FoxyMessageId.syncDbcImportWorkflowReadyForImport);
  R waitTable(String value) => _emit(FoxyMessageId.syncDbcImportWorkflowWaitTable, [value]);
}

extension type SyncDbcSyncSummaryTerms<R>._(_Emit<R> _emit) {
  R dbcSyncFailureSummary({required String completed, required FoxyMessage operation, required FoxyMessage result, required String skipped}) => _emit(FoxyMessageId.syncDbcSyncSummaryDbcSyncFailureSummary, [completed, operation, result, skipped]);
  R emptyTablesSkipped(String skipped) => _emit(FoxyMessageId.syncDbcSyncSummaryEmptyTablesSkipped, [skipped]);
  R errorCount(String value) => _emit(FoxyMessageId.syncDbcSyncSummaryErrorCount, [value]);
  R iconExtractionFailureSummary({required String extracted, required String skipped, required FoxyMessage suffix, required FoxyMessage top}) => _emit(FoxyMessageId.syncDbcSyncSummaryIconExtractionFailureSummary, [extracted, skipped, suffix, top]);
  R join({required FoxyMessage first, required FoxyMessage second}) => _emit(FoxyMessageId.syncDbcSyncSummaryJoin, [first, second]);
  R label({required FoxyMessage top, required FoxyMessage value}) => _emit(FoxyMessageId.syncDbcSyncSummaryLabel, [top, value]);
  R mpqExportFailureSummary(String completed) => _emit(FoxyMessageId.syncDbcSyncSummaryMpqExportFailureSummary, [completed]);
  R get noMpqPatchesGenerated => _emit(FoxyMessageId.syncDbcSyncSummaryNoMpqPatchesGenerated);
  R sourceError({required FoxyMessage failure, required String source}) => _emit(FoxyMessageId.syncDbcSyncSummarySourceError, [failure, source]);
}

extension type SyncDbcSyncUtilTerms<R>._(_Emit<R> _emit) {
  R get dbcTaskRunning => _emit(FoxyMessageId.syncDbcSyncUtilDbcTaskRunning);
  R missingFields(String value) => _emit(FoxyMessageId.syncDbcSyncUtilMissingFields, [value]);
  R startExportMessage(String n) => _emit(FoxyMessageId.syncDbcSyncUtilStartExportMessage, [n]);
  R startImportMessage(String text) => _emit(FoxyMessageId.syncDbcSyncUtilStartImportMessage, [text]);
  R get unknownWriterError => _emit(FoxyMessageId.syncDbcSyncUtilUnknownWriterError);
  R workerExitedUnexpectedly(String text) => _emit(FoxyMessageId.syncDbcSyncUtilWorkerExitedUnexpectedly, [text]);
  R get workerExitedWithoutReturningTheResult => _emit(FoxyMessageId.syncDbcSyncUtilWorkerExitedWithoutReturningTheResult);
}

extension type SyncDbcTableSelectListTerms<R>._(_Emit<R> _emit) {
  R get file => _emit(FoxyMessageId.syncDbcTableSelectListFile);
  R get records => _emit(FoxyMessageId.syncDbcTableSelectListRecords);
  R reportCountErrors({required FoxyMessage details, required String value}) => _emit(FoxyMessageId.syncDbcTableSelectListReportCountErrors, [details, value]);
}

extension type SyncIconExtractDialogTerms<R>._(_Emit<R> _emit) {
  R get configureClient => _emit(FoxyMessageId.syncIconExtractDialogConfigureClient);
  R get extractCancelled => _emit(FoxyMessageId.syncIconExtractDialogExtractCancelled);
  R get extractingIcons => _emit(FoxyMessageId.syncIconExtractDialogExtractingIcons);
  R get extractionComplete => _emit(FoxyMessageId.syncIconExtractDialogExtractionComplete);
  R get gameIconExtractionCancelled => _emit(FoxyMessageId.syncIconExtractDialogGameIconExtractionCancelled);
  R get iconExtractFailed => _emit(FoxyMessageId.syncIconExtractDialogIconExtractFailed);
  R iconsExtracted({required String extracted, required String skipped}) => _emit(FoxyMessageId.syncIconExtractDialogIconsExtracted, [extracted, skipped]);
  R get noClientDirectoryConfigured => _emit(FoxyMessageId.syncIconExtractDialogNoClientDirectoryConfigured);
}

extension type SyncIconExtractWorkflowTerms<R>._(_Emit<R> _emit) {
  R applyProgress({required String completed, required String total}) => _emit(FoxyMessageId.syncIconExtractWorkflowApplyProgress, [completed, total]);
  R clientSettingsLoadFailed(FoxyMessage reason) => _emit(FoxyMessageId.syncIconExtractWorkflowClientSettingsLoadFailed, [reason]);
  R errorExtracting(FoxyMessage reason) => _emit(FoxyMessageId.syncIconExtractWorkflowErrorExtracting, [reason]);
  R get readyForExtraction => _emit(FoxyMessageId.syncIconExtractWorkflowReadyForExtraction);
}

extension type SyncMpqExportDialogTerms<R>._(_Emit<R> _emit) {
  R get configureClient => _emit(FoxyMessageId.syncMpqExportDialogConfigureClient);
  R defaultFilename(String defaultPatchFileName) => _emit(FoxyMessageId.syncMpqExportDialogDefaultFilename, [defaultPatchFileName]);
  R get emptySelection => _emit(FoxyMessageId.syncMpqExportDialogEmptySelection);
  R get export => _emit(FoxyMessageId.syncMpqExportDialogExport);
  R get exportCancelled => _emit(FoxyMessageId.syncMpqExportDialogExportCancelled);
  R get exportComplete => _emit(FoxyMessageId.syncMpqExportDialogExportComplete);
  R get exportMpqPatch => _emit(FoxyMessageId.syncMpqExportDialogExportMpqPatch);
  R get exportingMpqPatches => _emit(FoxyMessageId.syncMpqExportDialogExportingMpqPatches);
  SyncMpqExportDialogFieldsTerms<R> get fields => SyncMpqExportDialogFieldsTerms._(_emit);
  R get invalidFilename => _emit(FoxyMessageId.syncMpqExportDialogInvalidFilename);
  R get noMatchingTables => _emit(FoxyMessageId.syncMpqExportDialogNoMatchingTables);
  R get noTablesToExport => _emit(FoxyMessageId.syncMpqExportDialogNoTablesToExport);
  R get patchCancelled => _emit(FoxyMessageId.syncMpqExportDialogPatchCancelled);
  R patchCreated({required String completed, required String name, required String skipped}) => _emit(FoxyMessageId.syncMpqExportDialogPatchCreated, [completed, name, skipped]);
  R get readingTableStatistics => _emit(FoxyMessageId.syncMpqExportDialogReadingTableStatistics);
  R get reselect => _emit(FoxyMessageId.syncMpqExportDialogReselect);
  R get selectTables => _emit(FoxyMessageId.syncMpqExportDialogSelectTables);
  R get table => _emit(FoxyMessageId.syncMpqExportDialogTable);
}

extension type SyncMpqExportDialogFieldsTerms<R>._(_Emit<R> _emit) {
  R get mpqFilename => _emit(FoxyMessageId.syncMpqExportDialogFieldsMpqFilename);
}

extension type SyncMpqExportWorkerTerms<R>._(_Emit<R> _emit) {
  R error(String error) => _emit(FoxyMessageId.syncMpqExportWorkerError, [error]);
  R get preparingToExportMpq => _emit(FoxyMessageId.syncMpqExportWorkerPreparingToExportMpq);
}

extension type SyncMpqExportWorkflowTerms<R>._(_Emit<R> _emit) {
  R exportError(FoxyMessage reason) => _emit(FoxyMessageId.syncMpqExportWorkflowExportError, [reason]);
  R prepare(FoxyMessage reason) => _emit(FoxyMessageId.syncMpqExportWorkflowPrepare, [reason]);
}

extension type SyncSkippedTerms<R>._(_Emit<R> _emit) {
  R emptyTables(int count) => _emit(FoxyMessageId.syncSkippedEmptyTables, [count]);
  R existing(int count) => _emit(FoxyMessageId.syncSkippedExisting, [count]);
  R files(int count) => _emit(FoxyMessageId.syncSkippedFiles, [count]);
}

extension type TabsTerms<R>._(_Emit<R> _emit) {
  R get actionButtons => _emit(FoxyMessageId.tabsActionButtons);
  R get addon => _emit(FoxyMessageId.tabsAddon);
  R get areaRequirements => _emit(FoxyMessageId.tabsAreaRequirements);
  R get bonusCoefficients => _emit(FoxyMessageId.tabsBonusCoefficients);
  R get completionDialogue => _emit(FoxyMessageId.tabsCompletionDialogue);
  R get creatureFormation => _emit(FoxyMessageId.tabsCreatureFormation);
  R get creatureQuests => _emit(FoxyMessageId.tabsCreatureQuests);
  R get creatureSpells => _emit(FoxyMessageId.tabsCreatureSpells);
  R get creatureText => _emit(FoxyMessageId.tabsCreatureText);
  R get creatures => _emit(FoxyMessageId.tabsCreatures);
  R get criteria => _emit(FoxyMessageId.tabsCriteria);
  R get customAttributes => _emit(FoxyMessageId.tabsCustomAttributes);
  R get customSpells => _emit(FoxyMessageId.tabsCustomSpells);
  R get deliveryNpc => _emit(FoxyMessageId.tabsDeliveryNpc);
  R get destination => _emit(FoxyMessageId.tabsDestination);
  R get endingObjects => _emit(FoxyMessageId.tabsEndingObjects);
  R get equipment => _emit(FoxyMessageId.tabsEquipment);
  R get eventCreatures => _emit(FoxyMessageId.tabsEventCreatures);
  R get eventItems => _emit(FoxyMessageId.tabsEventItems);
  R get eventObjects => _emit(FoxyMessageId.tabsEventObjects);
  R get factionTemplate => _emit(FoxyMessageId.tabsFactionTemplate);
  R get fetchingNpc => _emit(FoxyMessageId.tabsFetchingNpc);
  R get fishingLoot => _emit(FoxyMessageId.tabsFishingLoot);
  R get inn => _emit(FoxyMessageId.tabsInn);
  R get itemLoot => _emit(FoxyMessageId.tabsItemLoot);
  R get killLoot => _emit(FoxyMessageId.tabsKillLoot);
  R get killReputation => _emit(FoxyMessageId.tabsKillReputation);
  R get linkedQuests => _emit(FoxyMessageId.tabsLinkedQuests);
  R get linkedSpells => _emit(FoxyMessageId.tabsLinkedSpells);
  R get loginSpells => _emit(FoxyMessageId.tabsLoginSpells);
  R get members => _emit(FoxyMessageId.tabsMembers);
  R get millingLoot => _emit(FoxyMessageId.tabsMillingLoot);
  R get models => _emit(FoxyMessageId.tabsModels);
  R get movement => _emit(FoxyMessageId.tabsMovement);
  R get movementOverrides => _emit(FoxyMessageId.tabsMovementOverrides);
  R get objectLoot => _emit(FoxyMessageId.tabsObjectLoot);
  R get objectQuests => _emit(FoxyMessageId.tabsObjectQuests);
  R get objects => _emit(FoxyMessageId.tabsObjects);
  R get offerEmotes => _emit(FoxyMessageId.tabsOfferEmotes);
  R get options => _emit(FoxyMessageId.tabsOptions);
  R get pickpocketingLoot => _emit(FoxyMessageId.tabsPickpocketingLoot);
  R get prerequisites => _emit(FoxyMessageId.tabsPrerequisites);
  R get procSettings => _emit(FoxyMessageId.tabsProcSettings);
  R get prospectingLoot => _emit(FoxyMessageId.tabsProspectingLoot);
  R get questItems => _emit(FoxyMessageId.tabsQuestItems);
  R get questRelations => _emit(FoxyMessageId.tabsQuestRelations);
  R get quests => _emit(FoxyMessageId.tabsQuests);
  R get raceAndClassRestrictions => _emit(FoxyMessageId.tabsRaceAndClassRestrictions);
  R get requirements => _emit(FoxyMessageId.tabsRequirements);
  R get resistances => _emit(FoxyMessageId.tabsResistances);
  R get rewardDialogue => _emit(FoxyMessageId.tabsRewardDialogue);
  R get rewards => _emit(FoxyMessageId.tabsRewards);
  R get seasonalQuests => _emit(FoxyMessageId.tabsSeasonalQuests);
  R get skinningLoot => _emit(FoxyMessageId.tabsSkinningLoot);
  R get smartaiScripts => _emit(FoxyMessageId.tabsSmartaiScripts);
  R get spawnPool => _emit(FoxyMessageId.tabsSpawnPool);
  R get spawns => _emit(FoxyMessageId.tabsSpawns);
  R get spellLoot => _emit(FoxyMessageId.tabsSpellLoot);
  R get spellRanks => _emit(FoxyMessageId.tabsSpellRanks);
  R get startingItems => _emit(FoxyMessageId.tabsStartingItems);
  R get startingObjects => _emit(FoxyMessageId.tabsStartingObjects);
  R get startingSkills => _emit(FoxyMessageId.tabsStartingSkills);
  R get subpools => _emit(FoxyMessageId.tabsSubpools);
  R get taughtSkills => _emit(FoxyMessageId.tabsTaughtSkills);
  R get text => _emit(FoxyMessageId.tabsText);
  R get trainer => _emit(FoxyMessageId.tabsTrainer);
  R get vendor => _emit(FoxyMessageId.tabsVendor);
  R get waypoints => _emit(FoxyMessageId.tabsWaypoints);
}
