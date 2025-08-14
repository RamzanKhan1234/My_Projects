import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:theknowledge/apirepositry.dart';
// import 'package:http/http.dart' as http;

class CheckImage extends StatelessWidget {
  final String? imageone;
  final String? imagetow;
  const CheckImage({super.key, this.imageone, this.imagetow});

  @override
  Widget build(BuildContext context) {
    var mHight = MediaQuery.sizeOf(context).height * 1;
    var mWidth = MediaQuery.sizeOf(context).width * 1;

    print(imageone);
    print(imagetow);

    String? imagepath1 = "${ApiRepository().preBaseUrl}/storage/$imageone";
    String? imagepath2 = "${ApiRepository().preBaseUrl}/storage/$imagetow";
    print('object $imagepath1');
    return Scaffold(
      appBar: AppBar(
        title: Text('Cnic images'),
      ),
      body: Container(
        height: mHight,
        width: mWidth,
        child: Column(
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  height: 200,
                  width: 400,
                  child: CachedNetworkImage(
                    imageUrl: imagepath1,
                    fit: BoxFit.fill,
                    placeholder: (context, url) =>
                        const CircularProgressIndicator(),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.error),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  height: 200,
                  width: 400,
                  child: CachedNetworkImage(
                    imageUrl: imagepath2,
                    fit: BoxFit.fill,
                    placeholder: (context, url) =>
                        const CircularProgressIndicator(),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.error),
                  ),
                ),
              ),
            ),
            // Image.network(
            //     'http://192.168.16.3:8000/storage/uploads/images/wNEUId9AMiHdVUjFh23LUie4vHRpvKvVQRRFMP9P.jpg')
          ],
        ),
      ),
    );
  }
}
