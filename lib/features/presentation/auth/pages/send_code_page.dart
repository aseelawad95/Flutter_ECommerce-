import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kashop/features/presentation/auth/widgets/send_code_body.dart';

class SendCodePage extends StatelessWidget {
  const SendCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(CupertinoIcons.arrow_left),
        ),
      ),
      body: const SafeArea(child: SendCodeBody()),
    );
  }
}