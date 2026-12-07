class AppConfig {
  AppConfig._();

  // Set at build time via --dart-define=APP_FLAVOR=dev|uat|prod
  // Defaults to prod so accidental builds without --dart-define are always safe.
  static const _flavor = String.fromEnvironment('APP_FLAVOR', defaultValue: 'prod');

  static const String flavor  = _flavor;
  static const bool   isDev   = _flavor == 'dev';
  static const bool   isUat   = _flavor == 'uat';
  static const bool   isProd  = _flavor == 'prod';

  // Backend: one runtime on Render (WP-01).
  //   prod     → api.dqstore.in (Render dq-backend-prod, dq_production)
  //   uat, dev → Render dq-backend-uat (dq_uat). Dev never talks to production.
  static const String prodGraphqlEndpoint = 'https://api.dqstore.in/graphql';
  static const String uatGraphqlEndpoint  = 'https://dq-backend-uat.onrender.com/graphql';

  // Explicit backend override for dev/uat builds — e.g. a local backend:
  // --dart-define=GRAPHQL_ENDPOINT=http://localhost:4000/graphql
  // IGNORED for the prod flavor, so a production build can never be pointed
  // anywhere but the production backend by accident.
  static const _endpointOverride = String.fromEnvironment('GRAPHQL_ENDPOINT');

  static const String _defaultGraphqlEndpoint =
      _flavor == 'prod' ? prodGraphqlEndpoint : uatGraphqlEndpoint;

  static const String graphqlEndpoint =
      (_endpointOverride != '' && _flavor != 'prod') ? _endpointOverride : _defaultGraphqlEndpoint;

  // For prod builds pass --dart-define=RAZORPAY_KEY_ID=rzp_live_xxx to use the
  // live key. Dev and UAT always use the test key regardless of dart-define.
  static const String razorpayKeyId = _flavor == 'prod'
      ? String.fromEnvironment('RAZORPAY_KEY_ID', defaultValue: 'rzp_test_SNjNbfNOTtc2oC')
      : 'rzp_test_SNjNbfNOTtc2oC';
}
