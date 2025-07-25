# 📚 Rupa – Smart Homework Image Generator for Kids


Rupa is a mobile and web application that helps nursery and primary school students – and their parents – easily find or generate AI-enhanced images for homework. Designed with simplicity and performance in mind, Rupa supports Sinhala and English languages and allows image search, AI generation, PDF compilation, and direct gallery downloads.

---

## 🚀 Project Overview

> "Let’s make school homework fun, fast, and visual!"

- 🎨 Generate or browse educational images using AI
- 🖼️ Save, organize, and customize image collections
- 📄 Build printable PDF layouts for worksheets
- 🌐 Mobile-first app designed for parents of nursery & primary school kids

---

## 📱 App Previews

| Welcome | Login | Home | Generate | Gallery | PDF |
|--------|-------|------|----------|---------|-----|
| ![welcome](docs/figma_screenshots/welcome.jpg) | ![login](docs/figma_screenshots/login.jpg) | ![home](docs/figma_screenshots/home.jpg) | ![generate](docs/figma_screenshots/generate.jpg) | ![gallery](docs/figma_screenshots/gallery.jpg) | ![pdf](docs/figma_screenshots/pdf.jpg) |

---

## 🌐 Tech Stack

| Layer         | Technology                     |
|--------------|----------------------------------|
| Frontend     | Flutter (Dart)                  |
| Backend      | Flask (Python) API              |
| Database     | Google Firebase (Auth & Storage)|
| AI Service   | Image Generation API (Fine-tuned)|
| DevOps       | GitHub Collaboration & Actions  |

---

## 📁 Project Structure

```plaintext
rupa_app/
├── .gitignore
├── README.md
├── LICENSE
├── flutter_frontend/                # 📱 Flutter App
│   ├── lib/
│   │   ├── src/
│   │   │   ├── config/              # API keys, base URLs
│   │   │   ├── constants/           # Colors, text styles, assets paths
│   │   │   ├── models/              # Dart models (User, ImagePrompt, PDFLayout, Feedback, etc.)
│   │   │   ├── services/            # Firebase, REST API, PDF creation, Local DB
│   │   │   │   ├── firebase_auth_service.dart
│   │   │   │   ├── firestore_service.dart
│   │   │   │   ├── storage_service.dart
│   │   │   │   ├── api_service.dart             # Flask communication
│   │   │   │   └── pdf_service.dart             # Generate PDF with image grid
│   │   │   ├── providers/           # State mgmt (Riverpod, etc.)
│   │   ├── screens/                 # Main Screens from Figma
│   │   │   ├── auth/                # Login, Register
│   │   │   │   ├── login_screen.dart
│   │   │   │   ├── register_screen.dart
│   │   │   │   └── welcome_screen.dart
│   │   │   ├── home/                # Home screen with navigation
│   │   │   │   └── home_screen.dart
│   │   │   ├── browse/              # Browse by category (Grade/Subject)
│   │   │   │   └── browse_screen.dart
│   │   │   ├── generate/            # AI generate screen
│   │   │   │   └── generate_screen.dart
│   │   │   ├── gallery/             # Saved images
│   │   │   │   └── saved_images_screen.dart
│   │   │   ├── pdf/                 # PDF customization
│   │   │   │   └── pdf_layout_screen.dart
│   │   │   ├── settings/            # Settings page
│   │   │   │   └── settings_screen.dart
│   │   │   ├── feedback/            # User feedback
│   │   │   │   └── feedback_screen.dart
│   │   ├── widgets/                 # Reusable UI (buttons, cards, navbars)
│   │   ├── utils/                   # Formatters, validators, shared methods
│   │   └── main.dart
│   ├── assets/
│   │   ├── images/                  # App logos, placeholders
│   │   ├── fonts/
│   │   └── icons/
│   ├── pubspec.yaml
│   └── .env                         # Optional (FlutterDotEnv)

├── flask_backend/                   # 🧠 Flask API for AI image generation
│   ├── app/
│   │   ├── api/
│   │   │   ├── auth.py              # Verify Firebase token (JWT)
│   │   │   ├── generate.py          # Handle prompt → image generation
│   │   │   ├── upload.py            # Save to Firebase Storage
│   │   │   └── feedback.py          # Accept user feedback
│   │   ├── services/
│   │   │   ├── firebase_service.py  # Admin SDK access to Storage/Firestore
│   │   │   ├── ai_service.py        # Image generation logic (Hugging Face, local model, etc.)
│   │   │   └── image_utils.py       # Resize, watermark, etc.
│   │   ├── models/
│   │   │   └── feedback_model.py
│   │   ├── config/
│   │   │   └── default.py
│   │   ├── utils/
│   │   │   └── logger.py
│   │   └── __init__.py
│   ├── run.py
│   ├── requirements.txt
│   ├── instance/
│   │   └── firebase_admin.json
│   └── .env

├── firebase/                        # ☁️ Firebase Config
│   ├── firebase.json
│   ├── firestore.rules
│   ├── storage.rules
│   └── .firebaserc

├── deployment/                      # 🐳 Docker, Cloud Run, CI/CD
│   ├── docker/
│   │   ├── Dockerfile
│   │   └── docker-compose.yml
│   ├── cloud_run/
│   │   └── gcp_config.yaml
│   ├── nginx/
│   │   └── nginx.conf
│   └── README.md

├── docs/                            # 📄 System design, architecture
│   ├── figma_screenshots/
│   │   └── all_ui.jpg
│   ├── architecture.md              # Data flow + screen map
│   ├── api_spec.md
│   └── installation_guide.md

└── .github/
    └── workflows/
        ├── flutter_test.yml         # Flutter CI
        └── flask_backend.yml        # Flask CI

```
-------

