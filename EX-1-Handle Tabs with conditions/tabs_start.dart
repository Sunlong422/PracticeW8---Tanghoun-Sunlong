// import 'package:first_project/W8-PRACTICE/EX-1-Handle%20Tabs%20with%20conditions/tabs_final.dart';
import 'package:flutter/material.dart';

class GreenScreen extends StatelessWidget {
  const GreenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.green,
      child: Center(child: Text("Green Screen")),
    );
  }
}

class RedScreen extends StatelessWidget {
  const RedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.red,
      child: Center(child: Text("Red Screen")),
    );
  }
}

class BlueScreen extends StatelessWidget {
  const BlueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blue,
      child: Center(child: Text("Blue Screen")),
    );
  }
}

enum AppTabs { red, green, blue }

class App extends StatefulWidget {
  App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  AppTabs app = AppTabs.red;

  Widget get content {
    if (app == AppTabs.red) {
      return RedScreen();
    } else if (app == AppTabs.blue) {
      return BlueScreen();
    } else if (app == AppTabs.green) {
      return GreenScreen();
    }
    return GreenScreen();
  }

  void toRed() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tabs navigation")),
      body: content,
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              color: Colors.red,
              icon: const Icon(Icons.home),
              onPressed: () {
                setState(() {
                  app = AppTabs.red;
                });
              },
            ),
            IconButton(
              color: Colors.blue,
              icon: const Icon(Icons.home),
              onPressed: () {
                setState(() {
                  app = AppTabs.blue;
                });
              },
            ),
            IconButton(
              color: Colors.green,
              icon: const Icon(Icons.home),
              onPressed: () {
                setState(() {
                  app = AppTabs.green;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: App()));
}
