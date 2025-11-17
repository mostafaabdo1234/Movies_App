import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void urlLauncher(context, String? url) async {
  final uri = Uri.parse('https://www.youtube.com/watch?v=$url');
  if (url != null) {
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('not found video')));
    }
  }
}
