@echo off
if "%~1"=="" (echo Drag a video onto this file. Requires FFmpeg on PATH.& pause & exit /b 1)
ffmpeg -n -i "%~1" -c:v libx264 -pix_fmt yuv420p -c:a aac -movflags +faststart "%~dpn1-social.mp4"
pause
