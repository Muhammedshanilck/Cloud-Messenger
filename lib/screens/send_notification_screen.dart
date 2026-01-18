import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../services/notification_sender_service.dart';

class NotificationScreen
    extends
        StatefulWidget {
  const NotificationScreen({
    super.key,
  });

  @override
  State<
    NotificationScreen
  >
  createState() => _SendNotificationScreenState();
}

class _SendNotificationScreenState
    extends
        State<
          NotificationScreen
        > {
  final _formKey =
      GlobalKey<
        FormState
      >();
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();

  bool _isLoading = false;

  Future<
    void
  >
  _sendNotification() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(
      () {
        _isLoading = true;
      },
    );

    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();

    // Save notification directly to Firestore
    final senderService = NotificationSenderService();
    final result = await senderService.saveNotificationToFirestore(
      title: title,
      body: body,
    );

    setState(
      () {
        _isLoading = false;
      },
    );

    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(
        SnackBar(
          content: Text(
            result['message'] ??
                'Unknown result',
          ),
          backgroundColor:
              result['success'] ==
                  true
              ? Colors.green
              : Colors.red,
        ),
      );

      if (result['success'] ==
          true) {
        _titleController.clear();
        _bodyController.clear();
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Send Message',
        ),
        backgroundColor: Theme.of(
          context,
        ).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(
          16.0,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: .center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Image(
                image: AssetImage(
                  'assets/images/cmlogo.png',
                ),
                width: 300,
                height: 300,
                fit: BoxFit.contain,
              ),
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: 'Notification Title',
                  hintText: 'Enter notification title',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      20.0,
                    ),
                  ),
                  prefixIcon: Icon(
                    Icons.label,
                  ),
                ),
                validator:
                    (
                      value,
                    ) {
                      if (value ==
                              null ||
                          value.trim().isEmpty) {
                        return 'Please enter a title';
                      }
                      return null;
                    },
              ),
              const SizedBox(
                height: 16,
              ),

              // Body Field
              TextFormField(
                controller: _bodyController,
                decoration: InputDecoration(
                  labelText: 'Message',
                  hintText: 'Enter message',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      20.0,
                    ),
                  ),
                  prefixIcon: Icon(
                    CupertinoIcons.chat_bubble_text,
                  ),
                ),
                maxLines: 3,
                validator:
                    (
                      value,
                    ) {
                      if (value ==
                              null ||
                          value.trim().isEmpty) {
                        return 'Please enter a message';
                      }
                      return null;
                    },
              ),
              const SizedBox(
                height: 24,
              ),

              // Send Button
              ElevatedButton.icon(
                onPressed: _isLoading
                    ? null
                    : _sendNotification,
                icon: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(
                        CupertinoIcons.paperplane,
                      ),
                label: Text(
                  _isLoading
                      ? 'Sending...'
                      : 'Send ',
                ),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                  ),
                  textStyle: const TextStyle(
                    fontSize: 20,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
