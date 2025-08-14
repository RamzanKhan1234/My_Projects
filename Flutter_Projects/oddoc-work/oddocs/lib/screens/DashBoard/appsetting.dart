import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/Constant/constant.dart';
import 'package:oddoc/custom_widgets/appsettingscontant/settingsitem.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';
// import 'package:oddoc/screens/DashBoard/bottomsheetLanguage.dart';
import 'package:oddoc/screens/DashBoard/bottomsheetcountrypicker.dart';

class AppSettingMain extends StatefulWidget {
  const AppSettingMain({
    super.key,
  });

  @override
  State<AppSettingMain> createState() => _AppSettingMainState();
}

class _AppSettingMainState extends State<AppSettingMain> {
  bool isswitch = false;
  bool isswitches = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Constants().widthboxconstant(context, 0.01),
          // Container(
          //   height: MediaQuery.sizeOf(context).height * 0.08,
          //   width: MediaQuery.sizeOf(context).width * 0.08,
          //   decoration: BoxDecoration(
          //     shape: BoxShape.circle,
          //     border: Border.all(
          //       width: 1,
          //       color: Colors.white,
          //     ),
          //   ),
          //   child: const Center(
          //     child: Icon(
          //       Icons.arrow_back,
          //       color: Colors.white,
          //       size: 25,
          //     ),
          //   ),
          // ),
          const Spacer(),
          const OdDocText(
            text: "About us",
            fontweight: FontWeight.w500,
            fontsize: 16,
            clrtxt: Color(0xffFFFFFF),
          ),
          const Spacer(),
          Container(),
          Constants().widthboxconstant(context, 0.01)
        ],
        centerTitle: true,
        backgroundColor: const Color(0xff1E76F9),
      ),
      body: Column(
        children: [
          Constants().heightboxconstant(context, 0.02),
          // Container(
          //   height: MediaQuery.sizeOf(context).height * 0.07,
          //   width: double.infinity,
          //   // width: MediaQuery.sizeOf(context).width * 0.03,
          //   // color: Color(0xffEBF7FF),
          //   color: Colors.amber,
          //   child: Row(
          //     children: [
          //       Constants().widthboxconstant(context, 0.02),
          //       Image.asset("Assets/images/appsettingsmain/appsettingsi.png"),
          //       Constants().widthboxconstant(context, 0.03),
          //       const Column(
          //         mainAxisAlignment: MainAxisAlignment.center,
          //         crossAxisAlignment: CrossAxisAlignment.start,
          //         children: [
          //           OdDocText(
          //             // textAlign: TextAlign.left,
          //             text: "Language",
          //             fontweight: FontWeight.w400,
          //             fontsize: 14,
          //             clrtxt: Color(0xff333333),
          //           ),
          //           OdDocText(
          //             // textAlign: TextAlign.left,
          //             text: "Choose language",
          //             fontweight: FontWeight.w400,
          //             fontsize: 14,
          //             clrtxt: Color(0xff333333),
          //           ),
          //         ],
          //       ),
          //       const Spacer(),
          //       Image.asset(
          //         "Assets/images/appsettingsmain/appsettingsii.png",
          //       ),
          //       Constants().widthboxconstant(context, 0.02),
          //     ],
          //   ),
          // ),
          Constants().heightboxconstant(context, 0.02),
          InkWell(
            onTap: () {
              // customBottomSheetsLanguage(context);
            },
            child: appSettingList(
              context: context,
              imagepath: "Assets/images/appsettingsmain/appsettingsi.png",
              headingtext: "Language",
              detailtext: "Choose language",
              widget: Image.asset(
                  "Assets/images/appsettingsmain/appsettingsii.png"),
            ),
          ),
          Constants().heightboxconstant(context, 0.02),
          InkWell(
            onTap: () {
              customBottomSheetsCountryPicker(context);
            },
            child: appSettingList(
              context: context,
              imagepath: "Assets/images/appsettingsmain/appsettingiii.png",
              headingtext: "Location",
              detailtext: "Choose your location",
              widget: Image.asset(
                  "Assets/images/appsettingsmain/appsettingsii.png"),
            ),
          ),
          Constants().heightboxconstant(context, 0.02),
          appSettingList(
            context: context,
            imagepath: "Assets/images/appsettingsmain/appsettingiv.png",
            headingtext: "Notifications",
            detailtext: "Turn notifications on or off",
            widget: Switch(
                value: isswitch,
                activeColor: Colors.white,
                activeTrackColor: Colors.blue,
                inactiveThumbColor: Colors.blue,
                // inactiveTrackColor: Colors.blue,
                onChanged: (bool isswith) {
                  setState(() {
                    isswitch = isswith;
                  });
                }),
          ),
          Constants().heightboxconstant(
            context,
            0.02,
          ),
          appSettingList(
            context: context,
            imagepath: "Assets/images/appsettingsmain/appsettingsound.png",
            headingtext: "Sound",
            detailtext: "Mute or unmute sound",
            widget: Switch(
                value: isswitches,
                activeColor: Colors.white,
                activeTrackColor: Colors.blue,
                inactiveThumbColor: Colors.blue,
                // inactiveTrackColor: Colors.blue,
                onChanged: (bool isswiths) {
                  setState(() {
                    isswitches = isswiths;
                  });
                }),
          ),
          Constants().heightboxconstant(context, 0.03),
          Container(
            height: 1,
            color: const Color(0xffE4E4E4),
          ),
          Constants().heightboxconstant(context, 0.03),
          appSettingList(
            context: context,
            imagepath: "Assets/images/appsettingsmain/appsettingv.png",
            headingtext: "Clear Cash",
            widget:
                Image.asset("Assets/images/appsettingsmain/appsettingviii.png"),
          ),
          Constants().heightboxconstant(context, 0.02),
          appSettingList(
            context: context,
            imagepath: "Assets/images/appsettingsmain/appsettingvi.png",
            headingtext: "Rating & Feeback",
            widget:
                Image.asset("Assets/images/appsettingsmain/appsettingviii.png"),
          ),
          Constants().heightboxconstant(context, 0.02),
          appSettingList(
            context: context,
            imagepath: "Assets/images/appsettingsmain/appsettingvii.png",
            headingtext: "About",
            widget:
                Image.asset("Assets/images/appsettingsmain/appsettingviii.png"),
          ),
        ],
      ),
    );
  }
}
