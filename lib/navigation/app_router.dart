import 'package:flutter/material.dart';
import '../models/car.dart';
import '../screens/admin/admin_screens.dart';
import '../screens/auth/auth_screens.dart';
import '../screens/bookings/booking_screens.dart';
import '../screens/browse/browse_screens.dart';
import '../screens/cars/car_screens.dart';
import '../screens/home/home_screen.dart';
import '../screens/messages/message_screens.dart';
import '../screens/owner/owner_screens.dart';
import '../screens/profile/profile_screens.dart';
import 'app_routes.dart';

abstract final class AppRouter {
  static Route<void> onGenerateRoute(RouteSettings settings) {
    final Widget page = switch (settings.name) {
      AppRoutes.home => const HomeScreen(), AppRoutes.login => const LoginScreen(), AppRoutes.register => RegisterScreen(initialOwner: settings.arguments == true),
      AppRoutes.browse => const BrowseScreen(), AppRoutes.carDetails => CarDetailsScreen(car: settings.arguments is Car ? settings.arguments as Car : null), AppRoutes.bookingRequest => BookingRequestScreen(car: settings.arguments is Car ? settings.arguments as Car : null),
      AppRoutes.renterDashboard => const RenterDashboardScreen(), AppRoutes.ownerDashboard => const OwnerDashboardScreen(), AppRoutes.myCars => const MyCarsScreen(), AppRoutes.addCar => const AddCarScreen(),
      AppRoutes.messages => const MessagesInboxScreen(), AppRoutes.conversation => const ConversationScreen(),
      AppRoutes.profile => const ProfileScreen(), AppRoutes.editProfile => const EditProfileScreen(), AppRoutes.reviews => const ReviewsScreen(),
      AppRoutes.adminLogin => const AdminLoginScreen(), AppRoutes.adminDashboard => const AdminDashboardScreen(),
      _ => const HomeScreen(),
    };
    return MaterialPageRoute<void>(builder: (_) => page, settings: settings);
  }
}
