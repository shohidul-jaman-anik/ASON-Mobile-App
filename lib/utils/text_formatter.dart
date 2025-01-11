
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:gpt_markdown/gpt_markdown.dart';
import 'package:share_plus/share_plus.dart';
// ignore: depend_on_referenced_packages
import 'package:url_launcher/url_launcher.dart';

class FormattedTextWidget extends StatelessWidget {
  final String formattedText;
  final TextStyle defaultStyle;

  const FormattedTextWidget({super.key, 
    required this.formattedText,
    required this.defaultStyle,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () => showOptionsDialog(context, formattedText),
      child:
          TexMarkdown(parseFormattedText(formattedText), style: defaultStyle),
    );
  }

  String parseFormattedText(String text) {
    text = text.trim();
    text = text.replaceAll('\\"', '"').replaceAll(r'\\n', '\n');
    // text = text.replaceAll("\\t", "");
    debugPrint(text);
    final RegExp pattern = RegExp(r'\n(?=[2-9])');
    text = text.replaceAll(pattern, '\n\n');

    final RegExp starPattern = RegExp(r'(?<!\*)\n\*(?!\*)');
    text = text.replaceAll(starPattern, '\n\n*');
    final RegExp starPattern1 = RegExp(r'\n\t\* ');
    text = text.replaceAll(starPattern1, '\n\n * ');

    return text;
  }

  void showOptionsDialog(BuildContext context, String text) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                ListTile(
                  leading: const Icon(Icons.copy),
                  title: const Text('Copy'),
                  onTap: () {
                    copyText(context, text);
                    Navigator.of(context).pop();
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.share),
                  title: const Text('Share'),
                  onTap: () {
                    shareText(text);
                    Navigator.of(context).pop();
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.send),
                  title: const Text('Send'),
                  onTap: () {
                    sendText(text);
                    Navigator.of(context).pop();
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.volume_up),
                  title: const Text('Speak'),
                  onTap: () {
                    speakText(text);
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void copyText(BuildContext context, String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Text copied to clipboard')),
    );
  }

  void shareText(String text) {
    Share.share(text);
  }

  void sendText(String text) async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: '',
      query: 'subject=Subject&body=$text',
    );

    final Uri smsUri = Uri(
      scheme: 'sms',
      path: '',
      query: 'body=$text',
    );

    if (await canLaunchUrl(Uri.parse(emailUri.toString()))) {
      await launchUrl(Uri.parse(emailUri.toString()));
    } else if (await canLaunchUrl(Uri.parse(smsUri.toString()))) {
      await launchUrl(Uri.parse(smsUri.toString()));
    } else {
      throw 'Could not launch $emailUri or $smsUri';
    }
  }

  void speakText(String text) async {
    FlutterTts flutterTts = FlutterTts();
    await flutterTts.setLanguage("en-US");
    await flutterTts.setPitch(1.0);
    await flutterTts.speak(text);
  }
}
