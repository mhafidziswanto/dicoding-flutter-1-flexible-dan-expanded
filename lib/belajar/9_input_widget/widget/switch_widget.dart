import 'package:flutter/material.dart';

class SwitchWidget extends StatefulWidget {
  const SwitchWidget({super.key});

  @override
  State<SwitchWidget> createState() => _SwitchWidgetState();
}

class _SwitchWidgetState extends State<SwitchWidget> {
  bool isLightMode = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: Text(
            'Widget Swtich',
            textAlign: TextAlign.left,
          ),
        ),
        ListTile(
          title: Text(isLightMode ? 'Light Mode (Switch)' : 'Dark Mode (Switch)'),
          leading: Icon(isLightMode ? Icons.wb_sunny : Icons.nights_stay),
          trailing: Switch(
            value: isLightMode,
            onChanged: (bool value) {
              setState(() {
                isLightMode = value;
              });
            },
          ),
        ),
        SizedBox(
          width: double.infinity,
          child: Text(
            'Widget SwitchListTile',
            textAlign: TextAlign.left,
          ),
        ),
        SwitchListTile(
          value: isLightMode,
          title: Text(isLightMode ? 'Light Mode (SwitchListTile)' : 'Dark Mode (SwitchListTile)'),
          secondary: Icon(isLightMode ? Icons.wb_sunny : Icons.nights_stay),
          onChanged: (bool value) {
            setState(() {
              isLightMode = value;
            });
          }
        ),
      ],
    );
  }
}