#!/bin/bash
# YouTube Video Downloader - Quick Commands
# Save this as: yt-download.sh
# Make executable: chmod +x yt-download.sh
# Usage: ./yt-download.sh

# Colors for better output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}🎬 YouTube Video Downloader${NC}"
echo "=========================="
echo ""
echo -e "${YELLOW}Supports: YouTube, Instagram, Facebook, TikTok, Twitter, Vimeo, and 1850+ sites${NC}"
echo ""
echo "Select an option:"
echo "1. Download video (best quality)"
echo "2. Download video (720p)"
echo "3. Download video (480p)"
echo "4. Download audio only (MP3)"
echo "5. Download playlist"
echo "6. Show available formats"
echo "7. Download with subtitles"
echo "8. Download with custom quality"
echo "9. Resume incomplete download"
echo ""
read -p "Enter choice (1-9): " choice
echo ""

# Validate choice
if [[ ! "$choice" =~ ^[1-9]$ ]]; then
    echo -e "${RED}❌ Invalid choice! Please run again.${NC}"
    exit 1
fi

read -p "Enter video URL (YouTube, Instagram, Facebook, TikTok, etc.): " url
echo ""

# Clean URL - remove backslashes and extra characters
url=$(echo "$url" | sed 's/\\//g' | xargs)

# Validate URL
if [[ -z "$url" ]]; then
    echo -e "${RED}❌ URL cannot be empty!${NC}"
    exit 1
fi

