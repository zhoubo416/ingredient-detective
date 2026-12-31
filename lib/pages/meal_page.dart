import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../l10n/strings.dart';
import '../models/meal.dart';
import '../models/usage_status.dart';
import '../services/backend_api_service.dart';
import '../services/guest_trial.dart';
import '../services/review_service.dart';
import '../services/usage_service.dart';
import '../services/user_health_profile_service.dart';
import '../theme/app_style.dart';
import '../utils/decimal_input.dart';
import '../utils/meal_photo_time.dart';
import '../widgets/guest_trial_banner.dart';
import '../widgets/meal_time_picker.dart';

/// Re-encoding through the platform decoder applies camera orientation and
/// keeps EXIF data (including location) out of the upload.
Future<Uint8List> prepareMealPhoto(Uint8List bytes) async {
  final buffer = await ui.ImmutableBuffer.fromUint8List(bytes);
  final codec = await ui.instantiateImageCodecWithSize(
    buffer,
    getTargetSize: (w, h) {
      final ratio = math.min(1.0, 1280 / math.max(w, h));
      return ui.TargetImageSize(
        width: math.max(1, (w * ratio).round()),
        height: math.max(1, (h * ratio).round()),
      );
    },
  );
  try {
    final image = (await codec.getNextFrame()).image;
    try {
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      if (data == null) throw const FormatException();
      return data.buffer.asUint8List();
    } finally {
      image.dispose();
    }
  } finally {
    codec.dispose();
  }
}

class MealPage extends StatefulWidget {
  final XFile image;
  final GuestTrial? trial;
  final DateTime capturedAt;
  final bool fromGallery;
  final ValueChanged<DateTime>? onSaved;
  const MealPage({
    super.key,
    required this.image,
    this.trial,
    required this.capturedAt,
    required this.fromGallery,
    this.onSaved,
  });
  @override
  State<MealPage> createState() => _MealPageState();
}

class _MealPageState extends State<MealPage> {
  Uint8List? _photo;
  bool _busy = false;
  String? _error;
  Meal? _meal;
  late MealType _type;
  late DateTime _eatenAt;
  String? _timeHint;

  @override
  void initState() {
    super.initState();
    _prepare();
  }

  Future<void> _prepare() async {
    try {
      final bytes = await widget.image.readAsBytes();
      final original = widget.fromGallery ? await mealPhotoTime(bytes) : null;
      if (!mounted) return;
      _eatenAt = original ?? widget.capturedAt;
      _type = MealType.at(_eatenAt);
      _timeHint = widget.fromGallery
          ? (original == null
                ? context.strings.meal_selectionTime
                : context.strings.meal_photoTime)
          : null;
      final photo = await prepareMealPhoto(bytes);
      if (mounted) setState(() => _photo = photo);
    } catch (_) {
      if (mounted) setState(() => _error = context.strings.meal_badPhoto);
    }
  }

