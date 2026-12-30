abstract final class AppRoutes {
  static const landing='/landing',login='/login',signup='/signup',forgot='/forgot-password',otp='/verify-otp';
  static const index='/index',search='/jobs/search',results='/jobs/results',job='/jobs/details',company='/jobs/company',
    apply='/jobs/apply',submitted='/jobs/submitted',applications='/jobs/applications',notifications='/notifications',
    shift='/shifts/details',directions='/shifts/directions',activeShift='/shifts/active',clockOut='/shifts/clock-out',
    shiftCompleted='/shifts/completed',chat='/messages/chat',conversation='/messages/conversation',
    editProfile='/profile/edit',availability='/profile/availability',bookmarks='/profile/bookmarks',wallet='/wallet',
    transaction='/wallet/transaction',paymentMethod='/wallet/method',addPayment='/wallet/add-method',
    help='/profile/help',helpTopic='/profile/help/topic',settings='/profile/settings',logout='/profile/logout',
    contracts='/profile/contracts',documents='/profile/documents';
}
class SearchArgs {
  const SearchArgs({this.query='',this.city='Lisbon, Portugal',this.category='',this.date});
  final String query,city,category;final DateTime? date;
}
