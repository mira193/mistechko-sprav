import 'dart:math';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:home_widget/home_widget.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: 'AIzaSyClCgNXtrrB7IkRlIrPmGbaoBDdMpa-1yw',
        appId: '1:860763386788:android:68d46e8843f519c4e70731',
        messagingSenderId: '860763386788',
        projectId: 'mistechko-sprav',
        storageBucket: 'mistechko-sprav.firebasestorage.app',
      ),
    );
    FirebaseFirestore.instance.settings = const Settings(
      persistenceEnabled: true,
    );
  } catch (e) {
    debugPrint('Firebase init error: $e');
  }
  runApp(const MistechkoApp());
}

// ======================= ТЕМИ =======================
class AppPalette {
  final String id;
  final String name;
  final Color bg;
  final Color card;
  final Color ink;
  final Color muted;
  final Color accent;
  final Color gold;
  final bool isDark;

  const AppPalette({
    required this.id,
    required this.name,
    required this.bg,
    required this.card,
    required this.ink,
    required this.muted,
    required this.accent,
    required this.gold,
    this.isDark = false,
  });
}

const List<AppPalette> kPalettes = [
  AppPalette(
    id: 'parchment',
    name: 'Пергамент',
    bg: Color(0xFFF6EFE4),
    card: Color(0xFFFFFCF7),
    ink: Color(0xFF332922),
    muted: Color(0xFF7D6E62),
    accent: Color(0xFFC46D45),
    gold: Color(0xFFD99B26),
  ),
  AppPalette(
    id: 'sage',
    name: 'Шавлія',
    bg: Color(0xFFEFF3EC),
    card: Color(0xFFFAFBF8),
    ink: Color(0xFF263329),
    muted: Color(0xFF637366),
    accent: Color(0xFF547A5E),
    gold: Color(0xFFC9962B),
  ),
  AppPalette(
    id: 'twilight',
    name: 'Сутінки',
    bg: Color(0xFF1A1E29),
    card: Color(0xFF242A38),
    ink: Color(0xFFF3EBDD),
    muted: Color(0xFFA0A8BA),
    accent: Color(0xFFE09F5A),
    gold: Color(0xFFF2C15A),
    isDark: true,
  ),
  AppPalette(
    id: 'lilac',
    name: 'Бузок',
    bg: Color(0xFFF3EFF6),
    card: Color(0xFFFDFBFE),
    ink: Color(0xFF2E2636),
    muted: Color(0xFF756A80),
    accent: Color(0xFF83629E),
    gold: Color(0xFFD69A32),
  ),
  AppPalette(
    id: 'coffee',
    name: 'Кава',
    bg: Color(0xFFEFE6DC),
    card: Color(0xFFFAF5EE),
    ink: Color(0xFF2D211B),
    muted: Color(0xFF7A665B),
    accent: Color(0xFF8C5336),
    gold: Color(0xFFD4922A),
  ),
];

// ======================= САМОЦВІТИ ТА ЮВЕЛІРКА =======================
class GemType {
  final String id;
  final String name;
  final Color color;
  final Color highlight;

  const GemType(this.id, this.name, this.color, this.highlight);
}

const List<GemType> kGemTypes = [
  GemType('ruby', 'Рубін', Color(0xFFC81D3A), Color(0xFFFF7A8F)),
  GemType('amethyst', 'Аметист', Color(0xFF7E42A8), Color(0xFFD4A5FF)),
  GemType('emerald', 'Смарагд', Color(0xFF188A55), Color(0xFF7BF0B5)),
  GemType('sapphire', 'Сапфір', Color(0xFF234EA8), Color(0xFF88B4FF)),
  GemType('topaz', 'Топаз', Color(0xFFD98B1E), Color(0xFFFFDF8A)),
];

class GemSocket {
  final String id;
  final String gemId;
  final double relX; // 0.0 .. 1.0
  final double relY; // 0.0 .. 1.0
  final double size;

  const GemSocket(this.id, this.gemId, this.relX, this.relY, {this.size = 38});
}

class JewelryPiece {
  final String id;
  final String name;
  final String subtitle;
  final List<GemSocket> sockets;

  const JewelryPiece({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.sockets,
  });
}

