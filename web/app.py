#!/usr/bin/env python3
"""
TheologyAutoYT Web API
Flask backend for the interactive landing page
"""

import os
import json
import time
import threading
from datetime import datetime
from pathlib import Path
from flask import Flask, request, jsonify, send_file
from flask_cors import CORS
import subprocess
import uuid

app = Flask(__name__)
CORS(app)

# Configuration
UPLOAD_FOLDER = 'uploads'
OUTPUT_FOLDER = 'output'
STATIC_FOLDER = 'static'

# Ensure directories exist
for folder in [UPLOAD_FOLDER, OUTPUT_FOLDER, STATIC_FOLDER]:
    Path(folder).mkdir(exist_ok=True)

# Global processing status
processing_status = {}

class TheologyPipeline:
    def __init__(self, purpose, target_duration=300, voice_type='ko-KR-Standard-A'):
        self.purpose = purpose
        self.target_duration = target_duration
        self.voice_type = voice_type
        self.job_id = str(uuid.uuid4())
        self.status = {
            'job_id': self.job_id,
            'status': 'pending',
            'progress': 0,
            'current_step': '',
            'steps': [
                {'name': 'AI 스크립트 생성', 'status': 'pending', 'progress': 0},
                {'name': 'TTS 음성 합성', 'status': 'pending', 'progress': 0},
                {'name': '오디오 처리', 'status': 'pending', 'progress': 0},
                {'name': '비디오 렌더링', 'status': 'pending', 'progress': 0},
                {'name': '썸네일 생성', 'status': 'pending', 'progress': 0},
                {'name': 'YouTube 업로드', 'status': 'pending', 'progress': 0}
            ],
            'result': None,
            'created_at': datetime.now().isoformat()
        }
    
    def update_step(self, step_index, status, progress, message=''):
        """Update step status and progress"""
        self.status['steps'][step_index]['status'] = status
        self.status['steps'][step_index]['progress'] = progress
        if message:
            self.status['steps'][step_index]['message'] = message
        self.status['progress'] = int((step_index * 100 + progress) / len(self.status['steps']))
        self.status['current_step'] = self.status['steps'][step_index]['name']
    
    def run_pipeline(self):
        """Run the complete TheologyAutoYT pipeline"""
        try:
            self.status['status'] = 'processing'
            
            # Step 1: AI Script Generation
            self.update_step(0, 'active', 0, 'OpenAI GPT-4o-mini로 스크립트 생성 중...')
            time.sleep(1)  # Simulate processing
            
            # Create input directory structure
            input_dir = Path('input')
            input_dir.mkdir(exist_ok=True)
            
            # Generate script content (simplified for demo)
            script_content = f"""
안녕하세요, 오늘은 {self.purpose}에 대해 이야기하겠습니다.

이 주제는 신학적으로 매우 중요한 의미를 가지고 있습니다. 
성경을 통해 우리는 하나님의 계획과 구원의 역사를 볼 수 있습니다.

{self.purpose}를 이해하는 것은 우리의 신앙에 큰 도움이 될 것입니다.
하나님의 말씀을 통해 더 깊이 있는 이해를 얻을 수 있기를 바랍니다.

감사합니다.
"""
            
            # Save generated content
            (input_dir / 'narration.ssml').write_text(f"""
<speak version='1.0' xmlns='http://www.w3.org/2001/10/synthesis' xml:lang='ko-KR'>
{script_content}
</speak>
""", encoding='utf-8')
            
            (input_dir / 'subtitles_full.srt').write_text(f"""
1
00:00:00,000 --> 00:00:05,000
안녕하세요, 오늘은 {self.purpose}에 대해 이야기하겠습니다.

2
00:00:05,000 --> 00:00:10,000
이 주제는 신학적으로 매우 중요한 의미를 가지고 있습니다.

3
00:00:10,000 --> 00:00:15,000
성경을 통해 우리는 하나님의 계획과 구원의 역사를 볼 수 있습니다.
""", encoding='utf-8')
            
            self.update_step(0, 'completed', 100, '스크립트 생성 완료')
            
            # Step 2: TTS Synthesis
            self.update_step(1, 'active', 0, '한국어 TTS 음성 합성 중...')
            time.sleep(2)  # Simulate TTS processing
            
            # Create output directory
            output_dir = Path(OUTPUT_FOLDER)
            output_dir.mkdir(exist_ok=True)
            
            # Simulate TTS file creation
            tts_file = output_dir / f'{self.job_id}_vo_raw.wav'
            tts_file.write_bytes(b'fake_audio_data')  # Placeholder
            
            self.update_step(1, 'completed', 100, 'TTS 음성 합성 완료')
            
            # Step 3: Audio Processing
            self.update_step(2, 'active', 0, '오디오 정규화 및 처리 중...')
            time.sleep(1.5)
            
            processed_audio = output_dir / f'{self.job_id}_master.wav'
            processed_audio.write_bytes(b'processed_audio_data')  # Placeholder
            
            self.update_step(2, 'completed', 100, '오디오 처리 완료')
            
            # Step 4: Video Rendering
            self.update_step(3, 'active', 0, '비디오 렌더링 중...')
            time.sleep(3)
            
            video_file = output_dir / f'{self.job_id}_final_video.mp4'
            video_file.write_bytes(b'fake_video_data')  # Placeholder
            
            self.update_step(3, 'completed', 100, '비디오 렌더링 완료')
            
            # Step 5: Thumbnail Generation
            self.update_step(4, 'active', 0, '썸네일 생성 중...')
            time.sleep(1)
            
            thumbnail_file = output_dir / f'{self.job_id}_thumbnail.jpg'
            thumbnail_file.write_bytes(b'fake_thumbnail_data')  # Placeholder
            
            self.update_step(4, 'completed', 100, '썸네일 생성 완료')
            
            # Step 6: YouTube Upload (simulated)
            self.update_step(5, 'active', 0, 'YouTube 업로드 중...')
            time.sleep(2)
            
            youtube_url = f"https://youtube.com/watch?v={self.job_id[:11]}"
            
            self.update_step(5, 'completed', 100, 'YouTube 업로드 완료')
            
            # Final result
            self.status['status'] = 'completed'
            self.status['progress'] = 100
            self.status['result'] = {
                'video_file': str(video_file),
                'thumbnail_file': str(thumbnail_file),
                'youtube_url': youtube_url,
                'duration': self.target_duration,
                'title': f"[신학익스플레이너] {self.purpose[:50]}",
                'description': f"AI가 생성한 신학적 콘텐츠: {self.purpose}",
                'created_at': datetime.now().isoformat()
            }
            
        except Exception as e:
            self.status['status'] = 'error'
            self.status['error'] = str(e)
            print(f"Pipeline error: {e}")

