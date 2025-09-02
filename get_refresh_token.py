#!/usr/bin/env python3
import os
import json
from google_auth_oauthlib.flow import InstalledAppFlow
from google.auth.transport.requests import Request
from google.oauth2.credentials import Credentials

# YouTube API scopes
SCOPES = ['https://www.googleapis.com/auth/youtube.upload']

def get_refresh_token():
    """Get refresh token for YouTube API"""
    creds = None
    
    # Check if we have a token file
    if os.path.exists('token.json'):
        creds = Credentials.from_authorized_user_file('token.json', SCOPES)
    
    # If there are no (valid) credentials available, let the user log in
    if not creds or not creds.valid:
        if creds and creds.expired and creds.refresh_token:
            creds.refresh(Request())
        else:
            flow = InstalledAppFlow.from_client_secrets_file(
                'client_secret.json', SCOPES)
            creds = flow.run_local_server(port=0)
        
        # Save the credentials for the next run
        with open('token.json', 'w') as token:
            token.write(creds.to_json())
    
    print(f"✅ Refresh Token: {creds.refresh_token}")
    print(f"✅ Access Token: {creds.token}")
    print(f"✅ Expires: {creds.expiry}")
    
    return creds.refresh_token

if __name__ == '__main__':
    print("🔐 Starting YouTube OAuth flow...")
    print("This will open your browser for Google consent.")
    print()
    
    try:
        refresh_token = get_refresh_token()
        print()
        print("🎉 SUCCESS! Copy this refresh token to your .env file:")
        print(f"YT_REFRESH_TOKEN={refresh_token}")
    except Exception as e:
        print(f"❌ Error: {e}")
        print("Make sure client_secret.json is in the current directory.")
