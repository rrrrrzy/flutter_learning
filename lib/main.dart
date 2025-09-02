import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_learn/pages/home_page.dart';
import 'package:flutter_learn/route/routes.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oktoast/oktoast.dart';

// 定义设计稿尺寸，通常为UI设计稿的像素尺寸
const Size designSize = Size(375, 812);

void main() {
  // 确保Flutter绑定完成
  WidgetsFlutterBinding.ensureInitialized();

  // 设置完整的系统UI样式
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent, // 状态栏透明
      statusBarIconBrightness: Brightness.dark, // 状态栏图标深色
      statusBarBrightness: Brightness.light, // iOS状态栏亮度
      systemNavigationBarColor: Colors.transparent, // 导航栏透明
      systemNavigationBarDividerColor: Colors.transparent, // 导航栏分割线透明
      systemNavigationBarIconBrightness: Brightness.light, // 导航栏图标深色
      systemNavigationBarContrastEnforced: false,
    )
  );

  // 启用边缘到边缘显示
  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.edgeToEdge,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return OKToast(
      child: ScreenUtilInit(
        designSize: designSize,
        builder: (context, child) {
          return MaterialApp(
            title: "flutter_learn",
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
              useMaterial3: true,
              // 确保AppBar主题也设置透明
              appBarTheme: const AppBarTheme(
                systemOverlayStyle: SystemUiOverlayStyle(
                  statusBarColor: Colors.transparent,
                  statusBarIconBrightness: Brightness.dark,
                  systemNavigationBarColor: Colors.transparent,
                  systemNavigationBarIconBrightness: Brightness.dark,
                ),
              ),
            ),
            // home: const HomePage(),
            onGenerateRoute: Routes.generate_route,
            initialRoute: RoutePath.home,
            debugShowCheckedModeBanner: false,
          );
        },
      )
    );
  }
}