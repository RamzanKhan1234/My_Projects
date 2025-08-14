// ignore_for_file: prefer_const_constructors, avoid_print

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class Imagepickers extends StatefulWidget {
  const Imagepickers({super.key});

  @override
  State<Imagepickers> createState() => _ImagepickersState();
}

class _ImagepickersState extends State<Imagepickers> {
  dynamic selectimage;

  void removeimage() {
    setState(() {
      selectimage = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("image picker"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          selectimage == null
              ? SizedBox()
              : Container(
                  margin: EdgeInsets.all(20),
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(
                        image: FileImage(selectimage),
                        fit: BoxFit.fill,
                      )),
                ),
          ElevatedButton(
            onPressed: () async {
              final ImagePicker pickers = ImagePicker();
              final pickimage =
                  await pickers.pickImage(source: ImageSource.camera);
              if (pickimage != null) {
                File pickfile = File(pickimage.path);
                setState(() {
                  selectimage = pickfile;
                });
              } else {
                print("empty");
              }
            },
            child: Icon(Icons.add_a_photo),
          ),
          ElevatedButton(
            onPressed: () {
              // removeimage();
            },
            child: Text("relate image"),
          ),
        ],
      ),
    );
  }
}
