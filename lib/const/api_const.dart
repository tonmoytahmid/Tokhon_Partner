class ApiConst {
  // static const String baseUrl = "http://185.227.134.170:3000";
  static const String baseUrl = "https://3gttcfhj-3000.asse.devtunnels.ms";

  // static const String baseUrl = "https://3gttcfhj-3000.asse.devtunnels.ms";
  // static const String baseUrl = "https://bzwj7w90-3000.inc1.devtunnels.ms";
  static const String graphqlUrl = "/graphql";
  // static const String baseUrl = "https://hoishailhadaapi.tokhon.com";
  //"https://8m68ltm1-3000.asse.devtunnels.ms";
  //"http://ridesharing-backend.vercel.app";
  //   "http://10.0.2.2:3000";

  // Authentication
  static const String sendOTP = "/api/auth/send_otp";
  static const String verifyOTP = "/api/auth/verify_otp";
  static const String googleLogin = "/api/auth/google_login";

  // User Profile
  static const String profile = "/api/user/profile";
  static const String walletBalance = "/api/user/walletbalance";
  static const String walletTopUp = "/api/wallet/topup-request";
  static const String transactions = "/api/user/wallet-transactions";

  // Ride Requests
  static const String createRide = "/api/ride-request";
  static const String nearbyRideRequest = "/api/ride-requests/nearby";
  static const String bidOnRide = "/api/ride-requests/bid";
  static const String bidConfirm = "/api/ride-requests/bid/status";
  //static const String acceptRideRequest = "/api/ride-request/accept";
  static const String updateRideRequest = "/api/ride-request/update-status";

  // Ride Details
  static const String getRideDetails = "/api/ride-request";
  static const String rideNewMessage = "/api/ride-request/new-message";
  static const String rideUpdateLocation = "/api/ride-request/update-location";
  static const String rideUpdateStatus = "/api/ride-request/update-status";

  // Payments
  static const String payment = "/api/payment";

  // Ratings
  static const String rating = "/api/rating";

  // Driver and Vehicle
  static const String driverVehicle = "/api/driver-vehicles/driver";
  static const String vehicleTypes = "/api/vehicle-types";
  static const String createVehicles = "/api/driver-vehicles";

  // Ride History and Management
  static const String myrides = "/api/ride-requests/all";

  // New Ride-Sharing APIs
  static const String createRideSharing = "/api/ride-sharing/create";
  static const String searchRideSharing = "/api/ridesharing/search";
  static const String bookRideSharing = "/api/ridesharing/request";
  static const String manageRideSharingRequest =
      "/api/ride-sharing/request/manage";
  static const String getRideSharingRequest = "/api/ride-sharing/request";
  static String updateRideSharingRequestStatus(String rideRequestId) {
    return "/api/ridesharing/request/$rideRequestId/status";
  }

  static const String rideSharingNewMessage = "/api/ride-sharing/new-message";
  static const String rideSharingUpdateLocation =
      "/api/ride-sharing/update-location";
  static const String rideSharingCancel = "/api/ride-sharing/cancel";

  static var getRideSharingDetails = "/api/ridesharing/";
}
