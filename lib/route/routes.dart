// 路由管理
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_learn/pages/home_page.dart';
import 'package:flutter_learn/pages/web_view_page.dart';

class Routes {
  static Route<dynamic> generate_route(RouteSettings settings) {
    switch (settings.name) {
      case RoutePath.home:
        return pageRoute(HomePage());
        // break;
      case RoutePath.webViewPage:
        return pageRoute(WebViewPage(title: "首页跳转"));
    }
    return pageRoute(Scaffold(body: SafeArea(child: Center(child: Text("Route Path ${settings.name} Not Fount"),)),));
  }

  static MaterialPageRoute pageRoute(Widget page, {
    RouteSettings? settings,
    bool? fullscreenDialog,
    bool? maintainState,
    bool? allowSnapshotting
  }) {
    return MaterialPageRoute(builder: (context) {
      return page;
    },
    settings: settings,
    fullscreenDialog: fullscreenDialog ?? false,
    maintainState: maintainState ?? true,
    allowSnapshotting: allowSnapshotting ?? true);
  }
}

// 路由地址
class RoutePath {

  // 首页
  static const String home = "/";

  // WebView
  static const String webViewPage = "/web_view_page";
}