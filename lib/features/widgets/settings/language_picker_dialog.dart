import 'package:flutter/material.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class LanguagePickerDialog extends StatefulWidget {
  final String initial;
  const LanguagePickerDialog({super.key, required this.initial});

  @override
  State<LanguagePickerDialog> createState() => _LanguagePickerDialogState();
}

class _LanguagePickerDialogState extends State<LanguagePickerDialog> {
  late String _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.initial;
  }

  void _apply() => Navigator.of(context).pop(_selected);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppTheme.surfaceColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 280),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Changer la langue',
                style: TextStyle(
                  color: AppTheme.textPrimaryColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Selectionner une langue',
                style: TextStyle(
                  color: AppTheme.textSecondaryColor,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 16),

              // Options
              RadioListTile<String>(
                value: 'Francais',
                groupValue: _selected,
                onChanged: (v) => setState(() => _selected = v ?? 'Francais'),
                title: Text(
                  'Francais',
                  style: TextStyle(color: AppTheme.textPrimaryColor),
                ),
                activeColor: AppTheme.textPrimaryColor,
                dense: true,
                contentPadding: EdgeInsets.zero,
              ),
              RadioListTile<String>(
                value: 'Anglais',
                groupValue: _selected,
                onChanged: (v) => setState(() => _selected = v ?? 'Anglais'),
                title: Text(
                  'Anglais',
                  style: TextStyle(color: AppTheme.textPrimaryColor),
                ),
                activeColor: AppTheme.textPrimaryColor,
                dense: true,
                contentPadding: EdgeInsets.zero,
              ),

              const SizedBox(height: 18),

              // Buttons: Annuler (light) | Appliquer (primary)
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 44,
                      child: TextButton(
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text(
                          'Annuler',
                          style: TextStyle(
                            color: Colors.black87,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 44,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.buttonColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: _apply,
                        child: const Text('Appliquer'),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}