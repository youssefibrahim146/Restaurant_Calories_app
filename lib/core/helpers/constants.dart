import 'package:easy_localization/easy_localization.dart';

bool isLoggedInUser = false;
bool hasLaunchedBefore = false;
bool rememberMe = false;
const String ipAddress = "192.168.1.110";

class SharedPrefKeys {
  static const String token = 'token';
  static const String hasLaunchedBefore = 'hasLaunchedBefore';
  static const String rememberMe = 'rememberMe';
}

class AppAssets {
  /// Fonts:-
  static const String sfFont = "sf";

  /// Images:-
  static const String baseImagesUrl = "assets/images";
  static const String rcLogo = "$baseImagesUrl/rc_logo.png";
  static const String leaves = "$baseImagesUrl/leaves.png";
  static const String firstOnboardingImage = "$baseImagesUrl/onboarding_1.png";
  static const String secondOnboardingImage = "$baseImagesUrl/onboarding_2.png";
  static const String thirdOnboardingImage = "$baseImagesUrl/onboarding_3.png";
  static const String luxuryRestaurantIcon = "$baseImagesUrl/luxury.png";
  static const String fastFoodRestaurantIcon = "$baseImagesUrl/fast_food.png";
  static const String coffeeShop = "$baseImagesUrl/coffee_shop.png";
  static const String breakfastImage = "$baseImagesUrl/breakfast_image.png";
  static const String breakfastImageSelected =
      "$baseImagesUrl/breakfast_image_selected.png";
  static const String dinnerImage = "$baseImagesUrl/dinner_image.png";
  static const String dinnerImageSelected =
      "$baseImagesUrl/dinner_image_selected.png";
  static const String lunchImage = "$baseImagesUrl/lunch_image.png";
  static const String lunchImageSelected =
      "$baseImagesUrl/lunch_image_selected.png";
  static const String snacksImage = "$baseImagesUrl/snacks_image.png";
  static const String snacksImageSelected =
      "$baseImagesUrl/snacks_image_selected.png";

