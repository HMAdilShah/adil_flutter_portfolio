import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../utils/app_theme.dart';
import '../../widgets/shared_widgets.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesk = isDesktop(context);
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: hPad(context)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 48),
            FadeInDown(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionEyebrow('Get In Touch'),
                  const SizedBox(height: 14),
                  GradientText(
                    'Let\'s Build\nSomething',
                    style: GoogleFonts.syne(
                      fontSize: isDesk ? 56 : 38,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -2,
                      height: 1.05,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Whether you have a project in mind, want to collaborate, or just say hello — I\'d love to hear from you. Based in the UK, open to remote work worldwide.',
                    style: GoogleFonts.dmSans(
                      color: AppColors.textSecondary,
                      fontSize: isDesk ? 16 : 14,
                      height: 1.75,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),
            isDesk
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: _ContactLinks()),
                      const SizedBox(width: 48),
                      Expanded(child: _ContactForm()),
                    ],
                  )
                : Column(
                    children: [
                      _ContactLinks(),
                      const SizedBox(height: 36),
                      _ContactForm(),
                    ],
                  ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// CONTACT LINKS
// ─────────────────────────────────────────
class _ContactLinks extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FadeInLeft(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ContactItem(
            icon: '📧',
            label: 'Email',
            value: 'adilshah8910@gmail.com',
            color: AppColors.accent,
            onTap: () => _launch('mailto:adilshah8910@gmail.com'),
          ),
          const SizedBox(height: 14),
          _ContactItem(
            icon: '💬',
            label: 'WhatsApp',
            value: '+44 7923 116850 — Tap to chat',
            color: const Color(0xFF22C55E),
            onTap: () => _launch(
                'https://wa.me/447923116850?text=Hi%20Adil%2C%20I%20saw%20your%20portfolio%20and%20would%20like%20to%20connect!'),
          ),
          const SizedBox(height: 14),
          _ContactItem(
            icon: '📞',
            label: 'Phone',
            value: '+44 7923 116850',
            color: AppColors.gold,
            onTap: () => _launch('tel:+447923116850'),
          ),
          const SizedBox(height: 14),
          _ContactItem(
            icon: '📍',
            label: 'Location',
            value: 'Burnley BB11 2ED, United Kingdom',
            color: const Color(0xFFF43F5E),
            onTap: null,
          ),
          const SizedBox(height: 28),
          // Social row
          Text(
            'FIND ME ONLINE',
            style: GoogleFonts.dmSans(
              color: AppColors.textMuted,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              _SocialButton(
                label: 'LinkedIn',
                emoji: '💼',
                color: const Color(0xFF0077B5),
                onTap: () => _launch('https://linkedin.com/in/adilhussain'),
              ),
              const SizedBox(width: 12),
              _SocialButton(
                label: 'GitHub',
                emoji: '🐙',
                color: AppColors.textPrimary,
                onTap: () => _launch('https://github.com/adilhussain'),
              ),
              const SizedBox(width: 12),
              _SocialButton(
                label: 'WhatsApp',
                emoji: '💬',
                color: const Color(0xFF22C55E),
                onTap: () => _launch('https://wa.me/447923116850'),
              ),
            ],
          ),
          const SizedBox(height: 28),
          // Quick response card
          NeonCard(
            accentColor: AppColors.indigo,
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.indigo.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(child: Text('⚡', style: TextStyle(fontSize: 22))),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Quick Response',
                        style: GoogleFonts.syne(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w700,
                            fontSize: 14),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'I typically respond within 24 hours. For urgent matters, WhatsApp is fastest.',
                        style: GoogleFonts.dmSans(
                            color: AppColors.textSecondary,
                            fontSize: 12,
                            height: 1.5),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactItem extends StatefulWidget {
  final String icon;
  final String label;
  final String value;
  final Color color;
  final VoidCallback? onTap;

  const _ContactItem({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    required this.onTap,
  });

  @override
  State<_ContactItem> createState() => _ContactItemState();
}

class _ContactItemState extends State<_ContactItem> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : MouseCursor.defer,
      onEnter: (_) => setState(() => _hov = true),
      onExit: (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: widget.onTap,
        onLongPress: () {
          Clipboard.setData(ClipboardData(text: widget.value));
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                '${widget.label} copied!',
                style: GoogleFonts.dmSans(color: Colors.black, fontWeight: FontWeight.w600),
              ),
              backgroundColor: widget.color,
              duration: const Duration(seconds: 2),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
          );
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(16),
          transform: Matrix4.identity()..translate(_hov ? 5.0 : 0.0, 0.0),
          decoration: BoxDecoration(
            color: AppColors.bgCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: _hov ? widget.color.withOpacity(0.5) : AppColors.border,
            ),
            boxShadow: _hov
                ? [BoxShadow(color: widget.color.withOpacity(0.1), blurRadius: 16)]
                : null,
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: widget.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(widget.icon, style: const TextStyle(fontSize: 20)),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.label.toUpperCase(),
                      style: GoogleFonts.dmSans(
                          color: AppColors.textMuted,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      widget.value,
                      style: GoogleFonts.dmSans(
                          color: AppColors.textPrimary,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
              if (widget.onTap != null)
                Icon(Icons.arrow_forward_ios_rounded,
                    color: widget.color, size: 14),
            ],
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatefulWidget {
  final String label;
  final String emoji;
  final Color color;
  final VoidCallback onTap;

  const _SocialButton({
    required this.label,
    required this.emoji,
    required this.color,
    required this.onTap,
  });

  @override
  State<_SocialButton> createState() => _SocialButtonState();
}

class _SocialButtonState extends State<_SocialButton> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit: (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          transform: Matrix4.identity()..translate(0.0, _hov ? -3.0 : 0.0),
          decoration: BoxDecoration(
            color: AppColors.bgCard,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _hov ? widget.color.withOpacity(0.5) : AppColors.border,
            ),
            boxShadow: _hov
                ? [BoxShadow(color: widget.color.withOpacity(0.15), blurRadius: 16)]
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(widget.emoji, style: const TextStyle(fontSize: 18)),
              const SizedBox(width: 8),
              Text(
                widget.label,
                style: GoogleFonts.dmSans(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// CONTACT FORM
// ─────────────────────────────────────────
class _ContactForm extends StatefulWidget {
  @override
  State<_ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<_ContactForm> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _subjectCtrl = TextEditingController();
  final _msgCtrl = TextEditingController();
  bool _sent = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _subjectCtrl.dispose();
    _msgCtrl.dispose();
    super.dispose();
  }

  void _send() async {
    if (_nameCtrl.text.isEmpty ||
        _emailCtrl.text.isEmpty ||
        _msgCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please fill all required fields.',
              style: GoogleFonts.dmSans(color: Colors.black, fontWeight: FontWeight.w600)),
          backgroundColor: AppColors.rose,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
      return;
    }
    final subject = Uri.encodeComponent(
        _subjectCtrl.text.isEmpty ? 'Portfolio Inquiry' : _subjectCtrl.text);
    final body = Uri.encodeComponent(
        'Name: ${_nameCtrl.text}\nEmail: ${_emailCtrl.text}\n\n${_msgCtrl.text}');
    final url = 'mailto:adilshah8910@gmail.com?subject=$subject&body=$body';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
      setState(() => _sent = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FadeInRight(
      child: GlassCard(
        padding: const EdgeInsets.all(28),
        child: _sent
            ? _SentState(onReset: () => setState(() => _sent = false))
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Send a Message ✉️',
                    style: GoogleFonts.syne(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w800,
                        fontSize: 20),
                  ),
                  const SizedBox(height: 24),
                  _FormField(
                    label: 'Your Name *',
                    hint: 'John Doe',
                    ctrl: _nameCtrl,
                  ),
                  const SizedBox(height: 16),
                  _FormField(
                    label: 'Email Address *',
                    hint: 'john@example.com',
                    ctrl: _emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),
                  _FormField(
                    label: 'Subject',
                    hint: 'Project inquiry',
                    ctrl: _subjectCtrl,
                  ),
                  const SizedBox(height: 16),
                  _FormField(
                    label: 'Message *',
                    hint: 'Tell me about your project...',
                    ctrl: _msgCtrl,
                    maxLines: 5,
                  ),
                  const SizedBox(height: 24),
                  PrimaryButton(
                    label: 'Send Message',
                    onTap: _send,
                    icon: const Icon(Icons.send_rounded, size: 16, color: Colors.white),
                  ),
                ],
              ),
      ),
    );
  }
}

class _FormField extends StatefulWidget {
  final String label;
  final String hint;
  final TextEditingController ctrl;
  final int maxLines;
  final TextInputType keyboardType;

  const _FormField({
    required this.label,
    required this.hint,
    required this.ctrl,
    this.maxLines = 1,
    this.keyboardType = TextInputType.text,
  });

  @override
  State<_FormField> createState() => _FormFieldState();
}

class _FormFieldState extends State<_FormField> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: GoogleFonts.dmSans(
              color: AppColors.textSecondary,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1),
        ),
        const SizedBox(height: 7),
        Focus(
          onFocusChange: (v) => setState(() => _focused = v),
          child: TextField(
            controller: widget.ctrl,
            maxLines: widget.maxLines,
            keyboardType: widget.keyboardType,
            style: GoogleFonts.dmSans(
                color: AppColors.textPrimary, fontSize: 13.5),
            decoration: InputDecoration(
              hintText: widget.hint,
              hintStyle: GoogleFonts.dmSans(
                  color: AppColors.textMuted, fontSize: 13.5),
              filled: true,
              fillColor: _focused
                  ? AppColors.accent.withOpacity(0.05)
                  : AppColors.bgCardLight,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: AppColors.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: AppColors.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide:
                    const BorderSide(color: AppColors.accent, width: 1.5),
              ),
              contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 12),
            ),
          ),
        ),
      ],
    );
  }
}

class _SentState extends StatelessWidget {
  final VoidCallback onReset;
  const _SentState({required this.onReset});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 280,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('✅', style: TextStyle(fontSize: 56)),
          const SizedBox(height: 16),
          Text(
            'Message Sent!',
            style: GoogleFonts.syne(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w800,
                fontSize: 22),
          ),
          const SizedBox(height: 8),
          Text(
            'Thanks for reaching out. I\'ll reply within 24 hours.',
            style: GoogleFonts.dmSans(
                color: AppColors.textSecondary, fontSize: 14, height: 1.6),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          OutlineButton(label: 'Send Another', onTap: onReset),
        ],
      ),
    );
  }
}

void _launch(String url) async {
  final uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) await launchUrl(uri);
}