const List<JewelryPiece> kJewelryPieces = [
  JewelryPiece(
    id: 'heart_pendant',
    name: 'Кулон «Серце Містечка»',
    subtitle: 'Вінтажна золота оправа з рубіном у центрі',
    sockets: [
      GemSocket('hp_1', 'ruby', 0.50, 0.50, size: 46),
      GemSocket('hp_2', 'amethyst', 0.30, 0.32),
      GemSocket('hp_3', 'amethyst', 0.70, 0.32),
      GemSocket('hp_4', 'emerald', 0.24, 0.54),
      GemSocket('hp_5', 'emerald', 0.76, 0.54),
      GemSocket('hp_6', 'ruby', 0.36, 0.72),
      GemSocket('hp_7', 'ruby', 0.64, 0.72),
      GemSocket('hp_8', 'topaz', 0.50, 0.22, size: 34),
    ],
  ),
  JewelryPiece(
    id: 'evening_ring',
    name: 'Каблучка «Вечірня Зоря»',
    subtitle: 'Тонке золото з глибоким сапфіром і топазами',
    sockets: [
      GemSocket('er_1', 'sapphire', 0.50, 0.48, size: 48),
      GemSocket('er_2', 'topaz', 0.25, 0.48),
      GemSocket('er_3', 'topaz', 0.75, 0.48),
      GemSocket('er_4', 'amethyst', 0.36, 0.28, size: 34),
      GemSocket('er_5', 'amethyst', 0.64, 0.28, size: 34),
      GemSocket('er_6', 'emerald', 0.50, 0.74, size: 34),
    ],
  ),
  JewelryPiece(
    id: 'winter_brooch',
    name: 'Брошка «Зимовий Світанок»',
    subtitle: 'Ажурна зірка зі смарагдами та сапфірами',
    sockets: [
      GemSocket('wb_1', 'emerald', 0.50, 0.50, size: 46),
      GemSocket('wb_2', 'sapphire', 0.50, 0.20),
      GemSocket('wb_3', 'sapphire', 0.50, 0.80),
      GemSocket('wb_4', 'ruby', 0.22, 0.50),
      GemSocket('wb_5', 'ruby', 0.78, 0.50),
      GemSocket('wb_6', 'topaz', 0.30, 0.30, size: 32),
      GemSocket('wb_7', 'topaz', 0.70, 0.30, size: 32),
      GemSocket('wb_8', 'amethyst', 0.30, 0.70, size: 32),
      GemSocket('wb_9', 'amethyst', 0.70, 0.70, size: 32),
    ],
  ),
];

// ======================= ЛОКАЦІЇ ТА НАЛІПКИ =======================
class BuildingItem {
  final String id;
  final String name;
  final int cost;
  final String assetPath;
  final IconData fallbackIcon;

  const BuildingItem(
    this.id,
    this.name,
    this.cost,
    this.assetPath,
    this.fallbackIcon,
  );
}

class LocationData {
  final String id;
  final String name;
  final String subtitle;
  final String bgAsset;
  final List<Color> fallbackGradient;
  final List<BuildingItem> items;

  const LocationData({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.bgAsset,
    required this.fallbackGradient,
    required this.items,
  });
}

