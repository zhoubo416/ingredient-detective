import 'package:flutter/material.dart';

import '../l10n/strings.dart';
import '../theme/app_style.dart';

class MealTimePicker extends StatelessWidget {
  final DateTime value;
  final ValueChanged<DateTime>? onChanged;
  final String? hint;
  const MealTimePicker({
    super.key,
    required this.value,
    required this.onChanged,
    this.hint,
  });

  Future<void> _edit(BuildContext context) async {
    var time = TimeOfDay.fromDateTime(value);
    var date = DateUtils.dateOnly(value);
    final now = DateTime.now();
    final result = await showDialog<DateTime>(
      context: context,
      builder: (dialog) => StatefulBuilder(
        builder: (ctx, update) {
          final chosen = DateTime(
            date.year,
            date.month,
            date.day,
            time.hour,
            time.minute,
          );
          final future = chosen.isAfter(DateTime.now());
          return AlertDialog(
            scrollable: true,
            title: Text(context.strings.meal_editTime),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.calendar_today_outlined),
                  title: Text(
                    MaterialLocalizations.of(ctx).formatShortDate(date),
                  ),
                  onTap: () async {
                    final day = await showDatePicker(
                      context: ctx,
                      initialDate: date,
                      firstDate: DateTime(2000),
                      lastDate: now,
                    );
                    if (ctx.mounted && day != null) update(() => date = day);
                  },
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.schedule),
                  title: Text(time.format(ctx)),
                  onTap: () async {
                    final selected = await showTimePicker(
                      context: ctx,
                      initialTime: time,
                    );
                    if (ctx.mounted && selected != null) {
                      update(() => time = selected);
                    }
                  },
                ),
                Text(
                  future
                      ? context.strings.meal_future
                      : context.strings.meal_timeAuto,
                  style: AppText.body,
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(context.strings.common_cancel),
              ),
              FilledButton(
                onPressed: future ? null : () => Navigator.pop(ctx, chosen),
                child: Text(context.strings.common_ok),
              ),
            ],
          );
        },
      ),
    );
    if (context.mounted &&
        result != null &&
        result !=
            DateTime(
              value.year,
              value.month,
              value.day,
              value.hour,
              value.minute,
            )) {
      onChanged?.call(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    final local = MaterialLocalizations.of(context);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(context.strings.meal_time, style: AppText.sectionTitle),
      subtitle: Text(
        '${local.formatShortDate(value)}  ${TimeOfDay.fromDateTime(value).format(context)}${hint == null ? "" : "\n$hint"}',
        style: AppText.body,
      ),
      trailing: const Icon(
        Icons.edit_calendar_outlined,
        color: AppColors.primary,
      ),
      enabled: onChanged != null,
      onTap: onChanged == null ? null : () => _edit(context),
    );
  }
}