# Basic URL validation - check if it's a valid URL format
if [[ ! "$url" =~ ^https?:// ]]; then
    echo -e "${RED}❌ Invalid URL format! URL must start with http:// or https://${NC}"
    exit 1
fi

echo -e "${BLUE}🔍 Detecting platform...${NC}"

# Check if yt-dlp is installed
if ! command -v yt-dlp &> /dev/null; then
    echo -e "${RED}❌ yt-dlp is not installed!${NC}"
    echo "Install it using: brew install yt-dlp"
    exit 1
fi

# Use cookies from browser to avoid bot detection
COOKIE_OPTION="--cookies-from-browser chrome"

# Common options
OUTPUT_DIR="~/Downloads"
OUTPUT_TEMPLATE="%(title)s.%(ext)s"

# Better video codec options for Mac compatibility
# Use H.264 video codec and AAC audio codec for QuickTime compatibility

case $choice in
  1)
    echo -e "${GREEN}⏬ Downloading best quality...${NC}"
    yt-dlp $COOKIE_OPTION -f "bestvideo+bestaudio/best" --merge-output-format mp4 \
      --postprocessor-args "ffmpeg:-c:v libx264 -c:a aac -movflags +faststart" \
      -o "$OUTPUT_DIR/$OUTPUT_TEMPLATE" "$url"
    ;;
  2)
    echo -e "${GREEN}⏬ Downloading 720p...${NC}"
    yt-dlp $COOKIE_OPTION -f "bestvideo[height<=720]+bestaudio/best" --merge-output-format mp4 \
      --postprocessor-args "ffmpeg:-c:v libx264 -c:a aac -movflags +faststart" \
      -o "$OUTPUT_DIR/$OUTPUT_TEMPLATE" "$url"
    ;;
  3)
    echo -e "${GREEN}⏬ Downloading 480p...${NC}"
    yt-dlp $COOKIE_OPTION -f "bestvideo[height<=480]+bestaudio/best" --merge-output-format mp4 \
      --postprocessor-args "ffmpeg:-c:v libx264 -c:a aac -movflags +faststart" \
      -o "$OUTPUT_DIR/$OUTPUT_TEMPLATE" "$url"
    ;;
  4)
    echo -e "${GREEN}🎵 Downloading audio (MP3)...${NC}"
    yt-dlp $COOKIE_OPTION -x --audio-format mp3 --audio-quality 0 \
      -o "$OUTPUT_DIR/$OUTPUT_TEMPLATE" "$url"
    ;;
  5)
    echo -e "${GREEN}📂 Downloading playlist...${NC}"
    read -p "Enter max quality (360/480/720/1080) [Default: 720]: " playlist_quality
    playlist_quality=${playlist_quality:-720}
    yt-dlp $COOKIE_OPTION -f "bestvideo[height<=$playlist_quality]+bestaudio/best" \
      --merge-output-format mp4 \
      --postprocessor-args "ffmpeg:-c:v libx264 -c:a aac -movflags +faststart" \
      -o "~/Downloads/Playlist/%(playlist_index)s-%(title)s.%(ext)s" "$url"
    ;;
  6)
    echo -e "${BLUE}📋 Available formats:${NC}"
    yt-dlp $COOKIE_OPTION -F "$url"
    echo ""
    read -p "Download specific format? (y/n): " download_specific
    if [[ "$download_specific" == "y" || "$download_specific" == "Y" ]]; then
      read -p "Enter format code: " format_code
      echo -e "${GREEN}⏬ Downloading format $format_code...${NC}"
      yt-dlp $COOKIE_OPTION -f "$format_code" --merge-output-format mp4 \
        --postprocessor-args "ffmpeg:-c:v libx264 -c:a aac -movflags +faststart" \
        -o "$OUTPUT_DIR/$OUTPUT_TEMPLATE" "$url"
    fi
    ;;
  7)
    echo -e "${GREEN}📝 Downloading with subtitles...${NC}"
    yt-dlp $COOKIE_OPTION --write-subs --sub-lang en --embed-subs \
      -f "bestvideo+bestaudio/best" --merge-output-format mp4 \
      --postprocessor-args "ffmpeg:-c:v libx264 -c:a aac -movflags +faststart" \
      -o "$OUTPUT_DIR/$OUTPUT_TEMPLATE" "$url"
    ;;
  8)
    echo -e "${YELLOW}🎯 Custom quality download${NC}"
    echo -e "${BLUE}Tip: First check available formats with option 6${NC}"
    read -p "Enter max height (e.g., 360, 480, 720, 1080, 1440, 2160) [or press Enter for best]: " custom_height
    if [[ -z "$custom_height" ]]; then
      # If empty, download best quality
      echo -e "${GREEN}⏬ Downloading best available quality...${NC}"
      yt-dlp $COOKIE_OPTION -f "bestvideo+bestaudio/best" \
        --merge-output-format mp4 \
        --postprocessor-args "ffmpeg:-c:v libx264 -c:a aac -movflags +faststart" \
        -o "$OUTPUT_DIR/$OUTPUT_TEMPLATE" "$url"
    else
      # Show what will be downloaded
      echo -e "${BLUE}🔍 Finding best video ≤${custom_height}p...${NC}"
      yt-dlp $COOKIE_OPTION -f "bestvideo[height<=$custom_height]+bestaudio/bestvideo+bestaudio/best" \
        --merge-output-format mp4 \
        --postprocessor-args "ffmpeg:-c:v libx264 -c:a aac -movflags +faststart" \
        -o "$OUTPUT_DIR/$OUTPUT_TEMPLATE" "$url"
    fi
    ;;
  9)
    echo -e "${YELLOW}🔄 Resuming incomplete download...${NC}"
    yt-dlp $COOKIE_OPTION -f "bestvideo+bestaudio/best" --merge-output-format mp4 \
      --postprocessor-args "ffmpeg:-c:v libx264 -c:a aac -movflags +faststart" \
      --continue -o "$OUTPUT_DIR/$OUTPUT_TEMPLATE" "$url"
    ;;
  *)
    echo -e "${RED}❌ Invalid choice!${NC}"
    exit 1
    ;;
esac

# Check if download was successful
if [ $? -eq 0 ]; then
    echo ""
    echo -e "${GREEN}✅ Download completed successfully!${NC}"
    echo -e "${BLUE}📁 Location: $OUTPUT_DIR${NC}"
else
    echo ""
    echo -e "${RED}❌ Download failed!${NC}"
    echo -e "${YELLOW}💡 Tips:${NC}"
    echo "   - Check your internet connection"
    echo "   - Update yt-dlp: brew upgrade yt-dlp"
    echo "   - Try: yt-dlp --rm-cache-dir"
    exit 1
fi
