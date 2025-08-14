
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:oddoc/cubit/profileimage/profilepicture_cubit.dart';
import 'package:oddoc/custom_widgets/ProFileContant/probutton.dart';
import 'package:oddoc/custom_widgets/ProFileContant/profileheading.dart';
import 'package:oddoc/custom_widgets/ProFileContant/protext.dart';
import 'package:oddoc/custom_widgets/ProFileContant/protxtbtn.dart';
import 'package:oddoc/custom_widgets/arrowbtn.dart';
import 'package:oddoc/screens/DocVarification/docvarificationi.dart';
import 'package:oddoc/screens/Profilecreation/linerprocessindicator.dart';

class ProFileScreen9tester extends StatelessWidget {
  const ProFileScreen9tester({super.key});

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
                        child: BlocBuilder<ProfilepictureCubit,
                            ProfilepictureState>(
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
                              .read<ProfilepictureCubit>()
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
                              .read<ProfilepictureCubit>()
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
