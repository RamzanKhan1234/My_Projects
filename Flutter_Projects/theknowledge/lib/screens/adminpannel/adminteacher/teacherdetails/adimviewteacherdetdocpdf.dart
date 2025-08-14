// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter_pdfview/flutter_pdfview.dart';
// import 'package:http/http.dart' as http;
// import 'package:path_provider/path_provider.dart';

// class PdfMain extends StatefulWidget {
//   const PdfMain({
//     super.key,
//   });

//   @override
//   State<PdfMain> createState() => _PdfMainState();
// }

// class _PdfMainState extends State<PdfMain> {
//   String? id;
//   String? localPath;
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     loadPdf();
//   }

//   Future<void> loadPdf() async {
//     try {
//       const url =
//           'http://192.168.16.10:8000/api/admin/view/teacherdet/pdfdoc/7';
//       final response = await http.get(Uri.parse(url));
//       final dir = await getApplicationDocumentsDirectory();
//       final file = File('${dir.path}/sample.pdf');
//       await file.writeAsBytes(response.bodyBytes);
//       setState(() {
//         localPath = file.path;
//         isLoading = false;
//       });
//     } catch (e) {
//       setState(() {
//         isLoading = false;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Failed to load PDF: $e')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('PDF Viewer'),
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : localPath != null
//               ? PDFView(
//                   filePath: localPath,
//                 )
//               : const Center(child: Text('Error loading PDF')),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:theknowledge/apirepositry.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';

class AdminViewTeacherPdfDoc extends StatelessWidget {
  final String? id;
  const AdminViewTeacherPdfDoc({super.key, this.id});

  @override
  Widget build(BuildContext context) {
    String url = '${ApiRepository().baseUrl}/admin/view/teacherdet/pdfdoc/$id';

    return BlocProvider(
      create: (context) => AuthCubit(ApiRepository())..loadPdf(url),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Teacher Document'),
        ),
        body: BlocBuilder<AuthCubit, ApiState>(
          builder: (context, state) {
            if (state.isLoadingAdminViewTeacherDetPdfDoc) {
              return const Center(child: CircularProgressIndicator());
            } else if (state.errorAdminViewTeacherDetPdfDoc != null) {
              return Center(
                  child:
                      Text('Error: ${state.errorAdminViewTeacherDetPdfDoc}'));
            } else if (state.adminViewTeacherDetPdfDoc != null) {
              return PDFView(filePath: state.adminViewTeacherDetPdfDoc);
            } else {
              return Center(
                child: InkWell(
                  onTap: () {
                    context.read<AuthCubit>().loadPdf(url);
                  },
                  child: const Text('Failed to load PDF'),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
