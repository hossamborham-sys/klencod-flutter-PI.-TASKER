import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() => runApp(const MaterialApp(home: PiWeb()));

class PiWeb extends StatelessWidget {
  const PiWeb({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse('https://example.com'));

    return Scaffold(
      appBar: AppBar(title: const Text('Pi Tester')),
      body: WebViewWidget(controller: ctrl),
    );
  }
}
