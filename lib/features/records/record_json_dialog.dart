import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/audio/sound_service.dart';
import '../../core/feedback/fx.dart';
import '../../core/game/game_info.dart';
import '../../core/storage/app_store.dart';
import '../../core/storage/record_file_transfer.dart';
import '../../core/theme/palette.dart';
import '../../core/widgets/candy_button.dart';
import '../../core/widgets/candy_panel.dart';
import '../../core/widgets/pressable.dart';
import '../../games/catalog.dart';
import '../../l10n/l10n.dart';

/// Opens the JSON export dialog for either a single game ([game] != null, with
/// an option to switch to all games) or all games ([game] == null).
Future<void> showRecordExportDialog(
  BuildContext context, {
  GameInfo? game,
}) {
  return showDialog<void>(
    context: context,
    builder: (context) => _RecordExportDialog(game: game),
  );
}

/// Opens the JSON import dialog supporting both native `.json` file selection
/// and clipboard / manual text paste, with live schema validation.
Future<RecordImportResult?> showRecordImportDialog(
  BuildContext context, {
  GameInfo? game,
}) {
  return showDialog<RecordImportResult>(
    context: context,
    builder: (context) => _RecordImportDialog(game: game),
  );
}

String _gameName(AppLocalizations l10n, String gameId) {
  for (final g in GameCatalog.all) {
    if (g.id == gameId) return g.copy(l10n).name;
  }
  return gameId;
}

class _RecordExportDialog extends StatefulWidget {
  const _RecordExportDialog({this.game});

  final GameInfo? game;

  @override
  State<_RecordExportDialog> createState() => _RecordExportDialogState();
}

class _RecordExportDialogState extends State<_RecordExportDialog> {
  late bool _singleGame = widget.game != null;
  String? _statusMessage;
  bool _statusIsError = false;
  bool _busy = false;

  String? get _activeGameId => _singleGame ? widget.game?.id : null;

  String get _jsonText =>
      AppStore.instance.exportRecordsJson(gameId: _activeGameId);