const List<LocationData> kLocations = [
  LocationData(
    id: 'evening_street',
    name: 'Вечірня Вулиця',
    subtitle: 'Бруківка, теплі вікна й аромат свіжої випічки',
    bgAsset: 'assets/locations/evening_street_bg.png',
    fallbackGradient: [Color(0xFF232B42), Color(0xFF4A3B52), Color(0xFF8A5A4A)],
    items: [
      BuildingItem('es_lanterns', 'Старовинні ліхтарі', 20, 'assets/locations/es_lanterns.png', Icons.light),
      BuildingItem('es_cats', 'Котики на підвіконні', 25, 'assets/locations/es_cats.png', Icons.pets),
      BuildingItem('es_bench', 'Лавка під липою', 35, 'assets/locations/es_bench.png', Icons.weekend),
      BuildingItem('es_flowers', 'Квіткові вазони', 40, 'assets/locations/es_flowers.png', Icons.local_florist),
      BuildingItem('es_cafe', 'Кав\'ярня «Зоря»', 65, 'assets/locations/es_cafe.png', Icons.local_cafe),
      BuildingItem('es_bookshop', 'Книгарня на розі', 85, 'assets/locations/es_bookshop.png', Icons.menu_book),
      BuildingItem('es_bakery', 'Пекарня з круасанами', 110, 'assets/locations/es_bakery.png', Icons.bakery_dining),
      BuildingItem('es_tower', 'Вежа з годинником', 160, 'assets/locations/es_tower.png', Icons.account_balance),
    ],
  ),
  LocationData(
    id: 'quiet_embankment',
    name: 'Тиха Набережна',
    subtitle: 'Відблиски ліхтарів на воді й тихі човники',
    bgAsset: 'assets/locations/quiet_embankment_bg.png',
    fallbackGradient: [Color(0xFF1A2D3D), Color(0xFF2E5266), Color(0xFF537A82)],
    items: [
      BuildingItem('qe_fireflies', 'Світлячки над водою', 20, 'assets/locations/qe_fireflies.png', Icons.auto_awesome),
      BuildingItem('qe_reeds', 'Очерет і латаття', 30, 'assets/locations/qe_reeds.png', Icons.grass),
      BuildingItem('qe_pier', 'Дерев\'яний причал', 45, 'assets/locations/qe_pier.png', Icons.anchor),
      BuildingItem('qe_boat', 'Човник із ліхтариком', 60, 'assets/locations/qe_boat.png', Icons.directions_boat),
      BuildingItem('qe_gazebo', 'Альтанка для чаю', 80, 'assets/locations/qe_gazebo.png', Icons.holiday_village),
      BuildingItem('qe_willow', 'Плакуча верба', 95, 'assets/locations/qe_willow.png', Icons.park),
      BuildingItem('qe_bridge', 'Кам\'яний місток', 130, 'assets/locations/qe_bridge.png', Icons.architecture),
      BuildingItem('qe_lighthouse', 'Маяк на мисі', 180, 'assets/locations/qe_lighthouse.png', Icons.cell_tower),
    ],
  ),
  LocationData(
    id: 'winter_square',
    name: 'Зимова Площа',
    subtitle: 'Тихий сніг, гірлянди й теплий глінтвейн',
    bgAsset: 'assets/locations/winter_square_bg.png',
    fallbackGradient: [Color(0xFF1E263B), Color(0xFF394B6E), Color(0xFF6B7F9E)],
    items: [
      BuildingItem('ws_garlands', 'Теплі гірлянди', 25, 'assets/locations/ws_garlands.png', Icons.flare),
      BuildingItem('ws_snowman', 'Сніговик у шарфі', 30, 'assets/locations/ws_snowman.png', Icons.ac_unit),
      BuildingItem('ws_cocoa', 'Ятка з какао', 55, 'assets/locations/ws_cocoa.png', Icons.coffee),
      BuildingItem('ws_postbox', 'Святкова пошта', 70, 'assets/locations/ws_postbox.png', Icons.markunread_mailbox),
      BuildingItem('ws_rink', 'Затишна ковзанка', 95, 'assets/locations/ws_rink.png', Icons.ice_skating),
      BuildingItem('ws_carousel', 'Вінтажна карусель', 125, 'assets/locations/ws_carousel.png', Icons.attractions),
      BuildingItem('ws_fountain', 'Крижаний фонтан', 145, 'assets/locations/ws_fountain.png', Icons.water_drop),
      BuildingItem('ws_tree', 'Головна ялинка', 180, 'assets/locations/ws_tree.png', Icons.forest),
    ],
  ),
];

const List<String> kStickerTitles = [
  'Горнятко какао', 'Теплий плед', 'Свічка з корицею', 'Круасан',
  'Клубок пряжі', 'В\'язані шкарпетки', 'Записник', 'Чорнильна ручка',
  'Рудий котик', 'Сонна сова', 'Їжачок у шарфі', 'Лисичка з ліхтарем',
  'Білочка з горіхом', 'Горобчик', 'Кіт-бібліотекар', 'Щеня на лавці',
  'Старий ліхтар', 'Ключ від вежі', 'Поштова листівка', 'Вінтажний велосипед',
  'Парасолька', 'Вивіска кав\'ярні', 'Кам\'яна бруківка', 'Флюгер на даху',
  'Падаюча зірка', 'Півмісяць', 'Компас мрій', 'Скляна куля зі снігом',
  'Кишеньковий годинник', 'Магічний ліхтарик', 'Золотий жолудь', 'Серце містечка',
];

// ======================= ГОЛОВНИЙ ДОДАТОК =======================
class MistechkoApp extends StatefulWidget {
  const MistechkoApp({super.key});

  @override
  State<MistechkoApp> createState() => _MistechkoAppState();
}

class _MistechkoAppState extends State<MistechkoApp> {
  String _themeId = 'parchment';

  @override
  void initState() {
    super.initState();
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _themeId = prefs.getString('theme_id') ?? 'parchment';
    });
  }

  Future<void> _setTheme(String id) async {
    setState(() => _themeId = id);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('theme_id', id);
  }

  @override
  Widget build(BuildContext context) {
    final palette = kPalettes.firstWhere(
      (p) => p.id == _themeId,
      orElse: () => kPalettes.first,
    );

    return MaterialApp(
      title: 'Містечко Справ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: palette.isDark ? Brightness.dark : Brightness.light,
        scaffoldBackgroundColor: palette.bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: palette.accent,
          brightness: palette.isDark ? Brightness.dark : Brightness.light,
          surface: palette.card,
        ),
        textTheme: GoogleFonts.mulishTextTheme(
          ThemeData(brightness: palette.isDark ? Brightness.dark : Brightness.light).textTheme,
        ).apply(bodyColor: palette.ink, displayColor: palette.ink),
        useMaterial3: true,
      ),
      home: HomeShell(palette: palette, onThemeChanged: _setTheme),
    );
  }
}

