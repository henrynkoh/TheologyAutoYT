#!/usr/bin/env python3
import os
import requests
import json
from dotenv import load_dotenv
from pathlib import Path

load_dotenv()

def azure_tts(ssml_text, output_path, region, key, voice):
    """Azure TTS with error handling"""
    url = f'https://{region}.tts.speech.microsoft.com/cognitiveservices/v1'
    headers = {
        'Ocp-Apim-Subscription-Key': key,
        'Content-Type': 'application/ssml+xml',
        'X-Microsoft-OutputFormat': 'riff-16khz-16bit-mono-pcm'
    }
    
    try:
        response = requests.post(url, headers=headers, data=ssml_text.encode('utf-8'), timeout=30)
        if response.status_code == 200:
            with open(output_path, 'wb') as f:
                f.write(response.content)
            return True, f"Azure TTS success with {voice}"
        else:
            return False, f"Azure TTS error {response.status_code}: {response.text}"
    except Exception as e:
        return False, f"Azure TTS exception: {e}"

def google_tts(text, output_path, voice="ko-KR-Standard-A"):
    """Google Cloud TTS (requires gTTS)"""
    try:
        from gtts import gTTS
        tts = gTTS(text=text, lang='ko', slow=False)
        tts.save(output_path)
        return True, f"Google TTS success with {voice}"
    except ImportError:
        return False, "gTTS not installed. Run: pip install gTTS"
    except Exception as e:
        return False, f"Google TTS error: {e}"

def extract_text_from_ssml(ssml):
    """Extract plain text from SSML for fallback TTS"""
    import re
    # Remove SSML tags
    text = re.sub(r'<[^>]+>', '', ssml)
    # Clean up whitespace
    text = re.sub(r'\s+', ' ', text).strip()
    return text

def synthesize_tts_with_fallbacks(ssml_path, output_path):
    """Try multiple TTS services with fallbacks"""
    print("🎤 Starting TTS synthesis with fallbacks...")
    
    # Read SSML
    with open(ssml_path, 'r', encoding='utf-8') as f:
        ssml_content = f.read()
    
    # Extract plain text for fallback
    plain_text = extract_text_from_ssml(ssml_content)
    print(f"📝 Extracted text: {plain_text[:100]}...")
    
    # Try Azure TTS first (original region)
    print(f"🔍 Trying Azure TTS (koreacentral)...")
    success, message = azure_tts(
        ssml_content, 
        output_path, 
        os.getenv('AZURE_SPEECH_REGION'), 
        os.getenv('AZURE_SPEECH_KEY'), 
        os.getenv('TTS_VOICE')
    )
    
    if success:
        print(f"✅ {message}")
        return True
    
    print(f"❌ {message}")
    
    # Try Azure TTS with East US region
    print(f"🔍 Trying Azure TTS (eastus)...")
    success, message = azure_tts(
        ssml_content, 
        output_path, 
        'eastus', 
        os.getenv('AZURE_SPEECH_KEY'), 
        'en-US-JennyNeural'
    )
    
    if success:
        print(f"✅ {message}")
        return True
    
    print(f"❌ {message}")
    
    # Try Google TTS as final fallback
    print(f"🔍 Trying Google TTS...")
    success, message = google_tts(plain_text, output_path)
    
    if success:
        print(f"✅ {message}")
        return True
    
    print(f"❌ {message}")
    return False

if __name__ == '__main__':
    ssml_path = 'input/narration.ssml'
    output_path = 'output/vo_raw.wav'
    
    if not Path(ssml_path).exists():
        print(f"❌ SSML file not found: {ssml_path}")
        exit(1)
    
    success = synthesize_tts_with_fallbacks(ssml_path, output_path)
    
    if success:
        print(f"🎉 TTS completed successfully!")
        print(f"📁 Audio file: {output_path}")
        print(f"📊 File size: {Path(output_path).stat().st_size} bytes")
    else:
        print("❌ All TTS services failed")
        print("💡 Consider:")
        print("  1. Check Azure Speech service status")
        print("  2. Install gTTS: pip install gTTS")
        print("  3. Use web-based TTS manually")
