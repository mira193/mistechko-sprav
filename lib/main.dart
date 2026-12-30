import 'dart:async';
import 'dart:math';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:home_widget/home_widget.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

const FirebaseOptions _androidFirebaseOptions = FirebaseOptions(
  apiKey: 'AIzaSyClCgNXtrrB7IkRlIrPmGbaoBDdMpa-1yw',
  appId: '1:860763386788:android:68d46e8843f519c4e70731',
  messagingSenderId: '860763386788',
  projectId: 'mistechko-sprav',
  storageBucket: 'mistechko-sprav.firebasestorage.app',
);

const FirebaseOptions _webFirebaseOptions = FirebaseOptions(
  apiKey: 'AIzaSyD0D0DvPprqwg838yZl7ImeactZR77Rf1w',
  authDomain: 'mistechko-sprav.firebaseapp.com',
  projectId: 'mistechko-sprav',
  storageBucket: 'mistechko-sprav.firebasestorage.app',
  messagingSenderId: '860763386788',
  appId: '1:860763386788:web:85c9dbf0789168bae70731',
);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: kIsWeb ? _webFirebaseOptions : _androidFirebaseOptions,
    );
    try {
      FirebaseFirestore.instance.settings = const Settings(
        persistenceEnabled: true,
      );
    } catch (e) {
      debugPrint('Firestore persistence skipped: $e');
    }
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
  final String assetPath;
  final Color color;
  final Color highlight;

  const GemType(
    this.id,
    this.name,
    this.assetPath,
    this.color,
    this.highlight,
  );
}

const List<GemType> kGemTypes = [
  GemType('ruby', 'Рубін', 'assets/gems/ruby.webp', Color(0xFFC81D3A), Color(0xFFFF7A8F)),
  GemType('amethyst', 'Аметист', 'assets/gems/amethyst.webp', Color(0xFF7E42A8), Color(0xFFD4A5FF)),
  GemType('emerald', 'Смарагд', 'assets/gems/emerald.webp', Color(0xFF188A55), Color(0xFF7BF0B5)),
  GemType('sapphire', 'Сапфір', 'assets/gems/sapphire.webp', Color(0xFF234EA8), Color(0xFF88B4FF)),
  GemType('topaz', 'Топаз', 'assets/gems/topaz.webp', Color(0xFFD98B1E), Color(0xFFFFDF8A)),
];

class GemSocket {
  final String id;
  final String gemId;
  final double relX;
  final double relY;
  final double size;

  const GemSocket(this.id, this.gemId, this.relX, this.relY, {this.size = 28});
}

class JewelryPiece {
  final String id;
  final String name;
  final String subtitle;
  final String mountAsset;
  final List<GemSocket> sockets;

  const JewelryPiece({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.mountAsset,
    required this.sockets,
  });
}

const List<JewelryPiece> kJewelryPieces = [
  JewelryPiece(
    id: 'heart_pendant',
    name: 'Кулон «Серце Містечка»',
    subtitle: 'Вінтажна золота оправа з рубіном у центрі',
    mountAsset: 'assets/mounts/mount_pendant.webp',
    sockets: [
      GemSocket('hp_1', 'ruby', 0.50, 0.53, size: 46),
      GemSocket('hp_2', 'amethyst', 0.22, 0.40, size: 26),
      GemSocket('hp_3', 'amethyst', 0.78, 0.40, size: 26),
      GemSocket('hp_4', 'emerald', 0.215, 0.59, size: 26),
      GemSocket('hp_5', 'emerald', 0.785, 0.59, size: 26),
      GemSocket('hp_6', 'ruby', 0.34, 0.76, size: 26),
      GemSocket('hp_7', 'ruby', 0.66, 0.76, size: 26),
      GemSocket('hp_8', 'topaz', 0.50, 0.85, size: 26),
    ],
  ),
  JewelryPiece(
    id: 'evening_ring',
    name: 'Каблучка «Вечірня Зоря»',
    subtitle: 'Тонке золото з глибоким сапфіром і топазами',
    mountAsset: 'assets/mounts/mount_ring.webp',
    sockets: [
      GemSocket('er_1', 'sapphire', 0.46, 0.27, size: 50),
      GemSocket('er_2', 'topaz', 0.29, 0.42, size: 28),
      GemSocket('er_3', 'topaz', 0.66, 0.34, size: 24),
      GemSocket('er_4', 'amethyst', 0.34, 0.15, size: 28),
      GemSocket('er_5', 'amethyst', 0.64, 0.19, size: 28),
      GemSocket('er_6', 'emerald', 0.57, 0.46, size: 28),
    ],
  ),
  JewelryPiece(
    id: 'winter_brooch',
    name: 'Брошка «Зимовий Світанок»',
    subtitle: 'Ажурна зірка зі смарагдами та сапфірами',
    mountAsset: 'assets/mounts/mount_brooch.webp',
    sockets: [
      GemSocket('wb_1', 'emerald', 0.50, 0.50, size: 46),
      GemSocket('wb_2', 'sapphire', 0.50, 0.165, size: 28),
      GemSocket('wb_3', 'sapphire', 0.50, 0.835, size: 28),
      GemSocket('wb_4', 'ruby', 0.165, 0.50, size: 28),
      GemSocket('wb_5', 'ruby', 0.835, 0.50, size: 28),
      GemSocket('wb_6', 'topaz', 0.27, 0.27, size: 28),
      GemSocket('wb_7', 'topaz', 0.73, 0.27, size: 28),
      GemSocket('wb_8', 'amethyst', 0.27, 0.73, size: 28),
      GemSocket('wb_9', 'amethyst', 0.73, 0.73, size: 28),
    ],
  ),
];

// ======================= ЛОКАЦІЇ ТА НАЛІПКИ =======================
class BuildingItem {
  final String id;
  final String name;
  final int cost;
  final IconData fallbackIcon;

  const BuildingItem(
    this.id,
    this.name,
    this.cost,
    this.fallbackIcon,
  );
}

class LocationData {
  final String id;
  final String name;
  final String subtitle;
  final String unlitBgAsset;
  final String litBgAsset;
  final List<Color> fallbackGradient;
  final List<BuildingItem> items;

  const LocationData({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.unlitBgAsset,
    required this.litBgAsset,
    required this.fallbackGradient,
    required this.items,
  });
}

