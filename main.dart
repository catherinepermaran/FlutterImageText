import'package:flutter/material.dart';

/*
 purpose of this syntax is to import the flutter material design library
widgets, UI Design(google design system)

import - the dart keywords to include external libraries

package:flutter/ - refers to material package that comes w/ flutter widgets

this is to essential for building Flutter app w/ standard UI.

 */

void main(){
  runApp(const MyApp());
}

/*
Entry point of the Flutter app

void main() - main function, starting point of any dart program.

runApp() Flutter Function that initializes the app and attaches the root widget
(MyApp) to the screen

const MyApp() - creates a instance of the MyApp widget, marked const for
compile-time optimization (immutable configuration)

 */

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override//indicates this method overrides StatelessWidget build
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hello Flutter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(),
    );


  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(//provides a standard page layout, AppBar, body, text etc.
      appBar: AppBar(
        title: const Text('Hello Flutter App'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/profile.jpg',
              width: 500,
              height: 500,
            ),
            const SizedBox(height: 20),
            const Text(
              'MUSIC CONCERT',
              style: TextStyle(
                  fontSize:24,
                fontWeight: FontWeight.bold,
              ),
            ),

          const SizedBox(height: 10),

            const Text(
              'An open air concert is a live musical or theatrical performance held outdoors, often in natural or public spaces, designed to create an immersive experience through the interaction between the performance and the surrounding environment.',
            style: TextStyle(
                fontSize: 20,
              color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );


  }
}


/*
defined as the root widget (main container) of the app

class MyApp extends StatelessWidget - MyApp is a custom class that extends StatelessWidget

StatelessWidget - base class for widgets that do not hold mutable state

const MyApp({super.key}); - constructor super.key passes an optional key to the base class

key uniquely identify widgets tree

const - ensures immutable constructor

MaterialApp
- sets up app structure: navigation, themes, home screen
- title - visible in the task switcher
- theme - ThemeData(primarySwatch: Colors.blue) sets primary color palette
- home - const MyHomePage() sets an initial screen

 */