import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:http/http.dart' as http;
class ShowPdfScreen extends StatefulWidget {
  const ShowPdfScreen({super.key});

  @override
  State<ShowPdfScreen> createState() => _PrivateShowPdfScreen();
}

class _PrivateShowPdfScreen extends State<ShowPdfScreen> {
  late PDFViewController controller;
  bool isReally = false;
  bool isLoading = true;
  int? pages;
  int currentPage = 0;
  String? errorMessage;
  Uint8List? pdfBytes; // Lưu bytes của PDF

  @override
  void initState() {
    super.initState();
    loadPDFFromUrl();
  }

  Future<void> loadPDFFromUrl() async {
    try {
      setState(() {
        isLoading = true;
        errorMessage = null;
      });
      //
      final response = await http.get(
        Uri.parse(
          'https://virajdeshpande.wordpress.com/wp-content/uploads/2020/05/isaacson2011stevejobs-1.pdf-1.pdf',
        ),
      );
      if (response.statusCode == 200) {
        setState(() {
          pdfBytes = response.bodyBytes;
          isLoading = false;
        });
      } else {
        throw Exception('Lỗi tải PDF: ${response.statusCode}');
      }
    } catch (e) {
      setState(() {
        isLoading = false;
        errorMessage = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(appBar: AppBar(title: const Text('Đang tải PDF...')));
    }
    if (errorMessage != null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Lỗi')),
        body: Center(child: Text('Lỗi: $errorMessage')),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text('PDF Viewer từ URL'),
        actions: [
          if (isReally && pages != null)
            Center(child: Text('Trang $currentPage / $pages')),
          IconButton(
            onPressed: () {
              if (isReally && currentPage < (pages ?? 0)) {
                // currentPage là 1-based; để sang trang tiếp theo (0-based) dùng currentPage
                controller.setPage(currentPage);
              }
            },
            icon: Icon(Icons.navigate_next),
          ),
        ],
      ),
      body: PDFView(
        pdfData: pdfBytes,
        enableSwipe: true,
        swipeHorizontal: false,
        autoSpacing: false,
        pageFling: false,
        backgroundColor: Colors.grey,
        onRender: (pages) {
          setState(() {
            this.pages = pages;
            isReally = true;
          });
        },
        onError: (error) { // xin chào
          setState(() {
            errorMessage = error.toString();
          });
        },
        onPageError: (page, error) {
          print('$page: ${error.toString()}');
        },
        onViewCreated: (PDFViewController pdfViewController) {
          this.controller = pdfViewController;
        },
        onPageChanged: (int? page, int? total) {
          setState(() {
            currentPage = (page ?? 0) + 1;
          });
        },
      ),
        floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (isReally && currentPage > 1) {
            // currentPage là 1-based; để lùi về trang trước (0-based) dùng currentPage - 2
            controller.setPage(currentPage - 2);
          }
        },
        child: Icon(Icons.navigate_before),
      ),
    );
  }
}