---

## 🚀 Features

- 🔍 Search Images: By keywords in English or Sinhala
- 🎨 Generate AI Images: Using fine-tuned models
- 🧒 Designed for Kids: Friendly UI with parental control
- 📥 Download Images: Saved to phone gallery or web device
- 📄 PDF Creation: Select multiple images and create printable PDFs
- 🌐 Language Support: Sinhala and English
- 🪪 User Authentication: Secure login via Firebase Auth

---



## 🔧 Installation Guide

### 📱 Flutter Frontend

```bash
cd frontend
flutter pub get
flutter run
```

### 🖥️ Python Flask Backend

```bash
cd backend
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
pip install -r requirements.txt
python run.py
```

> Make sure to configure your `.env` for Firebase and AI API keys.

---

## 🔑 Environment Variables

Create `.env` in the `backend/` folder:

```env
FLASK_ENV=development
FIREBASE_API_KEY=your_key
AI_API_KEY=your_ai_key
FIREBASE_BUCKET=rupa-app.appspot.com
```

---

## 📸 Example Use Case

1. Search “Rabbit” → see related images
2. Generate a unique rabbit image with AI
3. Select 3–4 images → create a PDF
4. Download and print for homework use!

---

## 👥 Contributors

1. Roshith Priyadarshana
2. Faloma Foulstone
3. Chenuli Ranasinghe
4. Binath Lakvindu
5. Chathura Weerawarna

All team members are contributing equally.

---

## 💡 Future Improvements

* ✨ Voice search for images
* 🔐 Child-safe filtering
* 🧠 Local caching for offline use
* 🌍 Expand to other languages

---

## 📄 License

This project is licensed under the MIT License.
See [`LICENSE`](LICENSE) for more information.

---

## 🌟 Support Us

If you like our work, give this repo a ⭐️ and share with educators and parents who could benefit from it!

```

---

Would you like me to also generate:

- A `CONTRIBUTING.md` (for team collaboration rules)
- A `LICENSE` file (MIT/Apache/etc.)
- GitHub Action workflow for automatic backend test or Flutter CI?

Let me know and I’ll add them for free.
```

