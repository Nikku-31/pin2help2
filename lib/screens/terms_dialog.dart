import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Call this function to show the Terms & Conditions dialog.
/// Example:
///   final prefs = await SharedPreferences.getInstance();
///   if (prefs.getBool('accepted_terms') != true) showTermsDialog(context);
Future<void> showTermsDialog(BuildContext context) async {
  return showDialog(
    context: context,
    barrierDismissible: false, // force user to accept or close by app logic
    builder: (context) {
      return const Dialog(
        insetPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: TermsDialogContent(),
      );
    },
  );
}

class TermsDialogContent extends StatefulWidget {
  const TermsDialogContent({super.key});

  @override
  State<TermsDialogContent> createState() => _TermsDialogContentState();
}

class _TermsDialogContentState extends State<TermsDialogContent> {
  bool _isProcessing = false;

  Future<void> _acceptTerms() async {
    setState(() => _isProcessing = true);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('accepted_terms', true);

    if (!mounted) return;

    Navigator.of(context).pop();
    Navigator.of(context).pushReplacementNamed('/login');  // /home = combined screen now
  }

  @override
  Widget build(BuildContext context) {
    // Limit dialog height to 80% of screen height so content scrolls nicely
    final maxHeight = MediaQuery.of(context).size.height * 0.8;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Title row (with optional close button if you want)
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Pin2Help – Terms & Conditions',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                // Optional close icon (comment out if you don't want it)
                // IconButton(
                //   icon: Icon(Icons.close),
                //   onPressed: () => Navigator.of(context).pop(),
                // ),
              ],
            ),
            const SizedBox(height: 8),

            // Scrollable content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildSectionTitle(context, 'Legal & Safety Disclaimer (IMPORTANT)', Colors.red),
                    _buildSectionText(context,
                        'PIN2HELP is only a location-based platform that connects citizens with nearby volunteers.\n\n'
                            'We do NOT:\n'
                            '- train volunteers\n'
                            '- provide medical treatment\n'
                            '- guarantee response or rescue\n'
                            '- take responsibility for the actions of volunteers or citizens\n'
                            '- verify the skills or behavior of volunteers\n\n'
                            'All actions are taken independently by volunteers at their own risk and capacity. PIN2HELP is NOT liable for any harm, accident, delay, injury, or miscommunication.\n\n'
                            'By using the app, users agree that PIN2HELP is only a facilitator, not a rescue organization.'),

                    _buildSectionTitle(context, 'About Pin2Help'),
                    _buildSectionText(context,
                        'Pin2Help is only a location-based community platform where public users can report animals needing help and volunteers can see those locations.\n\nPin2Help does NOT run any shelter, provide medical treatment, rescue animals directly, guarantee volunteer arrival, or take responsibility for any rescue outcome.\n\nYou use this app voluntarily and at your own discretion.'),

                    _buildSectionTitle(context, 'Rules for Creating a Pin'),
                    _buildSectionText(context,
                        '1. Post Only Real Animal Emergencies.\n'
                            '2. Upload Only Real Photos.\n'
                            '3. Correct Location Required.\n'
                            '4. No Human Images.\n'
                            '5. No Advertising or Promotion.'),

                    _buildSectionTitle(context, 'About Volunteers'),
                    _buildSectionText(context,
                        'Volunteers are independent and not employees of Pin2Help. They act voluntarily. Pin2Help is not responsible for delays, wrong actions, miscommunication, expenses, or damages.'),

                    _buildSectionTitle(context, 'Volunteer Age Requirement'),
                    _buildSectionText(context,
                        'All volunteers must be 18 years of age or older. By agreeing to these terms, you certify that you meet this age requirement.'),

                    _buildSectionTitle(context, 'Your Responsibility'),
                    _buildSectionText(context,
                        'Share true details. Do not disturb or harm animals. No misuse or fake reports.'),

                    _buildSectionTitle(context, 'Privacy'),
                    _buildSectionText(context, 'We do not share your identity publicly. Only location and animal details are shown.'),

                    _buildSectionTitle(context, 'Agreement'),
                    _buildSectionText(context, 'By using Pin2Help, you agree to all terms above.'),

                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),

            // Actions: Agree button
            SafeArea(
              top: false,
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isProcessing ? null : _acceptTerms,
                  child: _isProcessing
                      ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(strokeWidth: 2))
                      : const Text('I Agree & Continue'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildSectionTitle(BuildContext context, String title, [Color? titleColor]) {
    return Padding(
      padding: const EdgeInsets.only(top: 12.0, bottom: 6.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: titleColor),
      ),
    );
  }

  Widget _buildSectionText(BuildContext context, String text) {
    return Text(text, style: Theme.of(context).textTheme.bodyMedium);
  }
}
