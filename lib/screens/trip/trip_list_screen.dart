import 'package:flutter/material.dart';
import '../../core/models/trip_model.dart';
import '../../core/services/firestore_service.dart';
import '../../core/routes/app_routes.dart';

class TripListScreen extends StatefulWidget {
  const TripListScreen({super.key});

  @override
  State<TripListScreen> createState() => _TripListScreenState();
}

class _TripListScreenState extends State<TripListScreen> {
  final FirestoreService _firestoreService = FirestoreService();
  final _fromCityController = TextEditingController();
  final _toCityController = TextEditingController();
  String? _fromCityFilter;
  String? _toCityFilter;

  @override
  void dispose() {
    _fromCityController.dispose();
    _toCityController.dispose();
    super.dispose();
  }

  void _applyFilters() {
    setState(() {
      _fromCityFilter = _fromCityController.text.trim().isEmpty
          ? null
          : _fromCityController.text.trim();
      _toCityFilter = _toCityController.text.trim().isEmpty
          ? null
          : _toCityController.text.trim();
    });
  }

  void _clearFilters() {
    setState(() {
      _fromCityController.clear();
      _toCityController.clear();
      _fromCityFilter = null;
      _toCityFilter = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Find Travelers'),
      ),
      body: Column(
        children: [
          // Filter Section
          Container(
            padding: const EdgeInsets.all(16.0),
            color: Colors.grey.shade100,
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _fromCityController,
                        decoration: const InputDecoration(
                          labelText: 'From City',
                          prefixIcon: Icon(Icons.location_on),
                          border: OutlineInputBorder(),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _toCityController,
                        decoration: const InputDecoration(
                          labelText: 'To City',
                          prefixIcon: Icon(Icons.location_city),
                          border: OutlineInputBorder(),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _applyFilters,
                        icon: const Icon(Icons.search),
                        label: const Text('Search'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _clearFilters,
                        icon: const Icon(Icons.clear),
                        label: const Text('Clear'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Trip List
          Expanded(
            child: StreamBuilder<List<TripModel>>(
              stream: _firestoreService.getTrips(
                fromCity: _fromCityFilter,
                toCity: _toCityFilter,
              ),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }

                final trips = snapshot.data ?? [];

                if (trips.isEmpty) {
                  return const Center(
                    child: Text('No trips found'),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16.0),
                  itemCount: trips.length,
                  itemBuilder: (context, index) {
                    return _buildTripCard(context, trips[index]);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTripCard(BuildContext context, TripModel trip) {
    return FutureBuilder(
      future: _firestoreService.getUserById(trip.userId),
      builder: (context, userSnapshot) {
        final travelerName = userSnapshot.data?.name ?? 'Loading...';

        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          elevation: 2,
          child: InkWell(
            onTap: () {
              trip.travelerName = travelerName;
              Navigator.pushNamed(
                context,
                AppRoutes.tripDetail,
                arguments: trip,
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.blue.shade100,
                        child: Text(
                          travelerName.substring(0, 1).toUpperCase(),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              travelerName,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '${trip.fromCity} → ${trip.toCity}',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildInfoChip(
                        Icons.calendar_today,
                        '${trip.date.day}/${trip.date.month}/${trip.date.year}',
                      ),
                      _buildInfoChip(
                        Icons.scale,
                        '${trip.availableSpaceKg} kg',
                      ),
                      _buildInfoChip(
                        Icons.attach_money,
                        '${trip.pricePerKg}/kg',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoChip(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey.shade600),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }
}