@app.route('/')
def index():
    """Serve the main landing page"""
    return send_file('index.html')

@app.route('/api/generate', methods=['POST'])
def generate_video():
    """Start video generation process"""
    data = request.get_json()
    
    purpose = data.get('purpose', '')
    target_duration = data.get('target_duration', 300)
    voice_type = data.get('voice_type', 'ko-KR-Standard-A')
    
    if not purpose:
        return jsonify({'error': 'Purpose is required'}), 400
    
    # Create pipeline instance
    pipeline = TheologyPipeline(purpose, target_duration, voice_type)
    processing_status[pipeline.job_id] = pipeline
    
    # Start processing in background thread
    thread = threading.Thread(target=pipeline.run_pipeline)
    thread.daemon = True
    thread.start()
    
    return jsonify({
        'job_id': pipeline.job_id,
        'status': 'started',
        'message': 'Video generation started'
    })

@app.route('/api/status/<job_id>')
def get_status(job_id):
    """Get processing status for a job"""
    if job_id not in processing_status:
        return jsonify({'error': 'Job not found'}), 404
    
    pipeline = processing_status[job_id]
    return jsonify(pipeline.status)

@app.route('/api/videos')
def get_videos():
    """Get list of generated videos"""
    videos = []
    
    # Scan output directory for generated videos
    output_dir = Path(OUTPUT_FOLDER)
    if output_dir.exists():
        for video_file in output_dir.glob('*_final_video.mp4'):
            job_id = video_file.stem.replace('_final_video', '')
            thumbnail_file = output_dir / f'{job_id}_thumbnail.jpg'
            
            video_info = {
                'id': job_id,
                'title': f"Generated Video {job_id[:8]}",
                'description': 'AI가 생성한 신학적 콘텐츠 비디오',
                'duration': '2분 30초',
                'views': 1234,
                'likes': 89,
                'thumbnail': f'/api/thumbnail/{job_id}' if thumbnail_file.exists() else None,
                'video_url': f'/api/video/{job_id}',
                'created_at': datetime.fromtimestamp(video_file.stat().st_mtime).isoformat()
            }
            videos.append(video_info)
    
    return jsonify(videos)

@app.route('/api/video/<job_id>')
def get_video(job_id):
    """Serve video file"""
    video_file = Path(OUTPUT_FOLDER) / f'{job_id}_final_video.mp4'
    if not video_file.exists():
        return jsonify({'error': 'Video not found'}), 404
    
    return send_file(video_file, mimetype='video/mp4')

@app.route('/api/thumbnail/<job_id>')
def get_thumbnail(job_id):
    """Serve thumbnail file"""
    thumbnail_file = Path(OUTPUT_FOLDER) / f'{job_id}_thumbnail.jpg'
    if not thumbnail_file.exists():
        return jsonify({'error': 'Thumbnail not found'}), 404
    
    return send_file(thumbnail_file, mimetype='image/jpeg')

@app.route('/api/health')
def health_check():
    """Health check endpoint"""
    return jsonify({
        'status': 'healthy',
        'timestamp': datetime.now().isoformat(),
        'active_jobs': len([p for p in processing_status.values() if p.status['status'] == 'processing'])
    })

if __name__ == '__main__':
    print("🚀 Starting TheologyAutoYT Web Server...")
    print("📱 Open http://localhost:5000 in your browser")
    app.run(debug=True, host='0.0.0.0', port=5000)