  /// Icons:-
  static const String baseIconsUrl = "assets/images/icons";
  static const String forward = "$baseIconsUrl/forward.svg";
  static const String backward = "$baseIconsUrl/backward.svg";
  static const String email = "$baseIconsUrl/email.svg";
  static const String lock = "$baseIconsUrl/lock.svg";
  static const String eye = "$baseIconsUrl/eye.svg";
  static const String eyeSlash = "$baseIconsUrl/eye_slash.svg";
  static const String arrowRight = "$baseIconsUrl/arrow_right.svg";
  static const String filter = "$baseIconsUrl/filter.svg";
  static const String mapPin = "$baseIconsUrl/map_pin.svg";
  static const String mapPinGray = "$baseIconsUrl/map_pin_gray.svg";
  static const String caloriesIcon = "$baseIconsUrl/cal.svg";
  static const String fast = "$baseIconsUrl/action_fast.svg";
  static const String arrowLeft = "$baseIconsUrl/arrow_left.svg";
  static const String timer = "$baseIconsUrl/timer.svg";
  static const String location = "$baseIconsUrl/location.svg";
  static const String favorite = "$baseIconsUrl/favorite.svg";
  static const String send = "$baseIconsUrl/send.svg";
  static const String done = "$baseIconsUrl/done.svg";
  static const String coffee = "$baseIconsUrl/coffee.svg";
  static const String hamburger = "$baseIconsUrl/hamburger.svg";
  static const String caloriesBorder = "$baseIconsUrl/calories_border.svg";
  static const String heart = "$baseIconsUrl/heart.svg";
  static const String profileTick = "$baseIconsUrl/profile_tick.svg";
  static const String magicPen = "$baseIconsUrl/magic_pen.svg";
  static const String noNotifications = "$baseIconsUrl/no_notifications.svg";
  static const String settingIcon = "$baseIconsUrl/setting.svg";
  static const String homeIcon = "$baseIconsUrl/home.svg";
  static const String homeSelectedIcon = "$baseIconsUrl/home_selected.svg";
  static const String matchIcon = "$baseIconsUrl/match.svg";
  static const String matchSelectedIcon = "$baseIconsUrl/match_selected.svg";
  static const String nearbyIcon = "$baseIconsUrl/nearby.svg";
  static const String nearbySelectedIcon = "$baseIconsUrl/nearby_selected.svg";
  static const String communityIcon = "$baseIconsUrl/community.svg";
  static const String communitySelectedIcon =
      "$baseIconsUrl/community_selected.svg";
  static const String profileIcon = "$baseIconsUrl/profile.svg";
  static const String profileSelectedIcon =
      "$baseIconsUrl/profile_selected.svg";
  static const String edit = "$baseIconsUrl/edit.svg";
  static const String editFilled = "$baseIconsUrl/edit_filled.svg";
  static const String editPen = "$baseIconsUrl/edit_pen.svg";
  static const String bowlSteam = "$baseIconsUrl/bowl_steam.svg";
  static const String bowlSteamFilled = "$baseIconsUrl/bowl_steam_filled.svg";
  static const String forkKnife = "$baseIconsUrl/fork_knife.svg";
  static const String forkKnifeFilled = "$baseIconsUrl/fork_knife_filled.svg";
  static const String cartIcon = "$baseIconsUrl/cart.svg";
  static const String changePasswordIcon = "$baseIconsUrl/change_password.svg";
  static const String deleteAccountIcon = "$baseIconsUrl/delete_account.svg";
  static const String profileAddIcon = "$baseIconsUrl/profile_add.svg";
  static const String notification = "$baseIconsUrl/notification.svg";
  static const String logoutIcon = "$baseIconsUrl/logout.svg";
  static const String logoutDialogIcon = "$baseIconsUrl/logout_dialog_icon.svg";
  static const String deleteAccountDialogIcon =
      "$baseIconsUrl/delete_account_dialog_icon.svg";
  static const String security = "$baseIconsUrl/security.svg";
  static const String dollarCircle = "$baseIconsUrl/dollar_circle.svg";
  static const String filterTick = "$baseIconsUrl/filter_tick.svg";
  static const String repeatCircle = "$baseIconsUrl/repeat_circle.svg";
  static const String marker = "$baseIconsUrl/marker.png";
  static const String notificationsIcon = "$baseIconsUrl/bell.svg";
  static const String myLocation = "$baseIconsUrl/my_location.png";
  static const String sendButton = "$baseIconsUrl/send_button.svg";
  static const String addSquareIcon = "$baseIconsUrl/add_square.svg";
  static const String addSquareOutlineIcon =
      "$baseIconsUrl/add_square_outline.svg";
  static const String tickSquareIcon = "$baseIconsUrl/tick_square.svg";
  static const String profileAddFilledIcon =
      "$baseIconsUrl/profile_add_filled.svg";
  static const String translateIcon = "$baseIconsUrl/translate.svg";
  static const String settingsIcon = "$baseIconsUrl/settings.svg";
  static const String aboutRc = "$baseIconsUrl/info-circle.svg";
  static const String helpIcon = "$baseIconsUrl/help.svg";

  /// Jsons:-
  static const String noResultsAnimation = "assets/jsons/no_result.json";
}

