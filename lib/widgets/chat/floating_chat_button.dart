// lib/widgets/chat/floating_chat_button.dart
import 'package:flutter/material.dart';
import 'chat_box.dart';

class FloatingChatButton extends StatefulWidget {
  final String? doctorName;
  final String? doctorAvatar;

  const FloatingChatButton({
    super.key,
    this.doctorName,
    this.doctorAvatar,
  });

  @override
  State<FloatingChatButton> createState() => _FloatingChatButtonState();
}

class _FloatingChatButtonState extends State<FloatingChatButton>
    with SingleTickerProviderStateMixin {
  bool _isChatOpen = false;
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (_isChatOpen)
          Positioned(
            bottom: 80,
            right: 16,
            child: ChatBox(
              onClose: () {
                setState(() {
                  _isChatOpen = false;
                });
              },
              doctorName: widget.doctorName,
              doctorAvatar: widget.doctorAvatar,
            ),
          ),
        Positioned(
          bottom: 20,
          right: 16,
          child: GestureDetector(
            onTap: () {
              setState(() {
                _isChatOpen = !_isChatOpen;
              });
            },
            child: AnimatedBuilder(
              animation: _pulseController,
              builder: (context, child) {
                return Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue
                            .withOpacity(0.5 + _pulseController.value * 0.3),
                        blurRadius: 20,
                        spreadRadius: 2 + _pulseController.value * 5,
                      ),
                    ],
                  ),
                  child: FloatingActionButton(
                    onPressed: () {
                      setState(() {
                        _isChatOpen = !_isChatOpen;
                      });
                    },
                    backgroundColor: Colors.blue,
                    elevation: 4,
                    child: Icon(
                      _isChatOpen ? Icons.close : Icons.chat,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