  Future<void> _estimate() async {
    if (_busy || _photo == null) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final profile = widget.trial == null
          ? await UserHealthProfileService().loadProfileIfConsented()
          : null;
      if (!mounted) return;
      final payload = await BackendApiService().analyzeMeal(
        _photo!,
        profile?.toMap(),
        _eatenAt,
        _type.name,
        trial: widget.trial,
      );
      final meal = Meal.fromMap(
        payload['result'],
        id: payload['id'],
        type: _type,
        eatenAt: _eatenAt,
      );
      if (widget.trial == null) {
        UsageService().apply(UsageStatus.fromMap(payload['quota']));
      }
      if (mounted) {
        setState(() => _meal = meal);
        if (meal.id?.isNotEmpty == true) {
          widget.onSaved?.call(meal.eatenAt);
          unawaited(ReviewService.completed(context, ReviewAction.meal));
        }
      }
    } catch (error) {
      if (!mounted) return;
      setState(
        () => _error = switch (error) {
          UnauthorizedException() => context.strings.error_sessionExpired,
          ApiException(code: 'no_food') => context.strings.meal_noFood,
          ApiException(code: 'daily_quota_exceeded') =>
            context.strings.meal_quota,
          ApiException(code: 'rate_limited') =>
            context.strings.analysis_rateLimited,
          ApiException(code: 'invalid_meal') => context.strings.meal_invalid,
          _ => context.strings.meal_failed,
        },
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final meal = _meal;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          meal == null
              ? context.strings.meal_confirm
              : context.strings.meal_title,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.pagePadding,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (_photo != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.memory(
                        _photo!,
                        height: meal == null ? 270 : 150,
                        fit: meal == null ? BoxFit.contain : BoxFit.cover,
                      ),
                    ),
                  const SizedBox(height: 14),
                  if (widget.trial?.used.value == true) ...[
                    const GuestTrialBanner(used: true),
                    const SizedBox(height: 14),
                  ],
                  if (meal != null)
                    MealResult(meal: meal, onSaved: widget.onSaved)
                  else if (widget.trial?.used.value != true) ...[
                    if (_error != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Text(
                          _error!,
                          style: const TextStyle(color: AppColors.danger),
                        ),
                      ),
                    if (_photo != null) ...[
                      Container(
                        decoration: AppDecorations.softPanel(),
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.strings.meal_review,
                              style: AppText.pageTitle,
                            ),
                            SizedBox(height: 8),
                            Text(
                              widget.trial == null
                                  ? context.strings.meal_uploadNotice
                                  : context.strings.guest_mealUpload,
                              style: AppText.body,
                            ),
                            SizedBox(height: 8),
                            Text(
                              widget.trial == null
                                  ? context.strings.meal_cost
                                  : context.strings.guest_trial,
                              style: AppText.sectionTitle,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      MealTimePicker(
                        value: _eatenAt,
                        hint: _timeHint,
                        onChanged: _busy
                            ? null
                            : (time) => setState(() {
                                if (time.hour != _eatenAt.hour ||
                                    time.minute != _eatenAt.minute) {
                                  _type = MealType.at(time);
                                }
                                _eatenAt = time;
                                _timeHint = null;
                              }),
                      ),
                      _MealPicker(
                        value: _type,
                        onChanged: _busy
                            ? null
                            : (value) => setState(() => _type = value),
                      ),
                      const SizedBox(height: 12),
                      FilledButton.icon(
                        onPressed: _busy ? null : _estimate,
                        style: FilledButton.styleFrom(
                          minimumSize: const Size.fromHeight(48),
                          backgroundColor: AppColors.primary,
                        ),
                        icon: const Icon(Icons.restaurant_rounded),
                        label: Text(
                          _busy
                              ? context.strings.meal_busy
                              : _error == null
                              ? context.strings.meal_send
                              : context.strings.meal_again,
                        ),
                      ),
                    ],
                    if (_busy || (_photo == null && _error == null))
                      const Padding(
                        padding: EdgeInsets.only(top: 12),
                        child: LinearProgressIndicator(),
                      ),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(context.strings.meal_reselect),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MealResult extends StatefulWidget {
  final Meal meal;
  final bool fromHistory;
  final ValueChanged<DateTime>? onSaved;
  final Future<void> Function(String, List<double?>, bool, String, DateTime)?
  save;
  const MealResult({
    super.key,
    required this.meal,
    this.fromHistory = false,
    this.onSaved,
    this.save,
  });
  @override
  State<MealResult> createState() => _MealResultState();
}

class _MealResultState extends State<MealResult> {
  late double? _portion = widget.meal.preset;
  bool _saving = false;
  bool _failed = false;
  bool _pending = false;

  void _change(VoidCallback update) {
    setState(update);
    _save();
  }

  // Serialize edits and coalesce rapid changes while a request is in flight.
  Future<void> _save() async {
    final id = widget.meal.id;
    if (id == null) return;
    _pending = true;
    if (_saving) return;
    setState(() {
      _saving = true;
      _failed = false;
    });
    bool failed;
    do {
      _pending = false;
      try {
        await (widget.save ?? BackendApiService().savePortions)(
          id,
          widget.meal.portions,
          widget.meal.included,
          widget.meal.type.name,
          widget.meal.eatenAt,
        );
        failed = false;
      } catch (_) {
        failed = true;
      }
    } while (_pending);
    if (mounted) {
      if (!failed) widget.onSaved?.call(widget.meal.eatenAt);
      setState(() {
        _saving = false;
        _failed = failed;
      });
    }
  }

  Future<void> _edit(MealItem item) async {
    var input = item.grams.toStringAsFixed(1);
    final key = GlobalKey<FormState>();
    final value = await showDialog<double>(
      context: context,
      builder: (ctx) {
        void save() {
          if (key.currentState!.validate()) {
            Navigator.pop(ctx, double.parse(normalizeDecimalInput(input)));
          }
        }

        return AlertDialog(
          title: Text(item.name),
          content: Form(
            key: key,
            child: TextFormField(
              initialValue: input,
              onChanged: (v) => input = v,
              autofocus: true,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: context.strings.meal_weight,
                suffixText: context.strings.meal_grams,
              ),
              validator: (v) {
                final n = double.tryParse(normalizeDecimalInput(v ?? ''));
                return n != null && n >= 0.1 && n <= 10000
                    ? null
                    : context.strings.meal_weightHint;
              },
              onFieldSubmitted: (_) => save(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(context.strings.common_cancel),
            ),
            FilledButton(
              onPressed: save,
              child: Text(context.strings.common_ok),
            ),
          ],
        );
      },
    );
    if (mounted && value != null) {
      _change(() {
        item.grams = value;
        _portion = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final meal = widget.meal;
    final items = meal.items;
    return PopScope(
      canPop: !_saving && !_failed,
      onPopInvokedWithResult: (popped, _) async {
        if (popped || !_failed) return;
        final discard = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(context.strings.meal_unsaved),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(context.strings.meal_discard),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(context.strings.common_retry),
              ),
            ],
          ),
        );
        if (!context.mounted || discard == null) return;
        if (discard) {
          Navigator.pop(context);
        } else {
          _save();
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            decoration: AppDecorations.softPanel(),
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!widget.fromHistory &&
                    meal.id != null &&
                    !_saving &&
                    !_failed &&
                    !DateUtils.isSameDay(meal.eatenAt, DateTime.now()))
                  Text(
                    context.strings.meal_saved(
                      MaterialLocalizations.of(
                        context,
                      ).formatShortDate(meal.eatenAt),
                      meal.type.label(context.strings),
                    ),
                    style: AppText.body,
                  ),
                Text(meal.title, style: AppText.pageTitle),
                const SizedBox(height: 6),
                Text(
                  context.strings.meal_estimate(meal.total('kcal').round()),
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primary,
                  ),
                ),
                Text(
                  context.strings.meal_range(
                    '${meal.total("low").round()}–${meal.total("high").round()}',
                  ),
                  style: AppText.body,
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  decoration: AppDecorations.card(),
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        meal.hasPersonalAdvice
                            ? context.strings.analysis_personalizedAdvice
                            : context.strings.meal_advice,
                        style: AppText.sectionTitle,
                      ),
                      const SizedBox(height: 6),
                      Semantics(
                        liveRegion: true,
                        child: Text(
                          meal.adviceFor(context.strings),
                          style: AppText.body,
                        ),
                      ),
                    ],
                  ),
                ),
                if (meal.id != null) ...[
                  const SizedBox(height: 12),
                  MealTimePicker(
                    value: meal.eatenAt,
                    onChanged: (time) => _change(() => meal.reschedule(time)),
                  ),
                  _MealPicker(
                    value: meal.type,
                    onChanged: (value) => _change(() => meal.type = value),
                  ),
                ],
                if (meal.id != null)
                  SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      context.strings.meal_include,
                      style: AppText.sectionTitle,
                    ),
                    subtitle: Text(
                      meal.included
                          ? context.strings.meal_includeHint
                          : context.strings.meal_excludeHint,
                      style: AppText.body,
                    ),
                    value: meal.included,
                    onChanged: (value) => _change(() => meal.included = value),
                  ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    for (final entry in {
                      'protein': context.strings.meal_protein,
                      'fat': context.strings.meal_fat,
                      'carbs': context.strings.meal_carbs,
                    }.entries)
                      Expanded(
                        child: Column(
                          children: [
                            Text(entry.value, style: AppText.body),
                            Text(
                              '${meal.total(entry.key).toStringAsFixed(1)} g',
                              style: AppText.sectionTitle,
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
                const Divider(height: 28, color: AppColors.line),
                Text(context.strings.meal_scale, style: AppText.sectionTitle),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final entry in {
                      0.5: context.strings.meal_half,
                      1.0: context.strings.meal_one,
                      2.0: context.strings.meal_two,
                    }.entries)
                      ChoiceChip(
                        label: Text(entry.value),
                        selected: _portion == entry.key,
                        selectedColor: AppColors.primarySoft,
                        onSelected: (_) => _change(() {
                          _portion = entry.key;
                          for (final item in items) {
                            item.grams = item.originalGrams * entry.key;
                          }
                        }),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            decoration: AppDecorations.card(),
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(context.strings.meal_items, style: AppText.sectionTitle),
                const SizedBox(height: 4),
                Text(
                  widget.meal.id == null
                      ? context.strings.meal_edit
                      : context.strings.meal_autoSave,
                  style: AppText.body,
                ),
                if (_saving) const LinearProgressIndicator(),
                if (_failed)
                  TextButton(
                    onPressed: _save,
                    child: Text(context.strings.meal_saveFailed),
                  ),
                if (meal.adjusted)
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: TextButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).removeCurrentSnackBar();
                        _change(() {
                          meal.restore();
                          _portion = 1;
                        });
                      },
                      child: Text(context.strings.meal_restore),
                    ),
                  ),
                for (final item in items)
                  Material(
                    color: Colors.transparent,
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(item.name, style: AppText.sectionTitle),
                      subtitle: Text(
                        '${item.grams.toStringAsFixed(1)} ${context.strings.meal_grams} · ${item.amount("kcal").round()} kcal',
                      ),
                      onTap: () => _edit(item),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            tooltip: context.strings.meal_editWeight,
                            icon: const Icon(Icons.edit_outlined, size: 19),
                            onPressed: () => _edit(item),
                          ),
                          if (items.length > 1)
                            IconButton(
                              tooltip: context.strings.common_remove,
                              icon: const Icon(
                                Icons.remove_circle_outline,
                                size: 19,
                              ),
                              onPressed: () {
                                final index = items.indexOf(item);
                                _change(() => items.removeAt(index));
                                ScaffoldMessenger.of(context)
                                  ..removeCurrentSnackBar()
                                  ..showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        context.strings.meal_removed(item.name),
                                      ),
                                      action: SnackBarAction(
                                        label: context.strings.common_undo,
                                        onPressed: () {
                                          if (!mounted ||
                                              items.contains(item)) {
                                            return;
                                          }
                                          _change(() {
                                            if (_portion != null) {
                                              item.grams =
                                                  item.originalGrams *
                                                  _portion!;
                                            }
                                            items.insert(index, item);
                                          });
                                        },
                                      ),
                                    ),
                                  );
                              },
                            ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(context.strings.meal_disclaimer, style: AppText.body),
          TextButton(
            onPressed: () => Navigator.maybePop(context),
            child: Text(
              widget.fromHistory
                  ? context.strings.meal_back
                  : context.strings.meal_new,
            ),
          ),
        ],
      ),
    );
  }
}

class _MealPicker extends StatelessWidget {
  final MealType value;
  final ValueChanged<MealType>? onChanged;
  const _MealPicker({required this.value, required this.onChanged});
  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 6,
    runSpacing: 4,
    children: [
      for (final type in MealType.values)
        ChoiceChip(
          showCheckmark: false,
          selectedColor: AppColors.primarySoft,
          label: Text(type.label(context.strings)),
          selected: type == value,
          onSelected: onChanged == null ? null : (_) => onChanged!(type),
        ),
    ],
  );
}
