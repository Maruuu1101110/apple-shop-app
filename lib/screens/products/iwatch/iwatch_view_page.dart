import 'package:apple_products/components/custom_image.dart';
import 'package:apple_products/providers/color_theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class IwatchViewPage extends StatefulWidget {
  const IwatchViewPage({super.key});

  @override
  State<IwatchViewPage> createState() => _IwatchViewPageState();
}

class _IwatchViewPageState extends State<IwatchViewPage>
    with SingleTickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  late AnimationController _hoverController;
  late Animation<double> _hoverAnimation;
  List<String> watchModels = [
    "assets/lightblue-watch.png",
    "assets/turquoise-watch.png",
    "assets/bluegrey-watch.png",
    "assets/rosepink-watch.png",
  ];
  int modelIndex = 0;

  @override
  void initState() {
    super.initState();
    _hoverController = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _hoverAnimation = Tween<double>(begin: -8, end: 8).animate(
      CurvedAnimation(parent: _hoverController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _hoverController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorTheme = context.read<ColorThemeProvider>();
    final Size screenSize = MediaQuery.of(context).size;
    final bool landscape = screenSize.width >= 1260;

    List<Widget> content = [
      Column(
        children: [
          Text(
            "The Perfect Moment",
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'Arial',
              fontWeight: FontWeight.bold,
              fontSize: 50,
            ),
          ),
          SizedBox(
            height: 200,
            child: AnimatedBuilder(
              animation: _hoverController,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, _hoverAnimation.value),
                  child: child,
                );
              },
              child: Customimage(image: watchModels[modelIndex]),
            ),
          ),
          SizedBox(height: 30),
          Container(
            width: 120,
            height: 20,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.elliptical(60, 10)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 15,
                  spreadRadius: 5,
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(watchModels.length, (i) {
              return InkWell(
                onTap: () => setState(() {
                  modelIndex = i;
                  colorTheme.setColorIndex(modelIndex);
                }),
                child: SizedBox(
                  height: 90,
                  width: 80,
                  child: Stack(
                    alignment: AlignmentGeometry.topCenter,
                    children: [
                      AnimatedPositioned(
                        duration: Duration(milliseconds: 300),
                        bottom: modelIndex == i ? 20 : 0,
                        right: 10,
                        left: 10,
                        child: Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            color: colorTheme.themeColors[i],
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 10,
                                spreadRadius: 3,
                              ),
                            ],
                          ),
                        ),
                      ),
                      AnimatedPositioned(
                        duration: Duration(milliseconds: 300),
                        bottom: modelIndex == i ? 20 : 0,
                        right: 10,
                        left: 10,
                        child: Customimage(image: watchModels[i], scale: 30),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
          SizedBox(height: 40),
        ],
      ),
      SizedBox(width: 100),
      // Product Title
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 50),
          Text(
            "Apple Watch Series 10",
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'Arial',
              fontWeight: FontWeight.bold,
              fontSize: 28,
            ),
          ),
          SizedBox(height: 8),
          Text(
            "Thinnest. Biggest display. So smart.",
            style: TextStyle(
              color: Colors.white70,
              fontFamily: 'Arial',
              fontSize: 16,
            ),
          ),
          SizedBox(height: 30),

          // Price Section
          Container(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              "From \$399",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),
          SizedBox(height: 40),

          // Features Section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 700),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildFeatureItem(Icons.favorite_outline, "Health"),
                  _buildFeatureItem(Icons.directions_run, "Fitness"),
                  _buildFeatureItem(
                    Icons.water_drop_outlined,
                    "Water\nResistant",
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 40),

          // Specs Section
          Container(
            constraints: BoxConstraints(maxWidth: 600),
            margin: EdgeInsets.symmetric(horizontal: 20),
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                _buildSpecRow("Display", "Always-On Retina LTPO3"),
                Divider(color: Colors.white24, height: 24),
                _buildSpecRow("Chip", "S10 SiP"),
                Divider(color: Colors.white24, height: 24),
                _buildSpecRow("Battery", "Up to 18 hours"),
                Divider(color: Colors.white24, height: 24),
                _buildSpecRow("Water Resistance", "50 meters"),
              ],
            ),
          ),
          SizedBox(height: 40),

          // CTA Buttons
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 600),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        "Buy Now",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: BorderSide(color: Colors.white, width: 2),
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        "Learn More",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 50),
        ],
      ),
    ];

    return SingleChildScrollView(
      controller: _scrollController,
      physics: BouncingScrollPhysics(),
      child: Center(
        child: Flex(
          direction: landscape ? Axis.horizontal : Axis.vertical,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          mainAxisSize: MainAxisSize.min,
          children: landscape ? content.reversed.toList() : content,
        ),
      ),
    );
  }

  Widget _buildFeatureItem(IconData icon, String label) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.15),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.white, size: 28),
        ),
        SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildSpecRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(color: Colors.white70, fontSize: 14)),
        Text(
          value,
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
