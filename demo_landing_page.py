#!/usr/bin/env python3
"""
TheologyAutoYT Landing Page Demo
Demonstrates the interactive web interface
"""

import webbrowser
import time
import requests
import json
from pathlib import Path

def demo_landing_page():
    print("🎬 TheologyAutoYT Interactive Landing Page Demo")
    print("=" * 50)
    
    # Check if web server is running
    try:
        response = requests.get('http://localhost:5000/api/health', timeout=2)
        if response.status_code == 200:
            print("✅ Web server is running!")
            print("📱 Opening browser to http://localhost:5000")
            webbrowser.open('http://localhost:5000')
        else:
            print("❌ Web server not responding")
    except requests.exceptions.RequestException:
        print("❌ Web server not running")
        print("💡 Start the server with: cd web && ./start_server.sh")
        return
    
    print("\n🎯 Demo Features:")
    print("1. 📝 Input Section - Enter theological topics in Korean")
    print("2. ⚡ Real-time Processing - Watch 6 pipeline steps with progress bars")
    print("3. 🎥 Video Collection - View generated videos with thumbnails")
    print("4. 📊 Live Updates - Animated progress indicators")
    print("5. 🎨 Modern UI - Responsive design with Tailwind CSS")
    
    print("\n🔧 Try these sample topics:")
    topics = [
        "성경의 기본 구조와 하나님의 구원 계획",
        "예수 그리스도의 생애와 사역",
        "성령의 역할과 은사",
        "교회의 본질과 사명",
        "말세와 재림의 의미"
    ]
    
    for i, topic in enumerate(topics, 1):
        print(f"   {i}. {topic}")
    
    print("\n🚀 The landing page includes:")
    print("   • Real-time progress tracking")
    print("   • Step-by-step visualization")
    print("   • Generated video gallery")
    print("   • Professional UI/UX design")
    print("   • Mobile-responsive layout")
    
    print("\n📱 Open http://localhost:5000 to see it in action!")

if __name__ == '__main__':
    demo_landing_page()
