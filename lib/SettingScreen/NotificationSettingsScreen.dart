import 'package:flutter/material.dart';

class NotificationSettingsScreen extends StatefulWidget {
  @override
  _NotificationSettingsScreenState createState() => _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState extends State<NotificationSettingsScreen> {
  bool _orderNotifications = true;
  bool _paymentNotifications = true;
  bool _lowStockAlerts = true;
  bool _promotionalNotifications = false;
  bool _emailNotifications = true;
  bool _smsNotifications = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Notification Settings'),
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
                      'Order Notifications',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    SwitchListTile(
                      title: Text('New Orders'),
                      subtitle: Text('Get notified when you receive new orders'),
                      value: _orderNotifications,
                      onChanged: (value) => setState(() => _orderNotifications = value),
                      activeColor: Theme.of(context).primaryColor,
                    ),
                    SwitchListTile(
                      title: Text('Payment Updates'),
                      subtitle: Text('Get notified about payment confirmations'),
                      value: _paymentNotifications,
                      onChanged: (value) => setState(() => _paymentNotifications = value),
                      activeColor: Theme.of(context).primaryColor,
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
                      'Business Alerts',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    SwitchListTile(
                      title: Text('Low Stock Alerts'),
                      subtitle: Text('Get alerted when products are running low'),
                      value: _lowStockAlerts,
                      onChanged: (value) => setState(() => _lowStockAlerts = value),
                      activeColor: Theme.of(context).primaryColor,
                    ),
                    SwitchListTile(
                      title: Text('Promotional Offers'),
                      subtitle: Text('Receive notifications about offers and promotions'),
                      value: _promotionalNotifications,
                      onChanged: (value) => setState(() => _promotionalNotifications = value),
                      activeColor: Theme.of(context).primaryColor,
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
                      'Delivery Methods',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    SwitchListTile(
                      title: Text('Email Notifications'),
                      subtitle: Text('Receive notifications via email'),
                      value: _emailNotifications,
                      onChanged: (value) => setState(() => _emailNotifications = value),
                      activeColor: Theme.of(context).primaryColor,
                    ),
                    SwitchListTile(
                      title: Text('SMS Notifications'),
                      subtitle: Text('Receive notifications via SMS'),
                      value: _smsNotifications,
                      onChanged: (value) => setState(() => _smsNotifications = value),
                      activeColor: Theme.of(context).primaryColor,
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
}
