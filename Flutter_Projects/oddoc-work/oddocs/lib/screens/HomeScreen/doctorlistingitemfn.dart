import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/Constant/constant.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';
import 'package:oddoc/models/doctorlistmodel.dart';
import 'package:oddoc/screens/HomeScreen/homescreen3.dart';

Widget doctorListAppiontment(
    {required BuildContext context,
    String? imgpath,
    String? headingtxt,
    String? detailtxt,
    String? education,
    Profiles? profile}) {
  return InkWell(
    onTap: () {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (_) => const HomeScreen3(
                  // profiles: profile,
                  )));
    },
    child: Container(
      height: MediaQuery.sizeOf(context).height * 0.28,
      width: MediaQuery.sizeOf(context).width * 0.95,
      color: const Color(0xffF2F2F2),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(
              right: 15,
              left: 15,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Constants().heightboxconstant(context, 0.1),
                Column(
                  children: [
                    Constants().heightboxconstant(context, 0.01),
                    Container(
                      height: MediaQuery.sizeOf(context).height * 0.1,
                      width: MediaQuery.sizeOf(context).height * 0.1,
                      decoration: BoxDecoration(
                        // ?color: Colors.black,
                        shape: BoxShape.circle,
                        image: DecorationImage(
                            image: NetworkImage("$imgpath"), fit: BoxFit.fill),
                      ),
                      // child: Image.network(
                      //   state.networkimg,
                      //   fit: BoxFit.fill,
                      // ),
                    ),
                  ],
                ),
                Constants().widthboxconstant(context, 0.04),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Constants().heightboxconstant(context, 0.01),
                    OdDocText(
                      text: "$headingtxt",
                      clrtxt: const Color(0xff333333),
                      fontsize: 18,
                      fontweight: FontWeight.w500,
                    ),
                    OdDocText(
                      text: "$detailtxt",
                      clrtxt: const Color(0xff676767),
                      fontsize: 10,
                      fontweight: FontWeight.w500,
                    ),
                    OdDocText(
                      text: education,
                      clrtxt: const Color(0xff676767),
                      fontsize: 10,
                      fontweight: FontWeight.w500,
                    ),
                  ],
                ),
                const Spacer(),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Constants().heightboxconstant(context, 0.01),
                    Image.asset("Assets/images/Options button.png"),
                  ],
                ),
              ],
            ),
          ),
          Constants().heightboxconstant(context, 0.01),
          Padding(
            padding: const EdgeInsets.only(left: 15, right: 15),
            child: Container(
              decoration: BoxDecoration(
                  color: const Color(0xff5ADC3A),
                  borderRadius: BorderRadius.circular(5)),
              height: MediaQuery.sizeOf(context).height * 0.05,
              width: double.infinity,
              child: const Center(
                child: Padding(
                  padding: EdgeInsets.only(left: 10),
                  child: OdDocText(
                    text:
                        "Dr. Leslie Alexander is an outstanding healthcare professional. Their expertise, empathetic... Read more",
                    clrtxt: Color(0xff4C4C4C),
                    fontsize: 10,
                    fontweight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ),
          Constants().heightboxconstant(context, 0.01),
          Padding(
            padding: const EdgeInsets.only(left: 15, right: 15),
            child: Container(
              height: MediaQuery.sizeOf(context).height * 0.04,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xffEEA10D),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("Assets/images/homeapintclnd.png"),
                  Constants().widthboxconstant(context, 0.02),
                  const OdDocText(
                    text: "Book appointment",
                    clrtxt: Color(0xffFFFFFF),
                    fontsize: 10,
                    fontweight: FontWeight.w500,
                    fontfamily: "Poppion",
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