const List<LocationData> kLocations = [
  LocationData(
    id: 'evening_street',
    name: 'Вечірня Вулиця',
    subtitle: 'Бруківка, теплі вікна й аромат свіжої випічки',
    unlitBgAsset: 'assets/locations/evening_street_unlit.webp',
    litBgAsset: 'assets/locations/evening_street_lit.webp',
    fallbackGradient: [Color(0xFF232B42), Color(0xFF4A3B52), Color(0xFF8A5A4A)],
    items: [
      BuildingItem('es_lanterns', 'Старовинні ліхтарі', 20, Icons.light),
      BuildingItem('es_cats', 'Котики на підвіконні', 25, Icons.pets),
      BuildingItem('es_bench', 'Лавка під липою', 35, Icons.weekend),
      BuildingItem('es_flowers', 'Квіткові вазони', 40, Icons.local_florist),
      BuildingItem('es_cafe', 'Кав\'ярня «Зоря»', 65, Icons.local_cafe),
      BuildingItem('es_bookshop', 'Книгарня на розі', 85, Icons.menu_book),
      BuildingItem('es_bakery', 'Пекарня з круасанами', 110, Icons.bakery_dining),
      BuildingItem('es_tower', 'Вежа з годинником', 160, Icons.account_balance),
    ],
  ),
  LocationData(
    id: 'quiet_embankment',
    name: 'Тиха Набережна',
    subtitle: 'Відблиски ліхтарів на воді й тихі човники',
    unlitBgAsset: 'assets/locations/embankment_unlit.webp',
    litBgAsset: 'assets/locations/embankment_lit.webp',
    fallbackGradient: [Color(0xFF1A2D3D), Color(0xFF2E5266), Color(0xFF537A82)],
    items: [
      BuildingItem('qe_fireflies', 'Світлячки над водою', 20, Icons.auto_awesome),
      BuildingItem('qe_reeds', 'Очерет і латаття', 30, Icons.grass),
      BuildingItem('qe_pier', 'Дерев\'яний причал', 45, Icons.anchor),
      BuildingItem('qe_boat', 'Човник із ліхтариком', 60, Icons.directions_boat),
      BuildingItem('qe_gazebo', 'Альтанка для чаю', 80, Icons.holiday_village),
      BuildingItem('qe_willow', 'Плакуча верба', 95, Icons.park),
      BuildingItem('qe_bridge', 'Кам\'яний місток', 130, Icons.architecture),
      BuildingItem('qe_lighthouse', 'Маяк на мисі', 180, Icons.cell_tower),
    ],
  ),
  LocationData(
    id: 'winter_square',
    name: 'Зимова Площа',
    subtitle: 'Тихий сніг, гірлянди й теплий глінтвейн',
    unlitBgAsset: 'assets/locations/winter_square_unlit.webp',
    litBgAsset: 'assets/locations/winter_square_lit.webp',
    fallbackGradient: [Color(0xFF1E263B), Color(0xFF394B6E), Color(0xFF6B7F9E)],
    items: [
      BuildingItem('ws_garlands', 'Теплі гірлянди', 25, Icons.flare),
      BuildingItem('ws_snowman', 'Сніговик у шарфі', 30, Icons.ac_unit),
      BuildingItem('ws_cocoa', 'Ятка з какао', 55, Icons.coffee),
      BuildingItem('ws_postbox', 'Святкова пошта', 70, Icons.markunread_mailbox),
      BuildingItem('ws_rink', 'Затишна ковзанка', 95, Icons.ice_skating),
      BuildingItem('ws_carousel', 'Вінтажна карусель', 125, Icons.attractions),
      BuildingItem('ws_fountain', 'Крижаний фонтан', 145, Icons.water_drop),
      BuildingItem('ws_tree', 'Головна ялинка', 180, Icons.forest),
    ],
  ),
];

class StickerItem {
  final String title;
  final String assetPath;

  const StickerItem(this.title, this.assetPath);
}

const List<StickerItem> kStickerItems = [
  StickerItem('Горнятко какао', 'assets/stickers/sticker_01_cocoa.webp'),
  StickerItem('Теплий плед', 'assets/stickers/sticker_02_blanket.webp'),
  StickerItem('Свічка з корицею', 'assets/stickers/sticker_03_candle.webp'),
  StickerItem('Круасан', 'assets/stickers/sticker_04_croissant.webp'),
  StickerItem('Клубок пряжі', 'assets/stickers/sticker_05_yarn.webp'),
  StickerItem('В\'язані шкарпетки', 'assets/stickers/sticker_06_socks.webp'),
  StickerItem('Записник', 'assets/stickers/sticker_07_notebook.webp'),
  StickerItem('Чорнильна ручка', 'assets/stickers/sticker_08_ink_pen.webp'),
  StickerItem('Рудий котик', 'assets/stickers/sticker_09_ginger_cat.webp'),
  StickerItem('Сонна сова', 'assets/stickers/sticker_10_owl.webp'),
  StickerItem('Їжачок у шарфі', 'assets/stickers/sticker_11_hedgehog.webp'),
  StickerItem('Лисичка з ліхтарем', 'assets/stickers/sticker_12_fox.webp'),
  StickerItem('Білочка з горіхом', 'assets/stickers/sticker_13_squirrel.webp'),
  StickerItem('Горобчик', 'assets/stickers/sticker_14_sparrow.webp'),
  StickerItem('Кіт-бібліотекар', 'assets/stickers/sticker_15_librarian_cat.webp'),
  StickerItem('Щеня на лавці', 'assets/stickers/sticker_16_puppy.webp'),
  StickerItem('Старий ліхтар', 'assets/stickers/sticker_17_street_lantern.webp'),
  StickerItem('Ключ від вежі', 'assets/stickers/sticker_18_key.webp'),
  StickerItem('Поштова листівка', 'assets/stickers/sticker_19_postcard.webp'),
  StickerItem('Вінтажний велосипед', 'assets/stickers/sticker_20_bicycle.webp'),
  StickerItem('Парасолька', 'assets/stickers/sticker_21_umbrella.webp'),
  StickerItem('Вивіска кав\'ярні', 'assets/stickers/sticker_22_cafe_sign.webp'),
  StickerItem('Кам\'яна бруківка', 'assets/stickers/sticker_23_cobblestones.webp'),
  StickerItem('Флюгер на даху', 'assets/stickers/sticker_24_weathervane.webp'),
  StickerItem('Падаюча зірка', 'assets/stickers/sticker_25_shooting_star.webp'),
  StickerItem('Півмісяць', 'assets/stickers/sticker_26_moon.webp'),
  StickerItem('Компас мрій', 'assets/stickers/sticker_27_compass.webp'),
  StickerItem('Скляна куля зі снігом', 'assets/stickers/sticker_28_snow_globe.webp'),
  StickerItem('Кишеньковий годинник', 'assets/stickers/sticker_29_pocket_watch.webp'),
  StickerItem('Магічний ліхтарик', 'assets/stickers/sticker_30_magic_lantern.webp'),
  StickerItem('Золотий жолудь', 'assets/stickers/sticker_31_golden_acorn.webp'),
  StickerItem('Серце містечка', 'assets/stickers/sticker_32_heart_locket.webp'),
];

// ======================= ДОПОМІЖНІ ФУНКЦІЇ ДАТ І РУТИН =======================
const List<String> kWeekdayShort = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Нд'];
const List<String> kWeekdayFull = [
  'Понеділок',
  'Вівторок',
  'Середа',
  'Четвер',
  'П\'ятниця',
  'Субота',
  'Неділя',
];

DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

DateTime _nextOccurrence({
  required DateTime from,
  required String repeatType,
  required List<int> repeatDays,
}) {
  final start = _dateOnly(from);
  if (repeatType == 'daily') {
    return start;
  }
  if (repeatType == 'weekdays') {
    final validDays = repeatDays.where((d) => d >= 1 && d <= 7).toSet();
    if (validDays.isEmpty) return start;
    for (int offset = 0; offset < 14; offset++) {
      final candidate = start.add(Duration(days: offset));
      if (validDays.contains(candidate.weekday)) {
        return candidate;
      }
    }
  }
  return start;
}

String _formatRepeatLabel(String repeatType, List<int> repeatDays) {
  if (repeatType == 'daily') return 'Щодня';
  if (repeatType == 'weekdays') {
    final sorted = repeatDays.where((d) => d >= 1 && d <= 7).toSet().toList()..sort();
    if (sorted.length == 7) return 'Щодня';
    if (sorted.isEmpty) return 'Рутина';
    return sorted.map((d) => kWeekdayShort[d - 1]).join(', ');
  }
  return '';
}

List> _parseSubtasks(dynamic raw) {
  if (raw is! List) return [];
  return raw
      .whereType()
      .map((m) => <String, dynamic>{
            'id': (m['id'] ?? '').toString(),
            'title': (m['title'] ?? '').toString(),
            'done': m['done'] == true,
            'rewarded': m['rewarded'] == true,
          })
      .where((m) => (m['title'] as String).trim().isNotEmpty)
      .toList();
}

