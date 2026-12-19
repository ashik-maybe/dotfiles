# ==============================================================================
# Download & Streaming Abbreviations (~/.config/fish/conf.d/abbr-dl.fish)
# Target OS: Linux | Dependencies: yt-dlp, ffmpeg, mpv, aria2c
# ==============================================================================

# ------------------------------------------------------------------------------
# yt-dlp (Video, Playlist & Audio Downloads)
# ------------------------------------------------------------------------------

# Video: download up to 1080p into ~/Downloads/Video as MKV with metadata,
# thumbnail, and English subtitles (manual + auto fallback).
abbr -a ytd1080 'yt-dlp --js-runtimes node -f "bv*[height<=1080]+ba/b[height<=1080]" --merge-output-format mkv --embed-metadata --embed-thumbnail --write-subs --write-auto-subs --sub-langs "en.*,en-US" --embed-subs -o "%(title)s - %(uploader)s [%(height)sp].%(ext)s" -P $HOME/Downloads/Video'

# Video: download up to 720p into ~/Downloads/Video with the same rules.
abbr -a ytd720 'yt-dlp --js-runtimes node -f "bv*[height<=720]+ba/b[height<=720]" --merge-output-format mkv --embed-metadata --embed-thumbnail --write-subs --write-auto-subs --sub-langs "en.*,en-US" --embed-subs -o "%(title)s - %(uploader)s [%(height)sp].%(ext)s" -P $HOME/Downloads/Video'

# Playlist: download up to 1080p into ~/Downloads/Video/<Playlist Title>/
# with a 2-digit index prefix ("01 - Title - Uploader [1080p].mkv"), metadata,
# thumbnail, and English subtitles (manual + auto fallback).
abbr -a ytdpl 'yt-dlp --js-runtimes node -f "bv*[height<=1080]+ba/b[height<=1080]" --merge-output-format mkv --embed-metadata --embed-thumbnail --write-subs --write-auto-subs --sub-langs "en.*,en-US" --embed-subs -o "%(playlist_title)s/%(playlist_index)02d - %(title)s - %(uploader)s [%(height)sp].%(ext)s" -P $HOME/Downloads/Video'

# Audio: extract best audio as MP3 (v0 quality) into ~/Downloads/Audio with
# metadata and JPEG cover art.
abbr -a ytda 'yt-dlp --js-runtimes node -f "ba/b" -x --audio-format mp3 --audio-quality 0 --embed-metadata --embed-thumbnail --convert-thumbnails jpg -o "%(artist,uploader)s - %(title)s.%(ext)s" -P $HOME/Downloads/Audio'


# ------------------------------------------------------------------------------
# mpv (Direct Streaming Without Saving Files)
# ------------------------------------------------------------------------------

# Stream: play up to 1080p in mpv with English subtitle preference.
abbr -a mpv1080 'mpv --ytdl-format="bv*[height<=1080]+ba/b[height<=1080]" --slang="en,en-US" --ytdl-raw-options="sub-langs=en.*,write-subs=,write-auto-subs="'

# Stream: play up to 720p in mpv with English subtitle preference.
abbr -a mpv720 'mpv --ytdl-format="bv*[height<=720]+ba/b[height<=720]" --slang="en,en-US" --ytdl-raw-options="sub-langs=en.*,write-subs=,write-auto-subs="'


# ------------------------------------------------------------------------------
# aria2c (Streamlined Fast File Downloads)
# ------------------------------------------------------------------------------

# Fast, resumable download into ~/Downloads (8 connections/splits, instant Linux
# pre-allocation, automatic retries).
abbr -a a2 'aria2c -d $HOME/Downloads -c -x 8 -s 8 -k 4M --file-allocation=falloc --max-tries=5 --retry-wait=3'

# Download every URL (one per line) from a text file into ~/Downloads
# (capped at 3 concurrent files to avoid overloading a single host).
abbr -a a2i 'aria2c -d $HOME/Downloads -c -x 8 -s 8 -k 4M -j 3 --file-allocation=falloc --max-tries=5 --retry-wait=3 -i'

# Polite single-connection mode into ~/Downloads for servers that throttle
# multi-connection downloads.
abbr -a a2s 'aria2c -d $HOME/Downloads -c -x 1 -s 1 --file-allocation=falloc --max-tries=5 --retry-wait=3'
