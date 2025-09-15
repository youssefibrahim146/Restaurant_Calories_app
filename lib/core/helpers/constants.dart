bool isLoggedInUser = false;
bool hasLaunchedBefore = false;
const String ipAddress = "192.168.1.22";

class SharedPrefKeys {
  static const String token = 'token';
  static const String hasLaunchedBefore = 'hasLaunchedBefore';
  static const String recentSearches = 'recentSearches';
}

class AppStrings {
  static const String appName = "Restaurant Calories";
  static const String community = "Community";
  static const String sendamessage = "send a message";
  static const String currency = "EGP";
  static const String developedBy = "Developed By";
  static const String heda = " HEDA ";
  static const String profile = " Profile ";
  static const String team = "team";
  static const String firstOnboardingTitle = "Meal Match";
  static const String firstOnboardingSubTitle = "Find Your Perfect Bite";
  static const String firstOnboardingBody =
      "Get meal suggestions tailored to your diet and preferences — no more second-guessing what to eat!";
  static const String secondOnboardingTitle = "Nearby Smart Meals";
  static const String secondOnboardingSubTitle = "Smart Meals Around You";
  static const String secondOnboardingBody =
      "Discover nearby restaurants offering meals that match your calorie goals — sorted by distance, type, and availability.";
  static const String thirdOnboardingTitle = "Community";
  static const String thirdOnboardingSubTitle = "Eat, Share, Connect";
  static const String thirdOnboardingBody =
      "Join groups, share food stories, and get inspired by meals others are enjoying. It’s food with a social twist!";
  static const String next = "Next";
  static const String getStarted = "Get Started";
  static const String signUp = "Sign Up";
  static const String login = "Login";
  static const String signUpMessage =
      "Sign up to explore, share, and match your food preferences";
  static const String loginMessage =
      "Access your account and pick up right where you left off.";
  static const String enterEmail = "Enter Your Email";
  static const String enterPassword = "Enter Password";
  static const String confirmPassword = "Confirm Password";
  static const String youAgreeToOur = "you agree to our ";
  static const String termsAndConditions =
      "Terms & Conditions and Privacy Policy.";
  static const String rememberMe = "Remember me";
  static const String forgotPasswordQuestion = "Forget Password?";
  static const String forgotPassword = "Forget Password";
  static const String dontHaveAccount = "Don’t have an account? ";
  static const String alreadyHaveAccount = "Already have an account? ";
  static const String locationDetails = "Location details";
  static const String searchHere = "Search here...";
  static const String orderNow = "Order now";
  static const String saveChanges = "Save Changes";
  static const String category = "Category";
  static const String trendyMeals = "Trendy Meals";
  static const String nearby = "Nearby";
  static const String lastOrders = "Last orders";
  static const String seeAll = "See all";
  static const String search = "Search here...";
  static const String verify = "Verify";
  static const String forYourSecurity = "For your security";
  static const String passwordRules = '''
* Choose a strong and unique password that you haven't used before\n\n
* Avoid using easily guessable information like your name or birthdate\n\n
* Never share your password with anyone
''';
  static const String reset = "Reset";
  static const String reviews = "Reviews";
  static const String changePassword = "Change Password";
  static const String oldPassword = "Old Password";
  static const String newPassword = "New Password";
  static const String change = "Change";
  static const String deleteAccount = "Delete Account";
  static const String logout1 = "Log out";
  static const String editProfile = "Edit Profile";
  static const String ordersDetails = "Orders details";
  static const String setting = "Setting";
  static const String lastMatchedMeal = "Last Matched Meal";
  static const String likedMeals = "Liked meals";
  static const String likedRestaurants = "Liked Restaurants";
  static const String createGroup = "Create Group";
  static const String resetPassword = "Reset Password";
  static const String delete = "Delete";
  static const String cancel = "Cancel";
  static const String logoutButton = "Log out";
  static const String all = "All";
  static const String pizzaLover = "Pizza Lover";
  static const String groups = "Groups";
  static const String friends = "Friends";
  static const String addNewFriend = "Add New Friend";
  static const String createGroups = "Create Group";
  static const String generateNewPassword = "Generate New Password";
  static const String enterYourNewPasswordHere =
      "Enter your new password here ,and make it different from previous.";
  static const String passwordReset = "Password Reset!";
  static const String passwordResetMessage =
      "You’ve successfully set a new password. You can now log in securely and continue where you left off.";
  static const String luxuryRestaurant = "Luxury Restaurant";
  static const String fastFood = "Fast Food";
  static const String fastFoodRestaurant = "Fast food Restaurant";
  static const String coffeeShops = "Coffee Shops";
  static const String likedRestaurants2 = "Liked Restaurants";
  static const String mailAddressHere = "Mail Address Here";
  static const String emailVerification = "Email Verification";
  static const String enterYourCodeHere = "Enter Your Code Here";
  static const String enterThe6digitcodethatsendtoyouremailaddress =
      "Enter the 6 digit code that send to your email address.";
  static const String enteryouremailaddressassociatedwithyouraccount =
      "Enter your email address associated with your account.";
  static const String mealDetails = "Meal details";
  static const String ingredients = "Ingredients";
  static const String passwordChangedSuccessfully =
      "Password Changed Successfully!";
  static const String passwordChangedMessage =
      "You can now log in securely using your new password. Stay safe!";
  static const String notifications = "Notifications";
  static const String questionDialogTitle = "Are you sure you want to ";
  static const String logoutDialogMessage =
      "You’ll need to log in again to access your account. Any unsaved changes may be lost.";
  static const String deleteAccountDialogTitle =
      "This action is permanent and will remove all your data, preferences, and activity history. You won’t be able to recover your account later.";
  static const String calorieMatch = "Calorie Match";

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
  static const String calories = "$baseIconsUrl/cal.svg";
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
  static const String logout = "$baseIconsUrl/logout.svg";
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
  static const String addFriendIcon = "$baseIconsUrl/Add friend.svg";
  static const String addSquareIcon = "$baseIconsUrl/add-square.svg";
  static const String tickSquareIcon = "$baseIconsUrl/tick-square.svg";
  static const String profileAdd = "$baseIconsUrl/profile-add.svg";

  /// Jsons:-
  static const String noResults = "assets/jsons/no_result.json";
}