String _pluralTasks(int n) {
  final mod100 = n % 100;
  final mod10 = n % 10;
  if (mod100 >= 11 && mod100 <= 19) return 'справ';
  if (mod10 == 1) return 'справу';
  if (mod10 >= 2 && mod10 <= 4) return 'справи';
  return 'справ';
}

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
    if (!mounted) return;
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
          ThemeData(
            brightness: palette.isDark ? Brightness.dark : Brightness.light,
          ).textTheme,
        ).apply(bodyColor: palette.ink, displayColor: palette.ink),
        useMaterial3: true,
      ),
      home: AuthGate(palette: palette, onThemeChanged: _setTheme),
    );
  }
}

// ======================= АВТОРИЗАЦІЯ =======================
class AuthGate extends StatelessWidget {
  final AppPalette palette;
  final ValueChanged<String> onThemeChanged;

  const AuthGate({
    super.key,
    required this.palette,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            backgroundColor: palette.bg,
            body: Center(
              child: CircularProgressIndicator(color: palette.accent),
            ),
          );
        }
        if (snapshot.data == null) {
          return LoginScreen(palette: palette);
        }
        return HomeShell(palette: palette, onThemeChanged: onThemeChanged);
      },
    );
  }
}

class LoginScreen extends StatefulWidget {
  final AppPalette palette;

