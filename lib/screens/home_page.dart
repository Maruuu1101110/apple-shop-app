import 'package:apple_products/components/apple_home.dart';
import 'package:apple_products/components/custom_text_button.dart';
import 'package:apple_products/providers/color_theme_provider.dart';
import 'package:apple_products/screens/products/ipad/ipad_page.dart';
import 'package:apple_products/screens/products/iwatch/iwatch_view_page.dart';
import 'package:apple_products/screens/products/mac/mac_page.dart';
import 'package:apple_products/screens/products/products_page.dart';
import 'package:apple_products/screens/support/support_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Designs
  static Color backgroundColor = Colors.white;

  List<Widget> pages = [
    ProductsPage(),
    MacPage(),
    IwatchViewPage(),
    IpadPage(),
  ];

  int pageIndex = 0;
  int themeIndex = 0;
  final double _primaryBorderRadius = 16;

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    // ignore: unused_local_variable
    final bool landscape = screenSize.width >= 500;
    final Color selectedThemeColor = context
        .watch<ColorThemeProvider>()
        .themeColors[0];

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        scrolledUnderElevation: 0,
        // toolbarHeight: 30,
        leading: IconButton(
          icon: Icon(Icons.menu_rounded, color: selectedThemeColor),
          onPressed: () {},
        ),
        actions: [
          Icon(Icons.facebook_outlined, color: selectedThemeColor),
          SizedBox(width: 10),
          Icon(Icons.linked_camera_outlined, color: selectedThemeColor),
          SizedBox(width: 10),
          Icon(Icons.south_america_outlined, color: selectedThemeColor),
        ],
        actionsPadding: EdgeInsets.symmetric(horizontal: 20),
      ),
      body: SafeArea(
        child: AnimatedContainer(
          duration: Duration(milliseconds: 300),
          margin: EdgeInsets.only(top: 5, bottom: 5, right: 5, left: 5),
          width: screenSize.width,
          decoration: BoxDecoration(
            color: selectedThemeColor,
            borderRadius: BorderRadius.circular(_primaryBorderRadius),
          ),
          child: Stack(
            children: [
              Positioned(
                top: 10,
                left: 10,
                right: 100,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    AppleHome(),
                    Expanded(
                      child: SizedBox(
                        height: 40,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              CustomTextButton(
                                label: "Products",
                                labelColor: backgroundColor,
                                selected: false,
                                onPress: () {
                                  Navigator.of(context).push(
                                    PageRouteBuilder(
                                      transitionsBuilder:
                                          (
                                            context,
                                            animation,
                                            secondaryAnimation,
                                            child,
                                          ) => FadeTransition(
                                            opacity: animation,
                                            child: child,
                                          ),
                                      pageBuilder:
                                          (
                                            context,
                                            animation,
                                            secondaryAnimation,
                                          ) => ProductsPage(),
                                    ),
                                  );
                                },
                              ),
                              CustomTextButton(
                                label: "Support",
                                labelColor: backgroundColor,
                                onPress: () {
                                  Navigator.of(context).push(
                                    PageRouteBuilder(
                                      transitionsBuilder:
                                          (
                                            context,
                                            animation,
                                            secondaryAnimation,
                                            child,
                                          ) => FadeTransition(
                                            opacity: animation,
                                            child: child,
                                          ),
                                      pageBuilder:
                                          (
                                            context,
                                            animation,
                                            secondaryAnimation,
                                          ) => SupportPage(),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Positioned(
                top: 80,
                left: 10,
                right: 10,
                bottom: 0,
                child: Center(child: Text("This is home")),
              ),
              Positioned(
                top: 70,
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  width: screenSize.width,
                  height: 50,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: AlignmentGeometry.topCenter,
                      end: AlignmentGeometry.bottomCenter,
                      colors: [
                        selectedThemeColor.withValues(alpha: 1),
                        selectedThemeColor.withValues(alpha: 0.75),
                        selectedThemeColor.withValues(alpha: 0.50),
                        selectedThemeColor.withValues(alpha: 0.25),
                        selectedThemeColor.withValues(alpha: 0.0),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 20,
                right: 10,
                child: SizedBox(
                  height: 30,
                  child: Row(
                    children: [
                      Icon(Icons.search, size: 30, color: backgroundColor),
                      VerticalDivider(
                        thickness: 2,
                        color: backgroundColor.withAlpha(90),
                        endIndent: 2,
                        indent: 2,
                      ),
                      Icon(
                        Icons.shopping_bag_outlined,
                        size: 30,
                        color: backgroundColor,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
