import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../core/localization/l10n/app_localizations.dart';


class WebViewScreen extends StatefulWidget {
  const WebViewScreen({super.key, required this.url});

  final String url;

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  // Null on web: webview_flutter has no web implementation, and even
  // creating a WebViewController there throws the assertion.
  WebViewController? _controller;
  int _progress = 0;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) return;

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (progress) {
            if (mounted) setState(() => _progress = progress);
          },
          onNavigationRequest: (request) =>
          request.url.startsWith('https://www.youtube.com/')
              ? NavigationDecision.prevent
              : NavigationDecision.navigate,
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  Future<void> _openInNewTab() async {
    await launchUrl(
      Uri.parse(widget.url),
      webOnlyWindowName: '_blank',
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.fullArticleTitle),
        bottom: !kIsWeb && _progress < 100
            ? PreferredSize(
          preferredSize: const Size.fromHeight(3),
          child: LinearProgressIndicator(value: _progress / 100),
        )
            : null,
      ),
      body: kIsWeb
          ? Center(
        child: FilledButton.icon(
          onPressed: _openInNewTab,
          icon: const Icon(Icons.open_in_new),
          label: Text(l10n.fullArticleTitle),
        ),
      )
          : WebViewWidget(controller: _controller!),
    );
  }
}