# Text Styler API - Dart/Flutter Client

Text Styler converts plain text into styled text formats like bold, italic, script, fraktur, double-struck, bubble letters, strikethrough, typewriter, and vaporwave. Submit your string with a chosen style to receive the formatted text output.

[![pub package](https://img.shields.io/pub/v/apiverve_textstyler.svg)](https://pub.dev/packages/apiverve_textstyler)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Text Styler API](https://apiverve.com/marketplace/textstyler?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_textstyler: ^1.2.7
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_textstyler/apiverve_textstyler.dart';

void main() async {
  final client = TextstylerClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'text': 'This is a very stylish piece of text',
      'style': 'bubbles'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "style": "bubbles",
    "text": "Ⓣⓗⓘⓢ ⓘⓢ ⓐ ⓥⓔⓡⓨ ⓢⓣⓨⓛⓘⓢⓗ ⓟⓘⓔⓒⓔ ⓞⓕ ⓣⓔⓧⓣ"
  }
}
```

## API Reference

- **API Home:** [Text Styler API](https://apiverve.com/marketplace/textstyler?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/textstyler](https://docs.apiverve.com/ref/textstyler?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
