import 'package:test/test.dart';
import 'package:open_meteo_api/src/models/models.dart';

void main() {
  group('Seather', () {
    group('fromJson', () {
      test('return correct Weather object', () {
        expect(
            Weather.fromJson(
                <String, dynamic>{'temperature': 15.3, 'weathercode': 63}),
            isA<Weather>()
                .having((w) => w.temperature, 'temperature', 15.3)
                .having((w) => w.weatherCode, 'weatherCode', 63));
      });
    });
  });
}
