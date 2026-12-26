import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/auth/presentation/theme/book_theme.dart';
import '../../features/auth/presentation/widgets/book_button.dart';
import 'l10n.dart';

/// Lets the user move the map under a pin. Pops with the address as text.
class AddressPickerScreen extends StatefulWidget {
  const AddressPickerScreen({super.key});

  @override
  State<AddressPickerScreen> createState() => _AddressPickerScreenState();
}

class _AddressPickerScreenState extends State<AddressPickerScreen> {
  final _map = MapController();
  bool _loading = false;

  static const _damascus = LatLng(33.5138, 36.2765);

  static final _bounds = LatLngBounds(
    const LatLng(33.45, 36.20),
    const LatLng(33.58, 36.39),
  );

  static final _noise = RegExp(
    r'^(.*(governorate|محافظة).*|damascus|syria|syrian arab republic|'
    r'دمشق|سوريا|سورية|الجمهورية العربية السورية)$',
    caseSensitive: false,
  );

  static final _geocoder = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {'User-Agent': 'com.lubab.library'},
    ),
  );

  final _tileReset = StreamController<void>.broadcast();
  bool _tilesFailed = false;

  /// One street (or the place's name if it has none) and one area.
  static String _shortAddress(Map<String, dynamic> data) {
    final a = data['address'] as Map<String, dynamic>? ?? const {};
    final street = a['road'] ?? data['name'];
    final area = a['neighbourhood'] ?? a['quarter'] ?? a['suburb'];

    return [street, area]
        .whereType<String>()
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty && !_noise.hasMatch(s))
        .toSet() // remove repeats
        .join(', ');
  }

  void _retryTiles() {
    setState(() => _tilesFailed = false);
    _tileReset.add(null);
  }

  LatLng? _me;
  bool _locating = false;

  void _showMessage(String text) {
    ScaffoldMessenger.of(context)
      ..removeCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }


  Future<void> _locate({bool auto = false}) async {
    if (_locating) return;
    setState(() => _locating = true);
    LatLng? me;

    try {
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      final allowed =
          permission == LocationPermission.always ||
          permission == LocationPermission.whileInUse;

      if (allowed && await Geolocator.isLocationServiceEnabled()) {
        final position = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            timeLimit: Duration(seconds: 15),
          ),
        );
        me = LatLng(position.latitude, position.longitude);
      }
    } catch (e) {
      debugPrint('Location failed: $e');
    }

    if (!mounted) return;
    setState(() {
      _locating = false;
      _me = me ?? _me;
    });

    final inside = me != null && _bounds.contains(me);

    if (inside) {
      if (!auto || _map.camera.center == _damascus) _map.move(me, 17);
    } else if (!auto) {
      _showMessage(
        me == null
            ? context.l10n.locationUnavailable
            : context.l10n.outsideDamascus,
      );
    }
  }

  @override
  void dispose() {
    _map.dispose();
    _tileReset.close();
    super.dispose();
  }

  Future<void> _confirm() async {
    setState(() => _loading = true);
    // The point under the pin
    final point = _map.camera.center;
    // Ask for the address in the app's language
    final language = Localizations.localeOf(context).languageCode;
    String? address;

    try {
      final response = await _geocoder.get<Map<String, dynamic>>(
        'https://nominatim.openstreetmap.org/reverse',
        queryParameters: {
          'format': 'jsonv2',
          'lat': point.latitude,
          'lon': point.longitude,
          'zoom': 18, // building level
          'accept-language': language,
        },
      );
      address = _shortAddress(response.data ?? const {});
    } catch (e) {
      debugPrint('Geocoding failed: $e');
    }

    if (!mounted) return;
    setState(() => _loading = false);

    if (address == null || address.isEmpty) {
      _showMessage(context.l10n.addressLookupFailed);
      return;
    }
    Navigator.of(context).pop(address);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final me = _me;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.chooseOnMap)),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              alignment: Alignment.center,
              children: [
                FlutterMap(
                  mapController: _map,
                  options: MapOptions(
                    initialCenter: _damascus,
                    initialZoom: 15,
                    minZoom: 13.5,
                    cameraConstraint: CameraConstraint.contain(bounds: _bounds),
                    onMapReady: () => _locate(auto: true),
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.lubab.library',
                      reset: _tileReset.stream,
                      evictErrorTileStrategy: EvictErrorTileStrategy.dispose,
                      errorTileCallback: (_, _, _) {
                        if (mounted && !_tilesFailed) {
                          setState(() => _tilesFailed = true);
                        }
                      },
                      tileBuilder: (context, child, tile) =>
                          tile.loadFinishedAt != null && !tile.loadError
                          ? child
                          : DecoratedBox(
                              decoration: BoxDecoration(
                                color: BookColors.paperLight,
                                border: Border.all(
                                  color: BookColors.border,
                                  width: 0.5,
                                ),
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.map_outlined,
                                  color: BookColors.border,
                                ),
                              ),
                            ),
                    ),
                    if (me != null)
                      MarkerLayer(
                        markers: [
                          Marker(
                            point: me,
                            width: 22,
                            height: 22,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: Colors.blue,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 3,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
                const IgnorePointer(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 40),
                    child: Icon(
                      Icons.location_pin,
                      size: 40,
                      color: BookColors.terracotta,
                    ),
                  ),
                ),
                if (_tilesFailed)
                  Positioned(
                    top: 12,
                    left: 12,
                    right: 12,
                    child: Card(
                      color: BookColors.paperLight,
                      child: ListTile(
                        leading: const Icon(
                          Icons.wifi_off,
                          color: BookColors.terracotta,
                        ),
                        title: Text(
                          l10n.mapLoadFailed,
                          style: BookText.sans(size: 14, color: BookColors.ink),
                        ),
                        trailing: TextButton(
                          onPressed: _retryTiles,
                          child: Text(l10n.retry),
                        ),
                      ),
                    ),
                  ),
                Positioned(
                  left: 8,
                  bottom: 8,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: BookColors.paperLight.withValues(alpha: 0.85),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      child: Text(
                        '\u00a9 OpenStreetMap contributors',
                        textDirection: TextDirection.ltr,
                        style: BookText.sans(size: 11, color: BookColors.muted),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 12,
                  bottom: 12,
                  child: FloatingActionButton.small(
                    tooltip: l10n.myLocation,
                    backgroundColor: BookColors.paperLight,
                    foregroundColor: BookColors.teal,
                    onPressed: _locating ? null : _locate,
                    child: _locating
                        ? const SizedBox.square(
                            dimension: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.my_location),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            color: BookColors.paperLight,
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.pinHint,
                      textAlign: TextAlign.center,
                      style: BookText.sans(size: 14, color: BookColors.ink),
                    ),
                    const SizedBox(height: 12),
                    BookButton(
                      label: l10n.confirmAddress,
                      loading: _loading,
                      onPressed: _confirm,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}