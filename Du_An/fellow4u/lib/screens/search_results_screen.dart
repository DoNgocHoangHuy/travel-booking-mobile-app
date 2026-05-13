import 'package:flutter/material.dart';
import '../constants/api_constants.dart';
import '../services/api_service.dart';
import '../theme.dart';

class SearchResultsScreen extends StatefulWidget {
  final String query;

  const SearchResultsScreen({Key? key, required this.query}) : super(key: key);

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _isLoading = true;
  List<dynamic> _guides = [];
  List<dynamic> _tours = [];

  final _api = ApiService();

  @override
  void initState() {
    super.initState();
    _searchController.text = widget.query;
    _fetchResults(widget.query);
  }

  Future<void> _fetchResults(String query) async {
    setState(() => _isLoading = true);
    try {
      final data = await _api.get(
        ApiConstants.search,
        queryParams: {'q': query},
      );
      setState(() {
        _guides = List.from(data['guides'] ?? []);
        _tours = List.from(data['tours'] ?? []);
        _tours.addAll(List.from(data['experiences'] ?? []));
        _isLoading = false;
      });
    } on ApiException catch (e) {
      debugPrint('Search error: ${e.message}');
      if (mounted) setState(() => _isLoading = false);
    } catch (e) {
      debugPrint('Search error: $e');
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showFiltersModal() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Container(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.close, color: AppTheme.textLight, size: 20),
                    ),
                    const Text('Filters', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(width: 20), // Balance the close icon
                  ],
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        alignment: Alignment.center,
                        child: const Text('Guides', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        alignment: Alignment.center,
                        child: const Text('Tours', style: TextStyle(color: AppTheme.textDark, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const Text('Date', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 8),
                TextField(
                  decoration: InputDecoration(
                    hintText: 'mm/dd/yy',
                    hintStyle: const TextStyle(color: AppTheme.textLight),
                    prefixIcon: const Icon(Icons.calendar_today, size: 18, color: AppTheme.textLight),
                    enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey.shade300)),
                    focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppTheme.primaryColor)),
                  ),
                ),
                const SizedBox(height: 24),
                const Text('Guide\'s Language', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _buildLanguageChip('Vietnamese', true),
                    _buildLanguageChip('English', false),
                    _buildLanguageChip('Korean', false),
                    _buildLanguageChip('Spanish', false),
                    _buildLanguageChip('French', false),
                  ],
                ),
                const SizedBox(height: 24),
                const Text('Fee', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 8),
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Fee',
                    hintStyle: const TextStyle(color: AppTheme.textLight),
                    prefixIcon: const Icon(Icons.attach_money, size: 18, color: AppTheme.textLight),
                    suffixText: '(\$/hour)',
                    suffixStyle: const TextStyle(color: AppTheme.textDark, fontSize: 12),
                    enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey.shade300)),
                    focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppTheme.primaryColor)),
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('APPLY FILTERS', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildLanguageChip(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isSelected ? AppTheme.primaryColor : Colors.grey.shade300),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? AppTheme.primaryColor : AppTheme.textDark,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          fontSize: 12,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppTheme.textDark),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: TextField(
                        controller: _searchController,
                        onSubmitted: (val) {
                          _fetchResults(val);
                        },
                        style: const TextStyle(fontSize: 16),
                        decoration: InputDecoration(
                          hintText: 'Where you want to explore',
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          suffixIcon: GestureDetector(
                            onTap: () { 
                              _searchController.clear();
                              _fetchResults('');
                            },
                            child: const Icon(Icons.cancel, color: Colors.grey, size: 20),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  GestureDetector(
                    onTap: _showFiltersModal,
                    child: const Icon(Icons.tune, color: AppTheme.textLight),
                  )
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: _isLoading 
              ? const Padding(padding: EdgeInsets.all(40), child: Center(child: CircularProgressIndicator()))
              : Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_guides.isNotEmpty) ...[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Guides in ${_searchController.text}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
                            const Text('SEE MORE', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.primaryColor)),
                          ],
                        ),
                        const SizedBox(height: 16),
                        _buildGuidesGrid(),
                        const SizedBox(height: 32),
                      ],
                      if (_tours.isNotEmpty) ...[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Tours & Experiences in ${_searchController.text}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
                            const Text('SEE MORE', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.primaryColor)),
                          ],
                        ),
                        const SizedBox(height: 16),
                        _buildToursList(),
                      ],
                      if (_guides.isEmpty && _tours.isEmpty)
                        const Center(child: Text('No results found.', style: TextStyle(color: Colors.grey, fontSize: 16))),
                    ],
                  ),
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildGuidesGrid() {
    if (_guides.isEmpty) return const SizedBox();

    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 20,
        childAspectRatio: 0.85,
      ),
      itemCount: _guides.length,
      itemBuilder: (context, index) {
        final guide = _guides[index];
        return GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, '/guide_profile', arguments: guide);
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    image: DecorationImage(
                      image: NetworkImage(guide['avatar']?.toString() ?? 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400&q=80'),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        bottom: 8,
                        left: 8,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: const [
                                Icon(Icons.star, color: Colors.amber, size: 12),
                                Icon(Icons.star, color: Colors.amber, size: 12),
                                Icon(Icons.star, color: Colors.amber, size: 12),
                                Icon(Icons.star, color: Colors.amber, size: 12),
                                Icon(Icons.star_half, color: Colors.amber, size: 12),
                              ],
                            ),
                            const Text('127 Reviews', style: TextStyle(color: Colors.white, fontSize: 10)),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(guide['name']?.toString() ?? 'Unknown', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              const SizedBox(height: 2),
              Row(
                children: [
                  const Icon(Icons.location_on, color: AppTheme.primaryColor, size: 12),
                  const SizedBox(width: 2),
                  Expanded(child: Text(guide['location']?.toString() ?? 'Unknown', style: const TextStyle(color: AppTheme.primaryColor, fontSize: 11), maxLines: 1, overflow: TextOverflow.ellipsis)),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildToursList() {
    if (_tours.isEmpty) return const SizedBox();
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: _tours.length,
      itemBuilder: (context, index) {
        final tour = _tours[index];
        final String title = tour['title']?.toString() ?? '';
        final String price = tour['price'] != null ? '\$${tour['price']}' : '\$200.00';
        final String image = tour['image_url']?.toString() ?? 'https://images.unsplash.com/photo-1555921015-5532091f6026?w=800&q=80';
        final int likes = tour['likes'] is int ? tour['likes'] : 0;
        final String duration = tour['duration']?.toString() ?? '1 day';

        return GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, '/tour_detail', arguments: tour);
          },
          child: Container(
            height: 260,
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade200),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                      image: DecorationImage(
                        image: NetworkImage(image),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          top: 10,
                          right: 10,
                          child: const Icon(Icons.bookmark_border, color: Colors.white),
                        ),
                        Positioned(
                          bottom: 10,
                          left: 10,
                          child: Row(
                            children: const [
                              Icon(Icons.star, color: Colors.amber, size: 14),
                              Icon(Icons.star, color: Colors.amber, size: 14),
                              Icon(Icons.star, color: Colors.amber, size: 14),
                              Icon(Icons.star, color: Colors.amber, size: 14),
                              Icon(Icons.star_half, color: Colors.amber, size: 14),
                              SizedBox(width: 4),
                              Text('1247 likes', style: TextStyle(color: Colors.white, fontSize: 12)),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          Icon(index == 1 ? Icons.favorite : Icons.favorite_border, color: AppTheme.primaryColor, size: 20),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: const [
                          Icon(Icons.calendar_today, size: 14, color: AppTheme.textLight),
                          SizedBox(width: 4),
                          Text('Jan 30, 2020', style: TextStyle(color: AppTheme.textLight, fontSize: 12)),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.schedule, size: 14, color: AppTheme.textLight),
                              const SizedBox(width: 4),
                              Text(duration, style: const TextStyle(color: AppTheme.textLight, fontSize: 12)),
                            ],
                          ),
                          Text(price, style: const TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold, fontSize: 16)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

