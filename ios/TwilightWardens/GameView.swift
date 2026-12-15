import SwiftUI
import WebKit
import UIKit

struct GameScreen: View {
    var body: some View {
        GameWebView()
            .ignoresSafeArea(.all)
            .background(Color(red: 7.0 / 255.0, green: 18.0 / 255.0, blue: 47.0 / 255.0))
    }
}

struct GameWebView: UIViewRepresentable {
    func makeCoordinator() -> Coordinator { Coordinator() }

    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        configuration.websiteDataStore = .nonPersistent()
        configuration.defaultWebpagePreferences.allowsContentJavaScript = true
        configuration.allowsInlineMediaPlayback = true
        configuration.preferences.javaScriptCanOpenWindowsAutomatically = false

        let controller = WKUserContentController()
        controller.add(context.coordinator, name: "haptics")
        let settingsScript = """
        (function () {
          window.__twHaptic = function (kind) {
            try {
              if (window.webkit && window.webkit.messageHandlers && window.webkit.messageHandlers.haptics) {
                window.webkit.messageHandlers.haptics.postMessage(String(kind || 'light'));
              }
            } catch (e) {}
          };
          var style = document.createElement('style');
          style.textContent = 'html, body { -webkit-touch-callout: none !important; }';
          document.documentElement.appendChild(style);
        })();
        """
        controller.addUserScript(WKUserScript(source: settingsScript, injectionTime: .atDocumentStart, forMainFrameOnly: true))
        configuration.userContentController = controller

        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.isOpaque = false
        webView.backgroundColor = UIColor(red: 7.0 / 255.0, green: 18.0 / 255.0, blue: 47.0 / 255.0, alpha: 1)
        webView.scrollView.backgroundColor = webView.backgroundColor
        webView.scrollView.isScrollEnabled = false
        webView.scrollView.bounces = false
        webView.scrollView.showsVerticalScrollIndicator = false
        webView.scrollView.showsHorizontalScrollIndicator = false
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.scrollView.pinchGestureRecognizer?.isEnabled = false
        webView.allowsBackForwardNavigationGestures = false
        webView.allowsLinkPreview = false
        webView.navigationDelegate = context.coordinator

        if let url = Bundle.main.url(forResource: "index", withExtension: "html") {
            webView.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        }
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {}

    final class Coordinator: NSObject, WKScriptMessageHandler, WKNavigationDelegate {
        private let lightImpact = UIImpactFeedbackGenerator(style: .light)
        private let mediumImpact = UIImpactFeedbackGenerator(style: .medium)
        private let rigidImpact = UIImpactFeedbackGenerator(style: .rigid)
        private let notification = UINotificationFeedbackGenerator()

        func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
            guard message.name == "haptics", let kind = message.body as? String else { return }
            switch kind {
            case "light": lightImpact.impactOccurred()
            case "medium": mediumImpact.impactOccurred()
            case "rigid": rigidImpact.impactOccurred()
            case "success": notification.notificationOccurred(.success)
            case "warning": notification.notificationOccurred(.warning)
            case "error": notification.notificationOccurred(.error)
            default: lightImpact.impactOccurred()
            }
        }

        func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
            if let url = navigationAction.request.url, url.isFileURL || url.scheme == "about" {
                decisionHandler(.allow)
            } else {
                decisionHandler(.cancel)
            }
        }

        func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
            NSLog("TwilightWardens web view failed to load: %@", error.localizedDescription)
        }
    }
}
