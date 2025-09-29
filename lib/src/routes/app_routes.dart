
import '../modules/initial/page/initial_page.dart';
import '../modules/home/page/home_page.dart';
import '../modules/history/page/history_page.dart';

class AppRoutes {
  static const String initial = '/';
  static const String home = '/home';
  static const String history = '/history';

  static final routes = {
    initial: (context) => const InitialPage(),
    home: (context) => const HomePage(),
    history: (context) => const HistoryPage(),
  };
}