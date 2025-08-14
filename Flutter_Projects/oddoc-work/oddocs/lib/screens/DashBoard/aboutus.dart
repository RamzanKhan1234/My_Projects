import "package:flutter/material.dart";
import "package:oddoc/custom_widgets/Constant/constant.dart";
import "package:oddoc/custom_widgets/oddoc_text_poppins.dart";

class AboutUs extends StatelessWidget {
  const AboutUs({super.key});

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
      body: SizedBox(
        height: MediaQuery.sizeOf(context).height,
        width: MediaQuery.sizeOf(context).width,
        child: Padding(
          padding: const EdgeInsets.only(
            left: 15,
            right: 15,
            top: 15,
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  height: MediaQuery.sizeOf(context).height * 0.4,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Color(0xff24B0FF),
                    image: DecorationImage(
                        image: AssetImage(
                          "Assets/images/onboardupdated/onboardII.png",
                        ),
                        fit: BoxFit.fill),
                  ),
                ),
                Constants().heightboxconstant(context, 0.01),
                const OdDocText(
                  text:
                      "At OdDoc, our mission is to empower individuals to take control of their health and well-being by providing seamless access to quality healthcare services. We believe in fostering a proactive approach to healthcare, and our platform is designed to facilitate convenient and efficient appointment booking with trusted medical professionals.\n\nBeyond the core aspect of healthcare, we aim to reward our users for their commitment to their health journey. Through our innovative rewards program, users can earn points for booking appointments, participating in health-related activities, and engaging with our community.\n\nThese points can be redeemed for various benefits, encouraging a holistic and continuous investment in personal well-being. At [Your App Name], we strive to create a supportive and user-centric environment, where health is not just a destination but a rewarding journey. Join us on this mission to prioritize your health, earn rewards, and build a healthier, happier community together.\n\n ",
                  fontweight: FontWeight.w400,
                  fontsize: 12,
                  fontfamily: 'oppion',
                  clrtxt: Color(0xFF494949),
                  textAlign: TextAlign.left,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
