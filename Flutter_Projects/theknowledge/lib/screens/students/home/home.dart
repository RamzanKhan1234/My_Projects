import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    // final List<int> selectedIndices = [];
    final classsubjects = [
      "English",
      "Urdu",
      "Mathe",
      "Physics",
      "Chemistry",
      "Biology",
    ];
    final teachername = [
      "Hamza",
      "Hamza Cheena",
      "Hamza Kaser",
      "Hamza Shah",
      "Hamza shahid",
      "Hamza Shah",
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      drawer: const Drawer(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              for (int i = 0; i < classsubjects.length; i++)
                Container(
                  color: Colors.transparent,
                  child: ListView(
                    shrinkWrap: true,
                    children: [
                      const SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 10, right: 10),
                        child: Card(
                          elevation: 5,
                          child: ListTile(
                            title: Text("Subjects ${classsubjects[i]}"),
                            subtitle: Text("Teachers ${teachername[i]}"),
                            contentPadding: const EdgeInsets.all(10),
                            // Apply conditional styling based on selectedIndices
                            // tileColor: Colors.white,
                            // selectedColor:
                            //     Colors.black, // Maintain for non-selected items
                            // selectedTileColor:
                            //     Colors.white, // Maintain for non-selected items
                            // hoverColor:
                            //     Colors.black, // Maintain for non-selected items
                            onTap: () => setState(() {
                              // Toggle selection state for clicked item
                              // if (selectedIndices.contains(i)) {
                              //   // selectedIndices.remove(i);
                              // } else {
                              //   selectedIndices.add(i);
                              // }
                            }),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
