import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/providers/user_provider.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/main_background.dart';
import 'widgets/ai_chat_section.dart';
import 'widgets/ai_diagnosis_card.dart';
import 'widgets/clinical_form_fields.dart';
import 'widgets/submit_case_helper.dart';

class SubmitCaseScreen extends ConsumerStatefulWidget {
  const SubmitCaseScreen({super.key});

  @override
  ConsumerState<SubmitCaseScreen> createState() => _SubmitCaseScreenState();
}

class _SubmitCaseScreenState extends ConsumerState<SubmitCaseScreen> {
  final _scrollController = ScrollController();
  final _locationController = TextEditingController();
  final _notesController = TextEditingController();
  final _chatController = TextEditingController();
  final _notesFocusNode = FocusNode();

  String _animalType = 'Cattle';
  String _fever = 'Medium';
  String _appetite = 'Normal';
  String _lesions = 'None';
  XFile? _selectedImage;
  Uint8List? _selectedImageBytes;
  bool _isLoading = false;
  bool _isChatSending = false;
  int? _activeCaseId;
  Map<String, dynamic>? _aiResult;
  final List<AiChatMessage> _chatMessages = [];

  @override
  void dispose() {
    _scrollController.dispose();
    _locationController.dispose();
    _notesController.dispose();
    _chatController.dispose();
    _notesFocusNode.dispose();
    super.dispose();
  }

  void _resetForNewAnimal() {
    _locationController.clear();
    _notesController.clear();
    _chatController.clear();
    setState(() {
      _animalType = 'Cattle';
      _fever = 'Medium';
      _appetite = 'Normal';
      _lesions = 'None';
      _selectedImage = null;
      _selectedImageBytes = null;
      _activeCaseId = null;
      _aiResult = null;
      _chatMessages.clear();
    });
    _scrollController.animateTo(0, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
  }

  void _focusSymptomUpdate() {
    _scrollController.animateTo(0, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
    _notesFocusNode.requestFocus();
  }

  Future<void> _pickImage(ImageSource source) async {
    final picked = await SubmitCaseHelper.pickImage(
      context,
      source,
      onError: (msg) => _showSnack(msg, Colors.redAccent),
    );
    if (!mounted || picked == null) return;
    setState(() {
      _selectedImage = picked.file;
      _selectedImageBytes = picked.bytes;
    });
  }

  void _showSnack(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message), backgroundColor: color));
  }

  Future<void> _submitOrUpdateCase() async {
    final l10n = AppLocalizations.of(context)!;
    final token = ref.read(userProvider).token;
    if (token.isEmpty) {
      _showSnack('Please login first', Colors.redAccent);
      return;
    }
    final locationText = _locationController.text.trim();
    if (locationText.isEmpty) {
      _showSnack('Please enter animal location', Colors.orange);
      return;
    }
    final isUpdate = _activeCaseId != null;
    final lang = Localizations.localeOf(context).languageCode;
    setState(() => _isLoading = true);

    try {
      final res = await SubmitCaseHelper.submitOrUpdate(
        token: token, activeCaseId: _activeCaseId, animalType: _animalType,
        location: locationText, fever: _fever, appetite: _appetite, lesions: _lesions,
        notes: _notesController.text.trim(), language: lang,
        selectedImage: _selectedImage, selectedImageBytes: _selectedImageBytes,
      );
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _activeCaseId = res.caseId;
        _aiResult = res.result;
        if (isUpdate) {
          _chatMessages.add(AiChatMessage(
            isUser: false,
            text: lang == 'hi'
                ? 'नए लक्षणों के साथ जांच अपडेट हो गई है: ${res.result['diseaseName']} (${res.result['confidence']}%).'
                : 'Case #${res.caseId} updated with new symptoms: ${res.result['diseaseName']} (${res.result['confidence']}%).',
          ));
        }
      });
      _showSnack(isUpdate ? l10n.caseUpdatedMsg : l10n.diagnosisReadyMsg, Colors.green);
    } catch (error) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      _showSnack(error.toString().replaceFirst('Exception: ', ''), Colors.redAccent);
    }
  }

  Future<void> _sendFollowUpChat(String query) async {
    final token = ref.read(userProvider).token;
    if (token.isEmpty || _aiResult == null) return;
    final lang = Localizations.localeOf(context).languageCode;
    _chatController.clear();
    setState(() {
      _chatMessages.add(AiChatMessage(isUser: true, text: query));
      _isChatSending = true;
    });
    try {
      final reply = await SubmitCaseHelper.sendChat(
        token: token, query: query, language: lang, animalType: _animalType,
        fever: _fever, appetite: _appetite, lesions: _lesions,
        notes: _notesController.text.trim(), aiResult: _aiResult!, historyMessages: _chatMessages,
      );
      if (!mounted) return;
      setState(() {
        _isChatSending = false;
        _chatMessages.add(AiChatMessage(isUser: false, text: reply));
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => _isChatSending = false);
      _showSnack(error.toString().replaceFirst('Exception: ', ''), Colors.redAccent);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(l10n.newHealthCase, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          if (_activeCaseId != null || _aiResult != null)
            TextButton.icon(
              onPressed: _resetForNewAnimal,
              icon: const Icon(Icons.add_circle_outline, color: Colors.white, size: 18),
              label: Text(l10n.newAnimalCase, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
            ),
        ],
      ),
      body: MainBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            controller: _scrollController,
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_activeCaseId != null)
                  Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEBF2FE),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFF2563EB).withValues(alpha: 0.3)),
                    ),
                    child: Text('#$_activeCaseId • ${l10n.updatingExistingCase}',
                        style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: Color(0xFF1D4ED8))),
                  ),
                Text(l10n.clinicalDetails, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
                const SizedBox(height: 12),
                ClinicalFormFields(
                  animalType: _animalType, fever: _fever, appetite: _appetite, lesions: _lesions,
                  locationController: _locationController, notesController: _notesController,
                  notesFocusNode: _notesFocusNode, selectedImage: _selectedImage, selectedImageBytes: _selectedImageBytes,
                  onAnimalTypeChanged: (v) => setState(() => _animalType = v),
                  onFeverChanged: (v) => setState(() => _fever = v),
                  onAppetiteChanged: (v) => setState(() => _appetite = v),
                  onLesionsChanged: (v) => setState(() => _lesions = v),
                  onPickImage: () => SubmitCaseHelper.showImageSourceSheet(context, _pickImage),
                  onRemoveImage: () => setState(() { _selectedImage = null; _selectedImageBytes = null; }),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: _isLoading ? null : _submitOrUpdateCase,
                  icon: _isLoading
                      ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                      : Icon(_activeCaseId == null ? Icons.analytics_outlined : Icons.refresh, size: 20),
                  label: Text(_activeCaseId == null ? l10n.analyzeAndSubmit : l10n.updateSymptomsReanalyze),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                ),
                if (_aiResult != null) ...[
                  AiDiagnosisCard(result: _aiResult!, onUpdateSymptoms: _focusSymptomUpdate, onNewAnimal: _resetForNewAnimal),
                  AiChatSection(
                    messages: _chatMessages,
                    chatController: _chatController,
                    isSending: _isChatSending,
                    onSendMessage: _sendFollowUpChat,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