class AppStrings {
  static String appName = "Restaurant Calories";
  static String community = "community".tr();
  static String sendAMessage = "sendAMessage".tr();
  static String currency = "currency".tr();
  static String developedBy = "developedBy".tr();
  static String heda = "heda".tr();
  static String profile = "profile".tr();
  static String profileNoSpace = "profileNoSpace".tr();
  static String team = "team".tr();
  static String firstOnboardingTitle = "firstOnboardingTitle".tr();
  static String firstOnboardingSubTitle = "firstOnboardingSubTitle".tr();
  static String firstOnboardingBody = "firstOnboardingBody".tr();
  static String secondOnboardingTitle = "secondOnboardingTitle".tr();
  static String secondOnboardingSubTitle = "secondOnboardingSubTitle".tr();
  static String secondOnboardingBody = "secondOnboardingBody".tr();
  static String thirdOnboardingTitle = "thirdOnboardingTitle".tr();
  static String thirdOnboardingSubTitle = "thirdOnboardingSubTitle".tr();
  static String thirdOnboardingBody = "thirdOnboardingBody".tr();
  static String next = "next".tr();
  static String getStarted = "getStarted".tr();
  static String signUp = "signUp".tr();
  static String login = "login".tr();
  static String signUpMessage = "signUpMessage".tr();
  static String loginMessage = "loginMessage".tr();
  static String enterEmail = "enterEmail".tr();
  static String enterPassword = "enterPassword".tr();
  static String confirmPassword = "confirmPassword".tr();
  static String youAgreeToOur = "youAgreeToOur".tr();
  static String termsAndConditions = "termsAndConditions".tr();
  static String rememberMe = "rememberMe".tr();
  static String forgotPasswordQuestion = "forgotPasswordQuestion".tr();
  static String forgotPassword = "forgotPassword".tr();
  static String dontHaveAccount = "dontHaveAccount".tr();
  static String alreadyHaveAccount = "alreadyHaveAccount".tr();
  static String locationDetails = "locationDetails".tr();
  static String searchHere = "searchHere".tr();
  static String orderNow = "orderNow".tr();
  static String saveChanges = "saveChanges".tr();
  static String category = "category".tr();
  static String trendyMeals = "trendyMeals".tr();
  static String nearby = "nearby".tr();
  static String lastOrders = "lastOrders".tr();
  static String seeAll = "seeAll".tr();
  static String search = "search".tr();
  static String verify = "verify".tr();
  static String forYourSecurity = "forYourSecurity".tr();
  static String passwordRules = "passwordRules".tr();
  static String reset = "reset".tr();
  static String reviews = "reviews".tr();
  static String review = "review".tr();
  static String changePassword = "changePassword".tr();
  static String oldPassword = "oldPassword".tr();
  static String newPassword = "newPassword".tr();
  static String change = "change".tr();
  static String deleteAccount = "deleteAccount".tr();
  static String logout = "logout".tr();
  static String editProfile = "editProfile".tr();
  static String ordersDetails = "ordersDetails".tr();
  static String setting = "setting".tr();
  static String lastMatchedMeal = "lastMatchedMeal".tr();
  static String likedMeals = "likedMeals".tr();
  static String likedRestaurants = "likedRestaurants".tr();
  static String createGroup = "createGroup".tr();
  static String resetPassword = "resetPassword".tr();
  static String delete = "delete".tr();
  static String cancel = "cancel".tr();
  static String logoutButton = "logoutButton".tr();
  static String all = "all".tr();
  static String pizzaLover = "pizzaLover".tr();
  static String groups = "groups".tr();
  static String friends = "friends".tr();
  static String addNewFriend = "addNewFriend".tr();
  static String createGroups = "createGroups".tr();
  static String generateNewPassword = "generateNewPassword".tr();
  static String enterYourNewPasswordHere = "enterYourNewPasswordHere".tr();
  static String passwordReset = "passwordReset".tr();
  static String passwordResetMessage = "passwordResetMessage".tr();
  static String luxuryRestaurant = "luxuryRestaurant".tr();
  static String fastFood = "fastFood".tr();
  static String luxury = "luxury".tr();
  static String fastFoodRestaurant = "fastFoodRestaurant".tr();
  static String coffeeShops = "coffeeShops".tr();
  static String likedRestaurants2 = "likedRestaurants2".tr();
  static String mailAddressHere = "mailAddressHere".tr();
  static String emailVerification = "emailVerification".tr();
  static String enterYourCodeHere = "enterYourCodeHere".tr();
  static String enterThe6digitcodethatsendtoyouremailaddress =
      "enterThe6digitcodethatsendtoyouremailaddress".tr();
  static String enteryouremailaddressassociatedwithyouraccount =
      "enteryouremailaddressassociatedwithyouraccount".tr();
  static String mealDetails = "mealDetails".tr();
  static String ingredients = "ingredients".tr();
  static String passwordChangedSuccessfully = "passwordChangedSuccessfully"
      .tr();
  static String passwordChangedMessage = "passwordChangedMessage".tr();
  static String notifications = "notifications".tr();
  static String questionDialogTitle = "questionDialogTitle".tr();
  static String logoutDialogMessage = "logoutDialogMessage".tr();
  static String deleteAccountDialogTitle = "deleteAccountDialogTitle".tr();
  static String calorieMatch = "calorieMatch".tr();
  static String addADescription = "addADescription".tr();
  static String typing = "typing".tr();
  static String addStory = "addStory".tr();
  static String name = "name".tr();
  static String userName = "userName".tr();
  static String profileUpdated = "profileUpdated".tr();
  static String profileUpdatedMessage = "profileUpdatedMessage".tr();
  static String error = "error".tr();
  static String gotIt = "gotIt".tr();
  static String meals = "meals".tr();
  static String sorry = "sorry".tr();
  static String noResults = "noResults".tr();
  static String matchYourSearch = "matchYourSearch".tr();
  static String pleaseEnterAValidEmail = "pleaseEnterAValidEmail".tr();
  static String seeNow = "seeNow".tr();
  static String searchLocation = "searchLocation".tr();
  static String pleaseEnterALocation = "pleaseEnterALocation".tr();
  static String km = "km".tr();
  static String authenticationError = "authenticationError".tr();
  static String orderLocation = "orderLocation".tr();
  static String justFindWhatYouNeed = "justFindWhatYouNeed".tr();
  static String mealType = "mealType".tr();
  static String customizeYourMeal = "customizeYourMeal".tr();
  static String calories = "calories".tr();
  static String kcal = "kcal".tr();
  static String restaurantName = "restaurantName".tr();
  static String showResult = "showResult".tr();
  static String chooseSize = "chooseSize".tr();
  static String singleOrDouble = "singleOrDouble".tr();
  static String totalCalories = "totalCalories".tr();
  static String during = "during".tr();
  static String forString = "forString".tr();
  static String persons = "persons".tr();
  static String from = "from".tr();
  static String fat = "fat".tr();
  static String protein = "protein".tr();
  static String carbs = "carbs".tr();
  static String veggies = "veggies".tr();
  static String g = "g".tr();
  static String locationPermissionIsRequiredToContinue =
      "locationPermissionIsRequiredToContinue".tr();
  static String mealsResult = "mealsResult".tr();
  static String noMealsFound = "noMealsFound".tr();
  static String deleteYourAccount = "deleteYourAccount".tr();
  static String sDrinks = "sDrinks".tr();
  static String sMeals = "sMeals".tr();
  static String noRestaurantsFound = "noRestaurantsFound".tr();
  static String shareTheFlavor = "shareTheFlavor".tr();
  static String letOthersKnowWhatYouThinkYourReviewMakesADifference =
      "letOthersKnowWhatYouThinkYourReviewMakesADifference".tr();
  static String enjoyedYourMeal = "enjoyedYourMeal".tr();
  static String writeYourReview = "writeYourReview".tr();
  static String pleaseEnterAReview = "pleaseEnterAReview".tr();
  static String submitReview = "submitReview".tr();
  static String reviewSubmittedSuccessfully = "reviewSubmittedSuccessfully"
      .tr();
  static String thankYouForYourReview = "thankYouForYourReview".tr();
  static String pleaseEnterAValidPassword = "pleaseEnterAValidPassword".tr();
  static String passwordDoesNotMatch = "passwordDoesNotMatch".tr();
  static String kmAway = "kmAway".tr();
  static String pleaseEnterAValidValue = "pleaseEnterAValidValue".tr();
  static String h = "h".tr();
  static String m = "m".tr();
  static String s = "s".tr();
  static String locationNotFound = "locationNotFound".tr();
  static String reviewDeletedSuccessfully = "reviewDeletedSuccessfully".tr();
  static String home = "home".tr();
  static String match = "match".tr();
  static String breakfast = "breakfast".tr();
  static String lunch = "lunch".tr();
  static String dinner = "dinner".tr();
  static String snacks = "snacks".tr();
  static String noBread = "noBread".tr();
  static String lowFat = "lowFat".tr();
  static String highProtein = "highProtein".tr();
  static String vegan = "vegan".tr();
  static String noSugar = "noSugar".tr();
  static String glutenFree = "glutenFree".tr();
  static String dairyFree = "dairyFree".tr();
  static String lowCarb = "lowCarb".tr();
  static String ketoFriendly = "ketoFriendly".tr();
  static String me = "me".tr();
  static String questionMark = "questionMark".tr();
  static String groupName = "groupName".tr();
  static String notInGroupMessage = "notInGroupMessage".tr();
  static String joinGroupButton = "joinGroupButton".tr();
  static String friendRequests = "friendRequests".tr();
  static String agreeToOurTermsAndConditions = "agreeToOurTermsAndConditions"
      .tr();
  static String noConversations = "noConversations".tr();
  static String noFriends = "noFriends".tr();
  static String cameraPermissionRequired = "cameraPermissionRequired".tr();
  static String failedToTakePhoto = "failedToTakePhoto".tr();
  static String noUsersFound = "noUsersFound".tr();
  static String noFriendRequests = "noFriendRequests".tr();
  static String back = "back".tr();
  static String lastMatchedMeal2 = "Last Matched Meal".tr();
  static String likedRestaurants3 = "Liked Restaurants".tr();
  static String accountOwnership = "Account Ownership".tr();
  static String aboutRc = "About RC ".tr();
  static String getHelp = "Get Help".tr();
}
