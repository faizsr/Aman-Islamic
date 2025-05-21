import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class AiChatBotPage extends StatefulWidget {
  const AiChatBotPage({super.key});

  @override
  State<AiChatBotPage> createState() => _AiChatBotPageState();
}

class _AiChatBotPageState extends State<AiChatBotPage> {
  late WebViewController webViewController;

  @override
  void initState() {
    var navigationDelegate = NavigationDelegate();
    var url =
        "https://cdn.botpress.cloud/webchat/v2.4/shareable.html?configUrl=https://files.bpcontent.cloud/2025/05/19/05/20250519053943-R8UNLQXK.json";
    webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(navigationDelegate)
      ..loadRequest(Uri.parse(url));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(toolbarHeight: 0),
      body:  WebViewWidget(controller: webViewController),
    );
  }
}
