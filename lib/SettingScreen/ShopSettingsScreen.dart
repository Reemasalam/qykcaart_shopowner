import 'package:flutter/material.dart';

class ShopSettingsScreen extends StatefulWidget {
  @override
  _ShopSettingsScreenState createState() => _ShopSettingsScreenState();
}

class _ShopSettingsScreenState extends State<ShopSettingsScreen> {
  final TextEditingController _shopNameController = TextEditingController(text: 'Main Shop');
  final TextEditingController _shopAddressController = TextEditingController(text: '456 Business Street, Market Area');
  final TextEditingController _gstController = TextEditingController(text: '27ABCDE1234F1Z5');
  final TextEditingController _descriptionController = TextEditingController(text: 'We sell quality products at affordable prices.');
  
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isEditing = false;
  bool _isLoading = false;
  
  // Shop operation settings
  TimeOfDay _openingTime = TimeOfDay(hour: 9, minute: 0);
  TimeOfDay _closingTime = TimeOfDay(hour: 21, minute: 0);
  bool _isOnlineOrderEnabled = true;
  bool _isCashOnDeliveryEnabled = true;
  bool _isCardPaymentEnabled = false;

  void _toggleEdit() {
    setState(() {
      _isEditing = !_isEditing;
    });
  }

  void _saveSettings() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      // Simulate API call
      await Future.delayed(Duration(seconds: 2));

      setState(() {
        _isLoading = false;
        _isEditing = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Shop settings updated successfully!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Shop Settings'),
        actions: [
          if (_isEditing)
            IconButton(
              icon: _isLoading 
                  ? CircularProgressIndicator(color: Colors.white) 
                  : Icon(Icons.save),
              onPressed: _isLoading ? null : _saveSettings,
            )
          else
            IconButton(
              icon: Icon(Icons.edit),
              onPressed: _toggleEdit,
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Shop Information
              Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Shop Information',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                      SizedBox(height: 16),
                      TextFormField(
                        controller: _shopNameController,
                        enabled: _isEditing,
                        decoration: InputDecoration(
                          labelText: 'Shop Name',
                          prefixIcon: Icon(Icons.store),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter shop name';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16),
                      TextFormField(
                        controller: _shopAddressController,
                        enabled: _isEditing,
                        maxLines: 2,
                        decoration: InputDecoration(
                          labelText: 'Shop Address',
                          prefixIcon: Icon(Icons.location_on),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter shop address';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16),
                      TextFormField(
                        controller: _gstController,
                        enabled: _isEditing,
                        decoration: InputDecoration(
                          labelText: 'GST Number',
                          prefixIcon: Icon(Icons.receipt_long),
                        ),
                      ),
                      SizedBox(height: 16),
                      TextFormField(
                        controller: _descriptionController,
                        enabled: _isEditing,
                        maxLines: 3,
                        decoration: InputDecoration(
                          labelText: 'Shop Description',
                          prefixIcon: Icon(Icons.description),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              SizedBox(height: 16),
              
              // Operating Hours
              Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Operating Hours',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                      SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: _isEditing ? () => _selectTime(true) : null,
                              child: InputDecorator(
                                decoration: InputDecoration(
                                  labelText: 'Opening Time',
                                  prefixIcon: Icon(Icons.access_time),
                                ),
                                child: Text(
                                  _openingTime.format(context),
                                  style: TextStyle(fontSize: 16),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: InkWell(
                              onTap: _isEditing ? () => _selectTime(false) : null,
                              child: InputDecorator(
                                decoration: InputDecoration(
                                  labelText: 'Closing Time',
                                  prefixIcon: Icon(Icons.access_time_filled),
                                ),
                                child: Text(
                                  _closingTime.format(context),
                                  style: TextStyle(fontSize: 16),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              
              SizedBox(height: 16),
              
              // Payment & Order Settings
              Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Payment & Order Settings',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                      SizedBox(height: 16),
                      SwitchListTile(
                        title: Text('Enable Online Orders'),
                        subtitle: Text('Allow customers to place orders online'),
                        value: _isOnlineOrderEnabled,
                        onChanged: _isEditing ? (value) {
                          setState(() {
                            _isOnlineOrderEnabled = value;
                          });
                        } : null,
                        activeColor: Theme.of(context).primaryColor,
                      ),
                      Divider(),
                      SwitchListTile(
                        title: Text('Cash on Delivery'),
                        subtitle: Text('Accept cash payments on delivery'),
                        value: _isCashOnDeliveryEnabled,
                        onChanged: _isEditing ? (value) {
                          setState(() {
                            _isCashOnDeliveryEnabled = value;
                          });
                        } : null,
                        activeColor: Theme.of(context).primaryColor,
                      ),
                      Divider(),
                      SwitchListTile(
                        title: Text('Card Payment'),
                        subtitle: Text('Accept credit/debit card payments'),
                        value: _isCardPaymentEnabled,
                        onChanged: _isEditing ? (value) {
                          setState(() {
                            _isCardPaymentEnabled = value;
                          });
                        } : null,
                        activeColor: Theme.of(context).primaryColor,
                      ),
                    ],
                  ),
                ),
              ),
              
              if (_isEditing) ...[
                SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          setState(() {
                            _isEditing = false;
                            // Reset form fields to original values
                          });
                        },
                        child: Text('Cancel'),
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _saveSettings,
                        child: _isLoading
                            ? CircularProgressIndicator(color: Colors.white)
                            : Text('Save Changes'),
                      ),
                    ),
                  ],
                ),
              ],
              
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
  
  void _selectTime(bool isOpeningTime) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: isOpeningTime ? _openingTime : _closingTime,
    );
    
    if (picked != null) {
      setState(() {
        if (isOpeningTime) {
          _openingTime = picked;
        } else {
          _closingTime = picked;
        }
      });
    }
  }
}
