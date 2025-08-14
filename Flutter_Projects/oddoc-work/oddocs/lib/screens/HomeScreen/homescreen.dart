// ignore_for_file: avoid_unnecessary_containers

import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/oddoc_Button.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';
import 'package:oddoc/screens/HomeScreen/homescreen2.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xff1E76F9),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.05,
              ),
              // Container(
              //   height: 36,
              //   width: 36,
              //   decoration: BoxDecoration(
              //     borderRadius: BorderRadius.circular(
              //       350,
              //     ),
              //     border: Border.all(
              //       width: 2,
              //       color: const Color(0xffFFFFFF),
              //     ),
              //   ),
              //   child: const Center(
              //     child: Icon(
              //       Icons.arrow_back,
              //       color: Color(0xffFFFFFF),
              //     ),
              //   ),
              // ),
              SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.71,
              ),
              SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.05,
              ),
            ],
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 15, right: 15),
          child: Column(
            children: [
              SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.01,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: const Color(0xffE6E6E6),
                ),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: "Find Doctors, Specialties, Diseases",
                    border: InputBorder.none,
                    prefixIcon: Container(
                      child: Image.asset("Assets/images/search.png"),
                    ),
                    suffixIcon: Container(
                      child: Container(
                        child: Image.asset(
                          "Assets/images/edit 2.png",
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.01,
              ),
              Container(
                height: MediaQuery.sizeOf(context).height * 0.6,
                width: MediaQuery.sizeOf(context).width * 0.95,
                color: const Color(0xffEBF7FF),
                child: Container(
                  child: Column(
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const HomeScreen2()));
                        },
                        child: Image.asset(
                          "Assets/images/doctorappointmenthome.png",
                          width: double.infinity,
                          height: 150,
                          fit: BoxFit.fill,
                        ),
                      ),
                      Container(
                        child: Image.asset(
                          "Assets/images/pkr.png",
                          width: double.infinity,
                          height: 150,
                          fit: BoxFit.fill,
                        ),
                      ),
                      Container(
                        child: Image.asset(
                          "Assets/images/onlineconsultation.png",
                          width: double.infinity,
                          height: 150,
                          fit: BoxFit.fill,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.03,
              ),
              Container(
                height: MediaQuery.sizeOf(context).height * 0.2,
                width: MediaQuery.sizeOf(context).width * 0.95,
                color: const Color(0xffEBF7FF),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(left: 22),
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: OdDocText(
                            text: "I’d like to see",
                            fontsize: 18,
                            // fontfamily: ,
                            fontweight: FontWeight.w500,
                            clrtxt: Color(0xff333333),
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(
                            child:
                                Image.asset("Assets/images/Dermatologist.png"),
                          ),
                          Container(
                            child:
                                Image.asset("Assets/images/Eye Specalist.png"),
                          ),
                          Container(
                            child: Image.asset("Assets/images/Neurologist.png"),
                          )
                        ],
                      ),
                      SizedBox(
                        height: MediaQuery.sizeOf(context).height * 0.02,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 40, right: 40),
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const HomeScreen2()));
                          },
                          child: const DoDocButton(
                            text: "View all specialists",
                            clr: Color(0xff24B0FF),
                            clrtxt: Color(0xffFFFFFF),
                          ),
                        ),
                      ),
                    ],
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
