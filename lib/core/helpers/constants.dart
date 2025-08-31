bool isLoggedInUser = false;
bool hasLaunchedBefore = false;
const String ipAddress = "192.168.1.3";

class SharedPrefKeys {
  static const String userId = 'userId';
  static const String hasLaunchedBefore = 'hasLaunchedBefore';
  static const String recentSearches = 'recentSearches';
}

class AppStrings {
  static const String appName = "North Dashboard";

  static String helloUser(String name) => "Hello $name";
  static const String welcomeQuestion = "What would you like to learn today?";
  static const String searchHint = "Search here";
  static const String categories = "Categories";
  static const String seeAll = "See all";
  static const String recommended = "Recommended";
  static const String continueWatching = "Continue watching";

  static String numberOfStudents(int students) => "$students std";

  static String priceOfCourse(int price) => "$price LE";
  static const String recentSearch = "Recent search";
  static const String clearAll = "Clear all";
  static const String search = "Search";
  static const String filter = "Filter";
  static const String recommendedCourses = "Recommended Courses";
  static const String courseDetails = "Course Details";
  static const String progress = "Progress";
  static const String completed = "Completed";

  /// Fonts:-
  static const String sfFont = "sf";

  /// Icons:-
  static const String baseIconsUrl = "assets/images/icons";
  static const String heartFillIcon = "$baseIconsUrl/heart_fill.png";
  static const String heartOutlineIcon = "$baseIconsUrl/heart_outline.png";
  static const String heartIcon = "$baseIconsUrl/heart.png";
  static const String notificationIcon = "$baseIconsUrl/notification.png";
  static const String searchIcon = "$baseIconsUrl/search-normal.png";
  static const String filtersIcon = "$baseIconsUrl/filters.png";
  static const String closeCircle = "$baseIconsUrl/close_circle.png";
  static const String clock = "$baseIconsUrl/clock.png";
  static const String playCircle = "$baseIconsUrl/play_circle.png";
  static const String pause = "$baseIconsUrl/pause.png";
  static const String square = "$baseIconsUrl/3d_square.png";
  static const String information = "$baseIconsUrl/information.png";
  static const String statusUp = "$baseIconsUrl/status_up.png";
  static const String videoSquare = "$baseIconsUrl/video-square.png";
  static const String unlock = "$baseIconsUrl/unlock.png";
  static const String lock = "$baseIconsUrl/lock.png";
  static const String starFill = "$baseIconsUrl/star_filled.png";
  static const String star = "$baseIconsUrl/star.png";
  static const String siren = "$baseIconsUrl/siren.png";
  static const String pokeArrow = "$baseIconsUrl/poke_arrow.png";
  static const String profileAdd = "$baseIconsUrl/profile_add.png";
  static const String taskSquare = "$baseIconsUrl/task_square.png";
  static const String eyeTasks = "$baseIconsUrl/eye_tasks.png";
  static const String poke = "$baseIconsUrl/poke.png";
  static const String trash = "$baseIconsUrl/trash.png";
  static const String export = "$baseIconsUrl/export.png";
  static const String editBlue = "$baseIconsUrl/edit_blue.png";
  static const String calendar = "$baseIconsUrl/calendar.png";
  static const String alarm = "$baseIconsUrl/alarm.png";
}
