import 'dart:async';

class GenerateRequest {
  GenerateRequest({
    required this.brandName,
    required this.festival,
    required this.imagePath,
  });

  final String brandName;
  final String festival;
  final String imagePath;
}

class GenerateResponse {
  GenerateResponse({required this.imageUrl, required this.prompt});

  final String imageUrl;
  final String prompt;
}

class GenerateService {
  Future<GenerateResponse> generate(GenerateRequest request) async {
    await Future.delayed(const Duration(milliseconds: 1600));

    return GenerateResponse(
      imageUrl: request.imagePath,
      prompt:
          'Professional product ad for ${request.brandName} with ${request.festival} styling',
    );
  }
}
