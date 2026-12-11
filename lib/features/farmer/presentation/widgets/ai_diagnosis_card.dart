import 'package:flutter/material.dart';
import '../../../../l10n/app_localizations.dart';

class AiDiagnosisCard extends StatelessWidget {
  final Map<String, dynamic> result;
  final VoidCallback onUpdateSymptoms;
  final VoidCallback onNewAnimal;

  const AiDiagnosisCard({
    super.key,
    required this.result,
    required this.onUpdateSymptoms,
    required this.onNewAnimal,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final diseaseName = (result['diseaseName'] ?? 'Unknown').toString();
    final severity = (result['severity'] ?? 'Medium').toString();
    final rawConfidence = result['confidence'];
    final confidenceNum = rawConfidence is num ? rawConfidence : 0;
    final confidenceStr = confidenceNum.toStringAsFixed(1);
    final confidenceDouble = (confidenceNum.toDouble() / 100).clamp(0.0, 1.0);

    final symptoms = (result['symptoms'] as List<dynamic>?) ?? const [];
    final keyDiagnosis = (result['keyDiagnosis'] as List<dynamic>?) ?? const [];
    final precautions = (result['precautions'] as List<dynamic>?) ?? const [];
    final recommendations = (result['recommendations'] as List<dynamic>?) ?? const [];

    return Container(
      margin: const EdgeInsets.only(top: 16, bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.monitor_heart, color: Color(0xFF2563EB), size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  diseaseName,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: severity.toLowerCase() == 'high'
                      ? Colors.red.withValues(alpha: 0.12)
                      : Colors.grey.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  severity,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: severity.toLowerCase() == 'high' ? Colors.red.shade700 : Colors.black87,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Text('Confidence Score', style: TextStyle(fontWeight: FontWeight.w600, color: Colors.black87)),
              const Spacer(),
              Text('$confidenceStr%', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              minHeight: 8,
              value: confidenceDouble,
              backgroundColor: Colors.grey.withValues(alpha: 0.2),
              color: const Color(0xFF2563EB),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            (result['category'] ?? 'AI Screening').toString(),
            style: const TextStyle(fontSize: 12, color: Colors.black54, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: symptoms.map((item) {
              final map = item as Map<String, dynamic>;
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.grey.withValues(alpha: 0.25)),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text('${map['label']}: ${map['value']}', style: const TextStyle(fontSize: 12)),
              );
            }).toList(),
          ),
          if (keyDiagnosis.isNotEmpty) ...[
            const SizedBox(height: 14),
            _buildSection('Key Diagnosis', keyDiagnosis),
          ],
          if (precautions.isNotEmpty) ...[
            const SizedBox(height: 10),
            _buildSection('Precautions', precautions),
          ],
          if (recommendations.isNotEmpty) ...[
            const SizedBox(height: 14),
            const Text('Recommendations', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black87)),
            const SizedBox(height: 8),
            ...recommendations.asMap().entries.map((entry) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${entry.key + 1}. ', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2563EB))),
                      Expanded(child: Text(entry.value.toString(), style: const TextStyle(color: Colors.black87, fontSize: 13))),
                    ],
                  ),
                )),
          ],
          const SizedBox(height: 12),
          const Text('Medicine & Treatment', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black87)),
          const SizedBox(height: 4),
          Text((result['treatment'] ?? '').toString(), style: const TextStyle(color: Colors.black87, fontSize: 13)),
          const SizedBox(height: 10),
          const Text(
            'This is an AI analysis. Please confirm with a veterinarian before final diagnosis.',
            style: TextStyle(fontSize: 11, color: Colors.black54, fontStyle: FontStyle.italic),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onUpdateSymptoms,
                  icon: const Icon(Icons.edit_note, size: 18),
                  label: Text(l10n.updateSymptomsBtn, overflow: TextOverflow.ellipsis),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF2563EB),
                    side: const BorderSide(color: Color(0xFF2563EB)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onNewAnimal,
                  icon: const Icon(Icons.pets, size: 18),
                  label: Text(l10n.differentAnimalBtn, overflow: TextOverflow.ellipsis),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.green.shade700,
                    side: BorderSide(color: Colors.green.shade600),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, List<dynamic> items) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.18)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87, fontSize: 14)),
          const SizedBox(height: 6),
          ...items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('• ', style: TextStyle(color: Colors.black87)),
                    Expanded(child: Text(item.toString(), style: const TextStyle(color: Colors.black87, fontSize: 13))),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
