import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';


class HelpSupportScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Help & Support'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Card(
              margin: EdgeInsets.all(16),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Contact Support',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    SizedBox(height: 16),
                    ListTile(
                      leading: Icon(Icons.phone, color: Theme.of(context).primaryColor),
                      title: Text('Call Support'),
                      subtitle: Text('+91 1800-123-456'),
                      onTap: () => _launchUrl('tel:+911800123456'),
                    ),
                    ListTile(
                      leading: Icon(Icons.email, color: Theme.of(context).primaryColor),
                      title: Text('Email Support'),
                      subtitle: Text('support@shopapp.com'),
                      onTap: () => _launchUrl('mailto:support@shopapp.com'),
                    ),
                    ListTile(
                      leading: Icon(Icons.chat, color: Theme.of(context).primaryColor),
                      title: Text('Live Chat'),
                      subtitle: Text('Chat with our support team'),
                      onTap: () => _showComingSoon(context),
                    ),
                  ],
                ),
              ),
            ),
            Card(
              margin: EdgeInsets.symmetric(horizontal: 16),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Frequently Asked Questions',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    SizedBox(height: 16),
                    _buildFAQItem(
                      'How do I add new products?',
                      'Go to Products tab and tap the + button to add new products.',
                    ),
                    _buildFAQItem(
                      'How can I track my orders?',
                      'All orders are displayed in the Orders tab with their current status.',
                    ),
                    _buildFAQItem(
                      'How do I manage inventory?',
                      'You can update stock levels from the product detail screen.',
                    ),
                    _buildFAQItem(
                      'How to export my data?',
                      'Go to Settings > Export Data to download your business data.',
                    ),
                  ],
                ),
              ),
            ),
            Card(
              margin: EdgeInsets.all(16),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Feedback',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    SizedBox(height: 16),
                    Text('We value your feedback! Help us improve the app.'),
                    SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => _showFeedbackDialog(context),
                      child: Text('Send Feedback'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFAQItem(String question, String answer) {
    return ExpansionTile(
      title: Text(question, style: TextStyle(fontWeight: FontWeight.w600)),
      children: [
        Padding(
          padding: EdgeInsets.all(16),
          child: Text(answer),
        ),
      ],
    );
  }

  void _launchUrl(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    }
  }

  void _showFeedbackDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Send Feedback'),
        content: TextField(
          maxLines: 4,
          decoration: InputDecoration(
            hintText: 'Tell us what you think...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Thank you for your feedback!')),
              );
            },
            child: Text('Send'),
          ),
        ],
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Live chat feature coming soon!')),
    );
  }
}
