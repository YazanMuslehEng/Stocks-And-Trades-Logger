import 'package:flutter/material.dart';


import 'package:logger_stck/Pages/about_app.dart';
import 'package:logger_stck/Pages/add_edit_transaction.dart';
import 'package:logger_stck/Pages/home_page.dart';
import 'package:logger_stck/Pages/reports_analytics.dart';
import 'package:logger_stck/Widgets/animated_navigation_rail.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  bool isFirstLoad = true;
  int navigationRailSelectedIndex = 0;

  double originalFontSize = 12.0;
  double endFontSize = 15.0;
  Color originalTextColor = Colors.black;
  Color endTextColor = Colors.teal;

  late double homePageFontSize = originalFontSize;
  late double addtransactionFontSize = originalFontSize;
  late double reportsFontSize = originalFontSize;
  late double aboutFontSize = originalFontSize;
  late double settingsFontSize = originalFontSize;

  late Color homePageFontColor = originalTextColor;
  late Color addtransactionFontColor = originalTextColor;
  late Color reportsFontColor = originalTextColor;
  late Color aboutFontColor = originalTextColor;
  late Color settingsFontColor = originalTextColor;



  Widget getPage(int index) {
    switch (index) {
      case 0:
        return Homepage();

      case 1:
        return AddOrEditTransactions(isEditingStock: false);

      case 2:
        //Reports and Analysis Page
        return ReportsAndAnalytics();

      case 3:
        return AboutContent();

      case 4:
        //Settings Page
        return Container();

      default:
        return Container();
    }
  }

  void animationHelper(int value) {
    switch (value) {
      case 0:
        setState(() {
          homePageFontSize = endFontSize;
          addtransactionFontSize = originalFontSize;
          reportsFontSize = originalFontSize;
          aboutFontSize = originalFontSize;
          settingsFontSize = originalFontSize;

          homePageFontColor = endTextColor;
          addtransactionFontColor = originalTextColor;
          reportsFontColor = originalTextColor;
          aboutFontColor = originalTextColor;
          settingsFontColor = originalTextColor;
        });
        break;

      case 1:
        setState(() {
          addtransactionFontSize = endFontSize;
          homePageFontSize = originalFontSize;
          reportsFontSize = originalFontSize;
          aboutFontSize = originalFontSize;
          settingsFontSize = originalFontSize;

          homePageFontColor = originalTextColor;
          addtransactionFontColor = endTextColor;
          reportsFontColor = originalTextColor;
          aboutFontColor = originalTextColor;
          settingsFontColor = originalTextColor;
        });
        break;

      case 2:
        setState(() {
          reportsFontSize = endFontSize;
          homePageFontSize = originalFontSize;
          addtransactionFontSize = originalFontSize;
          aboutFontSize = originalFontSize;
          settingsFontSize = originalFontSize;

          homePageFontColor = originalTextColor;
          addtransactionFontColor = originalTextColor;
          reportsFontColor = endTextColor;
          aboutFontColor = originalTextColor;
          settingsFontColor = originalTextColor;
        });
        break;

      case 3:
        setState(() {
          aboutFontSize = endFontSize;
          homePageFontSize = originalFontSize;
          addtransactionFontSize = originalFontSize;
          reportsFontSize = originalFontSize;
          settingsFontSize = originalFontSize;

          homePageFontColor = originalTextColor;
          addtransactionFontColor = originalTextColor;
          reportsFontColor = originalTextColor;
          aboutFontColor = endTextColor;
          settingsFontColor = originalTextColor;
        });
        break;

      case 4:
        setState(() {
          aboutFontSize = originalFontSize;
          homePageFontSize = originalFontSize;
          addtransactionFontSize = originalFontSize;
          reportsFontSize = originalFontSize;
          settingsFontSize = endFontSize;

          homePageFontColor = originalTextColor;
          addtransactionFontColor = originalTextColor;
          reportsFontColor = originalTextColor;
          aboutFontColor = originalTextColor;
          settingsFontColor = endTextColor;
        });
        break;
    }
  }

  @override
  void initState() {
    if (isFirstLoad) {
      isFirstLoad = false;
      animationHelper(navigationRailSelectedIndex);
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actionsIconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Colors.teal,
        automaticallyImplyLeading: false,
        title: Text(
          'Portfolio'.toUpperCase(),
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: SafeArea(
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: NavigationRail(
                selectedIndex: navigationRailSelectedIndex,
                leading: Text(
                  'Dashboard Options'.toUpperCase(),
                  style: TextStyle(color: Colors.teal, fontSize: 18.0),
                ),

                groupAlignment: -1.0,
                backgroundColor: Colors.amber.shade300,
                useIndicator: false,
                extended: true,
                labelType: NavigationRailLabelType.none,
                elevation: 8.0,
                selectedIconTheme: IconThemeData(color: Colors.teal),
                unselectedIconTheme: IconThemeData(color: Colors.black),
                onDestinationSelected: (value) {
                  setState(() {
                    navigationRailSelectedIndex = value;
                    animationHelper(value);
                  });
                },
                destinations: [
                  NavigationRailDestination(
                    icon: Icon(Icons.home),
                    label: AnimatedNavigationRail(
                      text: 'Home'.toUpperCase(),
                      textSize: homePageFontSize,
                      textColor: homePageFontColor,
                    ),
                    selectedIcon: Icon(Icons.home),
                  ),
                  NavigationRailDestination(
                    icon: Icon(Icons.add),
                    label: AnimatedNavigationRail(
                      text: 'Add Transactions'.toUpperCase(),
                      textSize: addtransactionFontSize,
                      textColor: addtransactionFontColor,
                    ),
                  ),
                  NavigationRailDestination(
                    icon: Icon(Icons.assignment),
                    label: AnimatedNavigationRail(
                      text: 'Reports'.toUpperCase(),
                      textSize: reportsFontSize,
                      textColor: reportsFontColor,
                    ),
                  ),
                  NavigationRailDestination(
                    icon: Icon(Icons.info_rounded),
                    label: AnimatedNavigationRail(
                      text: 'About'.toUpperCase(),
                      textSize: aboutFontSize,
                      textColor: aboutFontColor,
                    ),
                  ),
                  NavigationRailDestination(
                    icon: Icon(Icons.settings),
                    label: AnimatedNavigationRail(
                      text: 'Settings'.toUpperCase(),
                      textSize: settingsFontSize,
                      textColor: settingsFontColor,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(flex: 5, child: getPage(navigationRailSelectedIndex)),
          ],
        ),
      ),
    );
  }
}
