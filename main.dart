import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Flutter Basics",
      home: const BasicWidgetsPage(),
    );
  }
}

class BasicWidgetsPage extends StatelessWidget {
  const BasicWidgetsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Basic Widgets Demo"),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ------------------ Section: Container ------------------
              SectionTitle("Container Example"),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  "This is a Container widget",
                  style: TextStyle(fontSize: 18),
                ),
              ),

              const SizedBox(height: 25),

              // ------------------ Section: RichText ------------------
              SectionTitle("RichText Example"),
              RichText(
                text: const TextSpan(
                  text: "Hello ",
                  style: TextStyle(fontSize: 20, color: Colors.black),
                  children: [
                    TextSpan(
                      text: "World!",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    )
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // ------------------ Section: Row ------------------
              SectionTitle("Row Example"),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text("Item 1"),
                  Text("Item 2"),
                  Text("Item 3"),
                ],
              ),

              const SizedBox(height: 25),

              // ------------------ Section: Buttons ------------------
              SectionTitle("Buttons Example"),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text("Elevated"),
                  ),
                  OutlinedButton(
                    onPressed: () {},
                    child: const Text("Outlined"),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text("Text"),
                  ),
                ],
              ),

            ],
          ),
        ),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
