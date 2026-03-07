import 'dart:typed_data';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:pdf/pdf.dart';
import 'package:flutter/services.dart' show rootBundle;


class PdfService {
  static Future<void> generateAndShare({
    required String titulo,
    required Map<String, String> entradas,
    required Map<String, String> resultados,
  }) async {

    final logoBytes = await rootBundle.load('assets/logo.png');
    final logoImage = pw.MemoryImage(logoBytes.buffer.asUint8List());
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (context) => pw.Padding(
          padding: const pw.EdgeInsets.all(24),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [

              pw.Row(
                children: [
                  pw.Image(logoImage, height: 40),
                  pw.SizedBox(width: 12),
                  pw.Text(
                    'CALCULADORA DA ENGENHARIA & CIA',
                    style: pw.TextStyle(
                      fontSize: 20,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ],
              ),


              pw.SizedBox(height: 10),

              pw.Text(
                titulo,
                style: const pw.TextStyle(fontSize: 16),
              ),

              pw.Divider(),

              pw.Text(
                'Dados informados:',
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              ),

              pw.SizedBox(height: 8),

              ...entradas.entries.map(
                    (e) => pw.Text(
                  '${e.key}: ${e.value}',
                  style: const pw.TextStyle(fontSize: 12),
                ),
              ),

              pw.SizedBox(height: 20),

              pw.Text(
                'Resultados:',
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              ),

              pw.SizedBox(height: 8),

              ...resultados.entries.map(
                    (e) => pw.Text(
                  '${e.key}: ${e.value}',
                  style: const pw.TextStyle(fontSize: 12),
                ),
              ),

              pw.Spacer(),

              pw.Divider(),

              pw.Text(
                'Relatório gerado pela Calculadora da Engenharia & Cia',
                style: const pw.TextStyle(fontSize: 10),
              ),

              pw.UrlLink(
                destination: 'https://engenhariaecia.com/app',
                child: pw.Text(
                  'Baixe o app gratuitamente em www.engenhariaecia.com/app',
                  style: pw.TextStyle(
                    color: PdfColors.blue,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    Uint8List bytes = await pdf.save();

    await Printing.sharePdf(
      bytes: bytes,
      filename: 'resultado_calculos_${DateTime.now().millisecondsSinceEpoch}.pdf',
    );
  }
}