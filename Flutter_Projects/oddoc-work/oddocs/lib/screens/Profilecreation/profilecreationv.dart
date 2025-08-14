// ignore_for_file: avoid_unnecessary_containers, avoid_print

// import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:oddoc/cubit/profile/profilecubit_cubit.dart';
import 'package:oddoc/custom_widgets/ProFileContant/probutton.dart';
import 'package:oddoc/custom_widgets/ProFileContant/profileheading.dart';
import 'package:oddoc/custom_widgets/ProFileContant/protext.dart';
import 'package:oddoc/custom_widgets/ProFileContant/protxtbtn.dart';
import 'package:oddoc/custom_widgets/arrowbtn.dart';
import 'package:oddoc/screens/DocVarification/docvarificationi.dart';
import 'package:oddoc/screens/Profilecreation/linerprocessindicator.dart';

// import 'package:image_picker/image_picker.dart';
// import 'package:oddoc/custom_widgets/ProFileContant/probutton.dart';
// import 'package:oddoc/custom_widgets/ProFileContant/profileheading.dart';
// import 'package:oddoc/custom_widgets/ProFileContant/protext.dart';
// import 'package:oddoc/custom_widgets/ProFileContant/protxtbtn.dart';
// import 'package:oddoc/custom_widgets/arrowbtn.dart';
// import 'package:oddoc/screens/DocVarification/docvarificationi.dart';
// import 'package:oddoc/screens/Profilecreation/linerprocessindicator.dart';

class ProFileScreen9 extends StatefulWidget {
  const ProFileScreen9({super.key});

  @override
  State<ProFileScreen9> createState() => _ProFileScreen9State();
}

