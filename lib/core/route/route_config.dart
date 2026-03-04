part of 'route_import_part.dart';

class AppRouter {
  static Route<dynamic> getRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case RouteName.splashRoute:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case RouteName.onboardingScreen:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case RouteName.userSelection:
        return MaterialPageRoute(builder: (_) => const UserSelection());
      case RouteName.signInScreen:
        return MaterialPageRoute(builder: (_) => const SignInScreen());
      case RouteName.signUpScreen:
        return MaterialPageRoute(builder: (_) => const SignUpScreen());
      case RouteName.emailVerification:
        return MaterialPageRoute(builder: (_) => const EmailVerification());
      case RouteName.forgotPasswordScreen:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());
        case RouteName.messageScreen:
        return MaterialPageRoute(builder: (_) => const MessageScreen());
        case RouteName.complaintFile:
        return MaterialPageRoute(builder: (_) => const ComplaintFile());
        case RouteName.customerRefundDetails:
        return MaterialPageRoute(builder: (_) => const CustomerRefundDetails());
      case RouteName.forgotPasswordOtpScreen:
        return MaterialPageRoute(
          builder: (_) => const ForgotPasswordOtpScreen(),
        );
      case RouteName.setNewPasswordScreen:
        return MaterialPageRoute(builder: (_) => const SetNewPasswordScreen());
      case RouteName.resetSuccessScreen:
        return MaterialPageRoute(builder: (_) => const ResetSuccessScreen());
      case RouteName.newPasswordScreen:
        return MaterialPageRoute(builder: (_) => const NewPasswordScreen());
      case RouteName.chooseLocationScreen:
        return MaterialPageRoute(builder: (_) => const ChooseLocationScreen());
      case RouteName.chooseLocationMapScreen:
        return MaterialPageRoute(
          builder: (_) => const ChooseLocationMapScreen(),
        );
      case RouteName.customerBottomNavScreen:
        return MaterialPageRoute(
          builder: (_) => const CustomerBottomNavScreen(),
        );
      case RouteName.findVendors:
        return MaterialPageRoute(builder: (_) => const FindVendors());
      case RouteName.photographerScreen:
        return MaterialPageRoute(builder: (_) => const PhotographerScreen());
      case RouteName.photographerDetailsScreen:
        return MaterialPageRoute(
          builder: (_) => const PhotographerDetailsScreen(),
        );
      case RouteName.packagesScreen:
        return MaterialPageRoute(builder: (_) => const PackagesScreen());
      case RouteName.makeupArtistScreen:
        return MaterialPageRoute(builder: (_) => const MakeupArtistScreen());
      case RouteName.makeupArtistDetailsScreen:
        return MaterialPageRoute(
          builder: (_) => const MakeupArtistDetailsScreen(),
        );
      case RouteName.makeupPackage:
        return MaterialPageRoute(builder: (_) => const MakeupPackage());
      case RouteName.calendarScreen:
        return MaterialPageRoute(builder: (_) => CalendarScreen());
      case RouteName.makeupBookingDetailsScreen:
        return MaterialPageRoute(
          builder: (_) => const MakeupBookingDetailsScreen(),
        );
      case RouteName.makeupBookingInformationScreen:
        return MaterialPageRoute(
          builder: (_) => const MakeupBookingInformationScreen(),
        );
      case RouteName.djScreen:
        return MaterialPageRoute(builder: (_) => const DjScreen());
      case RouteName.eventRentalsScreen:
        return MaterialPageRoute(builder: (_) => const EventRentalsScreen());
      case RouteName.djDetailsScreen:
        return MaterialPageRoute(builder: (_) => const DjDetailsScreen());
      case RouteName.eventRentalsDetailsScreen:
        return MaterialPageRoute(
          builder: (_) => const EventRentalsDetailsScreen(),
        );
      case RouteName.eventRentalsSpecialtiesScreen:
        return MaterialPageRoute(
          builder: (_) => const EventRentalsSpecialtiesScreen(),
        );
      case RouteName.djSpecialtiesScreen:
        return MaterialPageRoute(builder: (_) => const DjSpecialtiesScreen());
      case RouteName.eventRentalsBookingDetailsScreen:
        return MaterialPageRoute(
          builder: (_) => const EventRentalsBookingDetailsScreen(),
        );
      case RouteName.djBookingDetailsScreen:
        return MaterialPageRoute(
          builder: (_) => const DjBookingDetailsScreen(),
        );
      case RouteName.eventRentalsOrderInformationScreen:
        return MaterialPageRoute(
          builder: (_) => const EventRentalsOrderInformationScreen(),
        );
      case RouteName.djOrderInformationScreen:
        return MaterialPageRoute(
          builder: (_) => const DjOrderInformationScreen(),
        );
      case RouteName.photographerBookingDetails:
        return MaterialPageRoute(
          builder: (_) => const PhotographerBookingDetails(),
        );
      case RouteName.photographerInformationScreen:
        return MaterialPageRoute(
          builder: (_) => const PhotographerInformationScreen(),
        );
      case RouteName.graphicDesignerScreen:
        return MaterialPageRoute(builder: (_) => const GraphicDesignerScreen());
      case RouteName.graphicDesignerDetailsScreen:
        return MaterialPageRoute(
          builder: (_) => const GraphicDesignerDetailsScreen(),
        );
      case RouteName.graphicSpecialtiesScreen:
        return MaterialPageRoute(
          builder: (_) => const GraphicSpecialtiesScreen(),
        );
      case RouteName.graphicBookingScreen:
        return MaterialPageRoute(builder: (_) => const GraphicBookingScreen());
      case RouteName.graphicInformationScreen:
        return MaterialPageRoute(
          builder: (_) => const GraphicInformationScreen(),
        );
      case RouteName.eventPlannerDetailsScreen:
        return MaterialPageRoute(
          builder: (_) => const EventPlannerDetailsScreen(),
        );
      case RouteName.eventPlannerSpecialties:
        return MaterialPageRoute(
          builder: (_) => const EventPlannerSpecialties(),
        );
      case RouteName.eventCalendarScreen:
        return MaterialPageRoute(builder: (_) => const EventCalendarScreen());
      case RouteName.eventPlannerBookingScreen:
        return MaterialPageRoute(
          builder: (_) => const EventPlannerBookingScreen(),
        );
      case RouteName.eventPlannerInformationScreen:
        return MaterialPageRoute(
          builder: (_) => const EventPlannerInformationScreen(),
        );
      case RouteName.equipmentRentalsScreen:
        return MaterialPageRoute(
          builder: (_) => const EquipmentRentalsScreen(),
        );
      case RouteName.equipmentDetailsScreen:
        return MaterialPageRoute(
          builder: (_) => const EquipmentDetailsScreen(),
        );
      case RouteName.equipmentPackagesScreen:
        return MaterialPageRoute(
          builder: (_) => const EquipmentPackagesScreen(),
        );
      case RouteName.equipmentBookingScreen:
        return MaterialPageRoute(
          builder: (_) => const EquipmentBookingScreen(),
        );
      case RouteName.equipmentInformation:
        return MaterialPageRoute(builder: (_) => const EquipmentInformation());
      case RouteName.luxuryScreen:
        return MaterialPageRoute(builder: (_) => const LuxuryScreen());
      case RouteName.luxuryDetails:
        return MaterialPageRoute(builder: (_) => const LuxuryDetails());
      case RouteName.luxuryPackages:
        return MaterialPageRoute(builder: (_) => const LuxuryPackages());
      case RouteName.luxuryBooking:
        return MaterialPageRoute(builder: (_) => const LuxuryBooking());
      case RouteName.luxuryInformation:
        return MaterialPageRoute(builder: (_) => const LuxuryInformation());
      case RouteName.fashionRentalsScreen:
        return MaterialPageRoute(builder: (_) => const FashionRentalsScreen());
      case RouteName.fashionDetails:
        return MaterialPageRoute(builder: (_) => const FashionDetails());
      case RouteName.fashionPackages:
        return MaterialPageRoute(builder: (_) => const FashionPackages());
      case RouteName.fashionBooking:
        return MaterialPageRoute(builder: (_) => const FashionBooking());
      case RouteName.fashionInformation:
        return MaterialPageRoute(builder: (_) => const FashionInformation());
      case RouteName.foodScreen:
        return MaterialPageRoute(builder: (_) => const FoodScreen());
      case RouteName.foodDetails:
        return MaterialPageRoute(builder: (_) => const FoodDetails());
      case RouteName.foodSpecialties:
        return MaterialPageRoute(builder: (_) => const FoodSpecialties());
      case RouteName.foodBooking:
        return MaterialPageRoute(builder: (_) => const FoodBooking());
      case RouteName.foodInformation:
        return MaterialPageRoute(builder: (_) => const FoodInformation());
      case RouteName.agreementScreen:
        return MaterialPageRoute(builder: (_) => const AgreementScreen());
      case RouteName.messageChat:
        return MaterialPageRoute(builder: (_) => const MessageChat());
      case RouteName.cateringDetails:
        return MaterialPageRoute(builder: (_) => const CateringDetails());
      case RouteName.cateringSpecialties:
        return MaterialPageRoute(builder: (_) => const CateringSpecialties());
      case RouteName.cateringBooking:
        return MaterialPageRoute(builder: (_) => const CateringBooking());
      case RouteName.cateringInformation:
        return MaterialPageRoute(builder: (_) => const CateringInformation());
      case RouteName.eventPlannerScreen:
        return MaterialPageRoute(builder: (_) => const EventPlannerScreen());
      case RouteName.allReviewsScreen:
        return MaterialPageRoute(builder: (_) => const AllReviewsScreen());
      // profile
      case RouteName.bookingRequestPendingScreen:
        return MaterialPageRoute(
          builder: (_) => const BookingRequestPendingScreen(),
        );
      case RouteName.profileForgotPasswordScreen:
        return MaterialPageRoute(
          builder: (_) => const ProfileForgotPasswordScreen(),
        );
      case RouteName.changePasswordScreen:
        return MaterialPageRoute(builder: (_) => const ChangePasswordScreen());
      case RouteName.changePasswordOtpScreen:
        return MaterialPageRoute(
          builder: (_) => const ChangePasswordOtpScreen(),
        );
      case RouteName.paymentsPayoutScreen:
        return MaterialPageRoute(builder: (_) => const PaymentsPayoutScreen());
      case RouteName.profileScreen:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case RouteName.savedCreditCards:
        return MaterialPageRoute(builder: (_) => const SavedCreditCards());
      case RouteName.profileNotification:
        return MaterialPageRoute(builder: (_) => const ProfileNotification());
      case RouteName.notificationScreen:
        return MaterialPageRoute(builder: (_) => const NotificationScreen());
      case RouteName.additionalChargesScreen:
        return MaterialPageRoute(
          builder: (_) => const AdditionalChargesScreen(),
        );
      case RouteName.helpSupport:
        return MaterialPageRoute(builder: (_) => const HelpSupport());
      case RouteName.rewardLevelsScreen:
        return MaterialPageRoute(builder: (_) => RewardLevelsScreen());
      case RouteName.rewardScreen:
        return MaterialPageRoute(builder: (_) => RewardsScreen());

      case RouteName.promoCodeScreen:
        return MaterialPageRoute(builder: (_) => const PromoCodeScreen());

      //Role Event
      case RouteName.searchResultDetailsScreen:
        return MaterialPageRoute(builder: (_) => const SearchResultDetailsScreen());
      case RouteName.addYourFirstEvent:
        return MaterialPageRoute(builder: (_) => const AddYourFirstEvent());
      case RouteName.upcomingBookingScreen:
        return MaterialPageRoute(builder: (_) => const UpcomingBookingScreen());
      case RouteName.bookingRequestScreen:
        return MaterialPageRoute(builder: (_) => const BookingRequestScreen());
      case RouteName.completeBookingScreen:
        return MaterialPageRoute(builder: (_) => const CompleteBookingScreen());
      case RouteName.createServiceScreen:
        return MaterialPageRoute(builder: (_) => CreateServiceScreen());
      case RouteName.cancelEventScreen:
        return MaterialPageRoute(builder: (_) => const CancelEventScreen());
      case RouteName.eventsDashboard:
        return MaterialPageRoute(builder: (_) => const EventsDashboard());
      case RouteName.milestonesScreen:
        return MaterialPageRoute(builder: (_) => const MilestonesScreen());
      case RouteName.createMilestoneScreen:
        return MaterialPageRoute(builder: (_) => const CreateMilestoneScreen());
      case RouteName.createPaymentScreen:
        return MaterialPageRoute(builder: (_) => CreatePaymentScreen());
      case RouteName.paymentBreakdownView:
        return MaterialPageRoute(builder: (_) => PaymentBreakdownView());
      case RouteName.reviewApprovalScreen:
        return MaterialPageRoute(builder: (_) => ReviewApprovalScreen());
      case RouteName.requestChangesScreen:
        return MaterialPageRoute(builder: (_) => RequestChangesScreen());
      case RouteName.changeRequestReviewScreen:
        return MaterialPageRoute(builder: (_) => ChangeRequestReviewScreen());
      case RouteName.approvedPaymentScreen:
        return MaterialPageRoute(builder: (_) => ApprovedPaymentScreen());
      case RouteName.paymentConfirmationScreen:
        return MaterialPageRoute(builder: (_) => PaymentConfirmationScreen());
      case RouteName.milestonesPaymentScreen:
        return MaterialPageRoute(builder: (_) => MilestonesPaymentScreen());
      case RouteName.milestoneDetailsScreen:
        return MaterialPageRoute(builder: (_) => MilestoneDetailsScreen());
      case RouteName.findVendorsScreen:
        return MaterialPageRoute(builder: (_) => FindVendorsScreen());
      case RouteName.invitationsScreen:
        return MaterialPageRoute(builder: (_) => InvitationsScreen());
      case RouteName.invitations2ndScreen:
        return MaterialPageRoute(builder: (_) => Invitations2ndScreen());
      case RouteName.invitationDetailsScreen:
        return MaterialPageRoute(builder: (_) => InvitationDetailsScreen());
      case RouteName.serviceContractScreen:
        return MaterialPageRoute(builder: (_) => ServiceContractScreen());
      case RouteName.milestonesUpdateScreen:
        return MaterialPageRoute(builder: (_) => MilestonesUpdateScreen());
      case RouteName.milestonesTimelineScreen:
        return MaterialPageRoute(builder: (_) => MilestonesTimelineScreen());
      case RouteName.createGroupScreen:
        return MaterialPageRoute(builder: (_) => CreateGroupScreen());
      case RouteName.groupScreen:
        return MaterialPageRoute(builder: (_) => GroupsScreen());
      case RouteName.groupChatScreen:
        return MaterialPageRoute(builder: (_) => GroupChatScreen());
      case RouteName.eventSuccessScreen:
        return MaterialPageRoute(builder: (_) => EventSuccessScreen());
      case RouteName.leaveReviewScreen:
        return MaterialPageRoute(builder: (_) => LeaveReviewScreen());

      ////=================Vendor=====================///

      case RouteName.accountVerify:
        return MaterialPageRoute(builder: (_) => AccountVerify());
      case RouteName.business:
        return MaterialPageRoute(builder: (_) => Business());
      case RouteName.completeRefund:
        return MaterialPageRoute(builder: (_) => CompleteRefund());
      case RouteName.createAgreement:
        return MaterialPageRoute(builder: (_) => CreateAgreement());

      case RouteName.createBusiness:
        return MaterialPageRoute(builder: (_) => CreateBusiness());
      case RouteName.dashBoard:
        return MaterialPageRoute(builder: (_) => DashBoard());
      case RouteName.refundDetails:
        return MaterialPageRoute(builder: (_) => RefundDetailScreen());
      case RouteName.refundRequest:
        return MaterialPageRoute(builder: (_) => RefundRequest());
      case RouteName.reviewContract:
        return MaterialPageRoute(builder: (_) => ReviewContract());
      case RouteName.serviceContract:
        return MaterialPageRoute(builder: (_) => ServiceContract());
      case RouteName.slider1Screen:
        return MaterialPageRoute(builder: (_) => Slider1Screen());
      case RouteName.slider2Screen:
        return MaterialPageRoute(builder: (_) => Slider2Screen());
      case RouteName.transactions:
        return MaterialPageRoute(builder: (_) => Transactions());
      case RouteName.unlockVendor:
        return MaterialPageRoute(builder: (_) => UnlockVendor());
      case RouteName.slider3Screen:
        return MaterialPageRoute(builder: (_) => const Slider3Screen());

      case RouteName.requestBooking:
        return MaterialPageRoute(builder: (_) => const RequestBooking());
      case RouteName.selectId:
        return MaterialPageRoute(builder: (_) => const SelectId());

      case RouteName.tradeLicense:
        return MaterialPageRoute(builder: (_) => const TradeLicense());

      default:
        return unDefineRoute();
    }
  }

  static Route<dynamic> unDefineRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: Text("No Route Found")),
        body: Center(child: Text("No Route Found")),
      ),
    );
  }
}
