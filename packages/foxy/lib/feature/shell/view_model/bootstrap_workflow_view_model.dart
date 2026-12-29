import 'package:foxy/feature/shell/use_case/bootstrap_application_use_case.dart';
import 'package:foxy/feature/shell/view_model/database_session_view_model.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/platform/foxy_build.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:signals/signals.dart';

class BootstrapWorkflowViewModel with FieldControllerMixin {
  final BootstrapApplicationUseCase _useCase;
  final ConfigUtil _configUtil;
  final _session = GetIt.instance.get<DatabaseSessionViewModel>();

  final status = signal(WorkflowStatus.idle);
  final progress = signal<double?>(null);
  final progressLabel = signal('');
  final progressDetail = signal('');
  final errorMessage = signal<FoxyMessage?>(null);
  final result = signal<BootstrapApplicationResult?>(null);
  final version = signal('');

  late final hostController = registerController(StringFieldController());
  late final portController = registerController(StringFieldController());
  late final databaseController = registerController(StringFieldController());
  late final usernameController = registerController(StringFieldController());
  late final passwordController = registerController(StringFieldController());

  var _attemptToken = 0;

  BootstrapWorkflowViewModel({
    BootstrapApplicationUseCase? useCase,
    ConfigUtil? configUtil,
  }) : _useCase = useCase ?? GetIt.instance.get<BootstrapApplicationUseCase>(),
       _configUtil = configUtil ?? GetIt.instance.get<ConfigUtil>();

  bool get _isActive =>
      status.value == WorkflowStatus.preparing ||
      status.value == WorkflowStatus.running ||
      status.value == WorkflowStatus.cancelling;

  Future<void> cancel() async {
    // Database connection and migrations have no safe mid-flight cancellation.
  }

  void dispose() {
    _attemptToken++;
    disposeControllers();
  }

  Future<void> prepare() async {
    if (_isActive) return;
    final token = ++_attemptToken;
    status.value = WorkflowStatus.preparing;
    errorMessage.value = null;
    try {
      final config = await _configUtil.load();
      if (token != _attemptToken) return;
      hostController.init(config['host']?.toString() ?? '127.0.0.1');
      portController.init(config['port']?.toString() ?? '3306');
      final database = config['database']?.toString().trim() ?? '';
      databaseController.init(
        database.isEmpty ? Database.defaultDatabase : database,
      );
      usernameController.init(config['username']?.toString() ?? '');
      passwordController.init(config['password']?.toString() ?? '');
      final packageInfo = await PackageInfo.fromPlatform();
      if (token != _attemptToken) return;
      version.value = FoxyBuild.versionLabel(packageInfo);
      status.value = WorkflowStatus.idle;
    } catch (error) {
      if (token != _attemptToken) return;
      errorMessage.value = FoxyTexts.msg.shell.bootstrapWorkflow
          .failedToLoadConnectionConfiguration(FoxyExceptions.describe(error));
      status.value = WorkflowStatus.failed;
      rethrow;
    }
  }

  void reset() {
    if (_isActive) return;
    _attemptToken++;
    status.value = WorkflowStatus.idle;
    progress.value = null;
    progressLabel.value = '';
    progressDetail.value = '';
    errorMessage.value = null;
    result.value = null;
  }

  Future<void> retry() async {
    errorMessage.value = null;
    await start();
  }

  Future<void> start() async {
    if (_isActive) return;
    final port = BootstrapPort.parse(portController.collect());
    if (port == null) {
      final error = ValidationException(
        'invalid port: enter an integer between 1 and 65535',
      );
      errorMessage.value = FoxyExceptions.describe(error);
      status.value = WorkflowStatus.failed;
      throw error;
    }

    final token = ++_attemptToken;
    status.value = WorkflowStatus.running;
    progress.value = null;
    progressLabel.value = FoxyTexts.chinese.resolve(
      FoxyMsg.metadataBootstrapWorkflowViewModelConnectingToDatabase,
    );
    progressDetail.value = '';
    errorMessage.value = null;
    result.value = null;
    try {
      // useSsl is not exposed to regular users: the UI has no switch, and
      // the use case reads the use_ssl key from config.yaml (recommended
      // for remote hosts).
      final nextResult = await _useCase.execute(
        BootstrapApplicationInput(
          host: hostController.collect(),
          port: port,
          database: databaseController.collect(),
          username: usernameController.collect(),
          password: passwordController.collect(),
        ),
      );
      if (token != _attemptToken) return;
      _session.applyBootstrap(nextResult);
      result.value = nextResult;
      progressLabel.value = '';
      status.value = WorkflowStatus.succeeded;
    } catch (error) {
      if (token != _attemptToken) return;
      progressLabel.value = '';
      errorMessage.value = FoxyExceptions.describe(error);
      status.value = WorkflowStatus.failed;
      rethrow;
    }
  }
}
