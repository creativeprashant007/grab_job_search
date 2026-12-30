import 'package:flutter/material.dart';
import '../../features/index/presentation/view/index_screen.dart';
import '../../features/home/presentation/view/home_screen.dart';
import '../../features/jobs/presentation/view/job_search_screen.dart';
import '../../features/jobs/presentation/view/search_results_screen.dart';
import '../../features/jobs/presentation/view/job_details_screen.dart';
import '../../features/jobs/presentation/view/application_screens.dart';
import '../../features/shifts/presentation/view/shift_detail_screen.dart';
import '../../features/shifts/presentation/view/directions_screen.dart';
import '../../features/shifts/presentation/view/active_shift_screen.dart';
import '../../features/shifts/presentation/view/clock_out_screen.dart';
import '../../features/messages/presentation/view/chat_screen.dart';
import '../../features/messages/presentation/view/conversation_details_screen.dart';
import '../../features/wallet/presentation/view/wallet_screen.dart';
import '../../features/wallet/presentation/view/wallet_details_screen.dart';
import '../../features/profile/presentation/view/edit_profile_screen.dart';
import '../../features/profile/presentation/view/availability_screen.dart';
import '../../features/profile/presentation/view/bookmarks_screen.dart';
import '../../features/profile/presentation/view/settings_screens.dart';
import 'route_names.dart';

/// The authenticated route registry. All detail routes are above the index shell.
abstract final class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final args=settings.arguments;
    final id=args is String&&args.isNotEmpty?args:null;
    final search=args is SearchArgs?args:const SearchArgs();
    final Widget? page=switch(settings.name){
      AppRoutes.index=>const IndexScreen(),
      AppRoutes.search=>JobSearchScreen(args:search),
      AppRoutes.results=>SearchResultsScreen(args:search),
      AppRoutes.job when id!=null=>JobDetailsScreen(id:id),
      AppRoutes.company when id!=null=>CompanyScreen(id:id),
      AppRoutes.apply when id!=null=>ApplyJobScreen(id:id),
      AppRoutes.submitted=>const ApplicationSubmittedScreen(),
      AppRoutes.applications=>const ApplicationsScreen(),
      AppRoutes.notifications=>const NotificationsScreen(),
      AppRoutes.shift when id!=null=>ShiftDetailScreen(id:id),
      AppRoutes.directions when id!=null=>DirectionsScreen(id:id),
      AppRoutes.activeShift when id!=null=>ActiveShiftScreen(id:id),
      AppRoutes.clockOut when id!=null=>ClockOutScreen(id:id),
      AppRoutes.shiftCompleted when id!=null=>ShiftCompletedScreen(id:id),
      AppRoutes.chat when id!=null=>ChatScreen(id:id),
      AppRoutes.conversation when id!=null=>ConversationDetailsScreen(id:id),
      AppRoutes.editProfile=>const EditProfileScreen(),
      AppRoutes.availability=>const AvailabilityScreen(),
      AppRoutes.bookmarks=>const BookmarksScreen(),
      AppRoutes.wallet=>const WalletScreen(),
      AppRoutes.transaction when id!=null=>TransactionScreen(id:id),
      AppRoutes.paymentMethod when id!=null=>PaymentMethodScreen(id:id),
      AppRoutes.addPayment=>const AddPaymentScreen(),
      AppRoutes.help=>const HelpScreen(),
      AppRoutes.helpTopic when id!=null=>HelpTopicScreen(topic:id),
      AppRoutes.settings=>const SettingsScreen(),
      AppRoutes.logout=>const LogoutScreen(),
      AppRoutes.contracts=>const ProfileRecordsScreen(contracts:true),
      AppRoutes.documents=>const ProfileRecordsScreen(contracts:false),
      _=>null,
    };
    return MaterialPageRoute<void>(settings:settings,builder:(context)=>page??Scaffold(
      appBar:AppBar(title:const Text('Page unavailable')),
      body:Center(child:Padding(padding:const EdgeInsets.all(24),child:Column(mainAxisSize:MainAxisSize.min,children:[const Text('This route is unavailable or is missing a required identifier.',textAlign:TextAlign.center),const SizedBox(height:16),FilledButton(onPressed:()=>Navigator.of(context).popUntil((r)=>r.isFirst),child:const Text('Back to home'))])))));
  }
}
