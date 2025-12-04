import 'package:apple_products/components/apple_home.dart';
import 'package:apple_products/components/custom_text_button.dart';
import 'package:apple_products/providers/color_theme_provider.dart';
import 'package:apple_products/screens/products/ipad/ipad_page.dart';
import 'package:apple_products/screens/products/iphone/iphone_page.dart';
import 'package:apple_products/screens/products/iwatch/iwatch_view_page.dart';
import 'package:apple_products/screens/products/mac/mac_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  // Designs
  static Color backgroundColor = Colors.white;

  List<Widget> pages = [IphonePage(), MacPage(), IwatchViewPage(), IpadPage()];

  int pageIndex = 0;
  int themeIndex = 0;
  final double _primaryBorderRadius = 16;

  final PageController _navController = PageController(viewportFraction: 0.5);

  final List<String> navItems = ["iPhone", "Mac", "iWatch", "iPad"];

  @override
  void dispose() {
    _navController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    // ignore: unused_local_variable
    final bool landscape = screenSize.width >= 500;
    final Color selectedThemeColor = context
        .watch<ColorThemeProvider>()
        .currentColor;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        scrolledUnderElevation: 0,

        leadingWidth: 100,
        leading: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            IconButton(
              icon: Icon(Icons.menu_rounded, color: selectedThemeColor),
              onPressed: () {},
            ),
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: Icon(
                Icons.arrow_back_ios_new_rounded,
                color: selectedThemeColor,
              ),
            ),
          ],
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
              // Container(
              //   decoration: BoxDecoration(
              //     color: Colors.black12,
              //     borderRadius: BorderRadius.circular(_primaryBorderRadius),
              //   ),
              // ),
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
                        child: PageView.builder(
                          controller: _navController,
                          itemCount: navItems.length,
                          onPageChanged: (index) {
                            setState(() {
                              pageIndex = index;
                            });
                          },
                          itemBuilder: (context, index) {
                            return Center(
                              child: CustomTextButton(
                                label: navItems[index],
                                labelColor: backgroundColor,
                                selected: pageIndex == index,
                                onPress: () {
                                  _navController.animateToPage(
                                    index,
                                    duration: Duration(milliseconds: 300),
                                    curve: Curves.fastOutSlowIn,
                                  );
                                },
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // animated transition using animtaed switcher
              Positioned(
                top: 60,
                left: 10,
                right: 10,
                bottom: 0,
                child: AnimatedSwitcher(
                  duration: Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) {
                    return FadeTransition(
                      opacity: animation,
                      child: ScaleTransition(
                        scale: Tween<double>(begin: 0.95, end: 1.0).animate(
                          CurvedAnimation(
                            parent: animation,
                            curve: Curves.easeOut,
                          ),
                        ),
                        child: child,
                      ),
                    );
                  },
                  child: Container(
                    key: ValueKey<int>(pageIndex),
                    child: pages[pageIndex],
                  ),
                ),
              ),
              Positioned(
                top: 60,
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
