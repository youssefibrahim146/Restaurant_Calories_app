import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/mapbox_search_response.dart';
import 'mapbox_api_constants.dart';

part 'mapbox_api_service.g.dart';

@RestApi(baseUrl: MapboxApiConstants.baseUrl)
abstract class MapboxApiService {
  factory MapboxApiService(Dio dio, {String baseUrl}) = _MapboxApiService;

  @GET("/geocoding/v5/mapbox.places/{query}.json")
  Future<HttpResponse<MapboxSearchResponse>> searchPlaces(
    @Path("query") String query,
    @Query("access_token") String token,
    @Query("limit") int? limit,
    @Query("proximity") String? proximity,
    @Query("types") String? types,
    @Query("language") String? language,
  );
}
