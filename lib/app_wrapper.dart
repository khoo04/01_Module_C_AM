import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:module_c_am/pages/about_page.dart';
import 'package:module_c_am/pages/account_page.dart';
import 'package:module_c_am/pages/economic_page.dart';
import 'package:module_c_am/pages/gallery_page.dart';
import 'package:module_c_am/pages/video_page.dart';

class AppWrapper extends StatefulWidget {
  const AppWrapper({super.key});

  @override
  State<AppWrapper> createState() => _AppWrapperState();
}

class _AppWrapperState extends State<AppWrapper> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Expanded(
              child: Column(
            children: [
              const SizedBox(height: 16),
              Image.asset(
                "assets/images/asean_logo_en.png",
                width: 72,
                height: 72,
              ),
              const Divider(),
              Expanded(
                child: NavigationRail(
                  extended: true,
                  useIndicator: true,
                  indicatorShape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.abc),
                      label: Text("About ASEAN"),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.money),
                      label: Text(" Economy"),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.browse_gallery),
                      label: Text("Gallery"),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.music_video),
                      label: Text("Videos"),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.person),
                      label: Text("Account"),
                    )
                  ],
                  selectedIndex: _currentIndex,
                  onDestinationSelected: (index) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                ),
              ),
              const Divider(),
              Text("Language Switch "),
            ],
          )),
          const VerticalDivider(),
          Expanded(
            flex: 5,
            child: IndexedStack(
              index: _currentIndex,
              children: const [
                AboutPage(),
                EconomicPage(),
                GalleryPage(),
                VideoPage(),
                AccountPage(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
