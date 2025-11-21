import 'dart:math';

class MockApi {
  static final Random _random = Random();

  Future<String> generate(String prompt) async {
    final delay = 2000 + _random.nextInt(1000);
    await Future.delayed(Duration(milliseconds: delay));

    if (_random.nextBool()) {
      throw Exception('Failed to generate image. Please try again.');
    }

    return 'https://picsum.photos/400/400?random=${_random.nextInt(1000)}';
  }
}
