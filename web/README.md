# TheologyAutoYT Web Interface

## 🎬 Interactive Landing Page

Modern, responsive web interface for the TheologyAutoYT pipeline with real-time processing visualization.

### ✨ Features

- **📝 Input Section**: Enter theological topics in Korean
- **⚡ Real-time Processing**: Live progress tracking for each pipeline step
- **🎥 Video Collection**: Display generated videos with thumbnails
- **📊 Progress Visualization**: Animated progress bars and status indicators
- **🎨 Modern UI**: Built with Tailwind CSS and Alpine.js

### �� Quick Start

1. **Start the server**:
   ```bash
   ./start_server.sh
   ```

2. **Open in browser**:
   ```
   http://localhost:5000
   ```

3. **Enter a theological topic** and watch the pipeline process it in real-time!

### 🛠️ Technical Stack

- **Frontend**: HTML5, Tailwind CSS, Alpine.js
- **Backend**: Flask, Python
- **Real-time**: WebSocket-like polling for status updates
- **Responsive**: Mobile-friendly design

### 📱 Interface Components

#### Input Section
- Purpose textarea for theological topics
- Duration selector (3-15 minutes)
- Voice type selection (Korean male/female)

#### Processing Steps
- AI Script Generation
- TTS Voice Synthesis
- Audio Processing
- Video Rendering
- Thumbnail Generation
- YouTube Upload

#### Output Section
- Video gallery with thumbnails
- Play/download buttons
- View counts and engagement metrics

### 🎯 Usage

1. Enter a theological topic in Korean
2. Select desired duration and voice
3. Click "비디오 생성 시작" (Start Video Generation)
4. Watch real-time progress through all 6 steps
5. View the generated video in the collection

### 🔧 API Endpoints

- `POST /api/generate` - Start video generation
- `GET /api/status/<job_id>` - Get processing status
- `GET /api/videos` - List generated videos
- `GET /api/video/<job_id>` - Download video file
- `GET /api/thumbnail/<job_id>` - Get thumbnail image

### 🎨 Customization

The interface uses Tailwind CSS with custom theology-themed colors:
- Primary: `theology-600` (#0284c7)
- Secondary: `theology-500` (#0ea5e9)
- Accent: `theology-700` (#0369a1)

### 📊 Real-time Features

- Live progress bars with smooth animations
- Step-by-step status updates
- Processing time estimates
- Error handling and recovery
- Background job processing

Perfect for demonstrating the TheologyAutoYT pipeline capabilities!
