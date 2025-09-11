import 'package:flutter/material.dart';
import 'package:flutter_app/data/constants.dart';
import 'package:flutter_app/data/notifiers.dart';
import 'package:flutter_app/views/pages/grid_page.dart';
import 'package:flutter_app/views/pages/home_page.dart';
import 'package:flutter_app/views/pages/post_page.dart';
import 'package:flutter_app/views/pages/profile_page.dart';
import 'package:flutter_app/views/pages/settings_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'widgets/navbar_widget.dart';

List<Widget> pages = [HomePage(), PostPage(), ProfilePage(), GridPage()];

class WidgetTree extends StatelessWidget {
  const WidgetTree({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: isDarkModeNotifier,
      builder: (context, isDarkMode, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text('Flutter App'),
            actions: [
              IconButton(
                onPressed: () async {
                  isDarkModeNotifier.value = !isDarkMode;
                  // Obtain shared preferences.
                  final SharedPreferences prefs = await SharedPreferences.getInstance();
                  await prefs.setBool(KConstants.appThemeKey, isDarkModeNotifier.value);
                  print('selectedDarkMode: $isDarkMode');
                },
                icon: isDarkMode
                    ? Icon(Icons.light_mode)
                    : Icon(Icons.dark_mode),
              ),
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return SettingsPage(title: 'Settings',);
                      },
                    ),
                  );
                },
                icon: Icon(Icons.settings),
              ),
            ],
          ),
          body: ValueListenableBuilder(
            valueListenable: selectedPageNotifier,
            builder: (context, selectedPage, child) {
              return pages.elementAt(selectedPage);
            },
          ),
          bottomNavigationBar: NavbarWidget(),
        );
      },
    );
  }
}
