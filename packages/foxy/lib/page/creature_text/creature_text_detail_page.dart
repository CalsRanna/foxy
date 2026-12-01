import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/entity/creature_text_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/creature_text/creature_text_view.dart';
import 'package:foxy/view_model/creature_text_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class CreatureTextDetailPage extends StatefulWidget {
  final CreatureTextKey? creatureTextKey;

  const CreatureTextDetailPage({super.key, this.creatureTextKey});

  @override
  State<CreatureTextDetailPage> createState() => _CreatureTextDetailPageState();
}

class _CreatureTextDetailPageState extends State<CreatureTextDetailPage> {
  final viewModel = GetIt.instance.get<CreatureTextDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final entity = viewModel.entity.value;
        final recordName = entity == null
            ? null
            : (entity.comment.isNotEmpty ? entity.comment : entity.text);
        return FoxyDetailPageLayout(
          title: '生物台词详情',
          recordKey: key == null
              ? null
              : '#${key.creatureId}:${key.groupId}:${key.id}',
          recordName: recordName,
          isNew: key == null,
          child: FoxyTab(
            tabs: const [Text('基本信息')],
            contents: [CreatureTextView(viewModel: viewModel)],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    try {
      await viewModel.initSignals(key: widget.creatureTextKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
