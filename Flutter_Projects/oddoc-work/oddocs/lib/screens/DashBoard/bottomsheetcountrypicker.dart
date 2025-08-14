// ignore_for_file: avoid_print

import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';

void customBottomSheetsCountryPicker(BuildContext context) {
  showModalBottomSheet(
      context: context,
      builder: (BuildContext mcontext) {
        return Container(
          height: MediaQuery.sizeOf(context).height * 0.5,
          width: double.infinity,
          decoration: const BoxDecoration(
            color: Color(0xffFFFFFF),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.0),
              topRight: Radius.circular(16.0),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                      color: const Color(0xffEBF7FF),
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(width: 1, color: Colors.black)),
                  child: TextFormField(
                    onTap: () {
                      showCountryPicker(
                          context: context,
                          countryListTheme: const CountryListThemeData(
                              flagSize: 50,
                              textStyle: TextStyle(color: Colors.black),
                              inputDecoration: InputDecoration(
                                hintText: "search",
                                labelText: "search the country",
                              ),
                              searchTextStyle: TextStyle(color: Colors.black)),
                          onSelect: (Country value) {
                            // String countryname = value.name.toString();
                            print(value.countryCode.toString());
                            print(value.phoneCode.toString());
                            // countryc.text = countryname;
                          });
                    },
                    readOnly: true,
                    style: const TextStyle(color: Colors.black),
                    // controller: countryc,
                    onChanged: (value) {
                      // value = countryc.toString();
                    },
                    decoration: const InputDecoration(
                      hintText: "Country / Region",
                      suffixIcon: Icon(Icons.arrow_drop_down),
                      // border:  OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      });
}
