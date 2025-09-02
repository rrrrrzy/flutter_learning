import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_learn/pages/web_view_page.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_swiper_view/flutter_swiper_view.dart';

import '../route/routes.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomePageState();
  }
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    // 在页面初始化时再次确保系统UI设置
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarDividerColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // 手动添加状态栏高度间距
          SizedBox(height: MediaQuery.of(context).padding.top),
          Container(
            width: double.infinity,
            height: 150.h,
            child: Swiper(
              itemCount: 3,
              indicatorLayout: PageIndicatorLayout.COLOR,
              autoplay: true,
              pagination: const SwiperPagination(),
              control: const SwiperControl(),
              itemBuilder: (context, index) {
                return Container(
                  width: double.infinity,
                  height: 150.h,
                  margin: EdgeInsets.all(15.r),
                  color: Colors.lightBlue,
                );
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              // 添加底部间距避免被导航栏遮挡
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).padding.bottom + 10.h,
              ),
              itemBuilder: (context, index) {
                // 根据索引判断显示哪种样式
                if (index < 10) {
                  return _listItemView(); // 前10个使用白色样式
                } else {
                  return _listItemView_black(); // 后10个使用黑色样式
                }
              },
              itemCount: 20,
            )
          ),
        ],
      ),
    );
  }

  Widget _listItemView() {
    return GestureDetector(onTap: (){
      Navigator.pushNamed(context, RoutePath.webViewPage);
    },
    child: Container(
          margin: EdgeInsets.only(top: 5.h, bottom: 5.h, left: 10.w, right: 10.w),
          padding: EdgeInsets.only(top: 5.h, bottom: 5.h, left: 10.w, right: 10.w),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black12, width: 0.5.r),
            borderRadius: BorderRadius.all(Radius.circular(10.r)),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // 用占位符替代网络图片
                  Container(
                    width: 30.r,
                    height: 30.r,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: Icon(
                      Icons.person,
                      size: 20.r,
                      color: Colors.grey[600],
                    ),
                  ),
                  SizedBox(width: 5.w),
                  Text("Author", style: TextStyle(color: Colors.black)),
                  Expanded(child: SizedBox()),
                  Padding(
                    padding: EdgeInsets.only(right: 5.w),
                    child: Text(
                      "2025-8-31",
                      style: TextStyle(color: Colors.black, fontSize: 12.sp),
                    ),
                  ),
                  SizedBox(width: 5.w),
                  Text(
                    "TOP",
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              Text(
                "Title: The Secret behind DeepSeek - Why we called it the \"Sputnik Moment\" in LLM field.",
                style: TextStyle(fontSize: 14.sp, color: Colors.black),
              ),
              SizedBox(height: 8.h),
              Row(
                children: [
                  Text(
                    "分类",
                    style: TextStyle(color: Colors.green, fontSize: 12.sp),
                  ),
                  Expanded(child: SizedBox()),
                  Icon(
                    Icons.bookmark_border,
                    size: 30.r,
                    color: Colors.grey,
                  ),
                ],
              ),
            ],
          ),
        ),);
  }

  Widget _listItemView_black() {
    return GestureDetector(onTap: (){
      Navigator.pushNamed(context, RoutePath.webViewPage);
    },
      child: Container(
        margin: EdgeInsets.only(top: 5.h, bottom: 5.h, left: 10.w, right: 10.w),
        padding: EdgeInsets.only(top: 5.h, bottom: 5.h, left: 10.w, right: 10.w),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black12, width: 0.5.r),
          borderRadius: BorderRadius.all(Radius.circular(10.r)),
          color: Colors.black,
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // 用占位符替代网络图片
                Container(
                  width: 30.r,
                  height: 30.r,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: Icon(
                    Icons.person,
                    size: 20.r,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(width: 5.w),
                Text("Author", style: TextStyle(color: Colors.white)),
                Expanded(child: SizedBox()),
                Padding(
                  padding: EdgeInsets.only(right: 5.w),
                  child: Text(
                    "2025-8-31",
                    style: TextStyle(color: Colors.white, fontSize: 12.sp),
                  ),
                ),
                SizedBox(width: 5.w),
                Text(
                  "TOP",
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Text(
              "Title: The Secret behind DeepSeek - Why we called it the \"Sputnik Moment\" in LLM field.",
              style: TextStyle(fontSize: 14.sp, color: Colors.white),
            ),
            SizedBox(height: 8.h),
            Row(
              children: [
                Text(
                  "分类",
                  style: TextStyle(color: Colors.green, fontSize: 12.sp),
                ),
                Expanded(child: SizedBox()),
                Icon(
                  Icons.bookmark_border,
                  size: 30.r,
                  color: Colors.grey,
                ),
              ],
            ),
          ],
        ),
      ),);
  }
}