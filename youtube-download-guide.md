# Video Download Guide - yt-dlp (Learning Purpose)

## ⚠️ Important Note

yt-dlp supports **1850+ websites** including YouTube, Vimeo, Facebook, Instagram, Twitter, TikTok, and many more!

**Note:** DRM-protected content (Netflix, Prime Video, Disney+, etc.) cannot be downloaded due to copyright protection.

YouTube videos downloading only for personal learning/research purposes. Commercial use is against terms of service.

---

## 🌐 Supported Websites (Popular)

### ✅ Fully Supported:

- **YouTube** (Videos, Playlists, Live streams)
- **Vimeo** (All videos)
- **Facebook** (Public videos)
- **Instagram** (Posts, Stories, Reels)
- **Twitter/X** (Videos, GIFs)
- **TikTok** (Videos)
- **Dailymotion**
- **Reddit** (Videos)
- **Twitch** (VODs, Clips)
- **SoundCloud** (Audio)
- **Bandcamp** (Music)
- **Archive.org**
- **And 1800+ more!**

### ❌ NOT Supported (DRM Protected):

- **Netflix** (Encrypted)
- **Amazon Prime Video** (Encrypted)
- **Disney+** (Encrypted)
- **HBO Max** (Encrypted)
- **Apple TV+** (Encrypted)
- **Hulu** (Encrypted)

**Check full list:** `yt-dlp --list-extractors`

---

## Method 1: yt-dlp (Recommended) ✅

### Installation

```bash
# macOS
brew install yt-dlp

# Alternative: Using pip
pip install yt-dlp
```

### Basic Usage

```bash
# 1. Simple download (Default quality)
yt-dlp "https://www.youtube.com/watch?v=VIDEO_ID"

# 2. Download with best quality (Recommended)
yt-dlp -f "best" "URL"

# 3. Download specific resolution
yt-dlp -f "bestvideo[height<=720]+bestaudio/best" "URL"

# 4. Download only audio (MP3)
yt-dlp -x --audio-format mp3 "URL"

# 5. Download playlist
yt-dlp "https://www.youtube.com/playlist?list=PLAYLIST_ID"

# 6. See all available formats first
yt-dlp -F "URL"
# Then download specific format
yt-dlp -f 18 "URL"  # 18 is format code
```

### Advanced Options

```bash
# Custom filename with title
yt-dlp -o "%(title)s.%(ext)s" "URL"

# Download in specific folder
yt-dlp -o "~/Downloads/YouTube/%(title)s.%(ext)s" "URL"

# Download with subtitles
yt-dlp --write-subs --sub-lang en "URL"

# Download thumbnail
yt-dlp --write-thumbnail "URL"

# Limit download speed (1MB/s)
yt-dlp --limit-rate 1M "URL"

# Download with date in filename
yt-dlp -o "%(upload_date)s-%(title)s.%(ext)s" "URL"

# Skip if file already exists
yt-dlp --no-overwrites "URL"
```

---

## 🎯 Step by Step Guide (Urdu)

### Step 1: Install ffmpeg (Better Quality ke liye)

```bash
# ffmpeg install karein (optional but recommended)
brew install ffmpeg

# Check installation
ffmpeg -version
```

### Step 2: Video Formats Dekhein

```bash
# Available formats list
yt-dlp -F "https://www.youtube.com/watch?v=VIDEO_ID"

# Output example:
# 18  mp4   640x360    360p
# 22  mp4   1280x720   720p
# 137 mp4   1920x1080  1080p (video only)
# 140 m4a   audio only
```

### Step 3: Download Commands

```bash
# A) Default Download (Simple)
yt-dlp "URL"

# B) Best Quality with Audio + Video
yt-dlp -f "bestvideo+bestaudio" "URL"

# C) Specific Quality (720p)
yt-dlp -f "bestvideo[height<=720]+bestaudio/best" "URL"

# D) Audio Only (MP3)
yt-dlp -x --audio-format mp3 "URL"

# E) Custom Location
yt-dlp -o "~/Desktop/%(title)s.%(ext)s" "URL"

# F) Playlist Download
yt-dlp -o "~/Downloads/Playlist/%(playlist_index)s-%(title)s.%(ext)s" "PLAYLIST_URL"
```

### Step 4: Real Examples

```bash
# Example 1: YouTube video (720p max)
yt-dlp -f "bestvideo[height<=720]+bestaudio/best" \
  -o "~/Downloads/Learning/%(title)s.%(ext)s" \
  "https://www.youtube.com/watch?v=VIDEO_ID"

# Example 2: Music from YouTube as MP3
yt-dlp -x --audio-format mp3 \
  -o "~/Music/%(title)s.%(ext)s" \
  "https://www.youtube.com/watch?v=VIDEO_ID"

# Example 3: Instagram Reel
yt-dlp "https://www.instagram.com/reel/REEL_ID/"

# Example 4: TikTok video
yt-dlp "https://www.tiktok.com/@username/video/VIDEO_ID"

# Example 5: Facebook video
yt-dlp "https://www.facebook.com/watch/?v=VIDEO_ID"

# Example 6: Twitter/X video
yt-dlp "https://twitter.com/username/status/TWEET_ID"

# Example 7: Vimeo video
yt-dlp "https://vimeo.com/VIDEO_ID"

# Example 8: Reddit video
yt-dlp "https://www.reddit.com/r/videos/comments/POST_ID/"

# Example 9: Twitch VOD
yt-dlp "https://www.twitch.tv/videos/VOD_ID"

# Example 10: Entire YouTube playlist
yt-dlp -f "best[height<=480]" \
  -o "~/Downloads/Course/%(playlist_index)s-%(title)s.%(ext)s" \
  "https://www.youtube.com/playlist?list=PLAYLIST_ID"
```

