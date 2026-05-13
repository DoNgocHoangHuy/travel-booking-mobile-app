import 'package:flutter/material.dart';
import '../constants/api_constants.dart';
import '../services/api_service.dart';
import '../theme.dart';

class ChooseTripScreen extends StatefulWidget {
const ChooseTripScreen({super.key});

  @override
  State<ChooseTripScreen> createState() => _ChooseTripScreenState();
}

class _ChooseTripScreenState extends State<ChooseTripScreen> {
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _timeFromController = TextEditingController();
  final TextEditingController _timeToController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  int _numTravelers = 1;
  bool _isLoading = false;
  List<Map<String, dynamic>> _selectedAttractions = [];

  final _api = ApiService();

  Future<void> _submitBooking() async {
    if (_dateController.text.isEmpty || _cityController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in Date and City')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      await _api.post(
        ApiConstants.bookings,
        body: {
          'date': _dateController.text,
          'time_from': _timeFromController.text,
          'time_to': _timeToController.text,
          'city': _cityController.text,
          'num_travelers': _numTravelers,
          'attractions': _selectedAttractions.map((a) => a['name']).toList(),
        },
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Trip booked successfully! 🎉')),
        );
        Navigator.pop(context);
      }
    } on ApiException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Booking failed: ${e.message}')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Network error: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _dateController.dispose();
    _timeFromController.dispose();
    _timeToController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trip Information'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Date', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              TextField(
                controller: _dateController,
                decoration: const InputDecoration(
                  hintText: 'yyyy/mm/dd',
                  icon: Icon(Icons.calendar_today, color: AppTheme.primaryColor),
                ),
              ),
              const SizedBox(height: 30),
              const Text('Time', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Row(
                children: [
                  Expanded(child: TextField(controller: _timeFromController, decoration: const InputDecoration(hintText: 'From', icon: Icon(Icons.access_time, color: AppTheme.primaryColor)))),
                  const SizedBox(width: 20),
                  Expanded(child: TextField(controller: _timeToController, decoration: const InputDecoration(hintText: 'To', icon: Icon(Icons.access_time, color: AppTheme.primaryColor)))),
                ],
              ),
              const SizedBox(height: 30),
              const Text('City', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              TextField(
                controller: _cityController,
                decoration: const InputDecoration(
                  hintText: 'Danang',
                  icon: Icon(Icons.location_city, color: AppTheme.primaryColor),
                ),
              ),
              const SizedBox(height: 30),
              const Text('Number of Travelers', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 10),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      if (_numTravelers > 1) setState(() => _numTravelers--);
                    },
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(color: AppTheme.primaryColor.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                      child: const Center(child: Icon(Icons.remove, color: AppTheme.primaryColor)),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Text('$_numTravelers', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(width: 20),
                  GestureDetector(
                    onTap: () {
                      if (_numTravelers < 9) setState(() => _numTravelers++);
                    },
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(color: AppTheme.primaryColor.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                      child: const Center(child: Icon(Icons.add, color: AppTheme.primaryColor)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Attractions', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  GestureDetector(
                    onTap: () async {
                      final result = await Navigator.pushNamed(context, '/add_attraction');
                      if (result != null && result is List<Map<String, dynamic>>) {
                        setState(() => _selectedAttractions = result);
                      }
                    },
                    child: const Text('ADD NEW +', style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold)),
                  )
                ],
              ),
              if (_selectedAttractions.isEmpty)
                const Text('No attractions selected', style: TextStyle(color: AppTheme.textLight))
              else
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  childAspectRatio: 1.5,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  children: _selectedAttractions.map((a) {
                    return Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: DecorationImage(
                          image: NetworkImage(a['image_url'] ?? ''),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Stack(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.black.withOpacity(0.3),
                            ),
                          ),
                          Positioned(
                            bottom: 10,
                            left: 10,
                            right: 10,
                            child: Text(
                              a['name'] ?? '',
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const Positioned(
                            top: 5,
                            right: 5,
                            child: Icon(Icons.check_circle, color: AppTheme.primaryColor, size: 20),
                          )
                        ],
                      ),
                    );
                  }).toList(),
                ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: ElevatedButton(
            onPressed: _isLoading ? null : _submitBooking,
            child: _isLoading
                ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                : const Text('DONE'),
          ),
        ),
      ),
    );
  }
}
