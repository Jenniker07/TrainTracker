import 'package:dio/dio.dart';

/// HTTP client for the public Transitous/MOTIS instance (spec section 2,
/// `api.transitous.org`).
///
/// Transitous requires a User-Agent identifying the app and a contact
/// (see usage policy at https://transitous.org/api/), which is set here
/// for every request.
class TransitousClient {
  TransitousClient({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: 'https://api.transitous.org/api',
                headers: {
                  'User-Agent':
                      'TrainTracker/1.0 (jendrik.scheibel@bluewin.ch)',
                },
              ),
            );

  final Dio _dio;

  Dio get dio => _dio;
}