class HomeShell extends StatefulWidget {
  final AppPalette palette;
  final ValueChanged<String> onThemeChanged;

  const HomeShell({
    super.key,
    required this.palette,
    required this.onThemeChanged,
  });

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _tabIndex = 0;
  int _selectedLocationIdx = 0;
  int _selectedJewelryIdx = 0;
  int _albumSpread = 0;

  final _db = FirebaseFirestore.instance;
  DocumentReference> get _progressRef =>
      _db.collection('users').doc('default_user').collection('meta').doc('progress');
  CollectionReference> get _tasksRef =>
      _db.collection('users').doc('default_user').collection('tasks');

  int _sparks = 15;
  int _completedCount = 0;
  int _freeEnvelopes = 0;
  Set<String> _builtIds = {};
  Set<int> _stickers = {};
  Map<String, int> _gems = {
    'ruby': 2,
    'amethyst': 2,
    'emerald': 1,
    'sapphire': 1,
    'topaz': 1,
  };
  Set<String> _filledSockets = {};

  @override
  void initState() {
    super.initState();
    _listenProgress();
    _listenTasksForWidget();
  }

  void _listenProgress() {
    _progressRef.snapshots().listen((snap) {
      if (!snap.exists) {
        _progressRef.set({
          'sparks': _sparks,
          'completedCount': _completedCount,
          'freeEnvelopes': _freeEnvelopes,
          'builtIds': _builtIds.toList(),
          'stickers': _stickers.toList(),
          'gems': _gems,
          'filledSockets': _filledSockets.toList(),
        });
        return;
      }
      final data = snap.data()!;
      final rawGems = data['gems'] as Map<String, dynamic>?;
      setState(() {
        _sparks = (data['sparks'] ?? 15) as int;
        _completedCount = (data['completedCount'] ?? 0) as int;
        _freeEnvelopes = (data['freeEnvelopes'] ?? 0) as int;
        _builtIds = Set<String>.from(data['builtIds'] ?? []);
        _stickers = Set<int>.from(data['stickers'] ?? []);
        if (rawGems != null) {
          _gems = rawGems.map((k, v) => MapEntry(k, (v as num).toInt()));
        }
        _filledSockets = Set<String>.from(data['filledSockets'] ?? []);
      });
    }, onError: (e) => debugPrint('Progress listen error: $e'));
  }

  void _listenTasksForWidget() {
    _tasksRef.where('done', isEqualTo: false).snapshots().listen((snap) async {
      final titles = snap.docs
          .take(5)
          .map((d) => '• ${(d.data()['title'] ?? '')}')
          .join('\n');
      try {
        await HomeWidget.saveWidgetData<String>(
          'tasks_text',
          titles.isEmpty ? 'Усе спокійно ✨\nДодайте нову справу' : titles,
        );
        await HomeWidget.saveWidgetData<String>('sparks_text', '$_sparks ✨');
        await HomeWidget.updateWidget(androidName: 'MistechkoWidgetProvider');
      } catch (e) {
        debugPrint('Widget update skipped: $e');
      }
    });
  }

  Future<void> _updateProgress({
    int? sparksDelta,
    int? completedDelta,
    int? envelopesDelta,
    String? addBuiltId,
    int? addStickerIdx,
    Map<String, int>? gemsDelta,
    String? addFilledSocket,
  }) async {
    final newSparks = _sparks + (sparksDelta ?? 0);
    final newCompleted = _completedCount + (completedDelta ?? 0);
    int bonusEnvelope = 0;
    if (completedDelta != null && completedDelta > 0 && newCompleted % 5 == 0) {
      bonusEnvelope = 1;
    }
    final newEnvelopes = _freeEnvelopes + (envelopesDelta ?? 0) + bonusEnvelope;
    final newBuilt = {..._builtIds, if (addBuiltId != null) addBuiltId};
    final newStickers = {..._stickers, if (addStickerIdx != null) addStickerIdx};
    final newGems = Map<String, int>.from(_gems);
    if (gemsDelta != null) {
      gemsDelta.forEach((k, v) {
        newGems[k] = (newGems[k] ?? 0) + v;
      });
    }
    final newSockets = {..._filledSockets, if (addFilledSocket != null) addFilledSocket};

    setState(() {
      _sparks = newSparks;
      _completedCount = newCompleted;
      _freeEnvelopes = newEnvelopes;
      _builtIds = newBuilt;
      _stickers = newStickers;
      _gems = newGems;
      _filledSockets = newSockets;
    });

    await _progressRef.set({
      'sparks': newSparks,
      'completedCount': newCompleted,
      'freeEnvelopes': newEnvelopes,
      'builtIds': newBuilt.toList(),
      'stickers': newStickers.toList(),
      'gems': newGems,
      'filledSockets': newSockets.toList(),
    }, SetOptions(merge: true));

    if (bonusEnvelope > 0 && mounted) {
      _showToast('5 справ виконано! Ви отримали безкоштовний конверт ✉️');
    }
  }

