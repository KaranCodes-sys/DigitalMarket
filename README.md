# BrandVibe AI Boilerplate

This repository includes:

- `frontend/brandvibe_ai`: Flutter boilerplate with smooth Home and Upload flows, skeleton loaders, language toggle (EN/HI), image pick/crop, festival dropdown presets, and optimistic UI states.
- `backend`: Go API boilerplate with `/generate` endpoint, OAuth gate middleware, prompt injection for India festivals, AES-256 metadata encryption helper, and `ap-south-1` regional default.

## Quick start

### Flutter

```bash
cd frontend/brandvibe_ai
flutter pub get
flutter run
```

### Go API

```bash
cd backend
export AI_API_KEY=replace_me
export ENCRYPTION_SECRET=32_byte_secret_key____________
go run ./cmd/api
```
