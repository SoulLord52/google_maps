import 'dart:async';
import 'dart:io';
import 'package:dio/dio.dart';

import '../../features/model/MapModel.dart';

class ApiService {
  static final Dio dio = Dio();
  static final String citySearchURL =
      "https://city-search2.p.rapidapi.com/city/autocomplete?";
  static final String apiKey =
      "a03e02baf1msh84599e871cd4e43p167b3cjsn3341ef4dac04";

  static Future<CityModel> searchCity({required String cityName}) async {
    try {
      final response = await dio.get(citySearchURL + "input=$cityName",
          options: Options(headers: {'x-rapidapi-key': apiKey}));
      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        print('Success ${response.statusCode}');
        return CityModel.fromJson(response.data);
      } else {
        print('Unsuccess ${response.statusCode} ${response.data}');
        throw DioException(requestOptions: response.requestOptions);
      }
    } on TimeoutException catch (_) {
      throw TimeoutException("You have waited too long try again !");
    } on SocketException catch (_) {
      throw SocketException('Check your internet connection !');
    } on DioException catch (e) {
      throw DioException(requestOptions: e.requestOptions);
    } catch (error) {
      throw Exception('Something went wrong !');
    }
  }
}