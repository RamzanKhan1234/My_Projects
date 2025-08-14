import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:oddoc/cubit/suponsered/suposered_cubit.dart';
import 'package:oddoc/cubit/suponsered/suposered_state.dart';
import 'package:oddoc/custom_widgets/Constant/constant.dart';
import 'package:oddoc/custom_widgets/ProFileContant/probutton.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';
import 'package:oddoc/screens/Profilecreation/profilecreationi.dart';

class ProflieScreen1Point3 extends StatefulWidget {
  const ProflieScreen1Point3({super.key});

  @override
  State<ProflieScreen1Point3> createState() => _ProflieScreen1Point3State();
}

class _ProflieScreen1Point3State extends State<ProflieScreen1Point3> {
  // @override
  // void initState() {
  //
  //   // context.read<SuposeredCubit>().checknameimage();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // CircileBtn(
              //   onpress: () {
              //     Navigator.pop(context);
              //   },
              // ),
              Constants().heightboxconstant(context, 0.08),
              LinearProgressIndicator(
                value: 1,
                minHeight: MediaQuery.sizeOf(context).height * 0.008,
                color: const Color(0xff24B0FF),
                // valueColor: Colors.deepPurple,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10, right: 10),
                child: Column(
                  children: [
                    // SizedBox(
                    //   height: MediaQuery.sizeOf(context).height * 0.05,
                    // ),
                    // Image.asset("Assets/images/Tick Icon.png"),
                    // SizedBox(
                    //   height: MediaQuery.sizeOf(context).height * 0.05,
                    // ),
                    const OdDocText(
                      text: "Congratulations!",
                      fontweight: FontWeight.w400,
                      fontsize: 34,
                      clrtxt: Color(0xff2B2B2B),
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.01,
                    ),
                    const OdDocText(
                      text: "You are successfully introduced by ",
                      fontweight: FontWeight.w400,
                      fontsize: 14,
                      clrtxt: Color(0xff2B2B2B),
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.05,
                    ),
                    Container(
                      height: MediaQuery.sizeOf(context).height * 0.4,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        // color: const Color(0xffEBF7FF),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: BlocBuilder<SuposeredCubit, SuposeredState>(
                        builder: (context, state) {
                          if (state is SuponseredUserName) {
                            String? suponserdname = state.fullname.toString();
                            // print("store here: $suponserdname");
                            return Column(
                              children: [
                                Container(
                                  height:
                                      MediaQuery.sizeOf(context).height * 0.25,
                                  width:
                                      MediaQuery.sizeOf(context).height * 0.25,
                                  decoration: BoxDecoration(
                                      // ?color: Colors.black,
                                      shape: BoxShape.circle,
                                      image: DecorationImage(
                                          image: NetworkImage(state.networkimg),
                                          fit: BoxFit.fill)),
                                  // child: Image.network(
                                  //   state.networkimg,
                                  //   fit: BoxFit.fill,
                                  // ),
                                ),
                                Constants().heightboxconstant(context, 0.03),
                                OdDocText(
                                  text: suponserdname.toString(),
                                  fontweight: FontWeight.w400,
                                  fontsize: 36,
                                  clrtxt: const Color(0xff2B2B2B),
                                ),
                              ],
                            );
                          } else {
                            return const Text(
                              "Not Found",
                              style:
                                  TextStyle(color: Colors.black, fontSize: 24),
                            );
                          }
                        },
                      ),
                    ),
                    // const OdDocText(
                    //   text: "Adnan Dogar",
                    //   fontweight: FontWeight.w400,
                    //   fontsize: 36,
                    //   clrtxt: Color(0xff2B2B2B),
                    // ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.265,
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ProfileScreen2(),
                          ),
                        );
                      },
                      child: const ProButton(
                        text: "Start Profile Creation",
                        clr: Color(0xff24B0FF),
                        clrtext: Color(0xffFFFFFF),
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
