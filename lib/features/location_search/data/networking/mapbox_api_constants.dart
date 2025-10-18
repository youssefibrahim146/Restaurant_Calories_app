class MapboxApiConstants {
  static const String baseUrl = 'https://api.mapbox.com';
  static const String apiKey =
      'pk.eyJ1Ijoia2hhbGVkMTEzIiwiYSI6ImNtZmVjZDBpNzA1bzYya3Nnemtta3UwYTEifQ.aleOff3dYFmmUxq8qZf2xA';
  static const String kMapboxApiKey = String.fromEnvironment('MAPBOX_API_KEY', defaultValue: '');
  // flutter build apk --release --dart-define=MAPBOX_API_KEY=pk.eyJ1Ijoia2hhbGVkMTEzIiwiYSI6ImNtZmVjZDBpNzA1bzYya3Nnemtta3UwYTEifQ.aleOff3dYFmmUxq8qZf2xA
}
