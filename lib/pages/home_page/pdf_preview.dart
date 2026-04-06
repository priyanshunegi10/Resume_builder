import 'package:flutter/material.dart';
import 'package:printing/printing.dart';
import 'package:provider/provider.dart';
import 'package:resume_builder/provider/resume_provider.dart';
import 'package:resume_builder/services/pdf_services.dart';

class PdfPreviewPage extends StatelessWidget {
  const PdfPreviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ResumeProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Resume Preview",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.indigoAccent,

        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.download, color: Colors.white, size: 28),
            tooltip: "Save to Phone",
            onPressed: () async {
              final pdfBytes = await PdfService.generateResume(
                provider.resumeData,
                provider.selectedTemplate,
              );

              final fileName = provider.resumeData.fullName.isEmpty
                  ? 'My_Resume.pdf'
                  : '${provider.resumeData.fullName.replaceAll(' ', '_')}_Resume.pdf';

              await Printing.layoutPdf(
                onLayout: (format) async => pdfBytes,
                name: fileName,
              );
            },
          ),

          IconButton(
            icon: const Icon(Icons.share, color: Colors.white, size: 24),
            tooltip: "Share PDF",
            onPressed: () async {
              final pdfBytes = await PdfService.generateResume(
                provider.resumeData,
                provider.selectedTemplate,
              );

              final fileName = provider.resumeData.fullName.isEmpty
                  ? 'My_Resume.pdf'
                  : '${provider.resumeData.fullName.replaceAll(' ', '_')}_Resume.pdf';

              await Printing.sharePdf(bytes: pdfBytes, filename: fileName);
            },
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: PdfPreview(
        build: (format) => PdfService.generateResume(
          provider.resumeData,
          provider.selectedTemplate,
        ),

        useActions: false,
        canChangeOrientation: false,
        canChangePageFormat: false,

        loadingWidget: const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
