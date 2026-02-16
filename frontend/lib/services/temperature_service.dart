import 'package:grpc/grpc_web.dart';
import '../proto/tempconv.pbgrpc.dart';
import 'dart:html' as html;
import 'dart:convert';

class TemperatureService {
  late GrpcWebClientChannel _channel;
  late TemperatureConversionServiceClient _client;

  TemperatureService() {
    // For web, we use gRPC-Web which works over HTTP
    // Use the current page's origin (works both locally and in production)
    final origin = html.window.location.origin;
    print('gRPC-Web origin: $origin');
    _channel = GrpcWebClientChannel.xhr(
      Uri.parse(origin),
    );
    _client = TemperatureConversionServiceClient(_channel);
  }

  Future<ConvertResponse> convert(double value, String fromUnit, String toUnit) async {
    try {
      print('Attempting convert: $value $fromUnit to $toUnit');
      
      // Use REST endpoint through nginx proxy
      final origin = html.window.location.origin;
      final url = '$origin/convert';
      
      print('Calling: $url');
      final response = await html.HttpRequest.request(
        url,
        method: 'POST',
        sendData: json.encode({
          'value': value,
          'from_unit': fromUnit,
          'to_unit': toUnit,
        }),
        requestHeaders: {
          'Content-Type': 'application/json',
        },
      );
      
      print('REST response: ${response.responseText}');
      final data = json.decode(response.responseText!);
      
      return ConvertResponse()
        ..result = data['result']
        ..fromUnit = data['from_unit']
        ..toUnit = data['to_unit']
        ..originalValue = data['original_value'];
      
    } catch (e) {
      print('Error calling convert: $e');
      rethrow;
    }
  }

  Future<SupportedUnitsResponse> getSupportedUnits() async {
    try {
      final request = Empty();
      final response = await _client.getSupportedUnits(request);
      return response;
    } catch (e) {
      print('Error calling getSupportedUnits: $e');
      rethrow;
    }
  }

  Future<void> shutdown() async {
    await _channel.shutdown();
  }
}
