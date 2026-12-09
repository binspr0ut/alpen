# ALPEN

ALPEN is an educational iPad application that helps children aged 3–5 develop early writing skills through interactive handwriting activities, combining Apple Pencil gestures with playful learning experiences.

<p align="center">
  <img src="/alpen-banner1.jpeg" alt="ALPEN — Let Little Wanderers Explore and Write" width="100%">
</p>
<p align="center">
  <img src="/alpen-banner2.jpeg" alt="ALPEN — Let Little Wanderers Explore and Write" width="100%">
</p>


## Features

- **Animated welcome screen** with a Play entry point.
- **Mode selection** for alphabet learning and story mode.
- **Alphabet learning map** with three letters: A, B, and C.
- **Progression system** that unlocks the next letter after the current letter is completed.
- **Handwriting practice** using Apple PencilKit. Learners can draw directly on the canvas and clear their drawing to try again.
- **Handwriting recognition** using Apple's Vision framework to check whether the drawing matches the expected letter text.
- **Visual tracing guidance** with letter-specific animated GIF tutorials.
- **Completion feedback** after a successful recognition.
- **Home-screen widget** showing a demo “letter of the day” (currently hard-coded to B).

## Contributors

- [Karenhapukh Aurelia Rustiawan](https://www.linkedin.com/in/karenhapukh-aurelia-rustiawan/) — UI/UX Designer, 2D Artist
- [Mahardika Putra Wardhana](https://www.linkedin.com/in/mahardikawardhana/) — iOS Developer
- [Rigel Tandilolo](https://www.linkedin.com/in/rigeltandilolo/) — iOS Developer

## Tech Stack

| Technology | Usage |
|---|---|
| Swift | Main programming language |
| SwiftUI | App interface and navigation |
| SpriteKit | Animated scenes and illustrated backgrounds |
| PencilKit | Handwriting and drawing canvas |
| Vision | Text recognition (OCR) for handwriting validation |
| WidgetKit | Home-screen widget |
| UserDefaults | Local storage for letter-learning progress |

## Project Structure

```text
Challenge4/
├── Alpen/
│   ├── Assets/                 # Images, animations, fonts, and asset catalog
│   ├── GameKitLogic/
│   │   └── GameProgressManager.swift
│   ├── Models/
│   │   ├── Letter.swift
│   │   └── Word.swift
│   ├── PencilKitHandler/
│   │   ├── DrawingCanvas.swift
│   │   └── VNRecognizeText.swift
│   ├── Routing/
│   │   ├── ModeRouter.swift
│   │   └── SpriteKitRouter.swift
│   ├── Scenes/                 # SpriteKit scenes and letter-specific scenes
│   ├── Utils/
│   └── Views/                  # SwiftUI screens and reusable views
├── AlpenWidget/                # WidgetKit extension
├── AlpenTests/
├── AlpenUITests/
└── Alpen.xcodeproj/
```

## How It Works

### 1. Learning Flow

1. Launch Alpen and tap **Play**.
2. Choose the alphabet-learning mode.
3. Select an available letter from the learning map.
4. Trace the displayed letter on the handwriting canvas, following the visual tutorial.
5. The app sends the drawing to Vision for text recognition.
6. When the recognized text matches the expected value, a completion popup appears and the app records the letter as completed.
7. The next letter is unlocked.

The current learning sequence contains **A → B → C**. Letter progress is stored locally using `UserDefaults`, so it can be restored when the app is opened again.

### 2. Handwriting Recognition

The app renders the PencilKit drawing against a white background, then passes the resulting image to a `VNRecognizeTextRequest` from the Vision framework. Recognition uses the `.accurate` recognition level and language correction.

The recognized text is compared with the expected strings for the selected letter. This is text-based OCR validation; it is not a dedicated stroke-order or handwriting-shape assessment.

### 3. Story Mode

Story mode is presented as a second learning mode and is unlocked after letters A, B, and C have all been completed. The project includes a story-mode screen/level implementation, which can be expanded with additional word and story-learning activities.

## Requirements

- macOS with Xcode
- Xcode project configured for **iOS 18.0 or later**
- iOS Simulator or a compatible iPhone/iPad
- Apple Pencil is optional; the drawing canvas is configured to accept any input

## Getting Started

1. Clone or download this repository.
2. Open `Alpen.xcodeproj` in Xcode.
3. Select the **Alpen** scheme.
4. Choose an iOS Simulator or connected device.
5. Build and run the app.

To run the widget, select the **AlpenWidgetExtension** scheme/target where applicable and add the Alpen widget from the device's widget gallery.
