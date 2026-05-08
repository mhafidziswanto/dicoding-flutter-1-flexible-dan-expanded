import 'package:flutter/material.dart';

class ExpandedFlexibleWidget extends StatelessWidget {
  const ExpandedFlexibleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  Flexible(
                    child: ContainerWidget(
                      text: "Ini Flexible yang cukup adaptif, ini fit content",
                      color: Colors.tealAccent,
                    ),
                  ),
                  Flexible(
                    fit: FlexFit.tight,
                    child: ContainerWidget(
                      text: "Flexible Tight (Sama kyk expand)",
                      color: Colors.tealAccent,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: ContainerWidget(
                      text: "Expanded",
                      color: Colors.yellow,
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: ContainerWidget(
                      text: "Expanded + Container",
                      color: Colors.tealAccent
                    ),
                  ),
                  // ContainerWidget(text: "Container", color: Colors.yellowAccent),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ContainerWidget extends StatelessWidget {
  final String text;
  final Color color;

  const ContainerWidget({super.key, required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        border: Border.all(color: Colors.white),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(text, style: TextStyle(color: Colors.teal, fontSize: 24)),
      ),
    );
  }
}