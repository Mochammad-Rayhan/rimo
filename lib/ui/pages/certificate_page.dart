import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:google_fonts/google_fonts.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../../core/theme/app_colors.dart';

class CertificatePage extends StatelessWidget {
  final String userName;

  const CertificatePage({
    super.key,
    required this.userName,
  });

  Future<Uint8List> _buildCertificatePdf(PdfPageFormat format) async {
    final imageBytes = await rootBundle.load('assets/certificates/sertifikat.png');
    final bgImage = pw.MemoryImage(imageBytes.buffer.asUint8List());
    final fontBold = await PdfGoogleFonts.plusJakartaSansBold();

    final pdf = pw.Document();
    const pageFormat = PdfPageFormat(
      29.7 * PdfPageFormat.cm,
      21.0 * PdfPageFormat.cm,
    );

    pdf.addPage(
      pw.Page(
        pageFormat: pageFormat,
        margin: pw.EdgeInsets.zero,
        build: (context) {
          return pw.Stack(
            children: [
              pw.Positioned.fill(
                child: pw.Image(bgImage, fit: pw.BoxFit.cover),
              ),
              pw.Positioned(
                left: 0,
                right: 0,
                top: pageFormat.height * 0.415,
                child: pw.Center(
                  child: pw.Text(
                    userName,
                    textAlign: pw.TextAlign.center,
                    style: pw.TextStyle(
                      font: fontBold,
                      fontSize: 30,
                      color: PdfColor.fromHex('#1A237E'),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );

    return pdf.save();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textDark),
        title: Text(
          'Sertifikat Saya',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
          ),
        ),
      ),
      body: PdfPreview(
        build: _buildCertificatePdf,
        pdfFileName: 'Sertifikat_${userName.replaceAll(' ', '_')}.pdf',
        canChangeOrientation: false,
        canChangePageFormat: false,
        canDebug: false,
        allowPrinting: true,
        allowSharing: true,
      ),
    );
  }
}
