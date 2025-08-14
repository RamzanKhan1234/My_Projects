import 'package:flutter/material.dart';
import 'package:theknowledge/customwidget/adminbtn.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/utills/utills.dart';

class AdminStudentDetails extends StatelessWidget {
  const AdminStudentDetails({super.key});

  @override
  Widget build(BuildContext context) {
    List listrollno = [
      "B-22966",
      "B-22967",
      "B-22968",
      "B-22969",
      "B-22970",
    ];
    List listname = [
      "Muhammad Ahmed",
      "Muhammad Adeel",
      "Muhammad Adil",
      "Muhammad Razaq",
      "Muhammad amir",
    ];
    List listemail = [
      "ahmed123@gmail.com",
      "adeel123@gmail.com",
      "adil123@gmail.com",
      "razaq123@gmail.com",
      "amir123@gmail.com",
    ];
    List listclass = [
      "7",
      "7",
      "7",
      "7",
      "7",
    ];
    List listmajorsubject = [
      "Computer",
      "Computer",
      "Biology",
      "Computer",
      "Biology",
    ];
    String imgpath =
        "https://img.freepik.com/free-photo/young-smiling-confident-woman-using-laptop-computer-looking-camera-isolated-white-background_231208-9497.jpg?w=360&t=st=1711837468~exp=1711838068~hmac=ac67a25cf0b40d874beefcd0cc78764736417b0abf55e1e8c8b20dba6b8b4f8f";

    List listnetworkimg = [
      imgpath,
      imgpath,
      imgpath,
      imgpath,
    ];

    final utils = Utils(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Student Details"),
        backgroundColor: Colors.blue,
      ),
      body: SizedBox(
        height: utils.height(context, 0.9),
        width: utils.width(context, 1),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: utils.height(context, 0.01),
              ),
              Container(
                height: utils.height(context, 0.1),
                decoration: const BoxDecoration(
                  color: Colors.green,
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 32, right: 3),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(width: 1),
                        ),
                        child: customText(
                            context: context,
                            text: "  Picture  ",
                            fontSize: 20,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        width: utils.width(context, 0.02),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(width: 1),
                        ),
                        child: customText(
                            context: context,
                            text: "  Roll No  ",
                            fontSize: 20,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        width: utils.width(context, 0.02),
                      ),
                      Container(
                        decoration: BoxDecoration(border: Border.all(width: 1)),
                        child: customText(
                            context: context,
                            text: "  Name  ",
                            fontSize: 20,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                          width: utils.width(
                        context,
                        0.13,
                      )),
                      Container(
                        decoration: BoxDecoration(border: Border.all(width: 1)),
                        child: customText(
                            context: context,
                            text: "  Email  ",
                            fontSize: 20,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        width: utils.width(context, 0.15),
                      ),
                      Container(
                        decoration: BoxDecoration(border: Border.all(width: 1)),
                        child: customText(
                            context: context,
                            text: "  Class  ",
                            fontSize: 20,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        width: utils.width(context, 0.02),
                      ),
                      Container(
                        decoration: BoxDecoration(border: Border.all(width: 1)),
                        child: customText(
                            context: context,
                            text: "  Major Suject  ",
                            fontSize: 20,
                            fontWeight: FontWeight.w500),
                      ),
                      const Spacer(),
                      Container(
                        decoration: BoxDecoration(border: Border.all(width: 1)),
                        child: customText(
                            context: context,
                            text: "  Edit  ",
                            fontSize: 20,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        width: utils.width(context, 0.01),
                      ),
                      Container(
                        decoration: BoxDecoration(border: Border.all(width: 1)),
                        child: customText(
                          context: context,
                          text: "  Status  ",
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: utils.height(context, 0.01),
              ),
              Container(
                decoration: const BoxDecoration(),
                height: utils.height(context, 0.7),
                child: SingleChildScrollView(
                  child: Column(
                    children: List.generate(
                      listnetworkimg.length,
                      (index) => Container(
                        decoration: const BoxDecoration(),
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(width: 1),
                                  ),
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        width: utils.width(context, 0.01),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              width: 1,
                                            ),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Image.network(
                                              listnetworkimg[index],
                                              width: 70,
                                              height: 100,
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: utils.width(context, 0.02),
                                      ),
                                      Container(
                                        decoration: BoxDecoration(
                                          border: Border.all(width: 1),
                                        ),
                                        child: customText(
                                          context: context,
                                          text: "${listrollno[index]}",
                                          fontSize: 20,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(
                                        width: utils.width(context, 0.03),
                                      ),
                                      Container(
                                        width: 200,
                                        decoration: BoxDecoration(
                                          border: Border.all(width: 1),
                                        ),
                                        child: customText(
                                          context: context,
                                          text: " ${listname[index]}",
                                          fontSize: 20,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(
                                        width: utils.width(context, 0.03),
                                      ),
                                      Container(
                                        width: 220,
                                        decoration: BoxDecoration(
                                          border: Border.all(width: 1),
                                        ),
                                        child: customText(
                                          context: context,
                                          text: " ${listemail[index]} ",
                                          fontSize: 20,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(
                                        width: utils.width(context, 0.04),
                                      ),
                                      Container(
                                        width: 30,
                                        decoration: BoxDecoration(
                                          border: Border.all(width: 1),
                                        ),
                                        child: customText(
                                          context: context,
                                          text: " ${listclass[index]} ",
                                          fontSize: 20,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(
                                        width: utils.width(context, 0.055),
                                      ),
                                      Container(
                                        width: 120,
                                        decoration: BoxDecoration(
                                          border: Border.all(width: 1),
                                        ),
                                        child: customText(
                                          context: context,
                                          text: " ${listmajorsubject[index]} ",
                                          fontSize: 20,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      const Spacer(),
                                      adminbtn(
                                        context: context,
                                        text: "update",
                                        btnheight: 0.05,
                                        btnwidth: 0.09,
                                      ),
                                      SizedBox(
                                        width: utils.width(context, 0.01),
                                      ),
                                      adminbtn(
                                        context: context,
                                        text: "DeActivated",
                                        btnheight: 0.05,
                                        btnwidth: 0.09,
                                      ),
                                      SizedBox(
                                        width: utils.width(context, 0.01),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
