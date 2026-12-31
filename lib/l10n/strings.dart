import 'package:flutter/widgets.dart';

import 'app_localizations.dart';

extension LocalizedContext on BuildContext {
  AppLocalizations get strings => AppLocalizations.of(this);
}
