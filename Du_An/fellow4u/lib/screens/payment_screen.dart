import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../theme.dart';

class PaymentScreen extends StatefulWidget {
  final Map<String, dynamic> trip;

  const PaymentScreen({Key? key, required this.trip}) : super(key: key);

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  int _currentStep = 0;
  bool _isProcessing = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Payment', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildStepper(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: _currentStep == 0 ? _buildPaymentMethod() : _buildPreviewCheckout(),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: ElevatedButton(
            onPressed: () {
              if (_currentStep == 0) {
                setState(() => _currentStep = 1);
              } else {
                _processPayment();
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              padding: const EdgeInsets.symmetric(vertical: 16),
              elevation: 0,
            ),
            child: _isProcessing
              ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
              : Text(
              _currentStep == 0 ? 'NEXT' : 'CHECK OUT',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStepper() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildStepDot('Payment Method', isActive: _currentStep == 0 || _currentStep == 1),
          Container(
            width: 40,
            height: 1,
            color: _currentStep == 1 ? AppTheme.primaryColor : Colors.grey.shade300,
          ),
          _buildStepDot('Preview & Check out', isActive: _currentStep == 1),
        ],
      ),
    );
  }

  Widget _buildStepDot(String label, {required bool isActive}) {
    return Column(
      children: [
        CircleAvatar(
          radius: 4,
          backgroundColor: isActive ? AppTheme.primaryColor : Colors.grey.shade300,
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: isActive ? AppTheme.primaryColor : Colors.grey,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentMethod() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: const [
            Icon(Icons.credit_card, color: Colors.black),
            SizedBox(width: 8),
            Text('Card Information', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 24),
        _buildTextField('Card Holder\'s Name', 'Card Holder\'s Name'),
        const SizedBox(height: 20),
        _buildTextField('Card Number', '0000 0000 0000 0000'),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(child: _buildTextField('Expiration Date', 'mm/yy')),
            const SizedBox(width: 24),
            Expanded(child: _buildTextField('CVV', '000')),
          ],
        ),
      ],
    );
  }

  Widget _buildTextField(String label, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
        TextField(
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
            enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey.shade300)),
            focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppTheme.primaryColor)),
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(vertical: 8),
          ),
        ),
      ],
    );
  }

  Widget _buildPreviewCheckout() {
    final List<String> attractions = widget.trip['attractions'] as List<String>? ?? ['Ho Guom', 'Ho Hoan Kiem', 'Pho 12 Pho Kim Ma'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Trip Card Summary
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 2)),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image Header
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 140,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                      image: DecorationImage(
                        image: NetworkImage(widget.trip['image'] ?? 'https://images.unsplash.com/photo-1544015759-22cbdd1bdcc6?w=800&q=80'),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Colors.transparent, Colors.black.withOpacity(0.6)],
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 12,
                          left: 12,
                          child: Row(
                            children: [
                              const Icon(Icons.location_on, color: Colors.white, size: 14),
                              const SizedBox(width: 4),
                              Text(widget.trip['location'] ?? 'Location', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: -16,
                    right: 16,
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppTheme.primaryColor, width: 2),
                      ),
                      child: CircleAvatar(
                        radius: 16,
                        backgroundImage: NetworkImage(widget.trip['guideAvatar'] ?? 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=200&q=80'),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    _buildInfoRow('Date', widget.trip['date'] ?? 'Feb 2, 2020'),
                    const SizedBox(height: 8),
                    _buildInfoRow('Time', widget.trip['time'] ?? '8:00 AM - 10:00 AM'),
                    const SizedBox(height: 8),
                    _buildInfoRow('Guide', widget.trip['guideName'] ?? 'Emmy', isGuide: true),
                    const SizedBox(height: 8),
                    _buildInfoRow('Number of Travelers', '${widget.trip['travelers'] ?? 2}'),
                    const SizedBox(height: 12),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Attractions', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: attractions.map((attraction) {
                        return Chip(
                          backgroundColor: Colors.white,
                          side: const BorderSide(color: Colors.grey, width: 0.5),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          avatar: const Icon(Icons.location_on, color: AppTheme.primaryColor, size: 10),
                          label: Text(attraction, style: const TextStyle(fontSize: 10)),
                          padding: EdgeInsets.zero,
                          labelPadding: const EdgeInsets.only(right: 8),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        // Total box
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Total', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(widget.trip['price'] ?? '\$20.00', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primaryColor)),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('50% payment', style: TextStyle(color: Colors.grey, fontSize: 12)),
            Text('\$10.00', style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primaryColor)),
          ],
        ),
        const SizedBox(height: 4),
        const Text('(You just need to pay upfront 50%)', style: TextStyle(color: Colors.grey, fontSize: 10)),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value, {bool isGuide = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 120, child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
        Expanded(
          child: Text(value, style: TextStyle(color: isGuide ? AppTheme.primaryColor : AppTheme.textDark, fontSize: 12)),
        ),
      ],
    );
  }

  Future<void> _processPayment() async {
    setState(() => _isProcessing = true);
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('user_id') ?? '69e735daecc54c26016bb012';
      final String baseUrl = kIsWeb ? 'http://localhost:5000' : 'http://10.0.2.2:5000';

      final response = await http.post(
        Uri.parse('$baseUrl/api/bookings'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'traveler_id': userId,
          'title': widget.trip['title'] ?? 'Trip Payment',
          'city': widget.trip['location'] ?? '',
          'date': widget.trip['date'] ?? '',
          'time_from': (widget.trip['time'] ?? '').split(' - ').first,
          'time_to': (widget.trip['time'] ?? '').split(' - ').last,
          'fee': widget.trip['price'] ?? '\$20.00',
          'attractions': widget.trip['attractions'] ?? [],
          'status': 'confirmed',
          'paid': true,
        }),
      );

      if (response.statusCode == 201) {
        Navigator.popUntil(context, ModalRoute.withName('/my_trips'));
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Thanks! Check out successfully. Enjoy your trip!'),
            backgroundColor: AppTheme.primaryColor,
            duration: Duration(seconds: 3),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Payment failed: ${response.statusCode}')));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }
}