class _ProFileScreen9State extends State<ProFileScreen9> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height,
          width: MediaQuery.sizeOf(context).width,
          child: SingleChildScrollView(
            child: Column(
              children: [
                CircileBtn(
                  onpress: () {
                    Navigator.pop(context);
                  },
                ),
                const CustomLinearProgressIndicatorProfileCreation(
                  currentPage: 2,
                  totalPages: 5,
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    left: 10,
                    right: 10,
                  ),
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 30,
                      ),
                      const Align(
                        alignment: Alignment.bottomLeft,
                        child: ProHeadings(
                          text: "Choose your profile picture",
                        ),
                      ),
                      // BlocBuilder<ProfilecubitCubit, ProfilecubitState>(
                      //   builder: (context, state) {
                      //     if (state is Profilecubitsubmited)
                      //       return Container(
                      //         height: 200,
                      //         width: 200,
                      //         child: state.widget,
                      //       );
                      //     return InkWell(
                      //       onTap: () {
                      //         context.read<ProfilecubitCubit>().submitimage();
                      //       },
                      //       child: ProButton(
                      //         text: "Choose from a Gallery",
                      //         clr: const Color(0xffFFFFFF),
                      //         clrtext: const Color(0xff24B0FF),
                      //         border: Border.all(
                      //           width: 1,
                      //           color: Colors.black,
                      //         ),
                      //       ),
                      //     );
                      //   },
                      // ),
                      const SizedBox(
                        height: 20,
                      ),
                      const Align(
                        alignment: Alignment.topLeft,
                        child: ProText(
                          text:
                              "Elevate Your Presence with a Profile Picture You Adore.",
                        ),
                      ),
                      SizedBox(
                        height: MediaQuery.sizeOf(context).height * 0.03,
                      ),
                      SizedBox(
                        height: MediaQuery.sizeOf(context).height * 0.4,
                        child:
                            BlocBuilder<ProfilecubitCubit, ProfilecubitState>(
                          builder: (context, state) {
                            if (state is ProfilepictureLoaded) {
                              return Container(
                                height: MediaQuery.sizeOf(context).height * 9,
                                width: MediaQuery.sizeOf(context).width * 9,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                ),
                                child: CircleAvatar(
                                  backgroundColor: const Color(0xffE6E6E6),
                                  // maxRadius: MediaQuery.of(context).size.height,
                                  backgroundImage: FileImage(state.imgpath),
                                ),
                              );
                            } else if (state is Profilecubitsubmited) {
                              return Container(
                                height: MediaQuery.sizeOf(context).height * 9,
                                width: MediaQuery.sizeOf(context).width * 9,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                ),
                                child: state.widget,
                              );
                            } else {
                              return Container(
                                height: MediaQuery.sizeOf(context).height * 9,
                                width: MediaQuery.sizeOf(context).width * 9,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                ),
                                child: CircleAvatar(
                                  backgroundColor: const Color(0xffE6E6E6),
                                  // maxRadius: MediaQuery.of(context).size.height,,,,
                                  child: Image.asset(
                                      "Assets/images/images_icon.png"),
                                ),
                              );
                            }
                          },
                        ),
                      ),
                      // SizedBox(
                      //   height: MediaQuery.sizeOf(context).height * 0.35,
                      //   child: Container(
                      //     child: (selectimagegallery == null &&
                      //             selectimage == null)
                      //         ? CircleAvatar(
                      //             backgroundColor: const Color(0xffE6E6E6),
                      //             maxRadius: MediaQuery.sizeOf(context).height,
                      //             child: Image.asset(
                      //                 "Assets/images/images_icon.png"),
                      //           )
                      //         : CircleAvatar(
                      //             backgroundColor: const Color(0xffE6E6E6),
                      //             maxRadius: MediaQuery.sizeOf(context).height,
                      //             backgroundImage: (selectimagegallery == null)
                      //                 ? FileImage(selectimage!)
                      //                 : FileImage(selectimagegallery!),
                      //           ),
                      //   ),
                      // ),
                      SizedBox(
                        height: MediaQuery.sizeOf(context).height * 0.05,
                      ),
                      InkWell(
                        onTap: () async {
                          context
                              .read<ProfilecubitCubit>()
                              .selectImageFromCamera();
                        },
                        child: const ProButton(
                          text: "Take Picture",
                          clr: Color(0xff24B0FF),
                          clrtext: Color(0xffFFFFFF),
                        ),
                      ),
                      SizedBox(
                        height: MediaQuery.sizeOf(context).height * 0.01,
                      ),
                      InkWell(
                        onTap: () async {
                          context
                              .read<ProfilecubitCubit>()
                              .selectImageFromGallery();
                        },
                        child: ProButton(
                          text: "Choose from a Gallery",
                          clr: const Color(0xffFFFFFF),
                          clrtext: const Color(0xff24B0FF),
                          border: Border.all(
                            width: 1,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: MediaQuery.sizeOf(context).height * 0.01,
                      ),
                      BlocBuilder<ProfilecubitCubit, ProfilecubitState>(
                        builder: (context, state) {
                          if (state is ProfilecubitLoading) {
                            return const CircularProgressIndicator();
                          } else if (state is ProfilecubitLoaded) {
                            return InkWell(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (_) =>
                                            const ProFileScreen6()));
                              },
                              child: ProButton(
                                text: "Submit Picture",
                                clr: const Color(0xffFFFFFF),
                                clrtext: const Color(0xff24B0FF),
                                border: Border.all(
                                  width: 1,
                                  color: Colors.black,
                                ),
                              ),
                            );
                          } else if (state is ProfilecubitLoaded) {
                            return InkWell(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (_) =>
                                            const ProFileScreen6()));
                              },
                              child: ProButton(
                                text: "Submit Picture",
                                clr: const Color(0xffFFFFFF),
                                clrtext: const Color(0xff24B0FF),
                                border: Border.all(
                                  width: 1,
                                  color: Colors.black,
                                ),
                              ),
                            );
                          } else if (state is Profilecubitsubmited) {
                            return InkWell(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (_) =>
                                            const ProFileScreen6()));
                              },
                              child: ProButton(
                                text: "Submit Picture",
                                clr: const Color(0xffFFFFFF),
                                clrtext: const Color(0xff24B0FF),
                                border: Border.all(
                                  width: 1,
                                  color: Colors.black,
                                ),
                              ),
                            );
                          } else if (state is ProfilecubitError) {
                            return ProButton(
                              text: "Technical Error",
                              clr: const Color(0xffFFFFFF),
                              clrtext: const Color(0xff24B0FF),
                              border: Border.all(
                                width: 1,
                                color: Colors.black,
                              ),
                            );
                          }
                          return InkWell(
                            onTap: () async {
                              context
                                  .read<ProfilecubitCubit>()
                                  .profileregistrion(context);
                              context.read<ProfilecubitCubit>().check();
                            },
                            child: ProButton(
                              text: "Submit Picture",
                              clr: const Color(0xffFFFFFF),
                              clrtext: const Color(0xff24B0FF),
                              border: Border.all(
                                width: 1,
                                color: Colors.black,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: MediaQuery.sizeOf(context).height * 0.01,
                ),
                ProTxtBtn(
                  onpress: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ProFileScreen6(),
                      ),
                    );
                  },
                  text: "skip",
                ),
                SizedBox(
                  height: MediaQuery.sizeOf(context).height * 0.01,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// working with cubit
// class ProFileScreen9 extends StatefulWidget {
//   const ProFileScreen9({super.key});

//   @override
//   State<ProFileScreen9> createState() => _ProFileScreen9State();
// }

// class _ProFileScreen9State extends State<ProFileScreen9> {
//   dynamic selectimage;
//   dynamic selectimagegallery;

//   void removeGalleryPath() {
//     setState(() {
//       selectimagegallery = null;
//     });
//   }

//   void removeCameraPath() {
//     setState(() {
//       selectimage = null;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               CircileBtn(
//                 onpress: () {
//                   Navigator.pop(context);
//                 },
//               ),
//               const CustomLinearProgressIndicatorProfileCreation(
//                 currentPage: 5,
//                 totalPages: 5,
//               ),
//               // LinearProgressIndicator(
//               //   value: 0.9,
//               //   minHeight: MediaQuery.sizeOf(context).height * 0.008,
//               //   color: const Color(0xff24B0FF),
//               //   // valueColor: Colors.deepPurple,
//               // ),
//               Padding(
//                 padding: const EdgeInsets.only(
//                   left: 10,
//                   right: 10,
//                 ),
//                 child: Column(
//                   children: [
//                     const SizedBox(
//                       height: 30,
//                     ),
//                     const Align(
//                       alignment: Alignment.bottomLeft,
//                       child: ProHeadings(
//                         text: "Choose your profile picture",
//                       ),
//                     ),
//                     const SizedBox(
//                       height: 20,
//                     ),
//                     const Align(
//                       alignment: Alignment.topLeft,
//                       child: ProText(
//                         text:
//                             "Elevate Your Presence with a Profile Picture You Adore.",
//                       ),
//                     ),
//                     SizedBox(
//                       height: MediaQuery.sizeOf(context).height * 0.05,
//                     ),
//                     SizedBox(
//                       //  Container(
//                       //   height: MediaQuery.sizeOf(context).height * 0.3,
//                       //   width: MediaQuery.sizeOf(context).width * double.infinity,
//                       //   decoration: BoxDecoration(
//                       //       color: const Color(0xffE6E6E6),
//                       //       borderRadius: BorderRadius.circular(5)),
//                       //   child: Image.asset(
//                       //     "Assets/images/images_icon.png",
//                       //   ),
//                       // ),
//                       height: MediaQuery.sizeOf(context).height * 0.35,
//                       child: Container(
//                         child: (selectimagegallery == null &&
//                                 selectimage == null)
//                             ? CircleAvatar(
//                                 backgroundColor: const Color(0xffE6E6E6),
//                                 maxRadius: MediaQuery.sizeOf(context).height,
//                                 child: Image.asset(
//                                     "Assets/images/images_icon.png"),
//                               )
//                             : CircleAvatar(
//                                 backgroundColor: const Color(0xffE6E6E6),
//                                 maxRadius: MediaQuery.sizeOf(context).height,
//                                 backgroundImage: (selectimagegallery == null)
//                                     ? FileImage(selectimage!)
//                                     : FileImage(selectimagegallery!),
//                               ),
//                       ),
//                       // Container(
//                       //   height: MediaQuery.sizeOf(context).height * 0.4,
//                       //   width: MediaQuery.sizeOf(context).width * 0.87,
//                       //   decoration: BoxDecoration(
//                       //     color: const Color(0xffE6E6E6),
//                       //     borderRadius: BorderRadius.circular(360),
//                       //   ),
//                       //   child: Image.asset(
//                       //     "Assets/images/images_icon.png",
//                       //   ),
//                       // ),
//                     ),
//                     SizedBox(
//                       height: MediaQuery.sizeOf(context).height * 0.05,
//                     ),
//                     InkWell(
//                       onTap: () async {
//                         final ImagePicker pickers = ImagePicker();
//                         final pickimage =
//                             await pickers.pickImage(source: ImageSource.camera);
//                         if (pickimage != null) {
//                           File pickfile = File(pickimage.path);
//                           setState(() {
//                             removeGalleryPath();
//                             selectimage = pickfile;
//                             selectimagegallery =
//                                 null; // Remove image from gallery
//                           });
//                         } else {
//                           print("empty");
//                         }
//                       },
//                       child: const ProButton(
//                         text: "Take Picture",
//                         clr: Color(0xff24B0FF),
//                         clrtext: Color(0xffFFFFFF),
//                       ),
//                     ),
//                     SizedBox(
//                       height: MediaQuery.sizeOf(context).height * 0.01,
//                     ),
//                     InkWell(
//                       onTap: () async {
//                         final ImagePicker picker = ImagePicker();
//                         final pickimages =
//                             await picker.pickImage(source: ImageSource.gallery);
//                         if (pickimages != null) {
//                           File pickfile = File(pickimages.path);
//                           setState(() {
//                             removeCameraPath();
//                             selectimagegallery = pickfile;
//                             selectimage = null; // Remove image from camera
//                           });
//                         } else {
//                           print("error");
//                         }
//                       },
//                       child: ProButton(
//                         text: "Choose from a Gallery",
//                         clr: const Color(0xffFFFFFF),
//                         clrtext: const Color(0xff24B0FF),
//                         border: Border.all(
//                           width: 1,
//                           color: Colors.black,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(
//                 height: MediaQuery.sizeOf(context).height * 0.01,
//               ),
//               ProTxtBtn(
//                 onpress: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => const ProFileScreen6(),
//                     ),
//                   );
//                 },
//                 text: "skip",
//               ),
//               SizedBox(
//                 height: MediaQuery.sizeOf(context).height * 0.01,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


// class ProFileScreen9 extends StatelessWidget {
//    ProFileScreen9({super.key});

//   dynamic selectimage;
//   dynamic selectimagegallery;

// // void removeGalleryPath() {  
// //   setState(() {
// //       selectimagegallery = null;
// //     });
// //   }

// //   void removeCameraPath() {
// //     setState(() {
// //       selectimage = null;
// //     });
// //   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               CircileBtn(
//                 onpress: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => const ProfileScreen8point1(),
//                     ),
//                   );
//                 },
//               ),
//               LinearProgressIndicator(
//                 value: 0.9,
//                 minHeight: MediaQuery.sizeOf(context).height * 0.008,
//                 color: const Color(0xff24B0FF),
//                 // valueColor: Colors.deepPurple,
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(
//                   left: 10,
//                   right: 10,
//                 ),
//                 child: Column(
//                   children: [
//                     const SizedBox(
//                       height: 30,
//                     ),
//                     const Align(
//                       alignment: Alignment.bottomLeft,
//                       child: ProHeadings(
//                         text: "Choose your profile picture",
//                       ),
//                     ),
//                     const SizedBox(
//                       height: 20,
//                     ),
//                     const Align(
//                       alignment: Alignment.topLeft,
//                       child: ProText(
//                         text:
//                             "Elevate Your Presence with a Profile Picture You Adore.",
//                       ),
//                     ),
//                     SizedBox(
//                       height: MediaQuery.sizeOf(context).height * 0.05,
//                     ),
//                     SizedBox(
//                       height: MediaQuery.sizeOf(context).height * 0.35,
//                       child: Container(
//                         child: (selectimagegallery == null &&
//                                 selectimage == null)
//                             ? CircleAvatar(
//                                 backgroundColor: Color(0xffE6E6E6),
//                                 maxRadius: MediaQuery.sizeOf(context).height,
//                                 child: Image.asset(
//                                     "Assets/images/images_icon.png"),
//                               )
//                             : CircleAvatar(
//                                 backgroundColor: Color(0xffE6E6E6),
//                                 maxRadius: MediaQuery.sizeOf(context).height,
//                                 backgroundImage: (selectimagegallery == null)
//                                     ? FileImage(selectimage!)
//                                     : FileImage(selectimagegallery!),
//                               ),
//                       ),
//                     ),
//                     SizedBox(
//                       height: MediaQuery.sizeOf(context).height * 0.05,
//                     ),
//                     InkWell(
//                       onTap: () async {
//                         final ImagePicker pickers = ImagePicker();
//                         final pickimage =
//                             await pickers.pickImage(source: ImageSource.camera);
//                         if (pickimage != null) {
//                           File pickfile = File(pickimage.path);
//                           // setState(() {
//                           //   removeGalleryPath();
//                           //   selectimage = pickfile;
//                           //   selectimagegallery =
//                           //       null; // Remove image from gallery
//                           // });
//                         } else {
//                           print("empty");
//                         }
//                       },
//                       child: const ProButton(
//                         text: "Take Picture",
//                         clr: Color(0xff24B0FF),
//                         clrtext: Color(0xffFFFFFF),
//                       ),
//                     ),
//                     SizedBox(
//                       height: MediaQuery.sizeOf(context).height * 0.01,
//                     ),
//                     InkWell(
//                       onTap: () async {
//                         final ImagePicker picker = ImagePicker();
//                         final pickimages =
//                             await picker.pickImage(source: ImageSource.gallery);
//                         if (pickimages != null) {
//                           File pickfile = File(pickimages.path);
//                           // setState(() {
//                           //   removeCameraPath();
//                           //   selectimagegallery = pickfile;
//                           //   selectimage = null; // Remove image from camera
//                           // });
//                         } else {
//                           print("error");
//                         }
//                       },
//                       child: ProButton(
//                         text: "Choose from a Gallery",
//                         clr: const Color(0xffFFFFFF),
//                         clrtext: const Color(0xff24B0FF),
//                         border: Border.all(
//                           width: 1,
//                           color: Colors.black,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(
//                 height: MediaQuery.sizeOf(context).height * 0.01,
//               ),
//               ProTxtBtn(
//                 onpress: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => const ProFileScreen10(),
//                     ),
//                   );
//                 },
//                 text: "skip",
//               ),
//               SizedBox(
//                 height: MediaQuery.sizeOf(context).height * 0.01,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

