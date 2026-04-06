import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:resume_builder/model/resume_model.dart';

class PdfService {
  static Future<Uint8List> generateResume(
    ResumeModel data,
    String template,
  ) async {
    final fontRegular = await PdfGoogleFonts.robotoRegular();
    final fontBold = await PdfGoogleFonts.robotoBold();

    final pdf = pw.Document(
      theme: pw.ThemeData.withFont(base: fontRegular, bold: fontBold),
    );

    if (template == 'Classic Pro') {
      pdf.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.all(0),
          build: (pw.Context context) => _buildClassicProLayout(data),
        ),
      );
    } else {
      pdf.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.all(32),
          build: (pw.Context context) => _buildModernLayout(data),
        ),
      );
    }

    return pdf.save();
  }

  static List<pw.Widget> _buildModernLayout(ResumeModel data) {
    final primaryColor = PdfColor.fromHex('#4F46E5');
    final textColor = PdfColor.fromHex('#1E293B');

    return [
      pw.Container(
        padding: const pw.EdgeInsets.only(bottom: 20),

        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              data.fullName.isEmpty ? "YOUR NAME" : data.fullName.toUpperCase(),
              style: pw.TextStyle(
                fontSize: 28,
                fontWeight: pw.FontWeight.bold,
                color: primaryColor,
              ),
            ),
            if (data.jobRoll.isNotEmpty)
              pw.Text(
                data.jobRoll,
                style: pw.TextStyle(fontSize: 16, color: textColor),
              ),
            pw.SizedBox(height: 10),
            pw.Text(
              "${data.email}  |  ${data.phone}  |  ${data.location}",
              style: const pw.TextStyle(fontSize: 11),
            ),
          ],
        ),
      ),
      pw.SizedBox(height: 20),

      if (data.profSummary.isNotEmpty) ...[
        _buildSectionTitle('Professional Summary', primaryColor),
        pw.Text(data.profSummary, style: const pw.TextStyle(fontSize: 11)),
        pw.SizedBox(height: 20),
      ],

      if (data.experienceList.isNotEmpty) ...[
        _buildSectionTitle('Experience', primaryColor),
        ...data.experienceList.map(
          (exp) => pw.Container(
            margin: const pw.EdgeInsets.only(bottom: 12),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  exp.jobTitle,
                  style: pw.TextStyle(
                    fontSize: 14,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.Text(
                  "${exp.company} | ${exp.duration}",
                  style: pw.TextStyle(
                    fontSize: 12,
                    fontStyle: pw.FontStyle.italic,
                  ),
                ),
                pw.SizedBox(height: 4),
                pw.Text(
                  exp.description,
                  style: const pw.TextStyle(fontSize: 11),
                ),
              ],
            ),
          ),
        ),
        pw.SizedBox(height: 20),
      ],

      if (data.skills.isNotEmpty) ...[
        _buildSectionTitle('Skills', primaryColor),
        pw.Wrap(
          spacing: 10,
          runSpacing: 5,
          children: data.skills.map((skill) {
            return pw.Bullet(
              text: skill,
              style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
              bulletMargin: const pw.EdgeInsets.only(right: 4, top: 3),
            );
          }).toList(),
        ),
      ],
    ];
  }

  static List<pw.Widget> _buildClassicProLayout(ResumeModel data) {
    final primaryColor = PdfColor.fromHex('#0D9488');

    return [
      pw.Container(
        width: double.infinity,
        color: primaryColor,
        padding: const pw.EdgeInsets.all(32),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.center,
          children: [
            pw.Text(
              data.fullName.isEmpty ? "YOUR NAME" : data.fullName.toUpperCase(),
              style: pw.TextStyle(
                fontSize: 28,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.white,
              ),
            ),
            if (data.jobRoll.isNotEmpty)
              pw.Text(
                data.jobRoll.toUpperCase(),
                style: pw.TextStyle(
                  fontSize: 14,
                  color: PdfColors.white,
                  letterSpacing: 2,
                ),
              ),
          ],
        ),
      ),

      pw.Padding(
        padding: const pw.EdgeInsets.all(32),
        child: pw.Partitions(
          children: [
            pw.Partition(
              width: 150,
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle('Contact', primaryColor),
                  pw.Text(data.phone, style: const pw.TextStyle(fontSize: 11)),
                  pw.Text(data.email, style: const pw.TextStyle(fontSize: 11)),
                  pw.Text(
                    data.location,
                    style: const pw.TextStyle(fontSize: 11),
                  ),
                  pw.SizedBox(height: 20),

                  if (data.skills.isNotEmpty) ...[
                    _buildSectionTitle('Skills', primaryColor),
                    ...data.skills.map(
                      (skill) => pw.Bullet(
                        text: skill,
                        style: const pw.TextStyle(fontSize: 11),
                        bulletMargin: const pw.EdgeInsets.only(
                          right: 5,
                          top: 4,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            pw.Partition(
              child: pw.Container(
                padding: const pw.EdgeInsets.only(left: 20),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    if (data.profSummary.isNotEmpty) ...[
                      _buildSectionTitle('Profile', primaryColor),
                      pw.Text(
                        data.profSummary,
                        style: const pw.TextStyle(fontSize: 11),
                      ),
                      pw.SizedBox(height: 20),
                    ],

                    if (data.experienceList.isNotEmpty) ...[
                      _buildSectionTitle('Experience', primaryColor),
                      ...data.experienceList.map(
                        (exp) => pw.Container(
                          margin: const pw.EdgeInsets.only(bottom: 12),
                          child: pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text(
                                exp.jobTitle,
                                style: pw.TextStyle(
                                  fontSize: 12,
                                  fontWeight: pw.FontWeight.bold,
                                ),
                              ),
                              pw.Text(
                                exp.company,
                                style: pw.TextStyle(
                                  fontSize: 11,
                                  fontStyle: pw.FontStyle.italic,
                                  color: primaryColor,
                                ),
                              ),
                              pw.Text(
                                exp.duration,
                                style: const pw.TextStyle(
                                  fontSize: 10,
                                  color: PdfColors.grey700,
                                ),
                              ),
                              pw.SizedBox(height: 4),
                              pw.Text(
                                exp.description,
                                style: const pw.TextStyle(fontSize: 11),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ];
  }

  static pw.Widget _buildSectionTitle(String title, PdfColor color) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 8),
      padding: const pw.EdgeInsets.only(bottom: 4),
      child: pw.Text(
        title.toUpperCase(),
        style: pw.TextStyle(
          fontSize: 14,
          fontWeight: pw.FontWeight.bold,
          color: color,
          letterSpacing: 1.5,
        ),
      ),
    );
  }
}
