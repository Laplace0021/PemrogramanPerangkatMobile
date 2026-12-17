import 'package:flutter/widgets.dart';

/// Material 3 window width breakpoints for responsive layouts.
enum WindowSizeClass {
  /// Width < 600 logical pixels (phones in portrait).
  compact,

  /// Width 600..839 logical pixels (large phones in landscape, small tablets).
  medium,

  /// Width >= 840 logical pixels (tablets, desktops, wide web windows).
  expanded,
}

/// Determines the [WindowSizeClass] from [MediaQuery.sizeOf].
WindowSizeClass getWindowSizeClass(BuildContext context) {
  final size = MediaQuery.sizeOf(context);
  final width = size.width;
  if (width < 600) {
    return WindowSizeClass.compact;
  }
  // Jendela pendek (mis. HP landscape 844 x 390) jangan dianggap expanded
  // walau lebarnya besar: ruang vertikalnya sempit.
  if (size.height < 480) {
    return WindowSizeClass.medium;
  }
  if (width < 840) {
    return WindowSizeClass.medium;
  }
  return WindowSizeClass.expanded;
}

/// Formats an integer amount into Indonesian Rupiah (e.g. `Rp 15.000`).
String formatRupiah(int amount) {
  final digits = amount.toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    final reversedIndex = digits.length - i;
    buffer.write(digits[i]);
    if (reversedIndex > 1 && reversedIndex % 3 == 1) {
      buffer.write('.');
    }
  }
  return 'Rp $buffer';
}
