import 'package:flutter/material.dart';

import '../main.dart';

Widget _fallback(BuildContext c, Object e, StackTrace? s) =>
    const ColoredBox(color: lavender, child: Icon(Icons.cake_outlined, color: purple));

Widget photo(String url) {
  // Las fotos de ejemplo (1 a 7) están dentro del proyecto, en assets/.
  final sample = RegExp(r'lock=([1-7])$').firstMatch(url)?.group(1);
  if (sample != null) {
    return Image.asset('assets/$sample.jpg', fit: BoxFit.cover, errorBuilder: _fallback);
  }
  return Image.network(url,
      fit: BoxFit.cover,
      webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
      errorBuilder: _fallback);
}
