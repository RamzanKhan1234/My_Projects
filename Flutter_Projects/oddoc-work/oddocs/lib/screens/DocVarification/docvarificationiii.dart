// ignore_for_file: unused_import, prefer_const_constructors, must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:oddoc/cubit/documentvarification/documentvarification_cubit.dart';
import 'package:oddoc/custom_widgets/ProFileContant/probutton.dart';
import 'package:oddoc/custom_widgets/ProFileContant/profileheading.dart';
import 'package:oddoc/custom_widgets/ProFileContant/protext.dart';
import 'package:oddoc/custom_widgets/arrowbtn.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';
import 'package:oddoc/screens/DocVarification/linearprogressindcatordocvalidation.dart';
import 'package:oddoc/screens/DocVarification/profilescreen10.dart';

class ProFileScreen8 extends StatefulWidget {
  const ProFileScreen8({super.key});

  @override
  State<ProFileScreen8> createState() => _ProFileScreen8State();
}

class _ProFileScreen8State extends State<ProFileScreen8> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              CircileBtn(
                onpress: () {
                  Navigator.pop(context);
                },
              ),
              LinearProgressindicatorForDocValidation(currentpage: 3),
              Padding(
                padding: const EdgeInsets.only(left: 10, right: 10),
                child: Column(
                  children: [
                    const SizedBox(
                      height: 30,
                    ),
                    const Align(
                      alignment: Alignment.bottomLeft,
                      child: ProHeadings(
                        text: "Confirm your documents",
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    const Align(
                      alignment: Alignment.topLeft,
                      child: ProText(
                        text:
                            "Make sure your details are clear and unobstructed.",
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.05,
                    ),
                    BlocBuilder<DocumentvarificationCubit,
                        DocumentvarificationState>(
                      builder: (context, state) {
                        // if (state is FrontimgLoading) {
                        //   return CircularProgressIndicator();
                        // }
                        if (state is FrontimgLoaded) {
                          return Column(
                            children: [
                              // Container(
                              //   height: MediaQuery.sizeOf(context).height * 0.2,
                              //   width: MediaQuery.sizeOf(context).width * 0.75,
                              //   decoration: BoxDecoration(
                              //     borderRadius: BorderRadius.circular(5),
                              //     image: DecorationImage(
                              //       image: FileImage(state.selectimage),
                              //       fit: BoxFit.fill,
                              //     ),
                              //   ),
                              // ),
                              SizedBox(
                                height:
                                    MediaQuery.sizeOf(context).height * 0.02,
                              ),
                              InkWell(
                                onTap: () {
                                  context
                                      .read<DocumentvarificationCubit>()
                                      .getbackimg();
                                },
                                child: Container(
                                  height:
                                      MediaQuery.sizeOf(context).height * 0.2,
                                  width:
                                      MediaQuery.sizeOf(context).width * 0.75,
                                  decoration: BoxDecoration(
                                    color: Color(0xff373737),
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Center(
                                    child: OdDocText(
                                      text: "backimage",
                                      fontsize: 20,
                                      fontfamily: "Poppins",
                                      fontweight: FontWeight.w500,
                                      clrtxt: Color(0xffFFFFFF),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        } else if (state is BackimageLoaded) {
                          return Column(
                            children: [
                              Container(
                                height: MediaQuery.sizeOf(context).height * 0.2,
                                width: MediaQuery.sizeOf(context).width * 0.75,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  image: DecorationImage(
                                    image: FileImage(state.forntimg),
                                    fit: BoxFit.fill,
                                  ),
                                ),
                              ),
                              SizedBox(
                                height:
                                    MediaQuery.sizeOf(context).height * 0.02,
                              ),
                              Container(
                                height: MediaQuery.sizeOf(context).height * 0.2,
                                width: MediaQuery.sizeOf(context).width * 0.75,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  image: DecorationImage(
                                    image: FileImage(state.selectimagesecond),
                                    fit: BoxFit.fill,
                                  ),
                                ),
                              ),
                            ],
                          );
                        } else if (state is DocumentvarificationSuccessfull) {
                          return Container(
                            height: MediaQuery.sizeOf(context).height * 0.2,
                            width: MediaQuery.sizeOf(context).width * 0.75,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              image: DecorationImage(
                                image: AssetImage(state.path),
                              ),
                            ),
                          );
                        } else {
                          return InkWell(
                            onTap: () {
                              context
                                  .read<DocumentvarificationCubit>()
                                  .getfrontimg();
                            },
                            child: Container(
                              height: MediaQuery.sizeOf(context).height * 0.2,
                              width: MediaQuery.sizeOf(context).width * 0.75,
                              decoration: BoxDecoration(
                                color: Color(0xff373737),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Center(
                                child: OdDocText(
                                  text: "Frontimage",
                                  fontsize: 20,
                                  fontfamily: "Poppins",
                                  fontweight: FontWeight.w500,
                                  clrtxt: Color(0xffFFFFFF),
                                ),
                              ),
                            ),
                          );
                        }
                      },
                    ),

                    // BlocBuilder<DocumentvarificationCubit,
                    //     DocumentvarificationState>(
                    //   builder: (context, state) {
                    //     if (state is FrontimgLoading) {
                    //       return CircularProgressIndicator();
                    //     } else if (state is FrontimgLoaded) {
                    //       return Container(
                    //         height: MediaQuery.sizeOf(context).height * 0.2,
                    //         width: MediaQuery.sizeOf(context).width * 0.75,
                    //         decoration: BoxDecoration(
                    //           borderRadius: BorderRadius.circular(5),
                    //           image: DecorationImage(
                    //             image: FileImage(state.selectimage),
                    //             fit: BoxFit.fill,
                    //           ),
                    //         ),
                    //       );
                    //     } else if (state is Frontimgerror) {
                    //       return Text("error ");
                    //     } else {
                    //       return InkWell(
                    //         onTap: () {
                    //           context
                    //               .read<DocumentvarificationCubit>()
                    //               .getfrontimg();
                    //         },
                    //         child: Container(
                    //           height: MediaQuery.sizeOf(context).height * 0.2,
                    //           width: MediaQuery.sizeOf(context).width * 0.75,
                    //           decoration: BoxDecoration(
                    //             color: Color(0xff373737),
                    //             borderRadius: BorderRadius.circular(5),
                    //           ),
                    //           child: Center(
                    //             child: OdDocText(
                    //               text: "back",
                    //               fontsize: 20,
                    //               fontfamily: "Poppins",
                    //               fontweight: FontWeight.w500,
                    //               clrtxt: Color(0xffFFFFFF),
                    //             ),
                    //           ),
                    //         ),
                    //       );
                    //     }
                    //   },
                    // ),
                    // SizedBox(
                    //   height: MediaQuery.sizeOf(context).height * 0.02,
                    // ),
                    // BlocBuilder<DocumentvarificationCubit,
                    //     DocumentvarificationState>(
                    //   builder: (context, state) {
                    //     if (state is BackimageLoading) {
                    //       return CircularProgressIndicator();
                    //     } else if (state is BackimageLoaded) {
                    //       return Container(
                    //         height: MediaQuery.sizeOf(context).height * 0.2,
                    //         width: MediaQuery.sizeOf(context).width * 0.75,
                    //         decoration: BoxDecoration(
                    //           borderRadius: BorderRadius.circular(5),
                    //           image: DecorationImage(
                    //             image: FileImage(state.selectimagesecond),
                    //             fit: BoxFit.fill,
                    //           ),
                    //         ),
                    //       );
                    //     } else if (state is Backimageerror) {
                    //       return Text("error ");
                    //     } else {
                    //       return Column(
                    //         children: [
                    //           // Container(
                    //           //   child: ,
                    //           // ),

                    //           InkWell(
                    //             onTap: () {
                    //               context
                    //                   .read<DocumentvarificationCubit>()
                    //                   .getbackimg();
                    //             },
                    //             child: Container(
                    //               height:
                    //                   MediaQuery.sizeOf(context).height * 0.2,
                    //               width:
                    //                   MediaQuery.sizeOf(context).width * 0.75,
                    //               decoration: BoxDecoration(
                    //                 color: Color(0xff373737),
                    //                 borderRadius: BorderRadius.circular(5),
                    //               ),
                    //               child: Center(
                    //                 child: OdDocText(
                    //                   text: "back",
                    //                   fontsize: 20,
                    //                   fontfamily: "Poppins",
                    //                   fontweight: FontWeight.w500,
                    //                   clrtxt: Color(0xffFFFFFF),
                    //                 ),
                    //               ),
                    //             ),
                    //           ),
                    //         ],
                    //       );
                    //     }
                    //   },
                    // ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.02,
                    ),
                    BlocBuilder<DocumentvarificationCubit,
                        DocumentvarificationState>(
                      builder: (context, state) {
                        if (state is DocumentvarificationLoading) {
                          return CircularProgressIndicator();
                        } else if (state is DocumentvarificationLoaded) {
                          return InkWell(
                            onTap: () {
                              context
                                  .read<DocumentvarificationCubit>()
                                  .checkimage();
                              // Navigator.push(
                              //     context,
                              //     MaterialPageRoute(
                              //         builder: (_) => const ProFileScreen10()));
                              context
                                  .read<DocumentvarificationCubit>()
                                  .documentvarifi(context);
                            },
                            child: const ProButton(
                              text: "Submit photos",
                              clr: Color(0xff24B0FF),
                              clrtext: Color(0xffFFFFFF),
                            ),
                          );
                        } else if (state is DocumentvarificationSuccessfull) {
                          return InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => ProFileScreen10(),
                                ),
                              );
                            },
                            child: ProButton(
                              text: "Submit photos",
                              clr: Color(0xff24B0FF),
                              clrtext: Color(0xffFFFFFF),
                            ),
                          );
                        } else if (state is DocumentvarificationError) {
                          return ProButton(
                            text: "Eechinical Error",
                            clr: Color(0xff24B0FF),
                            clrtext: Color(0xffFFFFFF),
                          );
                        }
                        return InkWell(
                          onTap: () {
                            context
                                .read<DocumentvarificationCubit>()
                                .checkimage();
                            // Navigator.push(
                            //     context,
                            //     MaterialPageRoute(
                            //         builder: (_) => const ProFileScreen10()));
                            context
                                .read<DocumentvarificationCubit>()
                                .documentvarifi(context);
                          },
                          child: const ProButton(
                            text: "Submit photos",
                            clr: Color(0xff24B0FF),
                            clrtext: Color(0xffFFFFFF),
                          ),
                        );
                      },
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.01,
                    ),
                    InkWell(
                      onTap: () {
                        context.read<DocumentvarificationCubit>().retakeimage();
                      },
                      child: ProButton(
                        text: "Retake photos",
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

// class ProFileScreen8 extends StatefulWidget {
//   const ProFileScreen8({super.key});

//   @override
//   State<ProFileScreen8> createState() => _ProFileScreen8State();
// }

// class _ProFileScreen8State extends State<ProFileScreen8> {
//   dynamic selectimage;
//   dynamic selectimageback;

//   void retakeimg() {
//     setState(() {
//       selectimage = null;
//       selectimageback = null;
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
//                   Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                           builder: (_) => const ProFileScreen7()));
//                 },
//               ),
//               LinearProgressIndicator(
//                 value: 0.8,
//                 minHeight: MediaQuery.sizeOf(context).height * 0.008,
//                 color: const Color(0xff24B0FF),
//                 // valueColor: Colors.deepPurple,
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(left: 10, right: 10),
//                 child: Column(
//                   children: [
//                     const SizedBox(
//                       height: 30,
//                     ),
//                     const Align(
//                       alignment: Alignment.bottomLeft,
//                       child: ProHeadings(
//                         text: "Confirm your documents",
//                       ),
//                     ),
//                     const SizedBox(
//                       height: 20,
//                     ),
//                     const Align(
//                       alignment: Alignment.topLeft,
//                       child: ProText(
//                         text:
//                             "Make sure your details are clear and unobstructed.",
//                       ),
//                     ),
//                     SizedBox(
//                       height: MediaQuery.sizeOf(context).height * 0.05,
//                     ),
//                     selectimage == null
//                         ? InkWell(
//                             onTap: () async {
//                               final ImagePicker pickers = ImagePicker();
//                               final pickimage = await pickers.pickImage(
//                                   source: ImageSource.camera);
//                               if (pickimage != null) {
//                                 File pickfile = File(pickimage.path);
//                                 setState(() {
//                                   selectimage = pickfile;
//                                 });
//                               } else {}
//                             },
//                             child: Container(
//                               height: MediaQuery.sizeOf(context).height * 0.2,
//                               width: MediaQuery.sizeOf(context).width * 0.75,
//                               decoration: BoxDecoration(
//                                 color: Color(0xff373737),
//                                 borderRadius: BorderRadius.circular(5),
//                               ),
//                               child: Center(
//                                 child: OdDocText(
//                                   text: "Front",
//                                   fontsize: 20,
//                                   fontfamily: "Poppins",
//                                   fontweight: FontWeight.w500,
//                                   clrtxt: Color(0xffFFFFFF),
//                                 ),
//                               ),
//                             ),
//                           )
//                         : Container(
//                             height: MediaQuery.sizeOf(context).height * 0.2,
//                             width: MediaQuery.sizeOf(context).width * 0.75,
//                             decoration: BoxDecoration(
//                               color: Color(0xff373737),
//                               borderRadius: BorderRadius.circular(5),
//                               image: DecorationImage(
//                                   image: FileImage(selectimage),
//                                   fit: BoxFit.fill),
//                             ),
//                           ),
//                     SizedBox(
//                       height: MediaQuery.sizeOf(context).height * 0.02,
//                     ),
//                     selectimageback == null
//                         ? InkWell(
//                             onTap: () async {
//                               final ImagePicker picker = ImagePicker();
//                               final pickimages = await picker.pickImage(
//                                   source: ImageSource.camera);

//                               if (pickimages != null) {
//                                 File pickfile2 = File(pickimages.path);
//                                 setState(() {
//                                   print("Image paath: $pickfile2");
//                                   selectimageback = pickfile2;
//                                 });
//                               } else {}
//                             },
//                             child: Container(
//                               height: MediaQuery.sizeOf(context).height * 0.2,
//                               width: MediaQuery.sizeOf(context).width * 0.75,
//                               decoration: BoxDecoration(
//                                 color: Color(0xff373737),
//                                 borderRadius: BorderRadius.circular(5),
//                               ),
//                               child: Center(
//                                 child: OdDocText(
//                                   text: "Front",
//                                   fontsize: 20,
//                                   fontfamily: "Poppins",
//                                   fontweight: FontWeight.w500,
//                                   clrtxt: Color(0xffFFFFFF),
//                                 ),
//                               ),
//                             ),
//                           )
//                         : Container(
//                             height: MediaQuery.sizeOf(context).height * 0.2,
//                             width: MediaQuery.sizeOf(context).width * 0.75,
//                             decoration: BoxDecoration(
//                               color: Color(0xff373737),
//                               borderRadius: BorderRadius.circular(5),
//                               image: DecorationImage(
//                                   image: FileImage(selectimageback),
//                                   fit: BoxFit.fill),
//                             ),
//                           ),
//                     SizedBox(
//                       height: MediaQuery.sizeOf(context).height * 0.05,
//                     ),
//                     InkWell(
//                       onTap: () {
//                         Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                                 builder: (_) => const ProfileScreen8point1()));
//                       },
//                       child: const ProButton(
//                         text: "Submit photos",
//                         clr: Color(0xff24B0FF),
//                         clrtext: Color(0xffFFFFFF),
//                       ),
//                     ),
//                     SizedBox(
//                       height: MediaQuery.sizeOf(context).height * 0.01,
//                     ),
//                     InkWell(
//                       onTap: () {
//                         retakeimg();
//                       },
//                       // onTap: () {
//                       //   Navigator.push(
//                       //       context,
//                       //       MaterialPageRoute(
//                       //           builder: (_) => const ProfileScreen8point1()));
//                       // },
//                       child: ProButton(
//                         text: "Retake photos",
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
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class ProFileScreen8 extends StatefulWidget {
//   const ProFileScreen8({super.key});

//   @override
//   State<ProFileScreen8> createState() => _ProFileScreen8State();
// }

// class _ProFileScreen8State extends State<ProFileScreen8> {
//   dynamic selectimage;

//   dynamic selectimageback;

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => BackimageCubit(),
//       child: BlocProvider(
//         create: (context) => FrontimgCubit(),
//         child: Scaffold(
//           body: SafeArea(
//             child: SingleChildScrollView(
//               child: Column(
//                 children: [
//                   CircileBtn(
//                     onpress: () {
//                       Navigator.pop(context);
//                     },
//                   ),
//                   LinearProgressindicatorForDocValidation(currentpage: 3),
//                   // LinearProgressIndicator(
//                   //   value: 0.8,
//                   //   minHeight: MediaQuery.sizeOf(context).height * 0.008,
//                   //   color: const Color(0xff24B0FF),
//                   //   // valueColor: Colors.deepPurple,
//                   // ),
//                   Padding(
//                     padding: const EdgeInsets.only(left: 10, right: 10),
//                     child: Column(
//                       children: [
//                         const SizedBox(
//                           height: 30,
//                         ),
//                         const Align(
//                           alignment: Alignment.bottomLeft,
//                           child: ProHeadings(
//                             text: "Confirm your documents",
//                           ),
//                         ),
//                         const SizedBox(
//                           height: 20,
//                         ),
//                         const Align(
//                           alignment: Alignment.topLeft,
//                           child: ProText(
//                             text:
//                                 "Make sure your details are clear and unobstructed.",
//                           ),
//                         ),
//                         SizedBox(
//                           height: MediaQuery.sizeOf(context).height * 0.05,
//                         ),
//                         BlocBuilder<FrontimgCubit, FrontimgState>(
//                           builder: (context, state) {
//                             if (state is FrontimgLoading) {
//                               return CircularProgressIndicator();
//                             } else if (state is FrontimgLoaded) {
//                               return Container(
//                                 height: MediaQuery.sizeOf(context).height * 0.2,
//                                 width: MediaQuery.sizeOf(context).width * 0.75,
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(5),
//                                   image: DecorationImage(
//                                     image: FileImage(state.selectimage),
//                                     fit: BoxFit.fill,
//                                   ),
//                                 ),
//                               );
//                             } else if (state is Frontimgerror) {
//                               return Text("error ");
//                             } else {
//                               return InkWell(
//                                 onTap: () {
//                                   context.read<FrontimgCubit>().getfrontimg();
//                                 },
//                                 child: Container(
//                                   height:
//                                       MediaQuery.sizeOf(context).height * 0.2,
//                                   width:
//                                       MediaQuery.sizeOf(context).width * 0.75,
//                                   decoration: BoxDecoration(
//                                     color: Color(0xff373737),
//                                     borderRadius: BorderRadius.circular(5),
//                                   ),
//                                   child: Center(
//                                     child: OdDocText(
//                                       text: "Front",
//                                       fontsize: 20,
//                                       fontfamily: "Poppins",
//                                       fontweight: FontWeight.w500,
//                                       clrtxt: Color(0xffFFFFFF),
//                                     ),
//                                   ),
//                                 ),
//                               );
//                             }
//                             // return Container();
//                           },
//                         ),
//                         SizedBox(
//                           height: MediaQuery.sizeOf(context).height * 0.02,
//                         ),
//                         BlocBuilder<BackimageCubit, BackimageState>(
//                           builder: (context, state) {
//                             if (state is BackimageLoading) {
//                               return CircularProgressIndicator();
//                             } else if (state is BackimageLoaded) {
//                               return Container(
//                                 height: MediaQuery.sizeOf(context).height * 0.2,
//                                 width: MediaQuery.sizeOf(context).width * 0.75,
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(5),
//                                   image: DecorationImage(
//                                     image: FileImage(state.selectimagesecond),
//                                     fit: BoxFit.fill,
//                                   ),
//                                 ),
//                               );
//                             } else if (state is Backimageerror) {
//                               return Text("error ");
//                             } else {
//                               return InkWell(
//                                 onTap: () {
//                                   context.read<BackimageCubit>().getbackimg();
//                                 },
//                                 child: Container(
//                                   height:
//                                       MediaQuery.sizeOf(context).height * 0.2,
//                                   width:
//                                       MediaQuery.sizeOf(context).width * 0.75,
//                                   decoration: BoxDecoration(
//                                     color: Color(0xff373737),
//                                     borderRadius: BorderRadius.circular(5),
//                                   ),
//                                   child: Center(
//                                     child: OdDocText(
//                                       text: "back",
//                                       fontsize: 20,
//                                       fontfamily: "Poppins",
//                                       fontweight: FontWeight.w500,
//                                       clrtxt: Color(0xffFFFFFF),
//                                     ),
//                                   ),
//                                 ),
//                               );
//                             }
//                           },
//                         ),
//                         SizedBox(
//                           height: MediaQuery.sizeOf(context).height * 0.02,
//                         ),
//                         InkWell(
//                           onTap: () {
//                             Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                     builder: (_) => const ProFileScreen10()));
//                           },
//                           child: const ProButton(
//                             text: "Submit photos",
//                             clr: Color(0xff24B0FF),
//                             clrtext: Color(0xffFFFFFF),
//                           ),
//                         ),
//                         SizedBox(
//                           height: MediaQuery.sizeOf(context).height * 0.01,
//                         ),
//                         BlocBuilder<BackimageCubit, BackimageState>(
//                           builder: (context, state) {
//                             return BlocBuilder<FrontimgCubit, FrontimgState>(
//                               builder: (context, state) {
//                                 return InkWell(
//                                   onTap: () {
//                                     context.read<FrontimgCubit>().clearImage();
//                                     context.read<BackimageCubit>().clearImage();
//                                   },
//                                   // onTap: () {
//                                   //   Navigator.push(
//                                   //       context,
//                                   //       MaterialPageRoute(
//                                   //           builder: (_) => const ProfileScreen8point1()));
//                                   // },
//                                   child: ProButton(
//                                     text: "Retake photos",
//                                     clr: const Color(0xffFFFFFF),
//                                     clrtext: const Color(0xff24B0FF),
//                                     border: Border.all(
//                                       width: 1,
//                                       color: Colors.black,
//                                     ),
//                                   ),
//                                 );
//                               },
//                             );
//                           },
//                         ),
//                         SizedBox(
//                           height: MediaQuery.sizeOf(context).height * 0.01,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
