import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/Constant/constant.dart';
import 'package:oddoc/custom_widgets/chatcontant/chatlistitems.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';
import 'package:oddoc/screens/Chats/appsetting.dart';

class ChatThreadsPage extends StatelessWidget {
  const ChatThreadsPage({super.key});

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
              // InkWell(
              //   // onTap: () {
              //   //   Navigator.pop(context);
              //   // },
              //   child: Container(
              //     width: MediaQuery.sizeOf(context).width * 0.08,
              //     decoration: BoxDecoration(
              //         shape: BoxShape.circle,
              //         border: Border.all(
              //           width: 1,
              //           color: const Color(0xffFFFFFF),
              //         )),
              //     child: const CircleAvatar(
              //       backgroundColor: Colors.transparent,
              //       child: Icon(
              //         Icons.arrow_back,
              //         color: Colors.white,
              //       ),
              //     ),
              //   ),
              // ),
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
              // Spacer(),
              SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.72,
              ),
              // Container(
              //   width: MediaQuery.sizeOf(context).width * 0.08,
              //   decoration: BoxDecoration(
              //       shape: BoxShape.circle,
              //       border: Border.all(
              //         width: 1,
              //         color: Color(0xffFFFFFF),
              //       )),
              //   child: CircleAvatar(
              //     backgroundColor: Colors.transparent,
              //     child: Icon(
              //       Icons.close,
              //       color: Colors.white,
              //     ),
              //   ),
              // ),
              Image.asset("Assets/images/Bell.png"),
              SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.05,
              ),
            ],
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 15, right: 15),
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Constants().heightboxconstant(context, 0.02),
            const OdDocText(
              text: "Messages",
              clrtxt: Color(0xff403C3C),
              fontsize: 20,
              fontweight: FontWeight.w500,
            ),
            Constants().heightboxconstant(context, 0.015),
            Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: const Color(0xffEBF7FF),
                  border: Border.all(width: 1, color: const Color(0xffE6E6E6))),
              child: TextFormField(
                decoration: InputDecoration(
                  hintText: "Search messages",
                  border: InputBorder.none,
                  prefixIcon: Image.asset("Assets/images/search.png"),
                ),
              ),
            ),
            // Container(
            //   child: Row(
            //     children: [
            //       Container(
            //         width: MediaQuery.sizeOf(context).width * 0.15,
            //         height: MediaQuery.sizeOf(context).height * 0.15,
            //         decoration: BoxDecoration(
            //           image: DecorationImage(
            //             image: AssetImage("Assets/images/chats/chatsi.png"),
            //           ),
            //         ),
            //       ),
            //       Constants().widthboxconstant(context, 0.01),
            //       Column(
            //         crossAxisAlignment: CrossAxisAlignment.start,
            //         children: [
            //           OdDocText(
            //             text: "Wade Warren",
            //             clrtxt: Color(0xff403C3C),
            //             fontsize: 16,
            //             fontweight: FontWeight.w500,
            //           ),
            //           OdDocText(
            //             text: "Adnan? Are you at Hospital?",
            //             clrtxt: Color(0xff24B0FF),
            //             fontsize: 12,
            //             fontweight: FontWeight.w400,
            //           ),
            //         ],
            //       ),
            //       Spacer(),
            //       Column(
            //         crossAxisAlignment: CrossAxisAlignment.end,
            //         children: [
            //           OdDocText(
            //             text: "Today",
            //             clrtxt: Color(0xff24B0FF),
            //             fontsize: 12,
            //             fontweight: FontWeight.w400,
            //           ),
            //           Container(
            //             height: MediaQuery.sizeOf(context).height * 0.04,
            //             width: MediaQuery.sizeOf(context).width * 0.04,
            //             decoration: BoxDecoration(
            //               color: Color(0xff24B0FF),
            //               shape: BoxShape.circle,
            //             ),
            //             child: Center(
            //               child: OdDocText(
            //                 text: "1",
            //                 clrtxt: Color(0xffFFFFFF),
            //                 fontsize: 8,
            //                 fontweight: FontWeight.w500,
            //               ),
            //             ),
            //           ),
            //         ],
            //       )
            //     ],
            //   ),
            // ),
            InkWell(
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const AppSettings()));
              },
              child: Container(
                child: buildChatListItem(
                  context: context,
                  hedading: "Wade Warren",
                  detals: "Adnan? Are you at Hospital?",
                  detailsclr: const Color(0xff24B0FF),
                  datetext: "Today",
                  datecolor: const Color(0xff24B0FF),
                  containerclr: const Color(0xff24B0FF),
                ),
              ),
            ),
            Container(
              height: 1,
              color: const Color(0xffE7E7E7),
            ),
            Container(
              child: buildChatListItem(
                context: context,
                hedading: "Jenny Wilson",
                detals: "How are you?",
                detailsclr: const Color(0xff808080),
                datetext: "Today",
                datecolor: const Color(0xff808080),
              ),
            ),
            Container(
              height: 1,
              color: const Color(0xffE7E7E7),
            ),
            Container(
              child: buildChatListItem(
                context: context,
                hedading: "Jacob Jones",
                detals: "How are you?",
                detailsclr: const Color(0xff808080),
                datetext: "Today",
                datecolor: const Color(0xff808080),
              ),
            ),
            Container(
              height: 1,
              color: const Color(0xffE7E7E7),
            ),
            Container(
              child: buildChatListItem(
                context: context,
                hedading: "Robert Fox",
                detals: "How are you?",
                detailsclr: const Color(0xff808080),
                datetext: "04/04/23",
                datecolor: const Color(0xff808080),
              ),
            ),
            Container(
              height: 1,
              color: const Color(0xffE7E7E7),
            ),
            Container(
              child: buildChatListItem(
                context: context,
                hedading: "Albert Flores",
                detals: "How are you?",
                detailsclr: const Color(0xff808080),
                datetext: "05/04/23",
                datecolor: const Color(0xff808080),
              ),
            ),
            Container(
              height: 1,
              color: const Color(0xffE7E7E7),
            ),
            Container(
              child: buildChatListItem(
                context: context,
                hedading: "Eleanor Pena",
                detals: "How are you?",
                detailsclr: const Color(0xff808080),
                datetext: "07/04/23",
                datecolor: const Color(0xff808080),
              ),
            )
          ],
        ),
      ),
    );
  }
}
