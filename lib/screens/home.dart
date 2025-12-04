import 'package:cross_app_cw/providers/locale_provider.dart';
import 'package:cross_app_cw/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import 'add_hike.dart';
import '../db/app_db.dart';
import 'show_hike.dart';
import '../models/hike.dart';

// Drawer Widget for Settings
class AppDrawer extends StatelessWidget {
  const AppDrawer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final localeProvider = Provider.of<LocaleProvider>(context);

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
            ),
            child: Text(
              AppLocalizations.of(context)!.settings,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onPrimary,
                fontSize: 24,
              ),
            ),
          ),
          SwitchListTile(
            title: Text(AppLocalizations.of(context)!.darkMode),
            value: themeProvider.darkTheme,
            onChanged: (bool value) {
              themeProvider.setDarkTheme(value);
            },
            secondary: const Icon(Icons.brightness_6),
          ),
          ListTile(
            leading: const Icon(Icons.language),
            title: Text(AppLocalizations.of(context)!.language),
            trailing: DropdownButton<Locale>(
              value: localeProvider.locale ?? const Locale('en'),
              icon: const Icon(Icons.arrow_drop_down),
              items: const [
                DropdownMenuItem(
                  value: Locale('en'),
                  child: Text('English'),
                ),
                DropdownMenuItem(
                  value: Locale('vi'),
                  child: Text('Tiếng Việt'),
                ),
              ],
              onChanged: (Locale? newLocale) {
                if (newLocale != null) {
                  localeProvider.setLocale(newLocale);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

class HikeListItem extends StatelessWidget {
  final String title;
  final String location;
  final String date;
  final VoidCallback onTap;

  const HikeListItem({
    Key? key,
    required this.title,
    required this.location,
    required this.date,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 0.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.0),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8.0),
              Row(
                children: [
                  const Icon(Icons.location_on, size: 16.0, color: Colors.grey),
                  const SizedBox(width: 4.0),
                  Text(
                    location,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[700]),
                  ),
                ],
              ),
              const SizedBox(height: 4.0),
              Row(
                children: [
                  const Icon(Icons.calendar_today, size: 16.0, color: Colors.grey),
                  const SizedBox(width: 4.0),
                  Text(
                    date,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[700]),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  late DatabaseHelper _dbHelper;

  List<Hike> _hikes = [];
  List<Hike> _filteredHikes = [];

  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _dbHelper = DatabaseHelper.instance;
    _loadHikes();

    _searchController.addListener(_filterHikes);
  }

  Future<void> _loadHikes() async {
    final hikes = await _dbHelper.getAllHikes();
    setState(() {
      _hikes = hikes;
      _filteredHikes = List.from(_hikes);
    });
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterHikes);
    _searchController.dispose();
    super.dispose();
  }

  void _filterHikes() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredHikes = _hikes.where((hike) {
        final name = hike.name.toLowerCase();
        final location = hike.location.toLowerCase();
        return name.contains(query) || location.contains(query);
      }).toList();
    });
  }

  void _onHikeTapped(Hike hike) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ShowHikePage(hike: hike),
      ),
    );

    if (result == 'deleted' || result is Hike) {
      await _loadHikes();

      if (context.mounted) {
        if (result == 'deleted') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Hike deleted.')),
          );
        } else if (result is Hike) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Hike "${result.name}" updated.')),
          );
        }
      }
    }
  }

  void _onAddHikePressed() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddHikePage()),
    );

    if (result != null && result is Map<String, dynamic>) {
      await _loadHikes();

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Added new hike "${result['name']}".')),
        );
      }
    }
  }

  Future<void> _resetDatabase() async {
    final bool? confirmReset = await showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Confirm Reset'),
          content: const Text('Are you sure you want to DELETE ALL hike data? This action cannot be undone.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('DELETE', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );

    if (confirmReset == true) {
      await _dbHelper.deleteAllHikes();
      await _loadHikes();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('All data has been deleted.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.appTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_forever),
            tooltip: AppLocalizations.of(context)!.resetDatabaseTooltip,
            onPressed: _resetDatabase,
          ),
        ],
      ),
      drawer: const AppDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceVariant,
                borderRadius: BorderRadius.circular(28.0),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: AppLocalizations.of(context)!.searchHint,
                  border: InputBorder.none,
                  prefixIcon: Icon(Icons.search, color: Theme.of(context).colorScheme.onSurfaceVariant),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                    icon: Icon(Icons.clear, color: Theme.of(context).colorScheme.onSurfaceVariant),
                    onPressed: () {
                      _searchController.clear();
                    },
                  )
                      : null,
                ),
              ),
            ),
            const SizedBox(height: 16.0),
            Expanded(
              child: _filteredHikes.isEmpty
                  ? Center(
                child: Text(
                  _searchController.text.isEmpty
                      ? AppLocalizations.of(context)!.noHikesYet
                      : AppLocalizations.of(context)!.noHikesFound,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              )
                  : ListView.builder(
                itemCount: _filteredHikes.length,
                itemBuilder: (context, index) {
                  final hike = _filteredHikes[index];

                  String formattedDate;
                  try {
                    formattedDate = DateFormat('dd/MM/yyyy').format(hike.date);
                  } catch (e) {
                    formattedDate = 'Invalid date';
                  }

                  return HikeListItem(
                    title: hike.name,
                    location: hike.location,
                    date: formattedDate,
                    onTap: () => _onHikeTapped(hike),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _onAddHikePressed,
        tooltip: 'Add new hike',
        child: const Icon(Icons.add),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        foregroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      ),
    );
  }
}
