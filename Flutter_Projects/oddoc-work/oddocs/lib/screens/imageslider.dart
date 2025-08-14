import 'package:flutter/material.dart';

class Pictures extends StatefulWidget {
  const Pictures({super.key});

  @override
  State<Pictures> createState() => _PicturesState();
}

class _PicturesState extends State<Pictures> {
  int currentIndex = 0;
  List<String> personImages = [
    "Assets/images/onboard/doctorwithclipboard.png",
    "Assets/images/onboard/twodoctorsmakingfingerheart.png",
    "Assets/images/Gold.png",
  ];
  List<String> carsImages = [
    "Assets/images/onboard/doctorwithclipboard.png",
    "Assets/images/onboard/twodoctorsmakingfingerheart.png",
    "Assets/images/Gold.png",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Person Gallery"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            personImages[currentIndex],
            height: 200,
            width: 200,
          ),
          Image.asset(
            carsImages[currentIndex],
            height: 200,
            width: 200,
          ),
          const SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    currentIndex = (currentIndex - 1) % personImages.length;
                    if (currentIndex < 0) {
                      currentIndex = personImages.length - 1;
                    }
                  });
                },
                child: const Icon(Icons.arrow_left),
              ),
              const SizedBox(width: 20),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    currentIndex = (currentIndex + 1) % personImages.length;
                  });
                },
                child: const Icon(Icons.arrow_right),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
