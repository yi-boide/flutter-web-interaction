import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:pdf/widgets.dart';
import 'package:printing/printing.dart';

class PrintHelper {
  // 解码Base64数据为图片字节流并打印
  static Future<bool> printBase64Image(String base64Data) async {
    // 解码Base64数据
    base64Data = base64Data.split(',')[1];
    Uint8List imageBytes = base64Decode(base64Data);
    final doc = Document();

    final image = MemoryImage(imageBytes);

    doc.addPage(Page(
        margin: const EdgeInsets.all(0),
        build: (Context context) {
          return Center(child: Image(image, fit: BoxFit.fitHeight)); // Center
        }));

    return await Printing.layoutPdf(
      onLayout: (format) async {
        return doc.save();
      },
    );
  }

  // 解码Base64数据为图片字节流并打印
  static Future<bool> printBase64ImageList(List<String> base64DataList) async {
    final doc = Document();

    // 循环base64DataList
    for (var base64Data in base64DataList) {
      // 解码Base64数据
      base64Data = base64Data.split(',')[1];
      Uint8List imageBytes = base64Decode(base64Data);

      final image = MemoryImage(imageBytes);

      doc.addPage(Page(
          margin: const EdgeInsets.all(0),
          build: (Context context) {
            return Center(child: Image(image, fit: BoxFit.fitHeight)); // Center
          }));
    }

    return await Printing.layoutPdf(
      onLayout: (format) async {
        return doc.save();
      },
    );
  }
}