  const LoginScreen({super.key, required this.palette});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscure = true;
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    if (email.isEmpty || password.isEmpty) {
      setState(() => _error = 'Введіть пошту та пароль');
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      String msg;
      switch (e.code) {
        case 'invalid-email':
          msg = 'Некоректний формат електронної пошти';
          break;
        case 'user-not-found':
        case 'wrong-password':
        case 'invalid-credential':
          msg = 'Невірна пошта або пароль';
          break;
        case 'too-many-requests':
          msg = 'Забагато спроб. Зачекайте трохи й спробуйте знову';
          break;
        case 'network-request-failed':
          msg = 'Немає з\'єднання з інтернетом';
          break;
        default:
          msg = 'Не вдалося увійти (${e.code})';
      }
      if (mounted) setState(() => _error = msg);
    } catch (_) {
      if (mounted) setState(() => _error = 'Сталася помилка під час входу');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    return Scaffold(
      backgroundColor: p.bg,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: p.card,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: p.gold.withValues(alpha: 0.35)),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 18,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: AutofillGroup(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Icon(Icons.vpn_key_rounded, size: 42, color: p.gold),
                    const SizedBox(height: 12),
                    Text(
                      'Містечко Справ',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.cormorantGaramond(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: p.ink,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Приватний вхід до вашого містечка',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: p.muted, fontSize: 13),
                    ),
                    const SizedBox(height: 24),
                    TextField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.email],
                      decoration: InputDecoration(
                        labelText: 'Пошта',
                        filled: true,
                        fillColor: p.bg,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: _passwordController,
                      obscureText: _obscure,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.password],
                      onSubmitted: (_) => _loading ? null : _signIn(),
                      decoration: InputDecoration(
                        labelText: 'Пароль',
                        filled: true,
                        fillColor: p.bg,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                            color: p.muted,
                          ),
                          onPressed: () => setState(() => _obscure = !_obscure),
                        ),
                      ),
                    ),
                    if (_error != null) ...[
                      const SizedBox(height: 12),
                      Text(
                        _error!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.red.shade700,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                    const SizedBox(height: 20),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: p.accent,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: _loading ? null : _signIn,
                      child: _loading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Text(
                              'Увійти',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ======================= ОСНОВНИЙ ІНТЕРФЕЙС =======================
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

class _HomeShellState extends State<HomeShell> with SingleTickerProviderStateMixin {
  int _tabIndex = 0;
  int _selectedLocationIdx = 0;
  int _selectedJewelryIdx = 0;
  int _albumSpread = 0;
  late final TabController _tasksTabController;

  final _db = FirebaseFirestore.instance;
  late final _progressRef =
      _db.collection('users').doc('default_user').collection('meta').doc('progress');
  late final _tasksRef =
      _db.collection('users').doc('default_user').collection('tasks');

  StreamSubscription? _progressSub;
  StreamSubscription? _widgetSub;

  int _sparks = 0;
  int _completedCount = 0;
  int _freeEnvelopes = 0;
  Set<String> _builtIds = {};
  Set<int> _stickers = {};
  Map<String, int> _gems = {
    'ruby': 0,
    'amethyst': 0,
    'emerald': 0,
    'sapphire': 0,
    'topaz': 0,
  };
  Set<String> _filledSockets = {};

  @override
  void initState() {
    super.initState();
    _tasksTabController = TabController(length: 3, vsync: this);
    _listenProgress();
    _listenTasksForWidget();
  }

  @override
  void dispose() {
    _tasksTabController.dispose();
    _progressSub?.cancel();
    _widgetSub?.cancel();
    super.dispose();
  }

  void _listenProgress() {
    _progressSub = _progressRef.snapshots().listen((snap) {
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
      final data = snap.data();
      if (data == null || !mounted) return;
      final rawGems = data['gems'] as Map?;
      setState(() {
        _sparks = (data['sparks'] ?? 0) as int;
        _completedCount = (data['completedCount'] ?? 0) as int;
        _freeEnvelopes = (data['freeEnvelopes'] ?? 0) as int;
        _builtIds = Set<String>.from(data['builtIds'] ?? []);
        _stickers = Set<int>.from(data['stickers'] ?? []);
        if (rawGems != null) {
          _gems = rawGems.map((k, v) => MapEntry(k.toString(), (v as num).toInt()));
        }
        _filledSockets = Set<String>.from(data['filledSockets'] ?? []);
      });
    }, onError: (e) => debugPrint('Progress listen error: $e'));
  }

  void _listenTasksForWidget() {
    if (kIsWeb) return;
    _widgetSub = _tasksRef.where('done', isEqualTo: false).snapshots().listen((snap) async {
      final todayStart = _dateOnly(DateTime.now());
      final docs = List<QueryDocumentSnapshot>>.from(snap.docs);
      docs.sort((a, b) {
        final da = (a.data()['deadline'] as Timestamp?)?.toDate();
        final db = (b.data()['deadline'] as Timestamp?)?.toDate();
        final aToday = da != null && !_dateOnly(da).isAfter(todayStart);
        final bToday = db != null && !_dateOnly(db).isAfter(todayStart);
        if (aToday != bToday) return aToday ? -1 : 1;
        if (da != null && db != null) return da.compareTo(db);
        if (da != null) return -1;
        if (db != null) return 1;
        return 0;
      });
      final titles = docs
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
    }, onError: (e) => debugPrint('Widget listen error: $e'));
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

    if (mounted) {
      setState(() {
        _sparks = newSparks;
        _completedCount = newCompleted;
        _freeEnvelopes = newEnvelopes;
        _builtIds = newBuilt;
        _stickers = newStickers;
        _gems = newGems;
        _filledSockets = newSockets;
      });
    }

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

  Future<void> _grantCompletionReward({
    required bool onTime,
    String extraSuffix = '',
  }) async {
    final reward = onTime ? 8 : 5;
    final rng = Random();
    final dropChance = onTime ? 0.60 : 0.30;
    final bool gotGem = rng.nextDouble() < dropChance;

    if (gotGem) {
      final droppedGem = kGemTypes[rng.nextInt(kGemTypes.length)];
      await _updateProgress(
        sparksDelta: reward,
        completedDelta: 1,
        gemsDelta: {droppedGem.id: 1},
      );
      _showToast('+$reward ✨ та +1 ${droppedGem.name} 💎$extraSuffix');
    } else {
      await _updateProgress(
        sparksDelta: reward,
        completedDelta: 1,
      );
      _showToast('+$reward ✨$extraSuffix');
    }
  }

  void _showToast(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _confirmSignOut() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Вийти з акаунта?'),
        content: const Text('Щоб знову відкрити містечко, знадобиться ввести пароль.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Скасувати'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: widget.palette.accent),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Вийти'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await _progressSub?.cancel();
      await _widgetSub?.cancel();
      await FirebaseAuth.instance.signOut();
    }
  }

  void _openTaskSheet({
    QueryDocumentSnapshot>? existingDoc,
  }) {
    final defaultToThoughtBasket = existingDoc == null && _tasksTabController.index == 1;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: widget.palette.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => _TaskEditorSheet(
        palette: widget.palette,
        existingData: existingDoc?.data(),
        defaultWithoutDate: defaultToThoughtBasket,
        onSave: (payload) async {
          if (existingDoc != null) {
            await existingDoc.reference.update(payload);
            _showToast('Зміни збережено ✨');
          } else {
            await _tasksRef.add({
              ...payload,
              'done': false,
              'rewarded': false,
              'completedAt': null,
              'createdAt': FieldValue.serverTimestamp(),
            });
            await _updateProgress(sparksDelta: 1);
            _showToast('Записано! +1 ✨');
          }
        },
      ),
    );
  }

  Future<void> _toggleSubtask(
    QueryDocumentSnapshot> doc,
    int index,
    bool newVal,
  ) async {
    final data = doc.data();
    final subtasks = _parseSubtasks(data['subtasks']);
    if (index < 0 || index >= subtasks.length) return;

    final wasRewarded = subtasks[index]['rewarded'] == true;
    subtasks[index]['done'] = newVal;
    bool grantSpark = false;
    if (newVal && !wasRewarded) {
      subtasks[index]['rewarded'] = true;
      grantSpark = true;
    }

    await doc.reference.update({'subtasks': subtasks});
    if (grantSpark) {
      await _updateProgress(sparksDelta: 1);
      _showToast('Мікрокрок виконано! +1 ✨');
    }
  }

  Future<void> _completeTask(
    QueryDocumentSnapshot> doc,
  ) async {
    final data = doc.data();
    final title = (data['title'] ?? '').toString();
    final ts = data['deadline'] as Timestamp?;
    final deadline = ts?.toDate();
    final now = DateTime.now();
    final todayStart = _dateOnly(now);
    final isPast = deadline != null && _dateOnly(deadline).isBefore(todayStart);
    final repeatType = (data['repeatType'] ?? 'none').toString();
    final repeatDays = ((data['repeatDays'] as List?) ?? [])
        .whereType<num>()
        .map((e) => e.toInt())
        .toList();
    final subtasks = _parseSubtasks(data['subtasks']);
    final alreadyRewarded = data['rewarded'] == true;
    final isRoutine = repeatType == 'daily' || repeatType == 'weekdays';

    if (isRoutine) {
      final nextDate = _nextOccurrence(
        from: todayStart.add(const Duration(days: 1)),
        repeatType: repeatType,
        repeatDays: repeatDays,
      );
      final completedSubtasks = subtasks
          .map((s) => <String, dynamic>{...s, 'done': true, 'rewarded': true})
          .toList();
      final resetSubtasks = subtasks
          .map((s) => <String, dynamic>{...s, 'done': false, 'rewarded': false})
          .toList();

      final batch = _db.batch();
      batch.update(doc.reference, {
        'deadline': Timestamp.fromDate(nextDate),
        'done': false,
        'rewarded': false,
        'subtasks': resetSubtasks,
      });
      final archiveDoc = _tasksRef.doc();
      batch.set(archiveDoc, {
        'title': title,
        'done': true,
        'deadline': Timestamp.fromDate(todayStart),
        'completedAt': Timestamp.now(),
        'createdAt': FieldValue.serverTimestamp(),
        'repeatType': 'none',
        'repeatDays': <int>[],
        'fromRoutine': true,
        'routineLabel': _formatRepeatLabel(repeatType, repeatDays),
        'subtasks': completedSubtasks,
        'rewarded': true,
      });
      await batch.commit();

      await _grantCompletionReward(
        onTime: !isPast,
        extraSuffix: ' • Наступна: ${DateFormat('dd.MM').format(nextDate)}',
      );
    } else {
      await doc.reference.update({
        'done': true,
        'completedAt': Timestamp.now(),
        'rewarded': true,
      });
      if (!alreadyRewarded) {
        await _grantCompletionReward(onTime: deadline != null && !isPast);
      } else {
        _showToast('Переміщено в архів ✨');
      }
    }
  }

  Future<void> _restoreTask(
    QueryDocumentSnapshot> doc,
  ) async {
    await doc.reference.update({
      'done': false,
      'completedAt': null,
    });
    _showToast('Справу повернуто з архіву');
  }

  Future<void> _rolloverUndoneToTomorrow(
    List<QueryDocumentSnapshot>> tasksToMove,
  ) async {
    if (tasksToMove.isEmpty) return;
    final todayStart = _dateOnly(DateTime.now());
    final tomorrow = todayStart.add(const Duration(days: 1));

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Перенести справи на завтра?'),
        content: Text(
          'Спокійно перенесемо ${tasksToMove.length} ${_pluralTasks(tasksToMove.length)} на ${DateFormat('dd.MM.yyyy').format(tomorrow)} без жодних штрафів.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Скасувати'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: widget.palette.accent),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Перенести'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    final batch = _db.batch();
    for (final doc in tasksToMove) {
      batch.update(doc.reference, {'deadline': Timestamp.fromDate(tomorrow)});
    }
    await batch.commit();
    _showToast('Перенесено на завтра ✨');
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
          IconButton(
            icon: Icon(Icons.logout_rounded, color: p.muted, size: 21),
            tooltip: 'Вийти',
            onPressed: _confirmSignOut,
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: IndexedStack(
            index: _tabIndex,
            children: [
              _buildTasksTab(),
              _buildLocationsTab(),
              _buildJewelryTab(),
              _buildAlbumTab(),
            ],
          ),
        ),
      ),
      floatingActionButton: _tabIndex == 0
          ? FloatingActionButton.extended(
              onPressed: () => _openTaskSheet(),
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
  DateTime _docCreatedAt(Map<String, dynamic> data) {
    final ts = data['createdAt'] as Timestamp?;
    return ts?.toDate() ?? DateTime.fromMillisecondsSinceEpoch(0);
  }

  DateTime _docCompletedAt(Map<String, dynamic> data) {
    final comp = data['completedAt'] as Timestamp?;
    if (comp != null) return comp.toDate();
    final dl = data['deadline'] as Timestamp?;
    if (dl != null) return dl.toDate();
    final cr = data['createdAt'] as Timestamp?;
    if (cr != null) return cr.toDate();
    return DateTime.now();
  }

  Widget _buildTasksTab() {
    final p = widget.palette;
    return Column(
      children: [
        TabBar(
          controller: _tasksTabController,
          labelColor: p.accent,
          unselectedLabelColor: p.muted,
          indicatorColor: p.accent,
          tabs: const [
            Tab(text: 'План'),
            Tab(text: 'Думки'),
            Tab(text: 'Архів'),
          ],
        ),
        Expanded(
          child: StreamBuilder<QuerySnapshot>>(
            stream: _tasksRef.snapshots(),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Center(
                  child: Text(
                    'Немає доступу до бази даних',
                    style: TextStyle(color: p.muted),
                  ),
                );
              }
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }

              final allDocs = snapshot.data!.docs;
              final todayStart = _dateOnly(DateTime.now());

              final activeDocs = allDocs.where((d) => d.data()['done'] != true).toList();
              final archivedDocs = allDocs.where((d) => d.data()['done'] == true).toList()
                ..sort((a, b) =>
                    _docCompletedAt(b.data()).compareTo(_docCompletedAt(a.data())));

              final plannedDocs = activeDocs.where((d) {
                final data = d.data();
                final repeatType = (data['repeatType'] ?? 'none').toString();
                return data['deadline'] != null || repeatType != 'none';
              }).toList();

              final todayOrEarlier = <QueryDocumentSnapshot>>[];
              final upcoming = <QueryDocumentSnapshot>>[];

              for (final doc in plannedDocs) {
                final dl = (doc.data()['deadline'] as Timestamp?)?.toDate();
                if (dl == null || !_dateOnly(dl).isAfter(todayStart)) {
                  todayOrEarlier.add(doc);
                } else {
                  upcoming.add(doc);
                }
              }

              todayOrEarlier.sort((a, b) {
                final da = (a.data()['deadline'] as Timestamp?)?.toDate() ?? todayStart;
                final db = (b.data()['deadline'] as Timestamp?)?.toDate() ?? todayStart;
                final cmp = da.compareTo(db);
                if (cmp != 0) return cmp;
                return _docCreatedAt(b.data()).compareTo(_docCreatedAt(a.data()));
              });

              upcoming.sort((a, b) {
                final da = (a.data()['deadline'] as Timestamp?)?.toDate() ?? todayStart;
                final db = (b.data()['deadline'] as Timestamp?)?.toDate() ?? todayStart;
                return da.compareTo(db);
              });

              final thoughtBasket = activeDocs.where((d) {
                final data = d.data();
                final repeatType = (data['repeatType'] ?? 'none').toString();
                return data['deadline'] == null && repeatType == 'none';
              }).toList()
                ..sort((a, b) =>
                    _docCreatedAt(b.data()).compareTo(_docCreatedAt(a.data())));

              return TabBarView(
                controller: _tasksTabController,
                children: [
                  _buildPlanTab(todayOrEarlier, upcoming),
                  _buildThoughtBasketTab(thoughtBasket),
                  _buildArchiveTab(archivedDocs),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPlanTab(
    List<QueryDocumentSnapshot>> todayTasks,
    List<QueryDocumentSnapshot>> upcomingTasks,
  ) {
    final p = widget.palette;
    if (todayTasks.isEmpty && upcomingTasks.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            'На сьогодні все спокійно ✨\nДодайте справу або перенесіть ідею з «Думок»',
            textAlign: TextAlign.center,
            style: TextStyle(color: p.muted),
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
      children: [
        if (todayTasks.isNotEmpty) ...[
          Row(
            children: [
              Text(
                'На сьогодні (${todayTasks.length})',
                style: GoogleFonts.cormorantGaramond(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: p.ink,
                ),
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: () => _rolloverUndoneToTomorrow(todayTasks),
                icon: Icon(Icons.nights_stay_outlined, size: 17, color: p.accent),
                label: Text(
                  'Усе на завтра',
                  style: TextStyle(color: p.accent, fontWeight: FontWeight.w600),
                ),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  backgroundColor: p.accent.withValues(alpha: 0.10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (final doc in todayTasks) _buildActiveTaskCard(doc, isThoughtBasket: false),
        ] else ...[
          Container(
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: p.card,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: p.gold.withValues(alpha: 0.3)),
            ),
            child: Row(
              children: [
                Icon(Icons.auto_awesome, color: p.gold),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'На сьогодні справ немає — можна відпочити або взяти щось із «Думок»',
                    style: TextStyle(color: p.muted, fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
        ],
        if (upcomingTasks.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(
            'Заплановано далі (${upcomingTasks.length})',
            style: GoogleFonts.cormorantGaramond(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: p.muted,
            ),
          ),
          const SizedBox(height: 8),
          for (final doc in upcomingTasks) _buildActiveTaskCard(doc, isThoughtBasket: false),
        ],
      ],
    );
  }

  Widget _buildThoughtBasketTab(
    List<QueryDocumentSnapshot>> docs,
  ) {
    final p = widget.palette;
    if (docs.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            'Кошик думок порожній ✨\nСкидайте сюди ідеї й дрібні справи без дати — перенесете їх у план, коли будуть сили',
            textAlign: TextAlign.center,
            style: TextStyle(color: p.muted),
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
      itemCount: docs.length,
      itemBuilder: (ctx, i) => _buildActiveTaskCard(docs[i], isThoughtBasket: true),
    );
  }

  Widget _buildActiveTaskCard(
    QueryDocumentSnapshot> doc, {
    required bool isThoughtBasket,
  }) {
    final p = widget.palette;
    final data = doc.data();
    final title = (data['title'] ?? '').toString();
    final ts = data['deadline'] as Timestamp?;
    final deadline = ts?.toDate();
    final todayStart = _dateOnly(DateTime.now());
    final tomorrowStart = todayStart.add(const Duration(days: 1));
    final isEarlier = deadline != null && _dateOnly(deadline).isBefore(todayStart);

    final repeatType = (data['repeatType'] ?? 'none').toString();
    final repeatDays = ((data['repeatDays'] as List?) ?? [])
        .whereType<num>()
        .map((e) => e.toInt())
        .toList();
    final repeatLabel = _formatRepeatLabel(repeatType, repeatDays);

    final subtasks = _parseSubtasks(data['subtasks']);
    final doneSubtasks = subtasks.where((s) => s['done'] == true).length;
    final allSubtasksDone = subtasks.isNotEmpty && doneSubtasks == subtasks.length;

    String? dateLabel;
    if (deadline != null) {
      final dOnly = _dateOnly(deadline);
      if (dOnly == todayStart) {
        dateLabel = 'Сьогодні';
      } else if (dOnly == tomorrowStart) {
        dateLabel = 'Завтра • ${DateFormat('dd.MM').format(deadline)}';
      } else if (isEarlier) {
        dateLabel = 'З ${DateFormat('dd.MM').format(deadline)}';
      } else {
        dateLabel = '${kWeekdayShort[deadline.weekday - 1]}, ${DateFormat('dd.MM.yyyy').format(deadline)}';
      }
    }

    return Card(
      color: p.card,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: isEarlier
            ? BorderSide(color: p.gold.withValues(alpha: 0.7), width: 1.2)
            : BorderSide.none,
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => _openTaskSheet(existingDoc: doc),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(6, 6, 8, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Checkbox(
                    value: false,
                    activeColor: p.accent,
                    onChanged: (_) => _completeTask(doc),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: p.ink,
                            ),
                          ),
                          if (dateLabel != null || repeatLabel.isNotEmpty) ...[
                            const SizedBox(height: 5),
                            Wrap(
                              spacing: 8,
                              runSpacing: 4,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                if (dateLabel != null)
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.calendar_today,
                                        size: 13,
                                        color: isEarlier ? p.gold : p.muted,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        dateLabel,
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: isEarlier ? p.gold : p.muted,
                                          fontWeight:
                                              isEarlier ? FontWeight.w600 : FontWeight.normal,
                                        ),
                                      ),
                                    ],
                                  ),
                                if (repeatLabel.isNotEmpty)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 7,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: p.accent.withValues(alpha: 0.12),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(Icons.repeat_rounded, size: 12, color: p.accent),
                                        const SizedBox(width: 3),
                                        Text(
                                          repeatLabel,
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                            color: p.accent,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.delete_outline, color: p.muted, size: 20),
                    tooltip: 'Видалити',
                    onPressed: () => doc.reference.delete(),
                  ),
                ],
              ),
              if (subtasks.isNotEmpty) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(48, 4, 12, 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                value: doneSubtasks / subtasks.length,
                                minHeight: 5,
                                backgroundColor: p.bg,
                                valueColor: AlwaysStoppedAnimation<Color>(p.accent),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '$doneSubtasks/${subtasks.length}',
                            style: TextStyle(
                              fontSize: 11,
                              color: p.muted,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      for (int idx = 0; idx < subtasks.length; idx++)
                        InkWell(
                          borderRadius: BorderRadius.circular(8),
                          onTap: () => _toggleSubtask(
                            doc,
                            idx,
                            subtasks[idx]['done'] != true,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 2),
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: Checkbox(
                                    value: subtasks[idx]['done'] == true,
                                    activeColor: p.accent,
                                    visualDensity: VisualDensity.compact,
                                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    onChanged: (v) => _toggleSubtask(doc, idx, v ?? false),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    subtasks[idx]['title'].toString(),
                                    style: TextStyle(
                                      fontSize: 13,
                                      decoration: subtasks[idx]['done'] == true
                                          ? TextDecoration.lineThrough
                                          : null,
                                      color: subtasks[idx]['done'] == true ? p.muted : p.ink,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      if (allSubtasksDone) ...[
                        const SizedBox(height: 6),
                        FilledButton.tonalIcon(
                          onPressed: () => _completeTask(doc),
                          icon: const Icon(Icons.check_circle_outline, size: 17),
                          label: Text(
                            'Усі кроки готові — завершити (+${deadline != null && !isEarlier ? 8 : 5} ✨)',
                          ),
                          style: FilledButton.styleFrom(
                            backgroundColor: p.accent.withValues(alpha: 0.16),
                            foregroundColor: p.accent,
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
              if (isThoughtBasket || isEarlier)
                Padding(
                  padding: const EdgeInsets.only(left: 44, right: 8, top: 4),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      if (isThoughtBasket)
                        ActionChip(
                          avatar: Icon(Icons.today_rounded, size: 15, color: p.accent),
                          label: const Text('На сьогодні'),
                          visualDensity: VisualDensity.compact,
                          onPressed: () {
                            doc.reference.update({
                              'deadline': Timestamp.fromDate(todayStart),
                            });
                            _showToast('Перенесено в план на сьогодні ✨');
                          },
                        ),
                      if (isEarlier) ...[
                        ActionChip(
                          label: const Text('На сьогодні'),
                          visualDensity: VisualDensity.compact,
                          onPressed: () {
                            doc.reference.update({
                              'deadline': Timestamp.fromDate(todayStart),
                            });
                          },
                        ),
                        ActionChip(
                          label: const Text('На завтра'),
                          visualDensity: VisualDensity.compact,
                          onPressed: () {
                            doc.reference.update({
                              'deadline': Timestamp.fromDate(tomorrowStart),
                            });
                          },
                        ),
                        if (repeatType == 'none')
                          ActionChip(
                            label: const Text('У думки'),
                            visualDensity: VisualDensity.compact,
                            onPressed: () {
                              doc.reference.update({'deadline': null});
                            },
                          ),
                      ],
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildArchiveTab(
    List<QueryDocumentSnapshot>> archivedDocs,
  ) {
    final p = widget.palette;
    if (archivedDocs.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            'Архів поки порожній ✨\nУсі виконані справи автоматично збиратимуться тут із датою',
            textAlign: TextAlign.center,
            style: TextStyle(color: p.muted),
          ),
        ),
      );
    }

    final todayStart = _dateOnly(DateTime.now());
    final yesterdayStart = todayStart.subtract(const Duration(days: 1));
    final grouped = <String, List<QueryDocumentSnapshot>>>{};
    final headers = <String, String>{};

    for (final doc in archivedDocs) {
      final dt = _docCompletedAt(doc.data());
      final dOnly = _dateOnly(dt);
      final key = DateFormat('yyyy-MM-dd').format(dOnly);
      grouped.putIfAbsent(key, () => []).add(doc);
      if (!headers.containsKey(key)) {
        if (dOnly == todayStart) {
          headers[key] = 'Сьогодні • ${DateFormat('dd.MM.yyyy').format(dOnly)}';
        } else if (dOnly == yesterdayStart) {
          headers[key] = 'Вчора • ${DateFormat('dd.MM.yyyy').format(dOnly)}';
        } else {
          headers[key] =
              '${kWeekdayFull[dOnly.weekday - 1]}, ${DateFormat('dd.MM.yyyy').format(dOnly)}';
        }
      }
    }

    final keys = grouped.keys.toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
      children: [
        for (final key in keys) ...[
          Padding(
            padding: const EdgeInsets.only(top: 6, bottom: 8),
            child: Text(
              headers[key]!,
              style: GoogleFonts.cormorantGaramond(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: p.ink,
              ),
            ),
          ),
          for (final doc in grouped[key]!) _buildArchivedTaskCard(doc),
        ],
      ],
    );
  }

  Widget _buildArchivedTaskCard(QueryDocumentSnapshot> doc) {
    final p = widget.palette;
    final data = doc.data();
    final title = (data['title'] ?? '').toString();
    final completedAt = _docCompletedAt(data);
    final subtasks = _parseSubtasks(data['subtasks']);
    final fromRoutine = data['fromRoutine'] == true;
    final routineLabel = (data['routineLabel'] ?? '').toString();

    return Card(
      color: p.card.withValues(alpha: 0.85),
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: p.muted.withValues(alpha: 0.14)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.fromLTRB(12, 2, 4, 2),
        leading: Icon(Icons.check_circle_rounded, color: p.accent, size: 22),
        title: Text(
          title,
          style: TextStyle(
            decoration: TextDecoration.lineThrough,
            color: p.muted,
          ),
        ),
        subtitle: Wrap(
          spacing: 8,
          runSpacing: 2,
          children: [
            Text(
              'Виконано ${DateFormat('dd.MM.yyyy, HH:mm').format(completedAt)}',
              style: TextStyle(fontSize: 12, color: p.muted),
            ),
            if (subtasks.isNotEmpty)
              Text(
                '• ${subtasks.length} кроків',
                style: TextStyle(fontSize: 12, color: p.muted),
              ),
            if (fromRoutine)
              Text(
                '• Рутина${routineLabel.isNotEmpty ? ' ($routineLabel)' : ''}',
                style: TextStyle(fontSize: 12, color: p.accent),
              ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(Icons.undo_rounded, color: p.muted, size: 20),
              tooltip: 'Повернути у справи',
              onPressed: () => _restoreTask(doc),
            ),
            IconButton(
              icon: Icon(Icons.delete_outline, color: p.muted, size: 20),
              tooltip: 'Видалити з архіву',
              onPressed: () => doc.reference.delete(),
            ),
          ],
        ),
      ),
    );
  }

  // ======================= ВКЛАДКА 2: МІСТЕЧКО =======================
  String _awakeningStageLabel(int builtCount, int totalCount) {
    if (builtCount == 0) return 'Спить';
    if (builtCount < 4) return 'Набирає кольорів';
    if (builtCount < totalCount) return 'Запалює вогні';
    return 'Сяє ✨';
  }

  Widget _buildLocationFallback(LocationData loc) {
    return Center(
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
    );
  }

  Widget _buildAwakeningArt(
    LocationData loc,
    int builtCount, {
    required String keySuffix,
    BoxFit fit = BoxFit.contain,
  }) {
    final double targetSaturation = (builtCount / 4.0).clamp(0.0, 1.0);
    final double glowOpacity = ((builtCount - 4) / 4.0).clamp(0.0, 1.0);

    return Stack(
      fit: StackFit.expand,
      children: [
        TweenAnimationBuilder<double>(
          key: ValueKey('${loc.id}_unlit_$keySuffix'),
          tween: Tween<double>(
            begin: targetSaturation,
            end: targetSaturation,
          ),
          duration: const Duration(milliseconds: 900),
          curve: Curves.easeInOut,
          builder: (context, saturation, child) {
            return ColorFiltered(
              colorFilter: ColorFilter.matrix(<double>[
                0.2126 + 0.7874 * saturation,
                0.7152 - 0.7152 * saturation,
                0.0722 - 0.0722 * saturation,
                0,
                0,
                0.2126 - 0.2126 * saturation,
                0.7152 + 0.2848 * saturation,
                0.0722 - 0.0722 * saturation,
                0,
                0,
                0.2126 - 0.2126 * saturation,
                0.7152 - 0.7152 * saturation,
                0.0722 + 0.9278 * saturation,
                0,
                0,
                0,
                0,
                0,
                1,
                0,
              ]),
              child: child,
            );
          },
          child: Image.asset(
            loc.unlitBgAsset,
            fit: fit,
            gaplessPlayback: true,
            errorBuilder: (_, __, ___) => _buildLocationFallback(loc),
          ),
        ),
        AnimatedOpacity(
          key: ValueKey('${loc.id}_lit_$keySuffix'),
          duration: const Duration(milliseconds: 1200),
          curve: Curves.easeInOut,
          opacity: glowOpacity,
          child: Image.asset(
            loc.litBgAsset,
            fit: fit,
            gaplessPlayback: true,
            errorBuilder: (_, __, ___) => const SizedBox.shrink(),
          ),
        ),
      ],
    );
  }

  void _openLocationFullscreen(LocationData loc, int builtCount) {
    final totalCount = loc.items.length;

    Navigator.of(context).push(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (ctx) => Scaffold(
          backgroundColor: const Color(0xFF141720),
          body: SafeArea(
            child: Stack(
              fit: StackFit.expand,
              children: [
                InteractiveViewer(
                  minScale: 1.0,
                  maxScale: 4.0,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 56),
                      child: AspectRatio(
                        aspectRatio: 3 / 4,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(18),
                          child: _buildAwakeningArt(
                            loc,
                            builtCount,
                            keySuffix: 'fullscreen',
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  left: 16,
                  right: 12,
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              loc.name,
                              style: GoogleFonts.cormorantGaramond(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              '$builtCount/$totalCount • ${_awakeningStageLabel(builtCount, totalCount)}',
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(ctx),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.black.withValues(alpha: 0.45),
                          foregroundColor: Colors.white,
                        ),
                        icon: const Icon(Icons.close),
                        tooltip: 'Закрити',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLocationsTab() {
    final loc = kLocations[_selectedLocationIdx];
    final p = widget.palette;
    final builtCount = loc.items.where((item) => _builtIds.contains(item.id)).length;
    final totalCount = loc.items.length;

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
          flex: 6,
          child: GestureDetector(
            onTap: () => _openLocationFullscreen(loc, builtCount),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: const Color(0xFFFAF7F2),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: p.muted.withValues(alpha: 0.18),
                ),
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  _buildAwakeningArt(
                    loc,
                    builtCount,
                    keySuffix: 'preview',
                    fit: BoxFit.contain,
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: IgnorePointer(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.55),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.25),
                          ),
                        ),
                        child: Text(
                          '$builtCount/$totalCount • ${_awakeningStageLabel(builtCount, totalCount)}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 10,
                    right: 10,
                    child: IgnorePointer(
                      child: Container(
                        padding: const EdgeInsets.all(7),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.5),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.fullscreen_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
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
                      ? Text(
                          'Збудовано',
                          style: TextStyle(color: p.accent, fontWeight: FontWeight.bold),
                        )
                      : FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor:
                                canAfford ? p.accent : p.muted.withValues(alpha: 0.3),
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
                final boardSize = min(constraints.maxWidth, constraints.maxHeight) * 0.92;
                final scale = (boardSize / 280.0).clamp(0.75, 1.35);

                return Center(
                  child: SizedBox(
                    width: boardSize,
                    height: boardSize,
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: Image.asset(
                            piece.mountAsset,
                            fit: BoxFit.contain,
                            gaplessPlayback: true,
                            errorBuilder: (_, __, ___) => Center(
                              child: Container(
                                width: boardSize * 0.78,
                                height: boardSize * 0.78,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: const Color(0xFFD9B262).withValues(alpha: 0.55),
                                    width: 4,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        for (final socket in piece.sockets)
                          Positioned(
                            left: boardSize * socket.relX - (socket.size * scale) / 2,
                            top: boardSize * socket.relY - (socket.size * scale) / 2,
                            child: _buildSocketTarget(socket, displaySize: socket.size * scale),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 10),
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
              final gemWidget = _buildGemVisual(gem, size: 38, dimmed: count == 0);
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  count > 0
                      ? Draggable<String>(
                          data: gem.id,
                          feedback: Material(
                            color: Colors.transparent,
                            child: _buildGemVisual(gem, size: 48),
                          ),
                          childWhenDragging: _buildGemVisual(gem, size: 38, dimmed: true),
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

  Widget _buildSocketTarget(GemSocket socket, {required double displaySize}) {
    final gem = kGemTypes.firstWhere((g) => g.id == socket.gemId);
    final filled = _filledSockets.contains(socket.id);

    if (filled) {
      return _buildGemVisual(gem, size: displaySize);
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
          width: displaySize,
          height: displaySize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isHovering
                ? gem.color.withValues(alpha: 0.5)
                : Colors.black.withValues(alpha: 0.3),
            border: Border.all(
              color: isHovering
                  ? const Color(0xFFFFE58F)
                  : gem.color.withValues(alpha: 0.8),
              width: isHovering ? 2.5 : 1.8,
            ),
            boxShadow: isHovering
                ? [BoxShadow(color: gem.highlight.withValues(alpha: 0.8), blurRadius: 12)]
                : null,
          ),
          child: Center(
            child: Icon(
              Icons.diamond_outlined,
              size: displaySize * 0.45,
              color: gem.highlight.withValues(alpha: 0.7),
            ),
          ),
        );
      },
    );
  }

  Widget _buildGemVisual(GemType gem, {double size = 38, bool dimmed = false}) {
    return Opacity(
      opacity: dimmed ? 0.35 : 1.0,
      child: Image.asset(
        gem.assetPath,
        width: size,
        height: size,
        fit: BoxFit.contain,
        gaplessPlayback: true,
        errorBuilder: (_, __, ___) => Container(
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
                  'Зібрано ${_stickers.length} з ${kStickerItems.length}',
                  style: TextStyle(color: p.muted, fontWeight: FontWeight.w600),
                ),
              ),
              FilledButton.icon(
                style: FilledButton.styleFrom(backgroundColor: p.accent),
                onPressed: (_freeEnvelopes > 0 || _sparks >= 25) &&
                        _stickers.length < kStickerItems.length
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
              final sticker = kStickerItems[idx];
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
                          sticker.assetPath,
                          fit: BoxFit.contain,
                          gaplessPlayback: true,
                          errorBuilder: (_, __, ___) =>
                              Icon(Icons.auto_awesome, size: 40, color: p.gold),
                        ),
                      )
                    else
                      Icon(
                        Icons.lock_outline,
                        size: 32,
                        color: p.muted.withValues(alpha: 0.4),
                      ),
                    const SizedBox(height: 8),
                    Text(
                      unlocked ? sticker.title : '???',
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
    final remaining = List.generate(kStickerItems.length, (i) => i)
        .where((i) => !_stickers.contains(i))
        .toList();
    if (remaining.isEmpty) return;

    final chosen = remaining[Random().nextInt(remaining.length)];
    final sticker = kStickerItems[chosen];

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
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 120,
              child: Image.asset(
                sticker.assetPath,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const Icon(Icons.auto_awesome, size: 48),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'У ваш альбом вклеєно:\n«${sticker.title}»',
              textAlign: TextAlign.center,
            ),
          ],
        ),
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

// ======================= ВІКНО СТВОРЕННЯ / РЕДАГУВАННЯ СПРАВИ =======================
class _TaskEditorSheet extends StatefulWidget {
  final AppPalette palette;
  final Map<String, dynamic>? existingData;
  final bool defaultWithoutDate;
  final Future<void> Function(Map<String, dynamic> payload) onSave;

  const _TaskEditorSheet({
    required this.palette,
    required this.existingData,
    required this.defaultWithoutDate,
    required this.onSave,
  });

  @override
  State<_TaskEditorSheet> createState() => _TaskEditorSheetState();
}

class _TaskEditorSheetState extends State<_TaskEditorSheet> {
  late final TextEditingController _titleController;
  final TextEditingController _subtaskController = TextEditingController();

  DateTime? _selectedDate;
  String _repeatType = 'none';
  Set<int> _repeatDays = {};
  List> _subtasks = [];

  @override
  void initState() {
    super.initState();
    final data = widget.existingData;
    _titleController = TextEditingController(
      text: (data?['title'] ?? '').toString(),
    );
    if (data != null) {
      final ts = data['deadline'] as Timestamp?;
      _selectedDate = ts != null ? _dateOnly(ts.toDate()) : null;
      _repeatType = (data['repeatType'] ?? 'none').toString();
      _repeatDays = ((data['repeatDays'] as List?) ?? [])
          .whereType<num>()
          .map((e) => e.toInt())
          .toSet();
      _subtasks = _parseSubtasks(data['subtasks']);
    } else {
      _selectedDate = widget.defaultWithoutDate ? null : _dateOnly(DateTime.now());
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _subtaskController.dispose();
    super.dispose();
  }

  void _addSubtaskFromInput() {
    final text = _subtaskController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _subtasks.add({
        'id': 'sub_${DateTime.now().microsecondsSinceEpoch}_${_subtasks.length}',
        'title': text,
        'done': false,
        'rewarded': false,
      });
      _subtaskController.clear();
    });
  }

  Future<void> _submit() async {
    final title = _titleController.text.trim();
    if (title.isEmpty) return;

    final pendingStep = _subtaskController.text.trim();
    if (pendingStep.isNotEmpty) {
      _subtasks.add({
        'id': 'sub_${DateTime.now().microsecondsSinceEpoch}_${_subtasks.length}',
        'title': pendingStep,
        'done': false,
        'rewarded': false,
      });
    }

    final todayStart = _dateOnly(DateTime.now());
    List<int> finalRepeatDays = _repeatDays.toList()..sort();
    String finalRepeatType = _repeatType;
    DateTime? finalDate = _selectedDate;

    if (finalRepeatType == 'weekdays' && finalRepeatDays.isEmpty) {
      finalRepeatDays = [todayStart.weekday];
    }

    if (finalRepeatType == 'daily' || finalRepeatType == 'weekdays') {
      finalDate = _nextOccurrence(
        from: finalDate ?? todayStart,
        repeatType: finalRepeatType,
        repeatDays: finalRepeatDays,
      );
    } else {
      finalRepeatDays = [];
    }

    Navigator.pop(context);
    await widget.onSave({
      'title': title,
      'deadline': finalDate != null ? Timestamp.fromDate(finalDate) : null,
      'repeatType': finalRepeatType,
      'repeatDays': finalRepeatDays,
      'subtasks': _subtasks,
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    final todayStart = _dateOnly(DateTime.now());
    final tomorrowStart = todayStart.add(const Duration(days: 1));
    final isEditing = widget.existingData != null;

    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 18,
        bottom: MediaQuery.of(context).viewInsets.bottom + 22,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              isEditing ? 'Редагувати справу' : 'Нова справа',
              style: GoogleFonts.cormorantGaramond(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: p.ink,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _titleController,
              autofocus: !isEditing,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submit(),
              decoration: InputDecoration(
                hintText: 'Що потрібно зробити або не забути?',
                filled: true,
                fillColor: p.bg,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'Коли',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: p.muted,
              ),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                ChoiceChip(
                  label: const Text('У думки (без дати)'),
                  selected: _selectedDate == null && _repeatType == 'none',
                  onSelected: (_) => setState(() {
                    _selectedDate = null;
                    _repeatType = 'none';
                  }),
                ),
                ChoiceChip(
                  label: const Text('Сьогодні'),
                  selected: _selectedDate != null && _dateOnly(_selectedDate!) == todayStart,
                  onSelected: (_) => setState(() => _selectedDate = todayStart),
                ),
                ChoiceChip(
                  label: const Text('Завтра'),
                  selected: _selectedDate != null && _dateOnly(_selectedDate!) == tomorrowStart,
                  onSelected: (_) => setState(() => _selectedDate = tomorrowStart),
                ),
                ActionChip(
                  avatar: const Icon(Icons.calendar_today, size: 16),
                  label: Text(
                    _selectedDate != null &&
                            _dateOnly(_selectedDate!) != todayStart &&
                            _dateOnly(_selectedDate!) != tomorrowStart
                        ? DateFormat('dd.MM.yyyy').format(_selectedDate!)
                        : 'Інша дата',
                  ),
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _selectedDate ?? todayStart,
                      firstDate: todayStart.subtract(const Duration(days: 1)),
                      lastDate: todayStart.add(const Duration(days: 365)),
                    );
                    if (picked != null && mounted) {
                      setState(() => _selectedDate = _dateOnly(picked));
                    }
                  },
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              'Повторювана рутина',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: p.muted,
              ),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                ChoiceChip(
                  label: const Text('Без повтору'),
                  selected: _repeatType == 'none',
                  onSelected: (_) => setState(() => _repeatType = 'none'),
                ),
                ChoiceChip(
                  label: const Text('Щодня'),
                  selected: _repeatType == 'daily',
                  onSelected: (_) => setState(() {
                    _repeatType = 'daily';
                    _selectedDate ??= todayStart;
                  }),
                ),
                ChoiceChip(
                  label: const Text('Дні тижня'),
                  selected: _repeatType == 'weekdays',
                  onSelected: (_) => setState(() {
                    _repeatType = 'weekdays';
                    if (_repeatDays.isEmpty) {
                      _repeatDays = {todayStart.weekday};
                    }
                    _selectedDate ??= todayStart;
                  }),
                ),
              ],
            ),
            if (_repeatType == 'weekdays') ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: List.generate(7, (i) {
                  final dayNum = i + 1;
                  final selected = _repeatDays.contains(dayNum);
                  return FilterChip(
                    label: Text(kWeekdayShort[i]),
                    selected: selected,
                    showCheckmark: false,
                    visualDensity: VisualDensity.compact,
                    onSelected: (val) {
                      setState(() {
                        if (val) {
                          _repeatDays.add(dayNum);
                        } else if (_repeatDays.length > 1) {
                          _repeatDays.remove(dayNum);
                        }
                      });
                    },
                  );
                }),
              ),
            ],
            const SizedBox(height: 14),
            Text(
              'Мікрокроки (+1 ✨ за кожен крок)',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: p.muted,
              ),
            ),
            const SizedBox(height: 6),
            for (int i = 0; i < _subtasks.length; i++)
              Container(
                margin: const EdgeInsets.only(bottom: 6),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: p.bg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Icon(
                      _subtasks[i]['done'] == true
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      size: 16,
                      color: _subtasks[i]['done'] == true ? p.accent : p.muted,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _subtasks[i]['title'].toString(),
                        style: const TextStyle(fontSize: 13),
                      ),
                    ),
                    InkWell(
                      onTap: () => setState(() => _subtasks.removeAt(i)),
                      child: Icon(Icons.close, size: 17, color: p.muted),
                    ),
                  ],
                ),
              ),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _subtaskController,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _addSubtaskFromInput(),
                    decoration: InputDecoration(
                      hintText: 'Додати дрібний крок...',
                      isDense: true,
                      filled: true,
                      fillColor: p.bg,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                IconButton.filledTonal(
                  onPressed: _addSubtaskFromInput,
                  icon: const Icon(Icons.add),
                  tooltip: 'Додати крок',
                ),
              ],
            ),
            const SizedBox(height: 18),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: p.accent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: _submit,
              child: Text(
                isEditing ? 'Зберегти зміни' : 'Додати справу (+1 ✨)',
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