---

## 🎯 More Platform Examples

### Instagram

```bash
# Single post/reel
yt-dlp "https://www.instagram.com/p/POST_ID/"

# Story (if available)
yt-dlp "https://www.instagram.com/stories/username/STORY_ID/"
```

### TikTok

```bash
# With username visible
yt-dlp -o "%(uploader)s-%(title)s.%(ext)s" "TIKTOK_URL"
```

### Facebook

```bash
# Public video
yt-dlp "https://www.facebook.com/username/videos/VIDEO_ID/"
```

### Twitter/X

```bash
# Best quality
yt-dlp -f "best" "TWITTER_VIDEO_URL"
```

### SoundCloud (Audio)

```bash
# MP3 format
yt-dlp -x --audio-format mp3 "SOUNDCLOUD_URL"
```

---

## Method 2: youtube-dl (Alternative)

```bash
# Install
brew install youtube-dl

# Usage (same as yt-dlp)
youtube-dl "URL"
```

---

## Method 3: Online Services (Quick but with Ads)

- **y2mate.com** - Multiple quality options
- **savefrom.net** - Simple interface
- **keepvid.pro** - Playlist support

**Caution:** These sites have ads and may track data.

---

## Method 4: Browser Extension (Not Recommended)

Some extensions claim to download YouTube videos but:

- Violate YouTube ToS
- May contain malware
- Can get your account flagged

---

## Legal Alternatives

1. **YouTube Premium** - Official offline download feature
2. **YouTube Studio** - Download your own videos
3. **Creative Commons videos** - Filter in YouTube search
4. **Free stock video sites:**
   - Pexels Videos
   - Pixabay Videos
   - Coverr

---

## Example: Download for Learning

```bash
# Educational video download
yt-dlp -f "best[height<=480]" \
  -o "learning_%(title)s.%(ext)s" \
  "https://www.youtube.com/watch?v=VIDEO_ID"
```

---

## Troubleshooting

```bash
# Update yt-dlp (Important!)
brew upgrade yt-dlp
# or
pip install --upgrade yt-dlp

# Check version
yt-dlp --version

# Clear cache (if errors)
yt-dlp --rm-cache-dir

# Install ffmpeg for better quality
brew install ffmpeg

# Test with verbose output
yt-dlp -v "URL"
```

### Fix "Sign in to confirm you're not a bot" Error

YouTube is detecting automated downloads. Use cookies from your browser:

**Method 1: Using Browser Cookies (Recommended)**

```bash
# Chrome/Chromium
yt-dlp --cookies-from-browser chrome "URL"

# Firefox
yt-dlp --cookies-from-browser firefox "URL"

# Safari
yt-dlp --cookies-from-browser safari "URL"

# Edge
yt-dlp --cookies-from-browser edge "URL"
```

**Method 2: Export Cookies Manually**

```bash
# 1. Install browser extension "Get cookies.txt LOCALLY"
#    Chrome: https://chrome.google.com/webstore/detail/get-cookiestxt-locally/cclelndahbckbenkjhflpdbgdldlbecc
#    Firefox: https://addons.mozilla.org/en-US/firefox/addon/cookies-txt/

# 2. Visit YouTube while logged in
# 3. Click extension and export cookies.txt
# 4. Save to ~/Downloads/youtube_cookies.txt

# 5. Use cookies file
yt-dlp --cookies ~/Downloads/youtube_cookies.txt "URL"
```

**Method 3: Use OAuth (Most Reliable)**

```bash
# Authenticate once
yt-dlp --username oauth --password "" "URL"
# Follow the prompts to authenticate through browser

# After authentication, cookies are saved automatically
# Future downloads will work without re-authentication
```

**Method 4: Add User Agent**

```bash
# Sometimes just adding a user agent helps
yt-dlp --user-agent "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36" "URL"
```

**Quick Fix Commands:**

```bash
# Best quality with cookies from Chrome
yt-dlp --cookies-from-browser chrome -f "best" "URL"

# 720p with cookies
yt-dlp --cookies-from-browser chrome -f "bestvideo[height<=720]+bestaudio/best" "URL"

# Audio only with cookies
yt-dlp --cookies-from-browser chrome -x --audio-format mp3 "URL"
```

### Common Issues & Solutions

**Problem 1: "WARNING: ffmpeg not found"**

```bash
Solution: brew install ffmpeg
```

**Problem 2: Want to limit download speed (to use internet for other tasks)**

```bash
# Limit to 5MB/s (slower download)
yt-dlp --limit-rate 5M "URL"

# Limit to 1MB/s
yt-dlp --limit-rate 1M "URL"

# Remove limit (maximum speed) - Default behavior
yt-dlp "URL"  # No limit, downloads as fast as your internet allows
```

**Note:** `--limit-rate` **reduces** speed, it doesn't increase it. Your download speed is limited by your internet connection.

**Problem 3: Video blocked in region**

```bash
Solution: Use VPN or proxy
yt-dlp --proxy "http://proxy:port" "URL"
```

**Problem 4: File already exists**

```bash
Solution: yt-dlp --no-overwrites "URL"
```

---

## For Your Project

If you need video functionality in your app, consider:

1. **YouTube iframe API** - Embed videos legally
2. **YouTube Data API** - Get video metadata
3. **Video hosting services** - Vimeo, Wistia, etc.

---

**Remember:** Always respect copyright and use for personal learning only! 📚