  void _showToast(String msg) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _openAddTaskSheet() {
    final controller = TextEditingController();
    DateTime? selectedDate;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: widget.palette.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Нова справа',
                    style: GoogleFonts.cormorantGaramond(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: widget.palette.ink,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: controller,
                    autofocus: true,
                    decoration: InputDecoration(
                      hintText: 'Що потрібно зробити або не забути?',
                      filled: true,
                      fillColor: widget.palette.bg,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      OutlinedButton.icon(
                        onPressed: () async {
                          final picked = await showDatePicker(
                            context: ctx,
                            initialDate: DateTime.now(),
                            firstDate: DateTime.now().subtract(const Duration(days: 1)),
                            lastDate: DateTime.now().add(const Duration(days: 365)),
                          );
                          if (picked != null) {
                            setSheetState(() => selectedDate = picked);
                          }
                        },
                        icon: const Icon(Icons.calendar_today, size: 18),
                        label: Text(
                          selectedDate == null
                              ? 'Без дати'
                              : DateFormat('dd.MM.yyyy').format(selectedDate!),
                        ),
                      ),
                      if (selectedDate != null)
                        IconButton(
                          icon: const Icon(Icons.close, size: 18),
                          onPressed: () => setSheetState(() => selectedDate = null),
                        ),
                      const Spacer(),
                      FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: widget.palette.accent,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () async {
                          final text = controller.text.trim();
                          if (text.isEmpty) return;
                          Navigator.pop(ctx);
                          await _tasksRef.add({
                            'title': text,
                            'done': false,
                            'deadline': selectedDate != null
                                ? Timestamp.fromDate(selectedDate!)
                                : null,
                            'createdAt': FieldValue.serverTimestamp(),
                          });
                          await _updateProgress(sparksDelta: 1);
                          _showToast('Записано! +1 ✨');
                        },
                        child: const Text('Додати (+1 ✨)'),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _openThemePicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: widget.palette.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Кольорова тема',
              style: GoogleFonts.cormorantGaramond(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: kPalettes.map((p) {
                final selected = p.id == widget.palette.id;
                return ChoiceChip(
                  selected: selected,
                  label: Text(p.name),
                  avatar: CircleAvatar(backgroundColor: p.accent, radius: 8),
                  onSelected: (_) {
                    widget.onThemeChanged(p.id);
                    Navigator.pop(ctx);
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: p.bg,
        elevation: 0,
        title: Text(
          'Містечко Справ',
          style: GoogleFonts.cormorantGaramond(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: p.ink,
          ),
        ),
        actions: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: p.card,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: p.gold.withValues(alpha: 0.4)),
            ),
            child: Text(
              '$_sparks ✨',
              style: TextStyle(fontWeight: FontWeight.bold, color: p.gold),
            ),
          ),
          IconButton(
            icon: Icon(Icons.palette_outlined, color: p.ink),
            tooltip: 'Кольори',
            onPressed: _openThemePicker,
          ),
        ],
      ),
      body: IndexedStack(
        index: _tabIndex,
        children: [
          _buildTasksTab(),
          _buildLocationsTab(),
          _buildJewelryTab(),
          _buildAlbumTab(),
        ],
      ),
      floatingActionButton: _tabIndex == 0
          ? FloatingActionButton.extended(
              onPressed: _openAddTaskSheet,
              backgroundColor: p.accent,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.add),
              label: const Text('Справа'),
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        backgroundColor: p.card,
        indicatorColor: p.accent.withValues(alpha: 0.18),
        onDestinationSelected: (i) => setState(() => _tabIndex = i),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.checklist_rounded),
            label: 'Задачі',
          ),
          const NavigationDestination(
            icon: Icon(Icons.location_city_rounded),
            label: 'Містечко',
          ),
          const NavigationDestination(
            icon: Icon(Icons.diamond_outlined),
            label: 'Майстерня',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: _freeEnvelopes > 0,
              label: Text('$_freeEnvelopes'),
              child: const Icon(Icons.auto_stories_rounded),
            ),
            label: 'Альбом',
          ),
        ],
      ),
    );
  }

  // ======================= ВКЛАДКА 1: ЗАДАЧІ =======================
  Widget _buildTasksTab() {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          TabBar(
            labelColor: widget.palette.accent,
            unselectedLabelColor: widget.palette.muted,
            indicatorColor: widget.palette.accent,
            tabs: const [
              Tab(text: 'Без дати'),
              Tab(text: 'Дедлайни'),
            ],
          ),
          Expanded(
            child: StreamBuilder<QuerySnapshot>>(
              stream: _tasksRef.orderBy('createdAt', descending: true).snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final docs = snapshot.data!.docs;
                final undated = docs.where((d) => d.data()['deadline'] == null).toList();
                final dated = docs.where((d) => d.data()['deadline'] != null).toList();

                return TabBarView(
                  children: [
                    _buildTaskList(undated, isDated: false),
                    _buildTaskList(dated, isDated: true),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskList(
    List<QueryDocumentSnapshot>> docs, {
    required bool isDated,
  }) {
    if (docs.isEmpty) {
      return Center(
        child: Text(
          isDated
              ? 'Поки немає справ із дедлайнами ✨'
              : 'Тут можна вільно складати думки та ідеї ✨',
          style: TextStyle(color: widget.palette.muted),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 90),
      itemCount: docs.length,
      itemBuilder: (ctx, i) {
        final doc = docs[i];
        final data = doc.data();
        final done = (data['done'] ?? false) as bool;
        final title = (data['title'] ?? '') as String;
        final ts = data['deadline'] as Timestamp?;
        final deadline = ts?.toDate();
        final now = DateTime.now();
        final todayStart = DateTime(now.year, now.month, now.day);
        final isOverdue = !done && deadline != null && deadline.isBefore(todayStart);

        return Card(
          color: widget.palette.card,
          margin: const EdgeInsets.only(bottom: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: isOverdue
                ? BorderSide(color: widget.palette.gold, width: 1.4)
                : BorderSide.none,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                  leading: Checkbox(
                    value: done,
                    activeColor: widget.palette.accent,
                    onChanged: (val) async {
                      final newDone = val ?? false;
                      await doc.reference.update({'done': newDone});
                      if (newDone) {
                        final onTime = deadline != null && !isOverdue;
                        final reward = onTime ? 8 : 5;
                        final droppedGem = kGemTypes[Random().nextInt(kGemTypes.length)];
                        final gemCount = onTime ? 2 : 1;
                        await _updateProgress(
                          sparksDelta: reward,
                          completedDelta: 1,
                          gemsDelta: {droppedGem.id: gemCount},
                        );
                        _showToast('+$reward ✨ та +$gemCount ${droppedGem.name} 💎');
                      }
                    },
                  ),
                  title: Text(
                    title,
                    style: TextStyle(
                      decoration: done ? TextDecoration.lineThrough : null,
                      color: done ? widget.palette.muted : widget.palette.ink,
                    ),
                  ),
                  subtitle: deadline != null
                      ? Text(
                          DateFormat('dd.MM.yyyy').format(deadline),
                          style: TextStyle(
                            color: isOverdue ? widget.palette.gold : widget.palette.muted,
                            fontWeight: isOverdue ? FontWeight.bold : FontWeight.normal,
                          ),
                        )
                      : null,
                  trailing: IconButton(
                    icon: Icon(Icons.delete_outline, color: widget.palette.muted, size: 20),
                    onPressed: () => doc.reference.delete(),
                  ),
                ),
                if (isOverdue)
                  Padding(
                    padding: const EdgeInsets.only(left: 16, right: 12, bottom: 8),
                    child: Wrap(
                      spacing: 8,
                      children: [
                        ActionChip(
                          label: const Text('На завтра'),
                          onPressed: () {
                            final tomorrow = todayStart.add(const Duration(days: 1));
                            doc.reference.update({'deadline': Timestamp.fromDate(tomorrow)});
                          },
                        ),
                        ActionChip(
                          label: const Text('Прибрати дату'),
                          onPressed: () => doc.reference.update({'deadline': null}),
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

  // ======================= ВКЛАДКА 2: МІСТЕЧКО =======================
  Widget _buildLocationsTab() {
    final loc = kLocations[_selectedLocationIdx];
    final p = widget.palette;

    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: List.generate(kLocations.length, (i) {
              final l = kLocations[i];
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(l.name),
                  selected: _selectedLocationIdx == i,
                  onSelected: (_) => setState(() => _selectedLocationIdx = i),
                ),
              );
            }),
          ),
        ),
        Expanded(
          flex: 5,
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: loc.fallbackGradient,
              ),
            ),
            child: InteractiveViewer(
              minScale: 1.0,
              maxScale: 2.5,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    loc.bgAsset,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              loc.name,
                              style: GoogleFonts.cormorantGaramond(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              loc.subtitle,
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: Colors.white70),
                            ),
                            const SizedBox(height: 16),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              alignment: WrapAlignment.center,
                              children: loc.items
                                  .where((item) => _builtIds.contains(item.id))
                                  .map((item) => Chip(
                                        avatar: Icon(item.fallbackIcon, size: 16),
                                        label: Text(item.name),
                                      ))
                                  .toList(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  for (final item in loc.items)
                    if (_builtIds.contains(item.id))
                      Image.asset(
                        item.assetPath,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                      ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          flex: 4,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: loc.items.length,
            itemBuilder: (ctx, i) {
              final item = loc.items[i];
              final built = _builtIds.contains(item.id);
              final canAfford = _sparks >= item.cost;

              return Card(
                color: p.card,
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: built ? p.accent.withValues(alpha: 0.2) : p.bg,
                    child: Icon(
                      built ? Icons.check : item.fallbackIcon,
                      color: built ? p.accent : p.muted,
                    ),
                  ),
                  title: Text(item.name),
                  trailing: built
                      ? Text('Збудовано', style: TextStyle(color: p.accent, fontWeight: FontWeight.bold))
                      : FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: canAfford ? p.accent : p.muted.withValues(alpha: 0.3),
                          ),
                          onPressed: canAfford
                              ? () async {
                                  await _updateProgress(
                                    sparksDelta: -item.cost,
                                    addBuiltId: item.id,
                                  );
                                  _showToast('Збудовано: ${item.name} ✨');
                                }
                              : null,
                          child: Text('${item.cost} ✨'),
                        ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ======================= ВКЛАДКА 3: ЮВЕЛІРНА МАЙСТЕРНЯ =======================
  Widget _buildJewelryTab() {
    final piece = kJewelryPieces[_selectedJewelryIdx];
    final filledCount = piece.sockets.where((s) => _filledSockets.contains(s.id)).length;
    final totalSockets = piece.sockets.length;
    final isComplete = filledCount == totalSockets;

    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: Row(
            children: List.generate(kJewelryPieces.length, (i) {
              final jp = kJewelryPieces[i];
              final done = jp.sockets.every((s) => _filledSockets.contains(s.id));
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  avatar: done ? const Icon(Icons.verified, size: 16) : null,
                  label: Text(jp.name),
                  selected: _selectedJewelryIdx == i,
                  onSelected: (_) => setState(() => _selectedJewelryIdx = i),
                ),
              );
            }),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            isComplete
                ? 'Прикраса готова! Вона сяє у вашій колекції ✨'
                : 'Зібрано $filledCount з $totalSockets — перетягніть камінець у гніздо',
            style: TextStyle(color: widget.palette.muted, fontSize: 13),
          ),
        ),
        const SizedBox(height: 8),
        // Оксамитова дошка з інтерактивними гніздами
        Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const RadialGradient(
                colors: [Color(0xFF1F4E3D), Color(0xFF0E2920)],
                radius: 0.9,
              ),
              border: Border.all(color: const Color(0xFFC9A255), width: 3),
              boxShadow: const [
                BoxShadow(color: Colors.black26, blurRadius: 12, offset: Offset(0, 6)),
              ],
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final w = constraints.maxWidth;
                final h = constraints.maxHeight;
                return Stack(
                  children: [
                    // Золота вінтажна рамка прикраси
                    Center(
                      child: Container(
                        width: w * 0.72,
                        height: h * 0.72,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFFD9B262).withValues(alpha: 0.55),
                            width: 4,
                          ),
                        ),
                      ),
                    ),
                    // Гнізда для самоцвітів (DragTarget)
                    for (final socket in piece.sockets)
                      Positioned(
                        left: w * socket.relX - socket.size / 2,
                        top: h * socket.relY - socket.size / 2,
                        child: _buildSocketTarget(socket),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 10),
        // Дерев'яний лоток із самоцвітами для перетягування
        Container(
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          decoration: BoxDecoration(
            color: const Color(0xFF3E2A1E),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFF8C6843), width: 1.5),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: kGemTypes.map((gem) {
              final count = _gems[gem.id] ?? 0;
              final gemWidget = _buildGemVisual(gem, size: 36, dimmed: count == 0);
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  count > 0
                      ? Draggable<String>(
                          data: gem.id,
                          feedback: Material(
                            color: Colors.transparent,
                            child: _buildGemVisual(gem, size: 46),
                          ),
                          childWhenDragging: _buildGemVisual(gem, size: 36, dimmed: true),
                          child: gemWidget,
                        )
                      : gemWidget,
                  const SizedBox(height: 4),
                  Text(
                    '${gem.name}\nx$count',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Color(0xFFF6EFE4), fontSize: 11),
                  ),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildSocketTarget(GemSocket socket) {
    final gem = kGemTypes.firstWhere((g) => g.id == socket.gemId);
    final filled = _filledSockets.contains(socket.id);

    if (filled) {
      return _buildGemVisual(gem, size: socket.size);
    }

    return DragTarget<String>(
      onWillAcceptWithDetails: (details) => details.data == socket.gemId,
      onAcceptWithDetails: (details) async {
        await _updateProgress(
          gemsDelta: {socket.gemId: -1},
          addFilledSocket: socket.id,
        );
        _showToast('${gem.name} інкрустовано! ✨');
      },
      builder: (context, candidateData, rejectedData) {
        final isHovering = candidateData.isNotEmpty;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: socket.size,
          height: socket.size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isHovering
                ? gem.color.withValues(alpha: 0.45)
                : Colors.black.withValues(alpha: 0.35),
            border: Border.all(
              color: isHovering
                  ? const Color(0xFFFFE58F)
                  : gem.color.withValues(alpha: 0.75),
              width: isHovering ? 3 : 2,
            ),
            boxShadow: isHovering
                ? [BoxShadow(color: gem.highlight.withValues(alpha: 0.8), blurRadius: 12)]
                : null,
          ),
          child: Center(
            child: Icon(
              Icons.diamond_outlined,
              size: socket.size * 0.45,
              color: gem.highlight.withValues(alpha: 0.6),
            ),
          ),
        );
      },
    );
  }

  Widget _buildGemVisual(GemType gem, {double size = 38, bool dimmed = false}) {
    return Opacity(
      opacity: dimmed ? 0.35 : 1.0,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            center: const Alignment(-0.3, -0.35),
            colors: [gem.highlight, gem.color, Colors.black87],
            stops: const [0.05, 0.65, 1.0],
          ),
          border: Border.all(color: const Color(0xFFE6C57A), width: 2),
          boxShadow: [
            BoxShadow(
              color: gem.color.withValues(alpha: 0.5),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Center(
          child: Container(
            width: size * 0.45,
            height: size * 0.45,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withValues(alpha: 0.45), width: 1),
            ),
          ),
        ),
      ),
    );
  }

  // ======================= ВКЛАДКА 4: АЛЬБОМ НАЛІПОК =======================
  Widget _buildAlbumTab() {
    final p = widget.palette;
    const spreadTitles = [
      '1. Затишок і Кава',
      '2. Мешканці Містечка',
      '3. Вулиці та Деталі',
      '4. Рідкісні Скарби',
    ];
    final startIdx = _albumSpread * 8;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Зібрано ${_stickers.length} з ${kStickerTitles.length}',
                  style: TextStyle(color: p.muted, fontWeight: FontWeight.w600),
                ),
              ),
              FilledButton.icon(
                style: FilledButton.styleFrom(backgroundColor: p.accent),
                onPressed: (_freeEnvelopes > 0 || _sparks >= 25) &&
                        _stickers.length < kStickerTitles.length
                    ? _openEnvelope
                    : null,
                icon: const Icon(Icons.mail_outline),
                label: Text(_freeEnvelopes > 0
                    ? 'Відкрити ($_freeEnvelopes)'
                    : 'Конверт (25 ✨)'),
              ),
            ],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed: _albumSpread > 0 ? () => setState(() => _albumSpread--) : null,
            ),
            Text(
              spreadTitles[_albumSpread],
              style: GoogleFonts.cormorantGaramond(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.chevron_right),
              onPressed: _albumSpread < 3 ? () => setState(() => _albumSpread++) : null,
            ),
          ],
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.15,
            ),
            itemCount: 8,
            itemBuilder: (ctx, i) {
              final idx = startIdx + i;
              final unlocked = _stickers.contains(idx);
              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: p.card,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: unlocked
                        ? p.gold.withValues(alpha: 0.6)
                        : p.muted.withValues(alpha: 0.2),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (unlocked)
                      Expanded(
                        child: Image.asset(
                          'assets/stickers/sticker_${idx + 1}.png',
                          errorBuilder: (_, __, ___) =>
                              Icon(Icons.auto_awesome, size: 40, color: p.gold),
                        ),
                      )
                    else
                      Icon(Icons.lock_outline, size: 32, color: p.muted.withValues(alpha: 0.4)),
                    const SizedBox(height: 8),
                    Text(
                      unlocked ? kStickerTitles[idx] : '???',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: unlocked ? FontWeight.w600 : FontWeight.normal,
                        color: unlocked ? p.ink : p.muted,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Future<void> _openEnvelope() async {
    final remaining = List.generate(kStickerTitles.length, (i) => i)
        .where((i) => !_stickers.contains(i))
        .toList();
    if (remaining.isEmpty) return;

    final chosen = remaining[Random().nextInt(remaining.length)];
    if (_freeEnvelopes > 0) {
      await _updateProgress(envelopesDelta: -1, addStickerIdx: chosen);
    } else {
      await _updateProgress(sparksDelta: -25, addStickerIdx: chosen);
    }

    if (!mounted) return;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Нова наліпка! ✨'),
        content: Text('У ваш альбом вклеєно:\n«${kStickerTitles[chosen]}»'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Чудово'),
          ),
        ],
      ),
    );
  }
}