  Future<void> _exportFile() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _statusMessage = null;
    });
    final json = _jsonText;
    final fileName = RecordFileTransfer.defaultFileName(gameId: _activeGameId);
    final res = await RecordFileTransfer.exportJsonFile(
      fileName: fileName,
      content: json,
    );
    if (!mounted) return;
    setState(() {
      _busy = false;
      switch (res.status) {
        case FileTransferStatus.success:
          Fx.play(Sfx.star, buzz: Buzz.light);
          _statusMessage = res.message ?? '已保存 $fileName';
          _statusIsError = false;
        case FileTransferStatus.cancelled:
          _statusMessage = '已取消保存';
          _statusIsError = false;
        case FileTransferStatus.unsupported:
        case FileTransferStatus.error:
          _statusMessage = res.message ?? '保存文件失败，可直接点击“复制 JSON”';
          _statusIsError = true;
      }
    });
  }

  Future<void> _copyJson() async {
    await Clipboard.setData(ClipboardData(text: _jsonText));
    Fx.play(Sfx.pop, buzz: Buzz.light);
    if (!mounted) return;
    setState(() {
      _statusMessage = '已复制 JSON 到剪贴板';
      _statusIsError = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final json = _jsonText;
    final pkg = _tryDecode(json);
    final maxH = MediaQuery.sizeOf(context).height * 0.85;
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 520, maxHeight: maxH),
        child: CandyPanel(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Icon(Icons.upload_file_rounded,
                        color: Candy.orange.shade, size: 26),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text('导出 JSON 纪录', style: FunText.title(size: 20)),
                    ),
                    CandyIconButton(
                      icon: Icons.close_rounded,
                      size: 38,
                      onTap: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
                if (widget.game != null) ...[
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _ScopePill(
                          label:
                              '仅 ${widget.game!.copy(AppLocalizations.of(context)).name}',
                          selected: _singleGame,
                          candy: Candy.sun,
                          onTap: () => setState(() {
                            _singleGame = true;
                            _statusMessage = null;
                          }),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _ScopePill(
                          label: '全部游戏',
                          selected: !_singleGame,
                          candy: Candy.ocean,
                          onTap: () => setState(() {
                            _singleGame = false;
                            _statusMessage = null;
                          }),
                        ),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    CandyChip(
                      label: '${pkg?.gameCount ?? 0} 款游戏',
                      candy: Candy.sun,
                      fontSize: 12,
                    ),
                    CandyChip(
                      label: '${pkg?.totalBestCount ?? 0} 条最佳',
                      candy: Candy.mint,
                      fontSize: 12,
                    ),
                    CandyChip(
                      label: '${pkg?.totalHistoryCount ?? 0} 局历史',
                      candy: Candy.ocean,
                      fontSize: 12,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  height: 180,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                        color: Palette.ink.withOpacity(0.35), width: 2),
                  ),
                  child: SingleChildScrollView(
                    child: SelectableText(
                      json,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12,
                        color: Palette.ink,
                        height: 1.35,
                      ),
                    ),
                  ),
                ),
                if (_statusMessage != null) ...[
                  const SizedBox(height: 10),
                  _StatusBanner(
                    message: _statusMessage!,
                    isError: _statusIsError,
                  ),
                ],
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: CandyButton(
                        label: _busy ? '保存中…' : '保存文件',
                        icon: Icons.save_alt_rounded,
                        candy: Candy.mint,
                        height: 48,
                        fontSize: 16,
                        onTap: _busy ? null : _exportFile,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: CandyButton(
                        label: '复制 JSON',
                        icon: Icons.copy_rounded,
                        candy: Candy.sun,
                        height: 48,
                        fontSize: 16,
                        onTap: _copyJson,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  RecordExportPackage? _tryDecode(String raw) {
    try {
      return RecordExportPackage.decode(raw);
    } on Object {
      return null;
    }
  }
}

class _RecordImportDialog extends StatefulWidget {
  const _RecordImportDialog({this.game});

  final GameInfo? game;

  @override
  State<_RecordImportDialog> createState() => _RecordImportDialogState();
}

class _RecordImportDialogState extends State<_RecordImportDialog> {
  final _controller = TextEditingController();
  RecordImportMode _mode = RecordImportMode.merge;
  bool _onlyCurrentGame = false;
  RecordExportPackage? _parsed;
  String? _error;
  String? _sourceHint;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _onlyCurrentGame = widget.game != null;
    _controller.addListener(_validate);
  }

  @override
  void dispose() {
    _controller.removeListener(_validate);
    _controller.dispose();
    super.dispose();
  }

  void _validate() {
    final text = _controller.text;
    if (text.trim().isEmpty) {
      setState(() {
        _parsed = null;
        _error = null;
      });
      return;
    }
    try {
      final pkg = RecordExportPackage.decode(text);
      final currentId = widget.game?.id;
      final canFilter = currentId != null && pkg.games.containsKey(currentId);
      setState(() {
        _parsed = pkg;
        _error = null;
        if (!canFilter) {
          _onlyCurrentGame = false;
        }
      });
    } on FormatException catch (e) {
      setState(() {
        _parsed = null;
        _error = e.message;
      });
    }
  }

  Future<void> _pickFile() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _sourceHint = null;
    });
    final res = await RecordFileTransfer.importJsonFile();
    if (!mounted) return;
    setState(() => _busy = false);
    switch (res.status) {
      case FileTransferStatus.success:
        if (res.content != null) {
          _controller.text = res.content!;
          setState(() {
            _sourceHint =
                res.fileName != null ? '已读取文件：${res.fileName}' : '已读取 JSON 文件';
          });
        }
      case FileTransferStatus.cancelled:
        break;
      case FileTransferStatus.unsupported:
      case FileTransferStatus.error:
        setState(() {
          _error = res.message ?? '选择文件失败，可点击“粘贴剪贴板”导入';
        });
    }
  }

  Future<void> _pasteClipboard() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    if (!mounted) return;
    final text = data?.text;
    if (text == null || text.trim().isEmpty) {
      setState(() => _error = '剪贴板里没有文本内容');
      return;
    }
    Fx.tap();
    _controller.text = text;
    setState(() => _sourceHint = '已从剪贴板粘贴');
  }

  void _confirmImport() {
    final pkg = _parsed;
    if (pkg == null) return;
    final filterId = _onlyCurrentGame ? widget.game?.id : null;
    try {
      final res = AppStore.instance.importRecordsPackage(
        pkg,
        mode: _mode,
        onlyGameId: filterId,
      );
      Fx.play(Sfx.star, buzz: Buzz.medium);
      Navigator.of(context).pop(res);
    } on FormatException catch (e) {
      setState(() => _error = e.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final pkg = _parsed;
    final currentId = widget.game?.id;
    final showCurrentToggle = pkg != null &&
        currentId != null &&
        pkg.games.containsKey(currentId) &&
        pkg.games.length > 1;
    final maxH = MediaQuery.sizeOf(context).height * 0.88;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 520, maxHeight: maxH),
        child: CandyPanel(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Icon(Icons.download_rounded,
                      color: Candy.ocean.shade, size: 26),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text('导入 JSON 纪录', style: FunText.title(size: 20)),
                  ),
                  CandyIconButton(
                    icon: Icons.close_rounded,
                    size: 38,
                    onTap: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Flexible(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: CandyButton(
                              label: _busy ? '读取中…' : '选择文件',
                              icon: Icons.folder_open_rounded,
                              candy: Candy.ocean,
                              foreground: Colors.white,
                              height: 44,
                              fontSize: 15,
                              onTap: _busy ? null : _pickFile,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: CandyButton(
                              label: '粘贴剪贴板',
                              icon: Icons.content_paste_rounded,
                              candy: Candy.sun,
                              height: 44,
                              fontSize: 15,
                              onTap: _pasteClipboard,
                            ),
                          ),
                        ],
                      ),
                      if (_sourceHint != null) ...[
                        const SizedBox(height: 8),
                        Text(_sourceHint!, style: FunText.caption()),
                      ],
                      const SizedBox(height: 10),
                      TextField(
                        controller: _controller,
                        maxLines: 5,
                        minLines: 3,
                        style: const TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 12,
                          color: Palette.ink,
                        ),
                        decoration: InputDecoration(
                          hintText: '选择 .json 文件，或在此粘贴导出的 JSON 内容…',
                          hintStyle: FunText.caption(size: 13),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.all(10),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(
                                color: Palette.ink.withOpacity(0.35), width: 2),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(
                                color: Palette.ink.withOpacity(0.35), width: 2),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                                color: Palette.ink, width: 2.5),
                          ),
                        ),
                      ),
                      if (_error != null) ...[
                        const SizedBox(height: 10),
                        _StatusBanner(message: _error!, isError: true),
                      ],
                      if (pkg != null) ...[
                        const SizedBox(height: 10),
                        _ImportPreviewCard(
                          pkg: pkg,
                          onlyGameId: _onlyCurrentGame ? currentId : null,
                        ),
                      ],
                      if (showCurrentToggle) ...[
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: _ScopePill(
                                label:
                                    '仅导入 ${widget.game!.copy(AppLocalizations.of(context)).name}',
                                selected: _onlyCurrentGame,
                                candy: Candy.sun,
                                onTap: () =>
                                    setState(() => _onlyCurrentGame = true),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _ScopePill(
                                label: '导入全部 ${pkg.gameCount} 款',
                                selected: !_onlyCurrentGame,
                                candy: Candy.ocean,
                                onTap: () =>
                                    setState(() => _onlyCurrentGame = false),
                              ),
                            ),
                          ],
                        ),
                      ],
                      const SizedBox(height: 12),
                      Text('导入方式', style: FunText.caption(size: 13)),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Expanded(
                            child: _ScopePill(
                              label: '合并去重（推荐）',
                              selected: _mode == RecordImportMode.merge,
                              candy: Candy.mint,
                              onTap: () => setState(
                                  () => _mode = RecordImportMode.merge),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _ScopePill(
                              label: '覆盖本地纪录',
                              selected: _mode == RecordImportMode.replace,
                              candy: Candy.berry,
                              onTap: () => setState(
                                  () => _mode = RecordImportMode.replace),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              CandyButton(
                label: '确认导入',
                icon: Icons.check_circle_rounded,
                candy: Candy.mint,
                height: 50,
                fontSize: 17,
                onTap: pkg == null ? null : _confirmImport,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ImportPreviewCard extends StatelessWidget {
  const _ImportPreviewCard({required this.pkg, this.onlyGameId});

  final RecordExportPackage pkg;
  final String? onlyGameId;

  @override
  Widget build(BuildContext context) {
    final targetMap = onlyGameId != null && pkg.games.containsKey(onlyGameId)
        ? {onlyGameId!: pkg.games[onlyGameId]!}
        : pkg.games;
    final names = [
      for (final id in targetMap.keys)
        _gameName(AppLocalizations.of(context), id)
    ];
    final rounds = targetMap.values.fold(0, (sum, g) => sum + g.history.length);
    final bests = targetMap.values.fold(0, (sum, g) => sum + g.best.length);
    final nameSummary = names.length <= 4
        ? names.join('、')
        : '${names.take(4).join('、')} 等 ${names.length} 款游戏';

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Candy.mint.light.withOpacity(0.45),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Candy.mint.shade, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.verified_rounded, color: Candy.mint.shade, size: 18),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  '校验通过 · 共 ${targetMap.length} 款游戏，$rounds 局历史，$bests 条最佳',
                  style: FunText.body(size: 13),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text('包含：$nameSummary', style: FunText.caption(size: 12)),
        ],
      ),
    );
  }
}

class _StatusBanner extends StatelessWidget {
  const _StatusBanner({required this.message, required this.isError});

  final String message;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final candy = isError ? Candy.cherry : Candy.mint;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: candy.light.withOpacity(0.55),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: candy.shade, width: 2),
      ),
      child: Row(
        children: [
          Icon(
            isError ? Icons.error_outline_rounded : Icons.check_circle_rounded,
            color: candy.shade,
            size: 18,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(message, style: FunText.body(size: 13)),
          ),
        ],
      ),
    );
  }
}

class _ScopePill extends StatelessWidget {
  const _ScopePill({
    required this.label,
    required this.selected,
    required this.candy,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final Candy candy;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? candy.face : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: Palette.ink,
            width: selected ? 2.5 : 1.8,
          ),
          boxShadow: selected
              ? [BoxShadow(color: candy.shade, offset: const Offset(0, 3))]
              : const [],
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: FunText.body(size: 13),
        ),
      ),
    );
  }
}
