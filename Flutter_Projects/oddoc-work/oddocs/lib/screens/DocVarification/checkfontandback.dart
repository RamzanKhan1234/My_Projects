import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:oddoc/cubit/documentvarification/documentvarification_cubit.dart';
import 'package:oddoc/custom_widgets/ProFileContant/probutton.dart';
import 'package:oddoc/custom_widgets/ProFileContant/profileheading.dart';
import 'package:oddoc/custom_widgets/ProFileContant/protext.dart';
import 'package:oddoc/custom_widgets/arrowbtn.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';
import 'package:oddoc/screens/DocVarification/linearprogressindcatordocvalidation.dart';

class Checkfrontback extends StatelessWidget {
  const Checkfrontback({super.key});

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
                              Container(
                                height: MediaQuery.sizeOf(context).height * 0.2,
                                width: MediaQuery.sizeOf(context).width * 0.75,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  image: DecorationImage(
                                    image: FileImage(state.selectimage),
                                    fit: BoxFit.fill,
                                  ),
                                ),
                              ),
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
                                    color: const Color(0xff373737),
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: const Center(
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
                                color: const Color(0xff373737),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: const Center(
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
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.02,
                    ),
                    // BlocBuilder<DocumentvarificationCubit,
                    //     DocumentvarificationState>(
                    //   builder: (context, state) {
                    //     if (state is BackimageLoading) {
                    //       return CircularProgressIndicator();
                    //     } else if (state is BackimageLoaded) {
                    //       return Column(
                    //         children: [
                    //           Container(
                    //             height: MediaQuery.sizeOf(context).height * 0.2,
                    //             width: MediaQuery.sizeOf(context).width * 0.75,
                    //             decoration: BoxDecoration(
                    //               borderRadius: BorderRadius.circular(5),
                    //               image: DecorationImage(
                    //                 image: FileImage(state.forntimg),
                    //                 fit: BoxFit.fill,
                    //               ),
                    //             ),
                    //           ),
                    //           SizedBox(
                    //             height:
                    //                 MediaQuery.sizeOf(context).height * 0.02,
                    //           ),
                    //           Container(
                    //             height: MediaQuery.sizeOf(context).height * 0.2,
                    //             width: MediaQuery.sizeOf(context).width * 0.75,
                    //             decoration: BoxDecoration(
                    //               borderRadius: BorderRadius.circular(5),
                    //               image: DecorationImage(
                    //                 image: FileImage(state.selectimagesecond),
                    //                 fit: BoxFit.fill,
                    //               ),
                    //             ),
                    //           ),
                    //         ],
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
                    //                   .getfrontimg();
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
                    //                   text: "forntimage",
                    //                   fontsize: 20,
                    //                   fontfamily: "Poppins",
                    //                   fontweight: FontWeight.w500,
                    //                   clrtxt: Color(0xffFFFFFF),
                    //                 ),
                    //               ),
                    //             ),
                    //           ),
                    //           SizedBox(
                    //             height: 10,
                    //           ),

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
                    //                   text: "backimage",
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
                    InkWell(
                      onTap: () {
                        context.read<DocumentvarificationCubit>().checkimage();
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
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.01,
                    ),
                    ProButton(
                      text: "Retake photos",
                      clr: const Color(0xffFFFFFF),
                      clrtext: const Color(0xff24B0FF),
                      border: Border.all(
                        width: 1,
                        color: Colors.black,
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
