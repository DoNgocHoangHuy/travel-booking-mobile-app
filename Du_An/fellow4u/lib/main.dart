import 'package:flutter/material.dart';
import 'theme.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/sign_up_screen.dart';
import 'screens/sign_in_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/check_email_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/guide_profile_screen.dart';
import 'screens/choose_trip_screen.dart';
import 'screens/add_new_attraction_screen.dart';
import 'screens/tour_detail_screen.dart';
import 'screens/search_screen.dart';
import 'screens/search_results_screen.dart';
import 'screens/guides_more_screen.dart';
import 'screens/tours_more_screen.dart';
import 'screens/my_trips_screen.dart';
import 'screens/create_new_trip_screen.dart';
import 'screens/trip_detail_screen.dart';
import 'screens/payment_screen.dart';
import 'screens/chat_list_screen.dart';
import 'screens/chat_detail_screen.dart';
import 'screens/chat_add_friend_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/edit_profile_screen.dart';
import 'screens/change_password_screen.dart';
import 'screens/my_photos_screen.dart';
import 'screens/add_photos_screen.dart';
import 'screens/my_journeys_profile_screen.dart';
import 'screens/add_journey_screen.dart';
import 'screens/blog_detail_screen.dart';

void main() {
  runApp(const Fellow4UApp());
}

class Fellow4UApp extends StatelessWidget {
  const Fellow4UApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fellow4U',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/signin': (context) => const SignInScreen(),
        '/forgot_password': (context) => const ForgotPasswordScreen(),
        '/check_email': (context) => const CheckEmailScreen(),
        '/explore': (context) => const ExploreScreen(),
        '/guide_profile': (context) => const GuideProfileScreen(),
        '/choose_trip': (context) => const ChooseTripScreen(),
        '/add_attraction': (context) => const AddNewAttractionScreen(),
        '/tour_detail': (context) => const TourDetailScreen(),
        '/search': (context) => const SearchScreen(),
        '/search_results': (context) => SearchResultsScreen(
          query: ModalRoute.of(context)?.settings.arguments as String? ?? 'Danang, Vietnam'
        ),
        '/guides_more': (context) => const GuidesMoreScreen(),
        '/tours_more': (context) => const ToursMoreScreen(),
        '/my_trips': (context) => const MyTripsScreen(),
        '/create_new_trip': (context) => const CreateNewTripScreen(),
        '/my_trip_detail': (context) {
          final trip = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>? ?? {};
          return TripDetailScreen(trip: trip);
        },
        '/payment': (context) {
          final trip = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>? ?? {};
          return PaymentScreen(trip: trip);
        },
        '/chat_list': (context) => const ChatListScreen(),
        '/chat_detail': (context) {
          final chatData = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>? ?? {};
          return ChatDetailScreen(chatData: chatData);
        },
        '/chat_add_friend': (context) => const ChatAddFriendScreen(),
        '/notifications': (context) => const NotificationsScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/edit_profile': (context) => const EditProfileScreen(),
        '/change_password': (context) => const ChangePasswordScreen(),
        '/my_photos': (context) => const MyPhotosScreen(),
        '/add_photos': (context) => const AddPhotosScreen(),
        '/my_journeys_profile': (context) => const MyJourneysProfileScreen(),
        '/add_journey': (context) => const AddJourneyScreen(),
        '/blog_detail': (context) => const BlogDetailScreen(),
      },
    );
  }
}
